# READMEs

A README answers, in order: what is this, how do I run it, how do I use it, what will bite me. A reader who wants more opens the code or a linked doc. Everything else is optional and must earn its place.

## Opening

The title, then one or two sentences: what it is and who or what it is for, in concrete terms. Then the fact that most changes how the reader approaches it (where it runs, what it needs, what it does not do).

> # Pantry
>
> Recipes and a shared shopping list for one household. Runs as one Docker container on a home server, reachable only on the VPN, with no accounts.

Lead with the noun. Skip taglines, "Welcome to", "X is a powerful", and a screenshot before the first sentence.

## Shape by project type

Pick the closest type. Sections not listed for a type are cut unless the project really needs them.

| Type | Sections, in order | Usually cut |
|---|---|---|
| App or tool you run | What it does · one section per major feature, only where usage needs explaining · Requirements · Install or build · First-run setup · Usage · Configuration · Development | Features list that repeats usage, Contributing, badges |
| Ports or bundle of variants (a theme for many editors) | What it is · one install section per target · shared assets | Per-target feature lists, repeated "how to pick the theme" boilerplate beyond what differs |
| Self-hosted service or stack | What it is · Where it runs (URL, containers, ports, health check) · Data (where, backup, restore) · How it works (only the non-obvious parts) · Operations and gotchas | Generic Docker or Compose tutorials, a file list |
| Index of many projects (monorepo, collection of stacks) | What it is · a table of the parts with one line and a link each · how to run or deploy any part · where shared config lives | Restating each part's README |
| Shared internal library or generator | What it is and who consumes it · how a consumer uses it · how to change it and regenerate · checks to run · decisions the code does not explain | Consumer lists copied from config, file and component inventories, signature lists |
| Config or dotfiles | What is here and where it links to · how to apply it · gotchas | Install sections for the tools themselves |
| Library or open source | What it does · Install · Minimal example · API pointer · Contributing · License | "Why X?" essays, comparison tables without numbers |

## Rules

- **Show the command.** Every setup step is a code block the reader can paste. One-line comments only where the effect is not obvious.
- **State values once, exactly.** "Port 3000", "macOS 14+ (visualizer needs 14.2+)", "capped at 2048 MB". Never "a reasonable default".
- **Point, don't copy.** "`just` lists all tasks" beats a copied recipe list. Link to the config file instead of listing every key, unless a key needs a reason.
- **Keep the why behind a gotcha.** "Compose never creates the folder, so a missing mount stops the start instead of filling the local disk" is a long sentence that earns every word.
- **One home per fact.** If two sections say the same thing (a Features list and a What it does section), merge into the one the reader reaches first.
- **UI paths in bold with arrows:** **Settings → Appearance → Theme**.
- **Tables for comparisons only:** stacks with URL and purpose, hotkeys with actions. A table with one meaningful column is a list.
- **Personal repos skip ceremony:** no badges, no Contributing, no License section unless there is a LICENSE file and someone else will use it, no "Roadmap" that is not maintained.
- **Present tense, second person** for instructions: "Run", "Set", "The server starts".

## House style

When writing or rewriting, read one or two of the repo's best-kept READMEs and match their shape and tone. Without a local model, aim for: a dense first paragraph, a table for the parts, exact values, gotchas with their reasons, no marketing.
