# apk/

Release `.apk` and `.aab` artifacts are copied here after running:

```powershell
cd Source-Code
flutter build apk --release
```

Binary artifacts (`*.apk`, `*.aab`) are excluded from Git via root `.gitignore`.
