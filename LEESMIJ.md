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

## Beheerderssite

https://gerardwalschap.github.io/RemPlanner/beheer.html – aanmelden met het beheerderswachtwoord
(bij de eerste aanmelding kies je een eigen wachtwoord van minstens 8 tekens).

* **Momenten** – een remediëringsmoment aanmaken (naam, datum, deadline, 1–3 lesuren) en openzetten.
  Er staat altijd hoogstens één moment open; oudere momenten blijven bewaard met hun ingaven en rooster.
* **Beschikbaarheid** – per leerkracht per lesuur aanvinken wie die dag op school is.
* **Ingaven** – alle doorgegeven remediëringen (ook afdrukbaar) en wie nog niets doorgaf.
* **Rooster** – automatisch maken, per groep leerkracht en lokaal aanpassen, opslaan als concept,
  afdrukken (per lesuur, per leerkracht of per klas) en **vrijgeven**. Pas na het vrijgeven ziet
  elke leerkracht zijn eigen rooster op de leerkrachtensite.
* **Lokalen** – de lijst met lokalen die de planner mag gebruiken.
* **Leerkrachten** – overzicht en een nieuw startwachtwoord geven als iemand het vergeten is.

Leerkrachten, lesopdrachten en klaslijsten wijzigen kan (nog) niet op de site.

> Een gratis Supabase-project wordt gepauzeerd na 7 dagen zonder gebruik. Je krijgt dan een mail;
> klik in het dashboard op **Restore**. Er gaat niets verloren.
