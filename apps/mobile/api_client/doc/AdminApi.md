# campus_api.api.AdminApi

## Load the API package
```dart
import 'package:campus_api/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**adminMetricsApiV1AdminMetricsGet**](AdminApi.md#adminmetricsapiv1adminmetricsget) | **GET** /api/v1/admin/metrics | Admin Metrics
[**getUserApiV1AdminUsersUserIdGet**](AdminApi.md#getuserapiv1adminusersuseridget) | **GET** /api/v1/admin/users/{user_id} | Get User
[**listUsersApiV1AdminUsersGet**](AdminApi.md#listusersapiv1adminusersget) | **GET** /api/v1/admin/users | List Users
[**sendBroadcastApiV1AdminNotificationsPost**](AdminApi.md#sendbroadcastapiv1adminnotificationspost) | **POST** /api/v1/admin/notifications | Send Broadcast
[**setUserStatusApiV1AdminUsersUserIdStatusPatch**](AdminApi.md#setuserstatusapiv1adminusersuseridstatuspatch) | **PATCH** /api/v1/admin/users/{user_id}/status | Set User Status
[**statsEmailApiV1AdminStatsEmailGet**](AdminApi.md#statsemailapiv1adminstatsemailget) | **GET** /api/v1/admin/stats/email | Stats Email
[**statsHeatmapApiV1AdminStatsHeatmapGet**](AdminApi.md#statsheatmapapiv1adminstatsheatmapget) | **GET** /api/v1/admin/stats/heatmap | Stats Heatmap
[**statsKpisApiV1AdminStatsKpisGet**](AdminApi.md#statskpisapiv1adminstatskpisget) | **GET** /api/v1/admin/stats/kpis | Stats Kpis
[**statsOrderStatusApiV1AdminStatsOrderStatusGet**](AdminApi.md#statsorderstatusapiv1adminstatsorderstatusget) | **GET** /api/v1/admin/stats/order-status | Stats Order Status
[**statsOrdersSeriesApiV1AdminStatsOrdersSeriesGet**](AdminApi.md#statsordersseriesapiv1adminstatsordersseriesget) | **GET** /api/v1/admin/stats/orders-series | Stats Orders Series
[**statsPaymentMethodsApiV1AdminStatsPaymentMethodsGet**](AdminApi.md#statspaymentmethodsapiv1adminstatspaymentmethodsget) | **GET** /api/v1/admin/stats/payment-methods | Stats Payment Methods
[**statsRatingDistApiV1AdminStatsRatingDistGet**](AdminApi.md#statsratingdistapiv1adminstatsratingdistget) | **GET** /api/v1/admin/stats/rating-dist | Stats Rating Dist
[**statsRecentRunsApiV1AdminStatsRecentRunsGet**](AdminApi.md#statsrecentrunsapiv1adminstatsrecentrunsget) | **GET** /api/v1/admin/stats/recent-runs | Stats Recent Runs
[**statsRunStatusApiV1AdminStatsRunStatusGet**](AdminApi.md#statsrunstatusapiv1adminstatsrunstatusget) | **GET** /api/v1/admin/stats/run-status | Stats Run Status
[**statsRunsSeriesApiV1AdminStatsRunsSeriesGet**](AdminApi.md#statsrunsseriesapiv1adminstatsrunsseriesget) | **GET** /api/v1/admin/stats/runs-series | Stats Runs Series
[**statsSpotsTopApiV1AdminStatsSpotsTopGet**](AdminApi.md#statsspotstopapiv1adminstatsspotstopget) | **GET** /api/v1/admin/stats/spots-top | Stats Spots Top
[**statsTopRunnersApiV1AdminStatsTopRunnersGet**](AdminApi.md#statstoprunnersapiv1adminstatstoprunnersget) | **GET** /api/v1/admin/stats/top-runners | Stats Top Runners
[**statsUserGrowthApiV1AdminStatsUserGrowthGet**](AdminApi.md#statsusergrowthapiv1adminstatsusergrowthget) | **GET** /api/v1/admin/stats/user-growth | Stats User Growth


# **adminMetricsApiV1AdminMetricsGet**
> MetricsResponse adminMetricsApiV1AdminMetricsGet(days)

Admin Metrics

### Example
```dart
import 'package:campus_api/api.dart';

