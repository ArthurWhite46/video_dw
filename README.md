# Video Game Sales Data Warehouse

โปรเจกต์ data warehouse ยอดขายวิดีโอเกม ใช้ dbt + DuckDB

## ที่มาของข้อมูล
ไฟล์ข้อมูลยอดขายวิดีโอเกมปี 2016 จาก Kaggle: [Video Game Sales with Ratings](https://www.kaggle.com/datasets/rush4ratio/video-game-sales-with-ratings) (ยอดขายจาก VGChartz และคะแนนจาก Metacritic)

## โครงสร้างโปรเจกต์
- `load_data.py` โหลดข้อมูลดิบเข้า schema `raw`
- `models/staging/` โมเดล staging 9 ตาราง
- `models/warehouse/` dim 7 ตาราง และ `fact_sales`

## วิธีรัน
```bash
python -m venv .venv
.venv\Scripts\activate
python -m pip install -r requirements.txt
python load_data.py
python -m dbt.cli.main debug
python -m dbt.cli.main build
```

## Lineage graph
![Lineage graph](screenshots/lineage.png)

## ผลการทดสอบ
dbt test ผ่านทั้งหมด 16 รายการ

![dbt test](screenshots/dbt_test.png)