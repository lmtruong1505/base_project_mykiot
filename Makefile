
watch:
	fvm flutter pub run build_runner watch fvm flutter pub run build_runner watch --delete-conflicting-outputs

get:
	flutter clean && flutter pub get

apk:
	flutter build apk --no-shrink

apk_pro:
	flutter build apk --no-shrink --dart-define=DART_DEFINES_ENV_SERVER="prod" --dart-define=DART_DEFINES_KAFA_SERVER="https://api.asbc.vn"

aab:
	flutter build appbundle --no-shrink --dart-define=DART_DEFINES_ENV_SERVER="prod" --dart-define=DART_DEFINES_KAFA_SERVER="https://api.asbc.vn"

ipa:
	flutter build ios --release --dart-define=DART_DEFINES_ENV_SERVER="prod" --dart-define=DART_DEFINES_KAFA_SERVER="https://api.asbc.vn"

run:
	dart run build_runner build --delete-conflicting-outputs 

clean:
	flutter clean && flutter pub get && dart run build_runner build --delete-conflicting-outputs

rm:
	flutter clean && flutter pub get && rm -rf ios/Pods ios/Podfile.lock && cd ios && pod install

tree:
	flutter pub deps > dependencies.txt
