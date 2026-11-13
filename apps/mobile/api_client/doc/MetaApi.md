# campus_api.api.MetaApi

## Load the API package
```dart
import 'package:campus_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getFlagsApiV1FlagsGet**](MetaApi.md#getflagsapiv1flagsget) | **GET** /api/v1/flags | Get Flags
[**healthApiV1HealthGet**](MetaApi.md#healthapiv1healthget) | **GET** /api/v1/health | Health
[**readyApiV1HealthReadyGet**](MetaApi.md#readyapiv1healthreadyget) | **GET** /api/v1/health/ready | Ready
[**updateFlagApiV1AdminFlagsKeyPatch**](MetaApi.md#updateflagapiv1adminflagskeypatch) | **PATCH** /api/v1/admin/flags/{key} | Update Flag


# **getFlagsApiV1FlagsGet**
> BuiltList<FlagResponse> getFlagsApiV1FlagsGet()

Get Flags

### Example
```dart
import 'package:campus_api/api.dart';

final api = CampusApi().getMetaApi();

try {
    final response = api.getFlagsApiV1FlagsGet();
    print(response);
} on DioException catch (e) {
    print('Exception when calling MetaApi->getFlagsApiV1FlagsGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**BuiltList&lt;FlagResponse&gt;**](FlagResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **healthApiV1HealthGet**
> HealthResponse healthApiV1HealthGet()

Health

### Example
```dart
import 'package:campus_api/api.dart';

final api = CampusApi().getMetaApi();

try {
    final response = api.healthApiV1HealthGet();
    print(response);
} on DioException catch (e) {
    print('Exception when calling MetaApi->healthApiV1HealthGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**HealthResponse**](HealthResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **readyApiV1HealthReadyGet**
> ReadyResponse readyApiV1HealthReadyGet()

Ready

### Example
```dart
import 'package:campus_api/api.dart';

final api = CampusApi().getMetaApi();

try {
    final response = api.readyApiV1HealthReadyGet();
    print(response);
} on DioException catch (e) {
    print('Exception when calling MetaApi->readyApiV1HealthReadyGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**ReadyResponse**](ReadyResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateFlagApiV1AdminFlagsKeyPatch**
> FlagResponse updateFlagApiV1AdminFlagsKeyPatch(key, flagUpdateRequest)

Update Flag

### Example
```dart
import 'package:campus_api/api.dart';

final api = CampusApi().getMetaApi();
final String key = key_example; // String | 
final FlagUpdateRequest flagUpdateRequest = ; // FlagUpdateRequest | 

try {
    final response = api.updateFlagApiV1AdminFlagsKeyPatch(key, flagUpdateRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling MetaApi->updateFlagApiV1AdminFlagsKeyPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **key** | **String**|  | 
 **flagUpdateRequest** | [**FlagUpdateRequest**](FlagUpdateRequest.md)|  | 

### Return type

[**FlagResponse**](FlagResponse.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