final api = CampusApi().getAdminApi();
final int days = 56; // int | 

try {
    final response = api.adminMetricsApiV1AdminMetricsGet(days);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AdminApi->adminMetricsApiV1AdminMetricsGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **days** | **int**|  | [optional] [default to 14]

### Return type

[**MetricsResponse**](MetricsResponse.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getUserApiV1AdminUsersUserIdGet**
> AdminUserDetail getUserApiV1AdminUsersUserIdGet(userId)

Get User

### Example
```dart
import 'package:campus_api/api.dart';

final api = CampusApi().getAdminApi();
final String userId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 

try {
    final response = api.getUserApiV1AdminUsersUserIdGet(userId);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AdminApi->getUserApiV1AdminUsersUserIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **userId** | **String**|  | 

### Return type

[**AdminUserDetail**](AdminUserDetail.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listUsersApiV1AdminUsersGet**
> AdminUserPage listUsersApiV1AdminUsersGet(q, status, role, cursor, limit)

List Users

### Example
```dart
import 'package:campus_api/api.dart';

final api = CampusApi().getAdminApi();
final String q = q_example; // String | 
final UserStatus status = ; // UserStatus | 
final UserRole role = ; // UserRole | 
final String cursor = cursor_example; // String | 
final int limit = 56; // int | 

try {
    final response = api.listUsersApiV1AdminUsersGet(q, status, role, cursor, limit);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AdminApi->listUsersApiV1AdminUsersGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **q** | **String**|  | [optional] 
 **status** | [**UserStatus**](.md)|  | [optional] 
 **role** | [**UserRole**](.md)|  | [optional] 
 **cursor** | **String**|  | [optional] 
 **limit** | **int**|  | [optional] [default to 20]

### Return type

[**AdminUserPage**](AdminUserPage.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sendBroadcastApiV1AdminNotificationsPost**
> AdminBroadcastResponse sendBroadcastApiV1AdminNotificationsPost(adminBroadcastRequest)

Send Broadcast

### Example
```dart
import 'package:campus_api/api.dart';

final api = CampusApi().getAdminApi();
final AdminBroadcastRequest adminBroadcastRequest = ; // AdminBroadcastRequest | 

try {
    final response = api.sendBroadcastApiV1AdminNotificationsPost(adminBroadcastRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AdminApi->sendBroadcastApiV1AdminNotificationsPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **adminBroadcastRequest** | [**AdminBroadcastRequest**](AdminBroadcastRequest.md)|  | 

### Return type

[**AdminBroadcastResponse**](AdminBroadcastResponse.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **setUserStatusApiV1AdminUsersUserIdStatusPatch**
> AdminUserItem setUserStatusApiV1AdminUsersUserIdStatusPatch(userId, userStatusUpdateRequest)

Set User Status

### Example
```dart
import 'package:campus_api/api.dart';

final api = CampusApi().getAdminApi();
final String userId = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 
final UserStatusUpdateRequest userStatusUpdateRequest = ; // UserStatusUpdateRequest | 

try {
    final response = api.setUserStatusApiV1AdminUsersUserIdStatusPatch(userId, userStatusUpdateRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AdminApi->setUserStatusApiV1AdminUsersUserIdStatusPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **userId** | **String**|  | 
 **userStatusUpdateRequest** | [**UserStatusUpdateRequest**](UserStatusUpdateRequest.md)|  | 

### Return type

[**AdminUserItem**](AdminUserItem.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **statsEmailApiV1AdminStatsEmailGet**
> EmailStats statsEmailApiV1AdminStatsEmailGet()

Stats Email

### Example
```dart
import 'package:campus_api/api.dart';

final api = CampusApi().getAdminApi();

try {
    final response = api.statsEmailApiV1AdminStatsEmailGet();
    print(response);
} on DioException catch (e) {
    print('Exception when calling AdminApi->statsEmailApiV1AdminStatsEmailGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**EmailStats**](EmailStats.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **statsHeatmapApiV1AdminStatsHeatmapGet**
> BuiltList<HeatmapCell> statsHeatmapApiV1AdminStatsHeatmapGet(days)

Stats Heatmap

### Example
```dart
import 'package:campus_api/api.dart';

final api = CampusApi().getAdminApi();
final int days = 56; // int | 

try {
    final response = api.statsHeatmapApiV1AdminStatsHeatmapGet(days);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AdminApi->statsHeatmapApiV1AdminStatsHeatmapGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **days** | **int**|  | [optional] [default to 30]

### Return type

[**BuiltList&lt;HeatmapCell&gt;**](HeatmapCell.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **statsKpisApiV1AdminStatsKpisGet**
> KPIs statsKpisApiV1AdminStatsKpisGet()

Stats Kpis

### Example
```dart
import 'package:campus_api/api.dart';

final api = CampusApi().getAdminApi();

try {
    final response = api.statsKpisApiV1AdminStatsKpisGet();
    print(response);
} on DioException catch (e) {
    print('Exception when calling AdminApi->statsKpisApiV1AdminStatsKpisGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**KPIs**](KPIs.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **statsOrderStatusApiV1AdminStatsOrderStatusGet**
> BuiltList<StatusCount> statsOrderStatusApiV1AdminStatsOrderStatusGet()

Stats Order Status

### Example
```dart
import 'package:campus_api/api.dart';

final api = CampusApi().getAdminApi();

try {
    final response = api.statsOrderStatusApiV1AdminStatsOrderStatusGet();
    print(response);
} on DioException catch (e) {
    print('Exception when calling AdminApi->statsOrderStatusApiV1AdminStatsOrderStatusGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**BuiltList&lt;StatusCount&gt;**](StatusCount.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **statsOrdersSeriesApiV1AdminStatsOrdersSeriesGet**
> BuiltList<TimeSeriesPoint> statsOrdersSeriesApiV1AdminStatsOrdersSeriesGet(days)

Stats Orders Series

### Example
```dart
import 'package:campus_api/api.dart';

final api = CampusApi().getAdminApi();
final int days = 56; // int | 

try {
    final response = api.statsOrdersSeriesApiV1AdminStatsOrdersSeriesGet(days);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AdminApi->statsOrdersSeriesApiV1AdminStatsOrdersSeriesGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **days** | **int**|  | [optional] [default to 30]

### Return type

[**BuiltList&lt;TimeSeriesPoint&gt;**](TimeSeriesPoint.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **statsPaymentMethodsApiV1AdminStatsPaymentMethodsGet**
> BuiltList<PaymentMethodSplit> statsPaymentMethodsApiV1AdminStatsPaymentMethodsGet()

Stats Payment Methods

Count runs by each payment_prefs value (unnested from JSONB array).

### Example
```dart
import 'package:campus_api/api.dart';

final api = CampusApi().getAdminApi();

try {
    final response = api.statsPaymentMethodsApiV1AdminStatsPaymentMethodsGet();
    print(response);
} on DioException catch (e) {
    print('Exception when calling AdminApi->statsPaymentMethodsApiV1AdminStatsPaymentMethodsGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**BuiltList&lt;PaymentMethodSplit&gt;**](PaymentMethodSplit.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **statsRatingDistApiV1AdminStatsRatingDistGet**
> BuiltList<RatingBucket> statsRatingDistApiV1AdminStatsRatingDistGet()

Stats Rating Dist

### Example
```dart
import 'package:campus_api/api.dart';

final api = CampusApi().getAdminApi();

try {
    final response = api.statsRatingDistApiV1AdminStatsRatingDistGet();
    print(response);
} on DioException catch (e) {
    print('Exception when calling AdminApi->statsRatingDistApiV1AdminStatsRatingDistGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**BuiltList&lt;RatingBucket&gt;**](RatingBucket.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **statsRecentRunsApiV1AdminStatsRecentRunsGet**
> BuiltList<RecentRun> statsRecentRunsApiV1AdminStatsRecentRunsGet(limit)

Stats Recent Runs

### Example
```dart
import 'package:campus_api/api.dart';

final api = CampusApi().getAdminApi();
final int limit = 56; // int | 

try {
    final response = api.statsRecentRunsApiV1AdminStatsRecentRunsGet(limit);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AdminApi->statsRecentRunsApiV1AdminStatsRecentRunsGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **int**|  | [optional] [default to 10]

### Return type

[**BuiltList&lt;RecentRun&gt;**](RecentRun.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **statsRunStatusApiV1AdminStatsRunStatusGet**
> BuiltList<StatusCount> statsRunStatusApiV1AdminStatsRunStatusGet()

Stats Run Status

### Example
```dart
import 'package:campus_api/api.dart';

final api = CampusApi().getAdminApi();

try {
    final response = api.statsRunStatusApiV1AdminStatsRunStatusGet();
    print(response);
} on DioException catch (e) {
    print('Exception when calling AdminApi->statsRunStatusApiV1AdminStatsRunStatusGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**BuiltList&lt;StatusCount&gt;**](StatusCount.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **statsRunsSeriesApiV1AdminStatsRunsSeriesGet**
> BuiltList<TimeSeriesPoint> statsRunsSeriesApiV1AdminStatsRunsSeriesGet(days)

Stats Runs Series

### Example
```dart
import 'package:campus_api/api.dart';

final api = CampusApi().getAdminApi();
final int days = 56; // int | 

try {
    final response = api.statsRunsSeriesApiV1AdminStatsRunsSeriesGet(days);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AdminApi->statsRunsSeriesApiV1AdminStatsRunsSeriesGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **days** | **int**|  | [optional] [default to 30]

### Return type

[**BuiltList&lt;TimeSeriesPoint&gt;**](TimeSeriesPoint.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **statsSpotsTopApiV1AdminStatsSpotsTopGet**
> BuiltList<SpotStat> statsSpotsTopApiV1AdminStatsSpotsTopGet(limit)

Stats Spots Top

### Example
```dart
import 'package:campus_api/api.dart';

final api = CampusApi().getAdminApi();
final int limit = 56; // int | 

try {
    final response = api.statsSpotsTopApiV1AdminStatsSpotsTopGet(limit);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AdminApi->statsSpotsTopApiV1AdminStatsSpotsTopGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **int**|  | [optional] [default to 8]

### Return type

[**BuiltList&lt;SpotStat&gt;**](SpotStat.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **statsTopRunnersApiV1AdminStatsTopRunnersGet**
> BuiltList<RunnerStat> statsTopRunnersApiV1AdminStatsTopRunnersGet(days, limit)

Stats Top Runners

### Example
```dart
import 'package:campus_api/api.dart';

final api = CampusApi().getAdminApi();
final int days = 56; // int | 
final int limit = 56; // int | 

try {
    final response = api.statsTopRunnersApiV1AdminStatsTopRunnersGet(days, limit);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AdminApi->statsTopRunnersApiV1AdminStatsTopRunnersGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **days** | **int**|  | [optional] [default to 30]
 **limit** | **int**|  | [optional] [default to 5]

### Return type

[**BuiltList&lt;RunnerStat&gt;**](RunnerStat.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **statsUserGrowthApiV1AdminStatsUserGrowthGet**
> BuiltList<TimeSeriesPoint> statsUserGrowthApiV1AdminStatsUserGrowthGet(days)

Stats User Growth

### Example
```dart
import 'package:campus_api/api.dart';

final api = CampusApi().getAdminApi();
final int days = 56; // int | 

try {
    final response = api.statsUserGrowthApiV1AdminStatsUserGrowthGet(days);
    print(response);
} on DioException catch (e) {
    print('Exception when calling AdminApi->statsUserGrowthApiV1AdminStatsUserGrowthGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **days** | **int**|  | [optional] [default to 30]

### Return type

[**BuiltList&lt;TimeSeriesPoint&gt;**](TimeSeriesPoint.md)

### Authorization

[HTTPBearer](../README.md#HTTPBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

