## Release Date
* 01.12.2026

## [5.0.0] - 01.12.2026
BREAKING CHANGE:
- Moved from `package:flutter/material.dart` and `package:flutter/cupertino.dart` (deprecated since Flutter 3.47)
  to the standalone `material_ui` and `cupertino_ui` packages.
- Minimum versions are now Flutter 3.47 and Dart 3.13.

Other changes:
- When a reactive widget gets no `initialData` and its stream is an rxdart `ValueStream` that already has a value,
  that value is shown on the first frame instead of the placeholder. This avoids a one-frame spinner and the layout jumps.
- `ReactiveBaseWidget` now chooses the iOS spinner from `defaultTargetPlatform`, the same way
  `RxSpinner`, `RxLoader` and `RxCommandBuilder` already do.

## [4.3.0] - 24.09.2025
- Added ReactiveWidget8 and ReactiveWidget9 for handling 8 and 9 reactive streams respectively
- Updated supported Dart version to 3.9.0

## [4.2.1] - 3.03.2023
- Minor fixes to ReactiveWidgetX

## [4.2.0] - 3.03.2023
- Added ReactiveWidget2 - ReactiveWidget6. Allowing to wrap cascading reactive widgets. 

## [4.1.0] - 19.10.2022
BREAKING CHANGE: 
- Updated to latest Flutter version. As the result RxRaisedButton was replaced with RxElevatedButton
- Minimum Dart version updated to 2.18.2


## [4.0.1] - 26.05.2021

* fix for exception when running on web https://github.com/escamoteur/rx_widgets/issues/19
## [4.0.0] - 26.05.2021

* null safe version 

## [3.0.0] - 30.12.2019

* Updated to use rx_command V5.0.1

## [2.5.0] - 06.11.2019

* Added ReactiveBuilder.
* Updated documentation.
* RxText and WidgetSelector improved.

## [2.2.0+1] - 26.6.2019

* Small fixes in Example App

## [2.2.0] - 07.9.2018

* Merged PR from Ahmad ElMadi adding RxRaisedButton and RxTextWidget

## [2.0.1] - 07.9.2018

* Updated to RxCommand 4.0.1

## [2.0.0] - 07.9.2018

* Updated to RxCommand 3.0.0

## [1.0.4] - 31.7.2018

* Updated to RxCommand 2.0.3

## [1.0.3] - 23.4.2018

* Updated to RxCommand 1.0.8

## [1.0.2] - 23.4.2018

* Added RxCommandBuilder.

## [1.0.1] - 18.4.2018

* Added RxLoader.

## [1.0.0] - 11.4.2018

* Initial release.


