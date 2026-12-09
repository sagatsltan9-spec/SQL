# Telecommunication Management System (Телеком операторы - CASE 15)

PostgreSQL деректер базасы негізінде жасалған ұялы байланыс және интернет
провайдерінің басқару жүйесі. Жоба абоненттерді тіркеу, тарифтік жоспарларды
басқару, трафикті есепке алу және биллинг операцияларын автоматтандыруға арналған.

---

## 📁 Жобаның Құрылымы (Project Structure)

```text
telecom-management-system/
│
├── README.md                          # Жоба туралы жалпы ақпарат және нұсқаулық
│
├── docs/                              # Құжаттамалар мен есептер
│   ├── project_brief.md               # Жобаның мақсаты мен міндеттері
│   ├── database_documentation.md      # Кестелер мен байланыстар сипаттамасы
│   ├── erd.png                        # Деректер базасының ER-диаграммасы
│   └── final_report.pdf               # Қорытынды есеп
│
├── database/                          # SQL скрипттері (База архитектурасы)
│   ├── 01_create_tables.sql           # 15 кестені құру скрипті
│   ├── 02_insert_data.sql             # Бастапқы деректерді (26 абонент, тарифтер) енгізу
│   └── 03_constraints.sql             # CHECK шектеулері мен индекстер
│
├── queries/                           # Аналитикалық және іздеу сұраулары
│   ├── 01_basic_queries.sql           # Негізгі қарапайым сұраулар (SELECT)
│   ├── 02_filtering.sql               # Сүзгілеу (WHERE, LIKE, BETWEEN, IN)
│   ├── 03_aggregation.sql             # Агрегация (COUNT, SUM, AVG, GROUP BY)
│   ├── 04_joins.sql                   # Кестелерді біріктіру (INNER/LEFT JOIN)
│   ├── 05_case_update_delete.sql      # Жаңарту, жою және CASE шарттары
│   └── 06_business_analysis.sql       # Бизнес-аналитика (ARPU, ТОП рейтингтер)
│
├── results/                           # Нәтижелер мен қорытындылар
│   ├── query_results/                 # Сұраулардың экспортталған нәтижелері
│   └── analysis_summary.md            # Аналитикалық қорытынды есеп
│
└── presentation/                      # Жобаны қорғауға арналған слайдтар
    └── final_presentation.pdf