# Power BI build notes

Open `powerbi/RetailSalesDashboard.pbip` in Power BI Desktop.

The semantic model is stored as TMDL and the report as PBIR, so measures, relationships, pages, and visuals are source controlled. Data file locations are written into the table partitions for this local copy. If the repository is moved, run `python src/configure_powerbi_paths.py` before opening it.

Refresh checklist:

1. Run the data pipeline in `src/`.
2. Run `python src/configure_powerbi_paths.py`.
3. Open the `.pbip`.
4. Select **Home > Refresh**.
5. Confirm both report pages render and slicers cross-filter every visual.
