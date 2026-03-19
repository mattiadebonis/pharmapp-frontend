import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../theme/app_theme.dart';

// ---------------------------------------------------------------------------
// Medication Search Screen
// ---------------------------------------------------------------------------

class MedicationSearchScreen extends ConsumerStatefulWidget {
  const MedicationSearchScreen({super.key});

  @override
  ConsumerState<MedicationSearchScreen> createState() =>
      _MedicationSearchScreenState();
}

class _MedicationSearchScreenState
    extends ConsumerState<MedicationSearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;

  /// Current search state.
  _SearchState _state = _SearchState.empty;

  /// Mock results returned by the last search.
  List<Map<String, dynamic>> _results = [];

  // ---- Lifecycle -----------------------------------------------------------

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  // ---- Search logic --------------------------------------------------------

  void _onSearchChanged() {
    final query = _searchController.text.trim();

    if (query.isEmpty) {
      _debounce?.cancel();
      setState(() {
        _state = _SearchState.empty;
        _results = [];
      });
      return;
    }

    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      _performSearch(query);
    });
  }

  Future<void> _performSearch(String query) async {
    setState(() => _state = _SearchState.loading);

    // TODO: Replace with real API call:
    // final api = ref.read(apiClientProvider);
    // final results = await api.searchCatalog('IT', query);

    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 400));

    final mockResults = _mockCatalog
        .where((item) =>
            (item['nome'] as String)
                .toLowerCase()
                .contains(query.toLowerCase()) ||
            (item['principio_attivo'] as String)
                .toLowerCase()
                .contains(query.toLowerCase()))
        .toList();

    if (!mounted) return;

    setState(() {
      _results = mockResults;
      _state =
          mockResults.isEmpty ? _SearchState.noResults : _SearchState.results;
    });
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() {
      _state = _SearchState.empty;
      _results = [];
    });
  }

  void _onResultTap(Map<String, dynamic> item) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => _DrugPreviewSheet(
        drug: item,
        onAdd: () {
          Navigator.of(ctx).pop();
          context.push('/setup');
        },
      ),
    );
  }

  void _onCommonTap(String name) {
    _searchController.text = name;
    // Listener will trigger search automatically.
  }

  void _onBarcodeTap() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Prossimamente')),
    );
  }

  // ---- Build ---------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: const Text('Cerca farmaco'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.qr_code_scanner),
            tooltip: 'Scansiona codice a barre',
            onPressed: _onBarcodeTap,
          ),
        ],
      ),
      body: Column(
        children: [
          // -- Search bar ----------------------------------------------------
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.sm,
              AppSpacing.lg,
              AppSpacing.sm,
            ),
            child: TextField(
              controller: _searchController,
              autofocus: true,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: 'Nome farmaco o principio attivo',
                prefixIcon: const Icon(Icons.search, color: AppColors.muted),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon:
                            const Icon(Icons.close, color: AppColors.muted),
                        onPressed: _clearSearch,
                      )
                    : null,
              ),
            ),
          ),

          // -- State-dependent body ------------------------------------------
          Expanded(
            child: switch (_state) {
              _SearchState.empty => _EmptyStateBody(
                  onCommonTap: _onCommonTap,
                ),
              _SearchState.loading => const Center(
                  child: CircularProgressIndicator(),
                ),
              _SearchState.results => _ResultsBody(
                  results: _results,
                  query: _searchController.text.trim(),
                  onResultTap: _onResultTap,
                  onManualAdd: () => context.push('/setup'),
                ),
              _SearchState.noResults => _NoResultsBody(
                  onManualAdd: () => context.push('/setup'),
                ),
            },
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Search state enum
// ---------------------------------------------------------------------------

enum _SearchState { empty, loading, results, noResults }

// ---------------------------------------------------------------------------
// Empty state body (Recenti + Comuni)
// ---------------------------------------------------------------------------

class _EmptyStateBody extends StatelessWidget {
  final ValueChanged<String> onCommonTap;

  const _EmptyStateBody({required this.onCommonTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      children: [
        // -- Recenti section -------------------------------------------------
        const SizedBox(height: AppSpacing.lg),
        Text(
          'Recenti',
          style: theme.titleSmall?.copyWith(color: AppColors.muted),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          'Nessuna ricerca recente',
          style: theme.bodySmall,
        ),

        // -- Comuni section --------------------------------------------------
        const SizedBox(height: AppSpacing.xl),
        Text(
          'Comuni',
          style: theme.titleSmall?.copyWith(color: AppColors.muted),
        ),
        const SizedBox(height: AppSpacing.sm),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: _commonMedications.map((name) {
              return Padding(
                padding: const EdgeInsets.only(right: AppSpacing.sm),
                child: ActionChip(
                  label: Text(name),
                  onPressed: () => onCommonTap(name),
                  backgroundColor: AppColors.surface,
                  side: const BorderSide(
                    color: AppColors.border,
                    width: 0.5,
                  ),
                  shape: const StadiumBorder(),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Results body (list of matches + manual add footer)
// ---------------------------------------------------------------------------

class _ResultsBody extends StatelessWidget {
  final List<Map<String, dynamic>> results;
  final String query;
  final ValueChanged<Map<String, dynamic>> onResultTap;
  final VoidCallback onManualAdd;

  const _ResultsBody({
    required this.results,
    required this.query,
    required this.onResultTap,
    required this.onManualAdd,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      itemCount: results.length + 1, // +1 for the manual-add footer
      itemBuilder: (context, index) {
        // Footer: manual add button
        if (index == results.length) {
          return _ManualAddTile(onTap: onManualAdd);
        }

        final item = results[index];
        final name = item['nome'] as String;
        final principle = item['principio_attivo'] as String;
        final packageInfo = item['confezione'] as String;

        return Column(
          children: [
            if (index == 0)
              const SizedBox(height: AppSpacing.xs),
            _SearchResultTile(
              name: name,
              principle: principle,
              packageInfo: packageInfo,
              query: query,
              onTap: () => onResultTap(item),
            ),
            if (index < results.length - 1)
              const Divider(height: 1, indent: AppSpacing.lg),
          ],
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Search result tile
// ---------------------------------------------------------------------------

class _SearchResultTile extends StatelessWidget {
  final String name;
  final String principle;
  final String packageInfo;
  final String query;
  final VoidCallback onTap;

  const _SearchResultTile({
    required this.name,
    required this.principle,
    required this.packageInfo,
    required this.query,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return InkWell(
      borderRadius: BorderRadius.circular(AppRadius.button),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.md,
        ),
        child: Row(
          children: [
            // Pill icon
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.teal.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppRadius.button),
              ),
              child: const Icon(
                Icons.medication_outlined,
                size: 20,
                color: AppColors.teal,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            // Text content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _HighlightedText(
                    text: name,
                    query: query,
                    style: theme.titleSmall!,
                    highlightColor: AppColors.teal,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    principle,
                    style: theme.bodySmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    packageInfo,
                    style: theme.bodySmall?.copyWith(
                      color: AppColors.muted.withValues(alpha: 0.7),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right,
              size: 18,
              color: AppColors.muted,
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Highlighted text (bolds the matching query portion)
// ---------------------------------------------------------------------------

class _HighlightedText extends StatelessWidget {
  final String text;
  final String query;
  final TextStyle style;
  final Color highlightColor;

  const _HighlightedText({
    required this.text,
    required this.query,
    required this.style,
    required this.highlightColor,
  });

  @override
  Widget build(BuildContext context) {
    if (query.isEmpty) {
      return Text(text, style: style);
    }

    final lowerText = text.toLowerCase();
    final lowerQuery = query.toLowerCase();
    final matchIndex = lowerText.indexOf(lowerQuery);

    if (matchIndex < 0) {
      return Text(text, style: style);
    }

    final before = text.substring(0, matchIndex);
    final match = text.substring(matchIndex, matchIndex + query.length);
    final after = text.substring(matchIndex + query.length);

    return RichText(
      text: TextSpan(
        style: style,
        children: [
          if (before.isNotEmpty) TextSpan(text: before),
          TextSpan(
            text: match,
            style: style.copyWith(
              color: highlightColor,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (after.isNotEmpty) TextSpan(text: after),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// No results body
// ---------------------------------------------------------------------------

class _NoResultsBody extends StatelessWidget {
  final VoidCallback onManualAdd;

  const _NoResultsBody({required this.onManualAdd});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: AppColors.muted.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.search_off,
                size: 36,
                color: AppColors.muted,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'Nessun risultato',
              style: theme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Prova con un nome diverso oppure aggiungi il farmaco manualmente.',
              style: theme.bodyMedium?.copyWith(color: AppColors.muted),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.xl),
            OutlinedButton.icon(
              onPressed: onManualAdd,
              icon: const Icon(Icons.edit_outlined, size: 18),
              label: const Text('Aggiungi manualmente'),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Manual add tile (appears at the bottom of search results)
// ---------------------------------------------------------------------------

class _ManualAddTile extends StatelessWidget {
  final VoidCallback onTap;

  const _ManualAddTile({required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.card),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadius.card),
            border: Border.all(
              color: AppColors.border,
              width: 0.5,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.blue.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppRadius.button),
                ),
                child: const Icon(
                  Icons.edit_outlined,
                  size: 20,
                  color: AppColors.blue,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Aggiungi manualmente',
                      style: theme.titleSmall?.copyWith(
                        color: AppColors.blue,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Non trovi il farmaco? Inseriscilo a mano.',
                      style: theme.bodySmall,
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right,
                size: 18,
                color: AppColors.blue,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Drug preview bottom sheet
// ---------------------------------------------------------------------------

class _DrugPreviewSheet extends StatelessWidget {
  final Map<String, dynamic> drug;
  final VoidCallback onAdd;

  const _DrugPreviewSheet({
    required this.drug,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    final name = drug['nome'] as String;
    final principle = drug['principio_attivo'] as String;
    final atc = drug['atc'] as String? ?? '';
    final packageInfo = drug['confezione'] as String;
    final form = drug['forma'] as String? ?? '';
    final requiresPrescription = drug['obbligo_ricetta'] as bool? ?? false;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.xl,
          AppSpacing.sm,
          AppSpacing.xl,
          AppSpacing.xl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Drug name
            Text(name, style: theme.headlineSmall),
            const SizedBox(height: AppSpacing.sm),

            // Principle
            _DetailRow(label: 'Principio attivo', value: principle),
            if (atc.isNotEmpty) _DetailRow(label: 'ATC', value: atc),
            if (form.isNotEmpty) _DetailRow(label: 'Forma', value: form),
            _DetailRow(label: 'Confezione', value: packageInfo),
            _DetailRow(
              label: 'Ricetta',
              value: requiresPrescription
                  ? 'Obbligo di ricetta'
                  : 'Senza obbligo di ricetta',
            ),

            const SizedBox(height: AppSpacing.xl),

            // Tags
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.xs,
              children: [
                if (requiresPrescription)
                  _InfoChip(
                    label: 'Ricetta',
                    color: AppColors.amber,
                  ),
                if (atc.isNotEmpty)
                  _InfoChip(
                    label: atc,
                    color: AppColors.blue,
                  ),
              ],
            ),

            const SizedBox(height: AppSpacing.xl),

            // Add button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: onAdd,
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Aggiungi questo farmaco'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Detail row (label: value)
// ---------------------------------------------------------------------------

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: theme.bodySmall?.copyWith(
                color: AppColors.muted,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: theme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Info chip (colored tag)
// ---------------------------------------------------------------------------

class _InfoChip extends StatelessWidget {
  final String label;
  final Color color;

  const _InfoChip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm + 2,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppRadius.chip),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Common medications (hardcoded Italian popular drugs)
// ---------------------------------------------------------------------------

const List<String> _commonMedications = [
  'Tachipirina',
  'Oki',
  'Moment',
  'Brufen',
  'Augmentin',
  'Nurofen',
  'Aspirina',
  'Cardioaspirin',
  'Enterogermina',
  'Gaviscon',
  'Voltaren',
  'Xanax',
  'Lexotan',
  'Zitromax',
  'Lasix',
  'Eutirox',
];

// ---------------------------------------------------------------------------
// Mock catalog data (placeholder until API is connected)
// ---------------------------------------------------------------------------

const List<Map<String, dynamic>> _mockCatalog = [
  {
    'nome': 'TACHIPIRINA 1000 mg compresse',
    'principio_attivo': 'Paracetamolo',
    'atc': 'N02BE01',
    'confezione': '30 compresse',
    'forma': 'Compressa',
    'obbligo_ricetta': false,
  },
  {
    'nome': 'TACHIPIRINA 500 mg compresse',
    'principio_attivo': 'Paracetamolo',
    'atc': 'N02BE01',
    'confezione': '20 compresse',
    'forma': 'Compressa',
    'obbligo_ricetta': false,
  },
  {
    'nome': 'TACHIPIRINA 500 mg granulato effervescente',
    'principio_attivo': 'Paracetamolo',
    'atc': 'N02BE01',
    'confezione': '20 bustine',
    'forma': 'Granulato effervescente',
    'obbligo_ricetta': false,
  },
  {
    'nome': 'OKI 80 mg granulato per soluzione orale',
    'principio_attivo': 'Ketoprofene sale di lisina',
    'atc': 'M01AE03',
    'confezione': '30 bustine',
    'forma': 'Granulato',
    'obbligo_ricetta': false,
  },
  {
    'nome': 'MOMENT 200 mg compresse rivestite',
    'principio_attivo': 'Ibuprofene',
    'atc': 'M01AE01',
    'confezione': '24 compresse',
    'forma': 'Compressa rivestita',
    'obbligo_ricetta': false,
  },
  {
    'nome': 'BRUFEN 400 mg compresse rivestite',
    'principio_attivo': 'Ibuprofene',
    'atc': 'M01AE01',
    'confezione': '30 compresse',
    'forma': 'Compressa rivestita',
    'obbligo_ricetta': true,
  },
  {
    'nome': 'AUGMENTIN 875 mg/125 mg compresse',
    'principio_attivo': 'Amoxicillina/Acido clavulanico',
    'atc': 'J01CR02',
    'confezione': '12 compresse',
    'forma': 'Compressa rivestita',
    'obbligo_ricetta': true,
  },
  {
    'nome': 'NUROFEN 200 mg compresse rivestite',
    'principio_attivo': 'Ibuprofene',
    'atc': 'M01AE01',
    'confezione': '24 compresse',
    'forma': 'Compressa rivestita',
    'obbligo_ricetta': false,
  },
  {
    'nome': 'ASPIRINA 500 mg compresse',
    'principio_attivo': 'Acido acetilsalicilico',
    'atc': 'N02BA01',
    'confezione': '20 compresse',
    'forma': 'Compressa',
    'obbligo_ricetta': false,
  },
  {
    'nome': 'CARDIOASPIRIN 100 mg compresse gastroresistenti',
    'principio_attivo': 'Acido acetilsalicilico',
    'atc': 'B01AC06',
    'confezione': '30 compresse',
    'forma': 'Compressa gastroresistente',
    'obbligo_ricetta': true,
  },
  {
    'nome': 'ENTEROGERMINA 2 miliardi capsule rigide',
    'principio_attivo': 'Bacillus clausii',
    'atc': 'A07FA01',
    'confezione': '20 capsule',
    'forma': 'Capsula rigida',
    'obbligo_ricetta': false,
  },
  {
    'nome': 'GAVISCON ADVANCE sospensione orale',
    'principio_attivo': 'Sodio alginato/Potassio bicarbonato',
    'atc': 'A02BX13',
    'confezione': '200 ml',
    'forma': 'Sospensione orale',
    'obbligo_ricetta': false,
  },
  {
    'nome': 'VOLTAREN EMULGEL 2% gel',
    'principio_attivo': 'Diclofenac dietilammonio',
    'atc': 'M02AA15',
    'confezione': '100 g',
    'forma': 'Gel',
    'obbligo_ricetta': false,
  },
  {
    'nome': 'XANAX 0,25 mg compresse',
    'principio_attivo': 'Alprazolam',
    'atc': 'N05BA12',
    'confezione': '20 compresse',
    'forma': 'Compressa',
    'obbligo_ricetta': true,
  },
  {
    'nome': 'LEXOTAN 3 mg compresse',
    'principio_attivo': 'Bromazepam',
    'atc': 'N05BA08',
    'confezione': '20 compresse',
    'forma': 'Compressa',
    'obbligo_ricetta': true,
  },
  {
    'nome': 'ZITROMAX 500 mg compresse rivestite',
    'principio_attivo': 'Azitromicina',
    'atc': 'J01FA10',
    'confezione': '3 compresse',
    'forma': 'Compressa rivestita',
    'obbligo_ricetta': true,
  },
  {
    'nome': 'LASIX 25 mg compresse',
    'principio_attivo': 'Furosemide',
    'atc': 'C03CA01',
    'confezione': '30 compresse',
    'forma': 'Compressa',
    'obbligo_ricetta': true,
  },
  {
    'nome': 'EUTIROX 50 mcg compresse',
    'principio_attivo': 'Levotiroxina sodica',
    'atc': 'H03AA01',
    'confezione': '50 compresse',
    'forma': 'Compressa',
    'obbligo_ricetta': true,
  },
];
