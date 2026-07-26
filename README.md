# 批發商客戶價值分群與差異化行銷策略作品集

---

## 🔗 快速連結
-  [Power BI Dashboard](https://app.powerbi.com/reportEmbed?reportId=be9e0aa3-8952-48a5-9699-8ee20d3e8002&autoAuth=true&ctid=62c9c600-58b7-410d-806a-f711e71bd333)
-  [分析 Notebook](notebook/crm_profolio.ipynb)

---

## 資料背景

資料集使用 Kaggle網站 的
[Online Retail II 資料集](https://www.kaggle.com/datasets/mashlyn/online-retail-ii-uci/data)，
涵蓋一家英國電商平台於 2009-12 至 2011-12 間的交易紀錄。

該平台的主要客戶為「批發商」，採購週期較一般零售消費者長，
分析時需以批發商的業務邏輯解讀數據。

---

## 分析目標

本專案從兩個維度切入：

### 問題一：客戶採購週期（Cohort 分析）
> 以季度為單位分析，符合批發商購買週期
> 透過 Cohort 分析觀察各批次客戶的長期採購趨勢

### 問題二：客戶價值分群與預算差異化分配（ K-Means分群 ）
> 透過 RFM 分群辨別各客群價值
> 依據客群價值特性，制定差異化行銷策略

---

## 架構

原始資料  
↓  
資料清洗（Python / SQL）  
↓  
EDA 探索性分析（Python）  
↓  
Cohort 分析（Python）  
↓  
RFM 計算 + K-Means 分群（Python / BigQuery ML）  
↓  
Power BI Dashboard  

---

## 使用技術

| 工具 | 用途 |
|---|---|
| Python(Pandas) | 資料清洗、EDA、RFM 計算、K-Means 分群 |
| BigQuery SQL | SQL 版 RFM 計算、K-Means 模型訓練 |
| Power BI | 互動式 Dashboard |

---

## BigQuery 資料架構

online_retail        → 原始資料  
orders_clean         → 清洗後資料（含年月、年季欄位）  
rfm_base             → RFM 計算結果  
kmeans_rfm           → K-Means 模型  
rfm_segments         → 分群結果  
quarterly_summary    → 季度彙總（含年增率）  

---

## 主要發現

### Cohort 分析
- 最早加入的批發商客戶黏著度最強，是平台最核心的長期客戶群體
- 2010Q4 加入的客戶留存率明顯較低，在距離首購四個季度之後回購率明顯升高，可推測為節慶一次性採購者
- 各 Cohort 長期採購趨勢穩定，客戶基礎紮實

### RFM 分群（K=5）

| 客群 | 人數 | 營收佔比 | 平均Recency | 平均Frequency | 平均Monetary |
|---|---|---|---|---|---|
| 高價值客戶 | 912 | 70.31% | 42.5 天 | 22.6 次 | 13,440 |
| 一般活躍客戶 | 1,686 | 18.71% | 63.8 天 | 5.7 次 | 1,934 |
| 沉睡客戶 | 863 | 6.31% | 393.8 天 | 3.3 次 | 1,274 |
| 低頻低消客戶 | 1,330 | 3.15% | 98.8 天 | 1.7 次 | 413 |
| 深度流失客戶 | 1,061 | 1.53% | 522.2 天 | 1.2 次 | 251 |

---

## Dashboard 預覽

### 第一頁：業務概況
![業務概況](dashboard/page1.png)

### 第二頁：客戶分群
![客戶分群](dashboard/page2.png)

---

## 分析限制

- 資料僅涵蓋兩年，不足以完整觀察批發商的長期採購週期
- 以英國市場為主，分析結果未必適用其他市場
- 缺乏客戶產業別資訊，無法細分不同類型批發商的行為差異

---

## 後續延伸方向

- CLTV 預測
- A/B Testing 驗證沉睡客戶的挽回策略
