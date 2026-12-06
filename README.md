# Olimpiya Oyunları (2016–2024) — SQL Analitika və Dashboard Layihəsi

Bu layihədə 2016–2024-cü illər üzrə Olimpiya Oyunlarının medal bölgüsü və idmançı performans xalları relyasiyalı SQL verilənlər bazası əsasında təhlil edilmiş, nəticələr **PNG infografikası (1200×1200 px)** və **A4 Landscape PDF hesabatı** formatında vizuallaşdırılmışdır.

> **Qeyd:** Analiz nümunə (`sample`) verilənlər əsasında hazırlanmışdır.

## Verilənlər Bazasının Strukturu
- **`countries`**: `country_id` (PK), `country_name`, `continent` (8 ölkə, 5 qitə)
- **`athletes`**: `athlete_id` (PK), `full_name`, `gender`, `birth_year`, `country_id` (FK)
- **`results`**: `result_id` (PK), `athlete_id` (FK), `sport_name`, `medal_type`, `olympic_year`, `score_value` (34 nəticə, 8 idman növü)

## Əsas KPI Göstəriciləri
- **Ümumi Medal Sayı:** 34 (22 Qızıl, 5 Gümüş, 7 Bürünc)
- **Orta Performans Xalı:** 94.84 (Min: 85.40 | Maks: 99.40)
- **Qızıl Medal Payı:** 64.7% (22 / 34)
- **Lider Ölkə və İdman Növü:** ABŞ (8 medal) / Üzgüçülük (10 medal, 96.52 orta xal)

## Əsas Nəticələr
- **Ölkələr:** ABŞ 8 medalla 1-ci, **Azərbaycan** isə 5 medalla (2 Qızıl, 1 Gümüş, 2 Bürünc) 2-ci yerdədir və Avropa ölkələri arasında ən yüksək medal sayına malikdir.
- **Zaman Trendi:** Nəticələrin 61.8%-i (21 medal) 2024-cü ilə aiddir.
- **Gender Balansı:** Kişi (9) və qadın (9) idmançılar bərabər sayda (17-17) medal qazanmışdır.

## Vizuallar və Fayllar
- SQL skripti: [`olympic_games_database.sql`](olympic_games_database.sql)
- LinkedIn infografikası: [`olimpiya_dashboard_linkedin.png`](olimpiya_dashboard_linkedin.png)
- Təqdimat hesabatı: [`olimpiya_dashboard_hesabat.pdf`](olimpiya_dashboard_hesabat.pdf)

![Olimpiya Oyunları Analitik Dashboard](olimpiya_dashboard_linkedin.png)
