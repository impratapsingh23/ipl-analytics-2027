# 🏏 IPL Data Analytics

Ball-by-ball IPL analysis, auction insights, and data visualisations using
[Cricsheet](https://cricsheet.org/) datasets.


[![X](https://img.shields.io/badge/X-000000?style=for-the-badge&logo=x&logoColor=white)](https://x.com/impratapsingh23)
[![Instagram](https://img.shields.io/badge/Instagram-E4405F?style=for-the-badge&logo=instagram&logoColor=white)](https://instagram.com/impratapsingh23)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/impratapsingh23)

---

## 📊 Analyses

| # | Analysis | Key insight | Links |
|:--|:---------|:------------|:------|
| **01** | Overall run rate | Scoring rose from **8.54 to 9.88 RPO** between 2022 and 2026—a **+1.34 RPO** increase. | [Notebook](notebooks/01_ipl_run_rate_2022_2026.ipynb) · [Poster](assets/ipl_run_rate_2022_2026.png) |
| **02** | 1st vs 2nd innings | Both innings rose from **~8.5 to nearly 10.0 RPO**, with the second-innings scoring gap closing. | [Notebook](notebooks/02_inning_wise_run_rate_2022_to_2026.ipynb) · [Poster](assets/ipl_inning_wise_run_rate_2022_to_2026.png) |
| **03** | Run rate by match phase | Death overs led every season. Powerplay rose from **7.82 to 10.10 RPO**; middle overs from **8.08 to 9.31 RPO**. | [Notebook](notebooks/03_ipl_phase_run_rate_2022_2026.ipynb) · [Poster](assets/ipl_phase_run_rate_bar_2022_2026.png) |
| **04** | Powerplay run rate by team | **Rajasthan Royals** led at **9.76 RPO**, followed by Punjab Kings (**9.53**) and SRH (**9.46**). | [Notebook](notebooks/04_teams_powerplay_run_rate.ipynb) · [Poster](assets/ipl_pp_team_rr_2022_2026.png) |
| **05** | Powerplay strike rate by batter | **Vaibhav Sooryavanshi** led the analysed batters at **227.0** from **293 balls**, followed by J Fraser-McGurk at **206.9**. | [Notebook](notebooks/05_powerplay_highet_sr_batter_2022_2026.ipynb) · [Rankings](assets/ipl_powerplay_batter_strike_rate_2022_2026.png) · [Spotlight](assets/vaibhav_powerplay_poster.png) |
| **06** | Powerplay leader by season | **SRH** led in **2024 and 2026**. Their 2024 rate of **11.76 RPO** was the highest among the five season leaders. | [Notebook](notebooks/06_ipl_teams_pp_rates_2022_2026.ipynb) · [Poster](assets/ipl_powerplay_teams_by_season_2022_2026.png) |

> **RPO** = runs per over. Analyses covering multiple seasons use data from
> **2022–2026**, unless otherwise stated.

---

## 🖼️ Featured Visuals

<details>
<summary><strong>01 · Overall run rate</strong></summary>
<br>
<img src="assets/ipl_run_rate_2022_2026.png" alt="IPL overall run rate from 2022 to 2026" width="480">
</details>

<details>
<summary><strong>02 · 1st vs 2nd innings</strong></summary>
<br>
<img src="assets/ipl_inning_wise_run_rate_2022_to_2026.png" alt="Innings-wise IPL run rate from 2022 to 2026" width="480">
</details>

<details>
<summary><strong>03 · Run rate by match phase</strong></summary>
<br>
<img src="assets/ipl_phase_run_rate_bar_2022_2026.png" alt="IPL run rate by match phase from 2022 to 2026" width="480">
</details>

<details>
<summary><strong>04 · Powerplay run rate by team</strong></summary>
<br>
<img src="assets/ipl_pp_team_rr_2022_2026.png" alt="IPL team powerplay run rate rankings" width="480">
</details>

<details>
<summary><strong>05 · Powerplay strike rate by batter</strong></summary>
<br>
<img src="assets/ipl_powerplay_batter_strike_rate_2022_2026.png" alt="Top IPL batters by powerplay strike rate" width="480">
<br><br>
<img src="assets/vaibhav_powerplay_poster.png" alt="Vaibhav Sooryavanshi powerplay spotlight" width="480">
</details>

<details>
<summary><strong>06 · Powerplay leader by season</strong></summary>
<br>
<img src="assets/ipl_powerplay_teams_by_season_2022_2026.png" alt="Fastest-scoring powerplay team in each IPL season from 2022 to 2026" width="480">
</details>

---

## 🛠️ Data & Tools

- **Data:** [Cricsheet](https://cricsheet.org/)
- **Analysis:** Python, Pandas, SQL, Databricks
- **Visualisation:** Matplotlib, Seaborn
