# Motion Lab · F.CSM317 LAB 14

Flutter/Dart ашигласан 10 animation дасгал. Үндсэн дэлгэц болон дасгал бүрийн `</>` товч GitHub эх кодыг нээнэ.

## Гар утаснаас нэвтрэх

[Motion Lab веб апп нээх](https://bilgee80977053-oss.github.io/lab14-animation/)

Утасныхаа камераар QR кодыг уншуулж, лабораторийн 10 дасгалыг ажиллуулна. Апп суулгах шаардлагагүй.

[<img src="docs/lab14-qr.svg" alt="Motion Lab 14 нэвтрэх QR код" width="220">](https://bilgee80977053-oss.github.io/lab14-animation/)

## Windows дээр ажиллуулах

ZIP-ийг шинэ хавтаст задлаад PowerShell дээр `pubspec.yaml` байрлах хавтас руу орно.

```powershell
$env:Path = "C:\src\flutter\bin;$env:Path"
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

Web платформын тохиргоо байхгүй гэсэн алдаа гарвал `flutter create --platforms=web --project-name lab14 .` ажиллуулаад дахин оролдоно (overwrite flag ашиглахгүй).

## GitHub Pages

GitHub дээр `lab14-animation` нэртэй **хоосон, public** repository үүсгэнэ (README, .gitignore, license үүсгэхгүй). Зөвхөн энэ төслийн хавтас дотор дараах командуудыг ажиллуулна.

```powershell
git init -b main
git add .
git commit -m "LAB14 Motion Lab"
git remote add origin https://github.com/bilgee80977053-oss/lab14-animation.git
git push -u origin main
```

Repository > Settings > Pages > Build and deployment > Source: GitHub Actions сонгоно. Actions > Flutter Web · GitHub Pages > Run workflow. Амжилттай deploy болсны дараа Actions-ийн deployment URL-ийг гар утаснаас нээнэ. Төлөвлөсөн хаяг: `https://bilgee80977053-oss.github.io/lab14-animation/`.

Өөр repository нэр хэрэглэвэл `git remote add origin`-ийн URL-ийг солино. Workflow нь бодит repository URL, branch, base href-ийг build-д автоматаар дамжуулна. Local run-д `--dart-define=GITHUB_REPO_URL=https://github.com/OWNER/REPO` ашиглаж болно. Repository хараахан үүсээгүй үед GitHub товч 404 харуулж болно.

## Тайлбар

- Дасгал бүрийн анхны animation код хэвээр хадгалагдсан.
- Дасгал 5-ын багшийн «Жишээ программ 1» эх код ирээгүй тул өмнөх хоёр жишээ текстийг хадгалсан.
- Flutter SDK бүхий орчинд analyze/test/build болон утасны браузерын шалгалтыг хийх шаардлагатай.
