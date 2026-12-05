# เว็บไซต์สภานักเรียน โรงเรียนชัยนาทพิทยาคม

##  วิธีติดตั้ง
1. สร้างโปรเจกต์ที่ supabase.com แล้วรันไฟล์ `schema.sql` ใน SQL Editor
2. Supabase → Authentication → Users → Add user: อีเมล `sapa@sapa.local` รหัสผ่าน `sapa69` (ติ๊ก Auto Confirm)
3. ใส่ URL และ anon key ใน `config.js`
4. ใส่รูปประธานที่ `images/president.jpg` และรูปกรรมการที่ `images/members/1.jpg` ... `11.jpg`
5. อัปโหลดทั้งโฟลเดอร์ขึ้น GitHub แล้ว Import เข้า Vercel (Framework: Other, ไม่ต้อง build)

แอดมินเข้าที่ `/admin.html` (ชื่อผู้ใช้ `sapa`)
