# Examples

Before/after pairs from real READMEs (Sift, a macOS launcher, and ComfyDark, a color theme), plus synthetic pairs where marked. Each names the tells it fixes. They show style only: a rewrite of a real doc still verifies every claim against its repo.

## Tagline

Triad, decorative dash, self-praise:

> A minimal Spotlight-style macOS launcher. ⌘Space to find apps, bookmarks, devices, system controls, and what's playing — fast, frosted, and fully keyboard-driven.

> A Spotlight-style macOS launcher for apps, bookmarks, Bluetooth devices, audio outputs and system commands, with a strip that shows what is playing.

## One fact, four homes

Sift's now-playing strip is described in "What it does", in its own section, in "Features" and again in "Status indicators". The fix is structural: keep the full description in the section of its own, keep one line in "What it does", and delete the Features bullet and the Status indicators bullet. The same goes for the bookmarks panel and the sleep controls. A Features list that repeats the sections above it goes entirely.

## Closer after the fact

Bold for emphasis, dash, a closing line that adds nothing:

> The bars on the left are an **actual audio visualizer** — a `CATapDescription` tap over all system audio processes drives the per-frame RMS+peak you're looking at. Quiet songs read low; loud ones reach the top.

> The bars on the left are a live audio visualizer: a `CATapDescription` tap over every system audio process supplies the RMS and peak for each frame.

## Clipped tail

> Hot-reload is supported, no restart needed.

> Themes reload without a restart.

## Earned contrast, light edit

Here the "not" corrects a real expectation, since every other app in the repo loads themes from a config folder. Only the dash goes:

> JetBrains IDEs don't load these from a config directory — they need to be wrapped in a plugin. Two options:

> JetBrains IDEs don't load themes from a config directory; they need them wrapped in a plugin. Two options:

## Voice to keep

The detail about the notch is specific, odd and explains a design choice. Change the dash to a comma and stop there:

> The currents happen to drift around the top-center, leaving it pure black — so on a notched MacBook the notch and menu bar melt into the bezel without the image looking designed around it.

> The currents happen to drift around the top-center, leaving it pure black, so on a notched MacBook the notch and menu bar melt into the bezel without the image looking designed around it.

"This app is fully vibe coded." in the Sift README stays as written: a deliberate first-person remark the author chose.

## Leave alone

Dense reference where every clause is a value or a condition (synthetic). No edit:

> `GET /health` answers `{ ok, version, db, storage }`. `db` is false when the database does not answer, `storage` when the photo volume is not mounted or not writable; either makes it 503. Uploads over 30 MB get 413.

## Norwegian (synthetic)

Title Case, translationese, not-X-but-Y, "man", nominalisation, særskriving, em dash, actorless "dette sikrer", "sømløst":

> ## Slik Kommer Du I Gang
>
> Når det kommer til oppsett, er det viktig å merke seg at Lager ikke bare er en app, men en komplett løsning for hjemmet. Man må først foreta en gjennomgang av konfigurasjons filen — dette sikrer at alt fungerer sømløst.

> ## Slik kommer du i gang
>
> Gå gjennom konfigurasjonsfila før du starter Lager første gang.

The rewrite has no claim about why the step matters, because the source had none. If the repo shows which values must be set, name them; otherwise flag the gap.
