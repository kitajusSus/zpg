


# s



```zig 
zig build
zig build run

```




[Link do postgres libpg-fe.h](https://github.com/postgres/postgres/blob/master/src/interfaces/libpq/libpq-fe.h)



# Starting Testing
```bash 
sudo pacman -S postgresql
  sudo initdb -D /var/lib/postgres/data
  sudo systemctl start postgresql
  sudo -u postgres psql -c "CREATE USER admin WITH PASSWORD 'admin01' SUPERUSER;"
  sudo -u postgres psql -c "CREATE DATABASE postgres OWNER admin;"


# or 
❯ docker run --name pg-test \
  -e POSTGRES_USER=admin \
  -e POSTGRES_PASSWORD=admin01 \
  -e POSTGRES_DB=postgres \
  -p 5432:5432 \
  -d postgres:alpine
```


# Point

Głównym celem projektu *`zpg` (Zig Postgres Explorer)*

### KROK 1: Fundament i Strumieniowanie Danych *(To już masz zaliczone!)*

* **Cel:** Nawiązanie niskopoziomowego kontaktu z bazą danych bez blokowania programu i bez pożerania pamięci RAM.
* **Co zostało zrobione:** * Spięcie systemu budowania w najnowszym standardzie **Zig 0.16** 
* Zaimplementowanie interoperacyjności z architekturą C (`libpq`) i uruchomienie 
asynchronicznego przesyłania zapytań przez `PQsendQuery`.
* Wymuszenie trybu **Single-Row Mode**, dzięki czemu baza zwraca dane wiersz 
po wierszu, a aplikacja przetwarza je strumieniowo, nie obciążając pamięci RAM.



### KROK 2:  (Layout TUI)

* **Cel:** Zbudowanie szkieletu wizualnego aplikacji, który odtwarza układ trójpanelowy z nowoczesnych edytorów graficznych.
* **Do zrobienia:**
* Inicjalizacja pełnoekranowego silnika **Vaxis** 
* Wykorzystanie wbudowanego frameworku widgetów `vxfw` (w tym `SplitView`) do podziału ekranu:
1. **Sidebar (Lewy panel):** Drzewo bazy danych (wykaz schematów i tabel wyciągany automatycznie zapytaniami systemowymi SQL).
2. **Query Editor (Górny centralny panel):** Okno na wpisywanie surowych zapytań SQL przez dewelopera.
3. **Results Table (Dolny centralny panel):** Siatka wyświetlająca tabele z wynikami.





### KROK 3: "Zero-Allocation" Okno Przesuwne (w)

* **Cel:** Zrealizowanie obiecanej rewolucji wydajnościowej – stabilne ~15 MB zużycia pamięci przy tabelach mających miliony wierszy.
* **Do zrobienia:**
* Napisanie kesza pamięciowego (`table_cache.zig`) opartego na błyskawicznym alokatorze `std.heap.ArenaAllocator`.
* Kesz ma za zadanie przechowywać w pamięci RAM tylko te wiersze, które aktualnie mieszczą się na ekranie monitora użytkownika (plus mały bufor w górę i w dół).
* Wdrożenie obsługi klawiszy `j`/`k` : kiedy użytkownik przewija tabelę w dół, stare wiersze z góry są natychmiast usuwane z Areny, 
a z dołu asynchronicznie dociągane są nowe przez nasz stream z Postgresa.



### KROK 4: Wizualizacja Schematów i Planów 

* **Do zrobienia:**

* **Wizualizacja ERD (Relacji tabel):** Przetwarzanie foreign keys z bazy danych 
i rysowanie interaktywnych tabel za pomocą znaków Unicode box-drawing (z możliwością 
przeciągania ich myszką po terminalu) lub generowanie rysunku i wyświetlanie 
go jako czystych pikseli w Ghostty przez `zigimg` i protokół Kitty Graphics.

* **Wizualny `EXPLAIN ANALYZE`:** Parser dla planów zapytań Postgresa, który 
automatycznie wykryje sekwencyjne skany na wielkich bazach i podświetli 
deweloperowi wąskie gardła na pulsujący, czerwony kolor bezpośrednio w terminalu.



---

