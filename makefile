gen:
    flutter pub run build_runner build --delete-conflicting-outputs

icon:
    flutter pub run flutter_launcher_icons:main

loc:
    flutter gen-l10n; \
    make format