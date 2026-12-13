# SQL_injection_psycopg2
In questo Repository ho inserito degli script prima/dopo tentativi di SQL_injection e di come ho protetto i miei lavori usando psycopg2 e l'utilizzo del principio del Least Privilege.
Il probelma: Lavorando in PostgreSQL ho creato degli script con python3 nel terminale di LInux per automatizzare e velocizzare l'inserimento di molte righe mentre creavo le tabelle e inserivo i dati. In principio ho creato degli script in Python che mandavano comandi a psql tramite l'uso di f"string. L'uso di apici singoli combinato a valori testuali non era sicuro. Ad aggravare la situazione usavo sempre un ruolo super-user di Linux generando un rischio SQL injection. Per questo ho deciso di approfondire l'argomento, socprendo il metodo standard ormai è usare la libreria di python psycopg2. La soluzione: Con Psycopg2 ho migliorato il mio script:

    Uso di query parametrizzate, il comando SQL è scritto con dei segnaposti %s e i valori vengono passati a parte come parametri. I comandi SQL generano soltanto valori testuali che non possono dare comandi al database, quindi inserire degli apici non rappresenta più un rischio.
    Gli spazi vuoti e gli invii senza testo generano automaticamente valori NULL
    Inoltre ho creato un ruolo operatore che può solo leggerre e scrivere dentro la tabella Prodotti, senza modificare il database tipo eliminando una colonna o una tabella.

Ora i tentativi di SQL injection non vanno a buon fine. Per ricreare questo tentativo di SQL injection servono PostgreSQL e psycopg2. Ho messo a disposizione lo script originale e quello rielaborato con attezione e maggior esperienza, oltre allo schema della tabella in questione. I dati sono inventati.

