import 'package:dio/dio.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ApiClient {
  final Dio _dio;

  ApiClient({required String baseUrl})
      : _dio = Dio(BaseOptions(
          baseUrl: baseUrl,
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 30),
          headers: {'Content-Type': 'application/json'},
        )) {
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        // Add auth token from Supabase
        final session = Supabase.instance.client.auth.currentSession;
        if (session != null) {
          options.headers['Authorization'] = 'Bearer ${session.accessToken}';
        }
        handler.next(options);
      },
      onError: (error, handler) {
        // Handle 401 — token expired
        if (error.response?.statusCode == 401) {
          // Could refresh token here
        }
        handler.next(error);
      },
    ));
  }

  // ---------------------------------------------------------------------------
  // Bootstrap
  // ---------------------------------------------------------------------------

  Future<Map<String, dynamic>> getBootstrap() async {
    final response = await _dio.get('/v2/bootstrap');
    return response.data;
  }

  // ---------------------------------------------------------------------------
  // Profiles
  // ---------------------------------------------------------------------------

  Future<List<dynamic>> getProfiles() async {
    final response = await _dio.get('/v2/profiles');
    return response.data;
  }

  Future<Map<String, dynamic>> createProfile(
      Map<String, dynamic> data) async {
    final response = await _dio.post('/v2/profiles', data: data);
    return response.data;
  }

  Future<Map<String, dynamic>> updateProfile(
      String id, Map<String, dynamic> data) async {
    final response = await _dio.put('/v2/profiles/$id', data: data);
    return response.data;
  }

  Future<void> deleteProfile(String id) async {
    await _dio.delete('/v2/profiles/$id');
  }

  // ---------------------------------------------------------------------------
  // Medications
  // ---------------------------------------------------------------------------

  Future<List<dynamic>> getMedications() async {
    final response = await _dio.get('/v2/medications');
    return response.data;
  }

  Future<Map<String, dynamic>> getMedication(String id) async {
    final response = await _dio.get('/v2/medications/$id');
    return response.data;
  }

  Future<Map<String, dynamic>> createMedication(
      Map<String, dynamic> data) async {
    final response = await _dio.post('/v2/medications', data: data);
    return response.data;
  }

  Future<Map<String, dynamic>> updateMedication(
      String id, Map<String, dynamic> data) async {
    final response = await _dio.put('/v2/medications/$id', data: data);
    return response.data;
  }

  Future<void> deleteMedication(String id) async {
    await _dio.delete('/v2/medications/$id');
  }

  // ---------------------------------------------------------------------------
  // Dosing Schedules
  // ---------------------------------------------------------------------------

  Future<List<dynamic>> getDosingSchedules(String medicationId) async {
    final response =
        await _dio.get('/v2/medications/$medicationId/schedules');
    return response.data;
  }

  Future<Map<String, dynamic>> createDosingSchedule(
      String medicationId, Map<String, dynamic> data) async {
    final response = await _dio
        .post('/v2/medications/$medicationId/schedules', data: data);
    return response.data;
  }

  Future<Map<String, dynamic>> updateDosingSchedule(
      String medicationId,
      String scheduleId,
      Map<String, dynamic> data) async {
    final response = await _dio.put(
        '/v2/medications/$medicationId/schedules/$scheduleId',
        data: data);
    return response.data;
  }

  Future<void> deleteDosingSchedule(
      String medicationId, String scheduleId) async {
    await _dio
        .delete('/v2/medications/$medicationId/schedules/$scheduleId');
  }

  // ---------------------------------------------------------------------------
  // Supply
  // ---------------------------------------------------------------------------

  Future<Map<String, dynamic>?> getSupply(String medicationId) async {
    final response =
        await _dio.get('/v2/medications/$medicationId/supply');
    return response.data;
  }

  Future<Map<String, dynamic>> upsertSupply(
      String medicationId, Map<String, dynamic> data) async {
    final response = await _dio
        .put('/v2/medications/$medicationId/supply', data: data);
    return response.data;
  }

  Future<void> deleteSupply(String medicationId) async {
    await _dio.delete('/v2/medications/$medicationId/supply');
  }

  // ---------------------------------------------------------------------------
  // Prescriptions
  // ---------------------------------------------------------------------------

  Future<List<dynamic>> getPrescriptions(String medicationId) async {
    final response =
        await _dio.get('/v2/medications/$medicationId/prescriptions');
    return response.data;
  }

  Future<Map<String, dynamic>> createPrescription(
      String medicationId, Map<String, dynamic> data) async {
    final response = await _dio
        .post('/v2/medications/$medicationId/prescriptions', data: data);
    return response.data;
  }

  // ---------------------------------------------------------------------------
  // Dose Events
  // ---------------------------------------------------------------------------

  Future<List<dynamic>> getDoseEvents({
    String? medicationId,
    String? profileId,
    String? since,
    String? until,
    String? status,
  }) async {
    final queryParams = <String, dynamic>{};
    if (medicationId != null) queryParams['medication_id'] = medicationId;
    if (profileId != null) queryParams['profile_id'] = profileId;
    if (since != null) queryParams['since'] = since;
    if (until != null) queryParams['until'] = until;
    if (status != null) queryParams['status'] = status;
    final response =
        await _dio.get('/v2/dose-events', queryParameters: queryParams);
    return response.data;
  }

  Future<Map<String, dynamic>> createDoseEvent(
      Map<String, dynamic> data) async {
    final response = await _dio.post('/v2/dose-events', data: data);
    return response.data;
  }

  Future<Map<String, dynamic>> updateDoseEvent(
      String id, Map<String, dynamic> data) async {
    final response = await _dio.put('/v2/dose-events/$id', data: data);
    return response.data;
  }

  // ---------------------------------------------------------------------------
  // Doctors
  // ---------------------------------------------------------------------------

  Future<List<dynamic>> getDoctors() async {
    final response = await _dio.get('/v2/doctors');
    return response.data;
  }

  Future<Map<String, dynamic>> createDoctor(
      Map<String, dynamic> data) async {
    final response = await _dio.post('/v2/doctors', data: data);
    return response.data;
  }

  // ---------------------------------------------------------------------------
  // Settings
  // ---------------------------------------------------------------------------

  Future<Map<String, dynamic>> getSettings() async {
    final response = await _dio.get('/v2/settings');
    return response.data;
  }

  Future<Map<String, dynamic>> updateSettings(
      Map<String, dynamic> data) async {
    final response = await _dio.put('/v2/settings', data: data);
    return response.data;
  }

  // ---------------------------------------------------------------------------
  // Catalog
  // ---------------------------------------------------------------------------

  Future<List<dynamic>> searchCatalog(
    String country,
    String query, {
    int limit = 40,
  }) async {
    final response =
        await _dio.get('/v2/catalog/search', queryParameters: {
      'country': country,
      'q': query,
      'limit': limit,
    });
    return response.data;
  }

  // ---------------------------------------------------------------------------
  // Device Tokens
  // ---------------------------------------------------------------------------

  Future<void> registerDeviceToken(String token, String platform) async {
    await _dio.post('/v2/device-tokens',
        data: {'token': token, 'platform': platform});
  }

  // ---------------------------------------------------------------------------
  // Generic methods (used by SyncCoordinator for mutation queue)
  // ---------------------------------------------------------------------------

  Future<dynamic> rawPost(String path, Map<String, dynamic>? data) async {
    final response = await _dio.post(path, data: data);
    return response.data;
  }

  Future<dynamic> rawPut(String path, Map<String, dynamic>? data) async {
    final response = await _dio.put(path, data: data);
    return response.data;
  }

  Future<void> rawDelete(String path) async {
    await _dio.delete(path);
  }
}
