import pandas as pd

try:
    df = pd.read_excel('suppy_chain_data.xlsx')
    
    df['Stock_Value'] = df['Price'] * df['Stock levels']
    
    summary = df.groupby('Product type')['Stock_Value'].sum().reset_index()
    
    print("--- HASIL ANALISIS LOGISTIK (PYTHON) ---")
    print(summary)
    print("\nProses Berhasil! Data siap diolah lebih lanjut.")

except Exception as e:
    print(f"Ups, ada kendala: {e}")