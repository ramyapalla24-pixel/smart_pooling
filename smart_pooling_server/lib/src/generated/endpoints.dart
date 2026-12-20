/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'package:smart_pooling_server/src/generated/account/user_role.dart'
    as _i0tnlbml;
import 'package:smart_pooling_server/src/generated/rides/ride_status.dart'
    as _i9no1519;
import 'package:smart_pooling_server/src/generated/rides/ride_vehicle_type.dart'
    as _iqw4776t;
import '../account/account_endpoint.dart' as _it9bm8zx;
import '../account/profile_endpoint.dart' as _iyzoiq2m;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../greetings/greeting_endpoint.dart' as _il624ik7;
import '../rides/dashboard_endpoint.dart' as _iw9douvu;
import '../rides/ride_endpoint.dart' as _i0vzvy2z;
import '../trackshowx/trackshowx_endpoint.dart' as _icyh3624;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'account': _it9bm8zx.AccountEndpoint()
        ..initialize(
          server,
          'account',
          null,
        ),
      'profile': _iyzoiq2m.ProfileEndpoint()
        ..initialize(
          server,
          'profile',
          null,
        ),
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
      'dashboard': _iw9douvu.DashboardEndpoint()
        ..initialize(
          server,
          'dashboard',
          null,
        ),
      'ride': _i0vzvy2z.RideEndpoint()
        ..initialize(
          server,
          'ride',
          null,
        ),
      'trackshowx': _icyh3624.TrackshowxEndpoint()
        ..initialize(
          server,
          'trackshowx',
          null,
        ),
    };
    connectors['account'] = _is.EndpointConnector(
      name: 'account',
      endpoint: endpoints['account']!,
      methodConnectors: {
        'register': _is.MethodConnector(
          name: 'register',
          params: {
            'fullName': _is.ParameterDescription(
              name: 'fullName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'phone': _is.ParameterDescription(
              name: 'phone',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'confirmPassword': _is.ParameterDescription(
              name: 'confirmPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'role': _is.ParameterDescription(
              name: 'role',
              type: _is.getType<_i0tnlbml.UserRole>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['account'] as _it9bm8zx.AccountEndpoint).register(
                    session,
                    fullName: params['fullName'],
                    email: params['email'],
                    phone: params['phone'],
                    password: params['password'],
                    confirmPassword: params['confirmPassword'],
                    role: params['role'],
                  ),
        ),
        'loginWithPassword': _is.MethodConnector(
          name: 'loginWithPassword',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['account'] as _it9bm8zx.AccountEndpoint)
                  .loginWithPassword(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
      },
    );
    connectors['profile'] = _is.EndpointConnector(
      name: 'profile',
      endpoint: endpoints['profile']!,
      methodConnectors: {
        'me': _is.MethodConnector(
          name: 'me',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _iyzoiq2m.ProfileEndpoint).me(
                session,
              ),
        ),
        'updateProfile': _is.MethodConnector(
          name: 'updateProfile',
          params: {
            'fullName': _is.ParameterDescription(
              name: 'fullName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'phone': _is.ParameterDescription(
              name: 'phone',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'role': _is.ParameterDescription(
              name: 'role',
              type: _is.getType<_i0tnlbml.UserRole?>(),
              nullable: true,
            ),
            'photoUrl': _is.ParameterDescription(
              name: 'photoUrl',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _iyzoiq2m.ProfileEndpoint)
                  .updateProfile(
                    session,
                    fullName: params['fullName'],
                    phone: params['phone'],
                    role: params['role'],
                    photoUrl: params['photoUrl'],
                  ),
        ),
      },
    );
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
    connectors['dashboard'] = _is.EndpointConnector(
      name: 'dashboard',
      endpoint: endpoints['dashboard']!,
      methodConnectors: {
        'getSummary': _is.MethodConnector(
          name: 'getSummary',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dashboard'] as _iw9douvu.DashboardEndpoint)
                  .getSummary(session),
        ),
        'getNotifications': _is.MethodConnector(
          name: 'getNotifications',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dashboard'] as _iw9douvu.DashboardEndpoint)
                  .getNotifications(session),
        ),
        'markNotificationRead': _is.MethodConnector(
          name: 'markNotificationRead',
          params: {
            'notificationId': _is.ParameterDescription(
              name: 'notificationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dashboard'] as _iw9douvu.DashboardEndpoint)
                  .markNotificationRead(
                    session,
                    params['notificationId'],
                  ),
        ),
        'markAllNotificationsRead': _is.MethodConnector(
          name: 'markAllNotificationsRead',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dashboard'] as _iw9douvu.DashboardEndpoint)
                  .markAllNotificationsRead(session),
        ),
        'triggerEmergencyAlert': _is.MethodConnector(
          name: 'triggerEmergencyAlert',
          params: {
            'message': _is.ParameterDescription(
              name: 'message',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'location': _is.ParameterDescription(
              name: 'location',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dashboard'] as _iw9douvu.DashboardEndpoint)
                  .triggerEmergencyAlert(
                    session,
                    message: params['message'],
                    location: params['location'],
                  ),
        ),
        'loadDemoData': _is.MethodConnector(
          name: 'loadDemoData',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dashboard'] as _iw9douvu.DashboardEndpoint)
                  .loadDemoData(session),
        ),
        'clearDemoData': _is.MethodConnector(
          name: 'clearDemoData',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dashboard'] as _iw9douvu.DashboardEndpoint)
                  .clearDemoData(session),
        ),
      },
    );
    connectors['ride'] = _is.EndpointConnector(
      name: 'ride',
      endpoint: endpoints['ride']!,
      methodConnectors: {
        'listMyRides': _is.MethodConnector(
          name: 'listMyRides',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ride'] as _i0vzvy2z.RideEndpoint)
                  .listMyRides(session),
        ),
        'findRides': _is.MethodConnector(
          name: 'findRides',
          params: {
            'query': _is.ParameterDescription(
              name: 'query',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'vehicleType': _is.ParameterDescription(
              name: 'vehicleType',
              type: _is.getType<_iqw4776t.RideVehicleType?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ride'] as _i0vzvy2z.RideEndpoint).findRides(
                    session,
                    query: params['query'],
                    vehicleType: params['vehicleType'],
                  ),
        ),
        'offerRide': _is.MethodConnector(
          name: 'offerRide',
          params: {
            'vehicleType': _is.ParameterDescription(
              name: 'vehicleType',
              type: _is.getType<_iqw4776t.RideVehicleType>(),
              nullable: false,
            ),
            'pickupLocation': _is.ParameterDescription(
              name: 'pickupLocation',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'destination': _is.ParameterDescription(
              name: 'destination',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'scheduledAt': _is.ParameterDescription(
              name: 'scheduledAt',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'seatsAvailable': _is.ParameterDescription(
              name: 'seatsAvailable',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'vehicleDetails': _is.ParameterDescription(
              name: 'vehicleDetails',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'estimatedFare': _is.ParameterDescription(
              name: 'estimatedFare',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'notes': _is.ParameterDescription(
              name: 'notes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ride'] as _i0vzvy2z.RideEndpoint).offerRide(
                    session,
                    vehicleType: params['vehicleType'],
                    pickupLocation: params['pickupLocation'],
                    destination: params['destination'],
                    scheduledAt: params['scheduledAt'],
                    seatsAvailable: params['seatsAvailable'],
                    vehicleDetails: params['vehicleDetails'],
                    estimatedFare: params['estimatedFare'],
                    notes: params['notes'],
                  ),
        ),
        'requestRide': _is.MethodConnector(
          name: 'requestRide',
          params: {
            'vehicleType': _is.ParameterDescription(
              name: 'vehicleType',
              type: _is.getType<_iqw4776t.RideVehicleType>(),
              nullable: false,
            ),
            'pickupLocation': _is.ParameterDescription(
              name: 'pickupLocation',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'destination': _is.ParameterDescription(
              name: 'destination',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'scheduledAt': _is.ParameterDescription(
              name: 'scheduledAt',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'partnerName': _is.ParameterDescription(
              name: 'partnerName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'partnerPhone': _is.ParameterDescription(
              name: 'partnerPhone',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'estimatedFare': _is.ParameterDescription(
              name: 'estimatedFare',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'notes': _is.ParameterDescription(
              name: 'notes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ride'] as _i0vzvy2z.RideEndpoint).requestRide(
                    session,
                    vehicleType: params['vehicleType'],
                    pickupLocation: params['pickupLocation'],
                    destination: params['destination'],
                    scheduledAt: params['scheduledAt'],
                    partnerName: params['partnerName'],
                    partnerPhone: params['partnerPhone'],
                    estimatedFare: params['estimatedFare'],
                    notes: params['notes'],
                  ),
        ),
        'joinRide': _is.MethodConnector(
          name: 'joinRide',
          params: {
            'offeredRideId': _is.ParameterDescription(
              name: 'offeredRideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ride'] as _i0vzvy2z.RideEndpoint).joinRide(
                session,
                params['offeredRideId'],
              ),
        ),
        'updateRideStatus': _is.MethodConnector(
          name: 'updateRideStatus',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_i9no1519.RideStatus>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ride'] as _i0vzvy2z.RideEndpoint)
                  .updateRideStatus(
                    session,
                    rideId: params['rideId'],
                    status: params['status'],
                  ),
        ),
        'deleteRide': _is.MethodConnector(
          name: 'deleteRide',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ride'] as _i0vzvy2z.RideEndpoint).deleteRide(
                    session,
                    params['rideId'],
                  ),
        ),
      },
    );
    connectors['trackshowx'] = _is.EndpointConnector(
      name: 'trackshowx',
      endpoint: endpoints['trackshowx']!,
      methodConnectors: {
        'sendJoinRequest': _is.MethodConnector(
          name: 'sendJoinRequest',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'seatsRequested': _is.ParameterDescription(
              name: 'seatsRequested',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'message': _is.ParameterDescription(
              name: 'message',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['trackshowx'] as _icyh3624.TrackshowxEndpoint)
                      .sendJoinRequest(
                        session,
                        rideId: params['rideId'],
                        seatsRequested: params['seatsRequested'],
                        message: params['message'],
                      ),
        ),
        'listIncomingRequests': _is.MethodConnector(
          name: 'listIncomingRequests',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['trackshowx'] as _icyh3624.TrackshowxEndpoint)
                      .listIncomingRequests(session),
        ),
        'listMyJoinRequests': _is.MethodConnector(
          name: 'listMyJoinRequests',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['trackshowx'] as _icyh3624.TrackshowxEndpoint)
                      .listMyJoinRequests(session),
        ),
        'respondToJoinRequest': _is.MethodConnector(
          name: 'respondToJoinRequest',
          params: {
            'requestId': _is.ParameterDescription(
              name: 'requestId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'accept': _is.ParameterDescription(
              name: 'accept',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['trackshowx'] as _icyh3624.TrackshowxEndpoint)
                      .respondToJoinRequest(
                        session,
                        requestId: params['requestId'],
                        accept: params['accept'],
                      ),
        ),
        'listMyBookings': _is.MethodConnector(
          name: 'listMyBookings',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['trackshowx'] as _icyh3624.TrackshowxEndpoint)
                      .listMyBookings(session),
        ),
        'cancelRideWithBackup': _is.MethodConnector(
          name: 'cancelRideWithBackup',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'reason': _is.ParameterDescription(
              name: 'reason',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['trackshowx'] as _icyh3624.TrackshowxEndpoint)
                      .cancelRideWithBackup(
                        session,
                        rideId: params['rideId'],
                        reason: params['reason'],
                      ),
        ),
        'completeRideWithAttendance': _is.MethodConnector(
          name: 'completeRideWithAttendance',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'verifiedOnTime': _is.ParameterDescription(
              name: 'verifiedOnTime',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['trackshowx'] as _icyh3624.TrackshowxEndpoint)
                      .completeRideWithAttendance(
                        session,
                        rideId: params['rideId'],
                        verifiedOnTime: params['verifiedOnTime'],
                      ),
        ),
        'recordNoShow': _is.MethodConnector(
          name: 'recordNoShow',
          params: {
            'rideId': _is.ParameterDescription(
              name: 'rideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'notes': _is.ParameterDescription(
              name: 'notes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['trackshowx'] as _icyh3624.TrackshowxEndpoint)
                      .recordNoShow(
                        session,
                        rideId: params['rideId'],
                        notes: params['notes'],
                      ),
        ),
        'getBackupMatchingOverview': _is.MethodConnector(
          name: 'getBackupMatchingOverview',
          params: {
            'originalRideId': _is.ParameterDescription(
              name: 'originalRideId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['trackshowx'] as _icyh3624.TrackshowxEndpoint)
                      .getBackupMatchingOverview(
                        session,
                        originalRideId: params['originalRideId'],
                      ),
        ),
        'triggerBackupMatching': _is.MethodConnector(
          name: 'triggerBackupMatching',
          params: {
            'originalRideId': _is.ParameterDescription(
              name: 'originalRideId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['trackshowx'] as _icyh3624.TrackshowxEndpoint)
                      .triggerBackupMatching(
                        session,
                        originalRideId: params['originalRideId'],
                      ),
        ),
        'acceptBackupMatch': _is.MethodConnector(
          name: 'acceptBackupMatch',
          params: {
            'matchId': _is.ParameterDescription(
              name: 'matchId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['trackshowx'] as _icyh3624.TrackshowxEndpoint)
                      .acceptBackupMatch(
                        session,
                        matchId: params['matchId'],
                      ),
        ),
        'rejectBackupMatch': _is.MethodConnector(
          name: 'rejectBackupMatch',
          params: {
            'matchId': _is.ParameterDescription(
              name: 'matchId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['trackshowx'] as _icyh3624.TrackshowxEndpoint)
                      .rejectBackupMatch(
                        session,
                        matchId: params['matchId'],
                      ),
        ),
        'acceptGroupFallback': _is.MethodConnector(
          name: 'acceptGroupFallback',
          params: {
            'fallbackId': _is.ParameterDescription(
              name: 'fallbackId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['trackshowx'] as _icyh3624.TrackshowxEndpoint)
                      .acceptGroupFallback(
                        session,
                        fallbackId: params['fallbackId'],
                      ),
        ),
        'rejectGroupFallback': _is.MethodConnector(
          name: 'rejectGroupFallback',
          params: {
            'fallbackId': _is.ParameterDescription(
              name: 'fallbackId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['trackshowx'] as _icyh3624.TrackshowxEndpoint)
                      .rejectGroupFallback(
                        session,
                        fallbackId: params['fallbackId'],
                      ),
        ),
        'getRewardsOverview': _is.MethodConnector(
          name: 'getRewardsOverview',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['trackshowx'] as _icyh3624.TrackshowxEndpoint)
                      .getRewardsOverview(session),
        ),
        'getProfileOverview': _is.MethodConnector(
          name: 'getProfileOverview',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['trackshowx'] as _icyh3624.TrackshowxEndpoint)
                      .getProfileOverview(session),
        ),
        'loadJuryDemoScenario': _is.MethodConnector(
          name: 'loadJuryDemoScenario',
          params: {
            'groupFallbackOnly': _is.ParameterDescription(
              name: 'groupFallbackOnly',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['trackshowx'] as _icyh3624.TrackshowxEndpoint)
                      .loadJuryDemoScenario(
                        session,
                        groupFallbackOnly: params['groupFallbackOnly'],
                      ),
        ),
        'clearJuryDemo': _is.MethodConnector(
          name: 'clearJuryDemo',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['trackshowx'] as _icyh3624.TrackshowxEndpoint)
                      .clearJuryDemo(session),
        ),
      },
    );
  }
}
