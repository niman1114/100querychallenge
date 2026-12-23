# SQLまとめメモ（S-001〜S-030）

## SQLの書く順番と実行される順番

| 書く順 | 実行順 | 役割 |
|---|---|---|
| `SELECT` | 5 | 表示する列を選ぶ・`AS` で名前を付ける |
| `FROM` | 1 | どの表から |
| `WHERE` | 2 | 1行ずつ絞り込む（集計の**前**） |
| `GROUP BY` | 3 | グループに分ける |
| `HAVING` | 4 | グループを絞り込む（集計の**後**） |
| `ORDER BY` | 6 | 並べ替え |
| `LIMIT` | 7 | 件数を制限 |

**ここから分かること**
- `AS` で付けた名前は `SELECT`（5番目）で付くので、`WHERE`・`HAVING` では**使えない**。`ORDER BY` では**使える**
- `GROUP BY` の後に使える列は「グループ分けに使った列」と「集計関数」だけ（`ORDER BY amount` はエラー → `ORDER BY 集計結果の名前`）

## 絞り込み（WHERE）

| やりたいこと | 書き方 |
|---|---|
| 文字列と比べる | `customer_id = 'CS018205000001'`（**シングルクォート**） |
| 以上 / 以下 / 等しくない | `>=` / `<=` / `<>` |
| 範囲 | `amount BETWEEN 1000 AND 2000`（両端を含む） |
| 候補のどれか | `prefecture_cd IN ('13', '14')` |
| AND と OR を混ぜる | `A AND (B OR C)` ← **カッコ必須** |
| NULL かどうか | `IS NULL` / `IS NOT NULL` |

## 文字のパターン

| 意味 | LIKE | 正規表現（`~`） |
|---|---|---|
| 〜で始まる | `LIKE 'S14%'` | `~ '^S14'` |
| 〜で終わる | `LIKE '%1'` | `~ '1$'` |
| 〜を含む | `LIKE '%横浜市%'` | `~ '横浜市'` |
| なんでも1文字 | `_` | `.` |
| なんでも何文字でも | `%` | `.*` |
| A〜Fのどれか1文字 | （できない） | `[A-F]` |
| 数字3桁 | （できない） | `[0-9]{3}` または `[0-9][0-9][0-9]` |

`[ ]` は中身がどれだけ長くても**1文字分**。

## 集計関数（GROUP BY と一緒に使う）

| 関数 | 意味 |
|---|---|
| `COUNT(*)` | 行数 |
| `COUNT(DISTINCT 列)` | 種類の数 |
| `SUM` / `AVG` | 合計 / 平均 |
| `MAX` / `MIN` | 最大 / 最小（日付なら新しい / 古い） |
| `PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY 列)` | 中央値 |
| `MODE() WITHIN GROUP (ORDER BY 列)` | 最頻値（同数1位は1つだけ） |
| `VAR_POP` / `VAR_SAMP` | 分散（母 / 標本） |
| `STDDEV_POP` / `STDDEV_SAMP` | 標準偏差（母 / 標本）＝分散の平方根 |

集計関数の中に集計関数は書けない（`MAX(COUNT(...))` は不可）→ `WITH` で段階を分ける。

## 条件で値を変える（CASE）とクロス集計

```sql
CASE WHEN 条件 THEN 値1 ELSE 値2 END            -- 条件が成り立てば値1、そうでなければ値2

-- 縦に並んだ性別を横の列にする（クロス集計）
SELECT era,
       SUM(CASE WHEN gender_cd = '1' THEN amount ELSE 0 END) AS female,
       SUM(CASE WHEN gender_cd = '0' THEN amount ELSE 0 END) AS male
FROM ...
GROUP BY era
```

- 横持ち→縦持ち: 列ごとに `SELECT era, female AS amount, '01' AS gender_cd FROM ...` を作り、`UNION ALL` で縦に積む
- `UNION ALL` は列の数と順番をそろえる。`ORDER BY` は全体の最後に1回だけ
- 年代（10歳刻み）: `FLOOR(age / 10) * 10`
- PostgreSQL では `GROUP BY` でも `AS` の名前が使える。ただし表の列と同じ名前だと、表の列が優先される

## ウィンドウ関数（行を減らさずに列を足す）

```sql
RANK()       OVER (ORDER BY amount DESC)                       -- 全体の順位（同点同順位、次が飛ぶ）
ROW_NUMBER() OVER (ORDER BY amount DESC)                       -- 通し番号（同点でも別）
RANK()       OVER (PARTITION BY store_cd ORDER BY cnt DESC)    -- 店ごとの順位
LAG(sum_amount)    OVER (ORDER BY sales_ymd)                   -- 1つ前の行の値（最初の行は NULL）
LAG(sum_amount, 2) OVER (ORDER BY sales_ymd)                   -- 2つ前の行の値
```

