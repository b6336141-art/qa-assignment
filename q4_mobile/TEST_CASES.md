# ข้อ 4: Test coverage ของ Minimal-Todo

| ID | ฟีเจอร์ | ขั้นตอน | ผลที่คาดหวัง | ประเภท |
|---|---|---|---|---|
| TC01 | รายการ | เปิดแอปครั้งแรก | แสดง "You don't have any todos" | Auto |
| TC02 | เพิ่ม | ใส่ title แล้วบันทึก | มีรายการใหม่ | Auto |
| TC03 | เพิ่ม | ใส่ title และ description แล้วเปิดดู | ข้อมูลครบ | Auto |
| TC04 | Validation | บันทึกโดยไม่ใส่ title | ไม่บันทึก อยู่หน้าเดิม | Auto |
| TC05 | Validation | ใส่ title ตัวพิมพ์เล็ก | ตัวแรกเป็นตัวใหญ่ | Auto |
| TC06 | Boundary | ใส่ title 36 ตัว | รับแค่ 30 ตัว | Auto |
| TC07 | ยกเลิก | กดปุ่ม X | ไม่บันทึก | Auto |
| TC08 | แก้ไข | เปลี่ยน title | แสดงชื่อใหม่ | Auto |
| TC09 | ลบ | ปัดรายการ | รายการหาย | Auto |
| TC10 | Undo | ปัดแล้วกด UNDO | รายการกลับมา | Auto |
| TC11 | บันทึกข้อมูล | ปิดแล้วเปิดแอปใหม่ | รายการยังอยู่ | Auto |
| TC12 | Reminder | เปิด Remind Me | แสดงวันและเวลา | Auto |
| TC13 | Reminder | บันทึกพร้อม reminder | รายการแสดงเวลา | Auto |
| TC14 | Reminder | เปิดแล้วปิด Remind Me | รายการไม่แสดงเวลา | Auto |
| TC15 | Clipboard | กดปุ่ม copy | ได้ title และ description | Auto |
| TC16 | About | เมนู > About | แสดงผู้พัฒนาและเวอร์ชัน | Auto |
| TC17 | Theme | Settings > Night Mode | เปิด night mode | Auto |
| TC18 | Notification | ตั้งเวลาล่วงหน้าแล้วรอ | มี notification เมื่อถึงเวลา | Manual |
| TC19 | Snooze | กด notification เลือก 10 นาที แล้วกด Done | เลื่อนเวลาแจ้งเตือน | Manual |
| TC20 | Remove | กด Remove ในหน้า reminder | รายการถูกลบ | Manual |
| TC21 | Validation | ตั้งเวลาย้อนหลังแล้วบันทึก | แจ้งว่าเวลาอยู่ในอดีต ไม่บันทึก | Manual |
| TC22 | เรียงลำดับ | กดค้างแล้วลากรายการ | ลำดับเปลี่ยนตามที่ลาก | Manual |

TC18-TC22 ต้องรอเวลาจริงหรือใช้ gesture/date picker ซึ่งเสี่ยง flaky จึงกำหนดเป็น manual ในรอบแรก
