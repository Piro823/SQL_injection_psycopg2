import sys
print("Inserire i valori nell'ordine Tipo, Pezzatura, Prodotto", file=sys.stderr)
Tipo=f"'{input()}'"
Pezzatura=f"'{input()}'"
Prodotto=f"'{input()}'"
print(f"INSERT INTO Prodotti (Tipo, Pezzatura, Prodotto,Scelta) VALUES ({Tipo}, {Pezzatura}, {Prodotto}, 'A'),({Tipo}, {Pezzatura}, {Prodotto}, 'B');")
