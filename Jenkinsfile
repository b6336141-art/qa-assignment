// ข้อ 5: agent ต้องมี Android SDK + emulator ที่เปิดอยู่, Appium 2 (driver uiautomator2),
// Python 3 และติดตั้ง Robot Framework plugin ใน Jenkins
pipeline {
    agent { label 'android' }

    options {
        timestamps()
        timeout(time: 60, unit: 'MINUTES')
    }

    stages {
        stage('Checkout Code From Git') {
            steps {
                checkout scm
            }
        }

        stage('Run Test Automate') {
            steps {
                // ให้ stage ถัดไปทำงานต่อแม้เทสต์ไม่ผ่าน
                catchError(buildResult: 'UNSTABLE', stageResult: 'FAILURE') {
                    sh '''
                        python3 -m venv .venv
                        . .venv/bin/activate
                        pip install -r requirements.txt
                        adb wait-for-device
                        appium --log appium.log > /dev/null 2>&1 &
                        APPIUM_PID=$!
                        trap "kill $APPIUM_PID" EXIT
                        timeout 60 sh -c 'until curl -sf http://127.0.0.1:4723/status; do sleep 2; done'
                        robot --outputdir results --variable APP:${APK_PATH:-$WORKSPACE/q4_mobile/apps/app-debug.apk} q4_mobile/tests
                    '''
                }
            }
        }

        stage('Send Result To Jenkins') {
            steps {
                robot outputPath: 'results',
                      outputFileName: 'output.xml',
                      reportFileName: 'report.html',
                      logFileName: 'log.html',
                      otherFiles: '*.png',
                      passThreshold: 100.0,
                      unstableThreshold: 80.0
                archiveArtifacts artifacts: 'results/**, appium.log', allowEmptyArchive: true
            }
        }
    }
}