## 段階を分ける（WITH）

「数える → 順位を付ける → 1位だけ残す」の型（S-029）

```sql
WITH step1 AS (
    SELECT store_cd, product_cd, COUNT(*) AS cnt
    FROM receipt
    GROUP BY store_cd, product_cd
),
step2 AS (
    SELECT store_cd, product_cd, cnt,
           RANK() OVER (PARTITION BY store_cd ORDER BY cnt DESC) AS rnk
    FROM step1
)
SELECT * FROM step2 WHERE rnk = 1
```

同じ `SELECT` で付けた名前（`rnk`）を `WHERE` で使いたいときは、1段外に出す。

## 表をつなぐ（JOIN）

```sql
SELECT receipt.*, store.store_name
FROM receipt
INNER JOIN store ON receipt.store_cd = store.store_cd
```

- `INNER JOIN` の後ろは**表の名前**、`ON` の後ろは**つなぐ条件**（`A.列 = B.列`）
- `表名.列名` で、どちらの表の列かをはっきりさせる。`表名.*` はその表の全列
- 内部結合（`INNER JOIN`）は、両方の表に相手がいる行だけが残る
- 左外部結合（`LEFT OUTER JOIN`、`OUTER` は省略可）は、`FROM` 側（左）の行を**全部残す**。相手がいない列は NULL
- 完全外部結合（`FULL OUTER JOIN`）は、左右**両方**の行を全部残す。相手がいない側は NULL
- 直積（`CROSS JOIN`）は、すべての組み合わせを作る。`ON` は不要。`FROM A, B` と同じ
- NULL を別の値に置き換える: `COALESCE(値, 0)`（例: `COALESCE(SUM(amount), 0)`）

## テーブルと列の一覧

| テーブル | 列 |
|---|---|
| `receipt`（レシート明細） | sales_ymd, sales_epoch, **store_cd**, receipt_no, receipt_sub_no, **customer_id**, **product_cd**, quantity, amount |
| `store`（店舗） | **store_cd**, store_name, prefecture_cd, prefecture, address, address_kana, tel_no, longitude, latitude, floor_area |
| `customer`（顧客） | **customer_id**, customer_name, gender_cd, gender, birth_day, age, postal_cd, address, application_store_cd, application_date, status_cd |
| `product`（商品） | **product_cd**, category_major_cd, category_medium_cd, **category_small_cd**, unit_price, unit_cost |
| `category`（カテゴリ） | category_major_cd, category_major_name, category_medium_cd, category_medium_name, **category_small_cd**, category_small_name |
| `geocode`（郵便番号と緯度経度） | postal_cd, prefecture, city, town, street, address, full_address, longitude, latitude |

太字は、ほかの表とつなぐときによく使う列（同じ名前の列どうしでつなぐ）。
列を確かめたいときは `SELECT * FROM 表名 LIMIT 3` で中身を見る。

## 型の変換（日付と文字列）

| やりたいこと | 書き方 | 書式の意味 |
|---|---|---|
| 日付 → 文字列 | `TO_CHAR(birth_day, 'YYYYMMDD')` | 変換**後**の形 |
| 文字列 → 日付 | `TO_DATE(application_date, 'YYYYMMDD')` | 変換**前**の形 |

書式: `YYYY`=年、`MM`=月、`DD`=日。間に `/` や `年` などの文字を入れられる。

日付から年・月・日を取り出す: `EXTRACT(YEAR FROM 日付)`（数値）、`TO_CHAR(日付, 'YYYY')`（文字列）
日付を年初・月初に切り捨てる: `DATE_TRUNC('YEAR', 日付)` → `2018-01-01 00:00:00`

文字列の先頭n文字: `LEFT(文字列, n)`（例: `LEFT(postal_cd, 3)` → `'259'`）

UNIX秒 → 日付: `CAST(TO_TIMESTAMP(sales_epoch) AS DATE)`（`::` だけでは計算できないので関数が必要）

型を変える（キャスト）: `値::text`、`CAST(値 AS text)`。数値の `sales_ymd` は `TO_DATE(sales_ymd::text, 'YYYYMMDD')`

## データの豆知識

- `receipt.sales_ymd` は整数（`20181103`）。`MAX`/`MIN` で新旧が分かる
- `customer_id = 'ZZ000000000000'` は非会員
- `customer.gender_cd`：0=男性、1=女性、9=不明
