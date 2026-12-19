# Video Game Sales Data Warehouse

โปรเจกต์ data warehouse ยอดขายวิดีโอเกม ใช้ dbt + DuckDB

## ที่มาของข้อมูล
ไฟล์ Excel ข้อมูลยอดขายวิดีโอเกมปี 2016 (ระบุแหล่งที่มา/ลิงก์ตรงนี้)

## โครงสร้างโปรเจกต์
- `load_data.py` โหลดข้อมูลดิบเข้า schema `raw`
- `models/staging/` โมเดล staging 9 ตาราง
- `models/warehouse/` dim 7 ตาราง และ `fact_sales`

## วิธีรัน
```bash
python -m venv .venv
.venv\Scripts\activate
pip install -r requirements.txt
python load_data.py
dbt debug
dbt build
```

## Star schema
(ใส่ภาพ schema จากโฟลเดอร์ screenshots ตรงนี้)

## ตัวอย่างผลการวิเคราะห์
(ใส่ภาพแดชบอร์ดหรือผล query)