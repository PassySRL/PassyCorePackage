# Integrate PassyCore

Add the `PassyCore` product to your app target. Get the Passy API base URL, API version, and authentication parameters from your application configuration and sign-in flow.

## Register the shared REST client

Register the client once during application startup, before calling Passy service APIs. The optional logger can be supplied through `RestClient(logger:)`.

```swift
import PassyAbstractions
import PassyCore

let restClient = RestClient()
SingletonInstancesBag.add(instance: restClient, forType: RestClient.self)
```

## Request locations

Use the API version and authentication parameters for the same environment as `apiBaseURL`.

```swift
import PassyCore

func loadLocations(apiBaseURL: String,
                   authentication: IAuthenticationParameters,
                   apiVersion: WebAPIVersion,
                   completion: @escaping @Sendable (ServiceOperationResult<LocationContainer>) -> Void) throws {
    let service = SmartkeyLocationsService(serviceUris: SmartkeysServiceUris(for: apiBaseURL))
    try service.getLocationsAsync(root: SmartkeyLocationsService.DefaultRootObject,
                                  parameters: GetLocationsParameters(),
                                  authenticationParameters: authentication,
                                  webAPIVersion: apiVersion,
                                  callback: completion)
}
```

Handle errors thrown when starting the request. In the callback, check `isSucceeded` and unwrap `result` before using it. On failure, inspect `code`, `httpStatusCode`, and `error` as available. Move UI updates to the main actor. The callback is `@Sendable`, so synchronize mutable state it captures.
