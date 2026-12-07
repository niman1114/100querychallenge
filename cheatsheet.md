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

## ウィンドウ関数（行を減らさずに列を足す）

```sql
RANK()       OVER (ORDER BY amount DESC)                       -- 全体の順位（同点同順位、次が飛ぶ）
ROW_NUMBER() OVER (ORDER BY amount DESC)                       -- 通し番号（同点でも別）
RANK()       OVER (PARTITION BY store_cd ORDER BY cnt DESC)    -- 店ごとの順位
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

## データの豆知識

- `receipt.sales_ymd` は整数（`20181103`）。`MAX`/`MIN` で新旧が分かる
- `customer_id = 'ZZ000000000000'` は非会員
- `customer.gender_cd`：0=男性、1=女性、9=不明
