import sys
import psycopg2


print("Inserire i valori nell'ordine Tipo, Pezzatura, Prodotto.", file=sys.stderr)
Tipo=input().strip() or None
Pezzatura=input().strip() or None
Prodotto=input().strip() or None
if Tipo is None  or Prodotto is None: 
  sys.exit("Prodotto e Tipo sono obbligatori")

connessione= psycopg2.connect(host="localhost", dbname="injection_database", user="operatore")
cursore=connessione.cursor()
cursore.execute("INSERT INTO Prodotti(Tipo, Pezzatura, Prodotto, Scelta) VALUES (%s, %s, %s, 'A') , (%s, %s, %s, 'B') ", (Tipo, Pezzatura, Prodotto, Tipo, Pezzatura, Prodotto))
connessione.commit()
cursore.close()
connessione.close()


