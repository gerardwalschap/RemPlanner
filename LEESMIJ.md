# RemPlanner – remediëring 3e graad (De Resonant)

Website voor leerkrachten om hun remediëring door te geven: vak, aantal lesuren (1–3) en leerlingen.
De beheerder maakt daarna het rooster. Los van het leerpadenplatform: eigen repo, eigen databank.

* Site: https://gerardwalschap.github.io/RemPlanner/
* Databank: Supabase-project **RemPlanner** (Frankfurt) – de URL en publishable key staan al in `js/config.js`.

> **Geen echte namen in deze repo.** Leerkrachten, leerlingen en lesopdrachten staan enkel in de databank.

## Online zetten (eenmalig)

1. Ga naar https://github.com/new
   * **Repository name**: `RemPlanner`
   * kies **Public** en klik op **Create repository**.
2. Klik op **uploading an existing file**. Sleep **alles uit deze map** erin
   (`index.html`, `logo-deresonant.png`, `LEESMIJ.md` en de mappen `js` en `supabase`).
   Klik op **Commit changes**.
3. **Settings → Pages**: kies bij *Branch* **main** / **(root)** en klik op **Save**.
4. Na ±1 minuut staat de site online op het adres hierboven.

## Aanmelden

Elke leerkracht heeft een gebruikersnaam `voornaam.familienaam` (zonder spaties of accenten)
en een wachtwoord van 4 letters + 3 cijfers. De lijst krijg je apart (niet in de repo).
Bij de **eerste aanmelding** moet elke leerkracht meteen een eigen wachtwoord kiezen (minstens 6 tekens);
pas daarna kan hij of zij een remediëring doorgeven. Later wijzigen kan onderaan de pagina.

## Zolang de beheerderssite er nog niet is

Dit doe je in Supabase → **SQL Editor**:

* Datum en deadline van het open moment instellen:
  `update momenten set datum = '2027-01-20', deadline = '2027-01-13 16:00+01' where open;`
* Wachtwoord van een leerkracht opnieuw instellen (bij de volgende aanmelding kiest hij of zij weer een eigen wachtwoord):
  `update leerkrachten set wachtwoord_hash = crypt('nieuw123', gen_salt('bf')), moet_wijzigen = true where gebruikersnaam = 'voornaam.familienaam';`
* Alle ingaven bekijken:
  `select l.naam, r.vak, r.uren, (select string_agg(ll.naam||' ('||ll.klas||')', ', ') from leerlingen ll where ll.id = any(r.leerlingen)) as leerlingen from remedieringen r join leerkrachten l on l.id = r.leerkracht_id order by l.naam;`

> Een gratis Supabase-project wordt gepauzeerd na 7 dagen zonder gebruik. Je krijgt dan een mail;
> klik in het dashboard op **Restore**. Er gaat niets verloren.
