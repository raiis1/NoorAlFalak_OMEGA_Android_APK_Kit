#!/usr/bin/env bash
# سكربت رفع تحديث (نور الفلك المتقدم v2) إلى مستودع GitHub مباشرة من لينكس
# الاستخدام: bash upload_to_github.sh https://github.com/raiis1/NoorAlFalak_OMEGA_Android_APK_Kit.git
REPO_URL="$1"
if [ -z "$REPO_URL" ]; then
  echo "استخدم: bash upload_to_github.sh <رابط_المستودع>"
  exit 1
fi
git init
git branch -M main
git add www android_icons package.json capacitor.config.json .github/workflows/build-apk.yml
git commit -m "Update v2.0: نور الفلك المتقدم + قفل التفعيل المتغير + الأيقونة الروحانية"
git remote remove origin 2>/dev/null || true
git remote add origin "$REPO_URL"
git push -f origin main
echo "✅ تم الرفع! افتح تبويب Actions على GitHub لتحميل APK خلال دقيقتين."
