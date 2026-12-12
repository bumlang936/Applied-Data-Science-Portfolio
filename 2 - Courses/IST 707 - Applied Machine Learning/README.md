# IST 707 - Applied Machine Learning

### Predicting College Football Game Outcomes

This project builds and evaluates models that predict whether the home team wins an NCAA FBS game. The data is the College Football Game Stats set on Kaggle: 19,843 games and 58 columns, covering 2002 through January 2026. Rolling team statistics use only earlier games, models were trained on 2002 to 2021 and tested on 2022 to 2025, and every model had to beat a 60.5% baseline (always picking the home team).

Five improvements raised results from about 61% accuracy and 0.604 AUC-ROC to as high as 68.3% and 0.747: Elo ratings, exponentially weighted rolling averages, class balancing, XGBoost regularization with early stopping, and conference-tier features. The final feature set had 23 features. The report also covers the limits of the model, including no player-level data and no formal probability calibration.

<p align="center"><img src="results-chart.png" alt="Bar charts of accuracy and AUC-ROC for the original and improved models on the 2022 to 2025 test games" width="700"></p>

##### Files

- [Brian_Umlang_IST707_Final_Report.pdf](Brian_Umlang_IST707_Final_Report.pdf): final project report
- [cfb_stats.csv](cfb_stats.csv): data set (Kaggle: cviaxmiwnptr, College Football Game Stats)
