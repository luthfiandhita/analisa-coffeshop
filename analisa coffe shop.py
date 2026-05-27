import pandas as pd

df = pd.read_excel('kopi.xlsx', skiprows=2)

df = df.dropna()
df.columns = ['Nama_Item_atau_Kota', 'Total_Uang_Masuk']

kota_dan_total = ['Jakarta', 'Surabaya', 'Bandung', 'Grand Total']
df = df[~df['Nama_Item_atau_Kota'].isin(kota_dan_total)]

total = df['Total_Uang_Masuk'].sum()

pd.options.display.float_format = '{:,.0f}'.format
print("\n--- LAPORAN DATA BERSIH (FIX 1.686.000) ---")
print(df.reset_index(drop=True))
print(f"\nTotal Revenue Sebenarnya: Rp {total:,.0f}")