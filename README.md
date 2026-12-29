# AdaptyAddonKit

The contract between [AdaptySDK-iOS](https://github.com/adaptyteam/AdaptySDK-iOS) and its addons: packages that
render custom elements of a flow.

An app does not need this package: `AdaptyUIBuilder` brings it and re-exports its types. Add it when you write an addon.

## Writing an addon

```swift
import AdaptyAddonKit
import SwiftUI

public final class RatingAddon: AdaptyUIAddon {
    public let contractVersion = 1

    public init() {}

    public func supportedCustomElements() -> [AdaptyUIAddonCustomElementInfo] {
        [.init(type: "acme.rating", resolver: RatingResolver())]
    }

    public func supportedDataAssets() -> [AdaptyUIAddonDataAssetInfo] { [] }
}

final class RatingResolver: AdaptyUICustomElementsResolver {
    func view(forType type: String, id: String, context: AdaptyUICustomElementContext) -> AnyView? {
        context.attributedString("title").map { AnyView(Text($0)) }
    }
}
```

The app registers the addon before it loads the first flow:

```swift
try AdaptyUI.register(RatingAddon())
```

## Versions

- **The package.** Its versions have the numbers of AdaptySDK-iOS and skip those where the contract stays the same:
  4.10.0 may be followed by 4.15.0. AdaptySDK-iOS requires an exact version, and so should an addon: then a package
  manager does not put together an addon and an SDK made for different contracts.

  ```swift
  .package(url: "https://github.com/adaptyteam/AdaptySDK-AddonKit.git", exact: "4.10.0")
  ```

- **`contractVersion`.** The version of the contract the addon is written for, now 1. `AdaptyUI.register(_:)` throws
  `AdaptyUIAddonError.unsupportedContractVersion` when the SDK does not support it.
