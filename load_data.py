import duckdb
from pathlib import Path

con = duckdb.connect("video.duckdb")
con.execute("create schema if not exists raw")
for f in sorted(Path("raw").glob("*.csv")):
    con.execute(f"create or replace table raw.{f.stem} as select * from read_csv_auto('{f.as_posix()}', header=true)")
    print(f.stem, con.execute(f"select count(*) from raw.{f.stem}").fetchone()[0])
con.close()
