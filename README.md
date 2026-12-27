# Test Automation Assignment

## ติดตั้ง
    pip install -r requirements.txt

ข้อ 2 ใช้ Google Chrome ในเครื่อง (ถ้าไม่มี: `playwright install chromium` แล้วตั้ง `BROWSER_CHANNEL=chromium`)

## รัน
    python q1_q6/q1_duplicates.py          # ข้อ 1
    python q1_q6/q6_cipher.py              # ข้อ 6
    pytest q1_q6                           # unit test ข้อ 1, 6
    pytest q2_web -v                       # ข้อ 2 (HEADED=1 เพื่อดู browser)
    pytest q3_api -v                       # ข้อ 3 (ตั้ง REQRES_API_KEY ถ้า API ต้องการ)
    robot --outputdir results q4_mobile/tests   # ข้อ 4

## ข้อ 4: เตรียมก่อนรัน
1. Build APK จาก https://github.com/avjinder/Minimal-Todo ด้วย JDK 8 (`./gradlew assembleDebug`)
   โปรเจกต์เก่า ต้องปิดปลั๊กอิน google-services และใช้ซอร์สของ TextDrawable แทน dependency เดิม
   ดูคำสั่งจริงได้ในขั้น "Build APK" ของ `.github/workflows/test.yml`
2. วางไฟล์เป็น `q4_mobile/apps/app-debug.apk` (ไม่ถูก commit; บน Jenkins ให้ส่งด้วย `--variable APP:/path/app.apk` หรือวางไว้บน agent)
   บน Jenkins ตั้ง environment variable `APK_PATH` เป็นตำแหน่งไฟล์ APK บน agent
3. เปิด emulator และ Appium: `appium driver install uiautomator2 && appium`
4. ควรตั้งภาษาเครื่องเป็น English

Test cases: q4_mobile/TEST_CASES.md

## ข้อ 5
ดู `Jenkinsfile` (โครงในโจทย์มี `stages` ซ้ำ 3 ชุด ซึ่ง Declarative Pipeline ไม่รองรับ จึงรวมเป็นชุดเดียว)

## รันบน GitHub Actions (ไม่ต้องติดตั้งอะไรในเครื่อง)
Push ขึ้น GitHub แล้วเปิดแท็บ Actions ระบบจะรันข้อ 1, 2, 3, 6 กับเว็บจริง
และ build แอป เปิด emulator แล้วรันข้อ 4 ผลของ Robot ดาวน์โหลดได้จาก artifact `robot-results`
ถ้า API ต้องใช้ key ให้เพิ่ม secret ชื่อ `REQRES_API_KEY`
