---
name: lean-docs
license: CC0-1.0
description: Lean, plain documentation in English or Norwegian. Use when writing, rewriting, tightening or reviewing a README, docs page or technical explanation, or when docs read as padded, stale or AI-written.
---

# Lean docs

Every sentence in a doc gives the reader something they cannot get faster from the code, the file tree or `--help`. Everything else goes.

Docs fail in three ways: **padding** (sentences that stage, inflate, summarise or describe the document), **caching** (sentences that restate what the repo already says) and **drift** (claims the code no longer backs). A terse doc can still be badly stale, and on those most of the work is in Cut and Verify, not in the tells. A shorter doc that keeps every true fact beats a polished one that keeps every sentence.

## Language

Rewrite in the source's language: English stays English, Norwegian stays Norwegian (bokmål stays bokmål, nynorsk stays nynorsk). Translate only when asked. In an English doc, UI strings, error messages and names in Norwegian stay exactly as they are. Norwegian has its own tells on top of the shared ones; they are in [references/tells.md](references/tells.md#norwegian).

## Steps

1. **Read.** Read the whole doc from disk, the repo around it, and the repo's own rules for docs (`AGENTS.md`, `CLAUDE.md`, `CONTRIBUTING.md`, a docs style guide). Those rules override this skill where they conflict. Done when you know what every section claims and which files back it.

2. **Classify.** Name the doc type and load its reference:
   - README → [references/readme.md](references/readme.md)
   - explanation, how-to, reference page, design note, PR or issue text → [references/explanation.md](references/explanation.md)

3. **Cut.** Delete whole sentences and sections before rewording anything. Cut:
   - **caches:** what the repo already shows and keeps current: a file list the tree shows, flags `--help` prints, recipes `justfile` or `package.json` lists, keys a config file names, a component or API inventory that restates signatures. Replace with a pointer to where to look. If the pointer's target lacks a fact the doc had, keep that one fact.
   - what describes the document instead of its subject: "This section covers", "The table below shows", "Overview" that repeats the title, summaries and conclusions.
   - what says the same thing twice: a Features list that repeats "What it does", an intro that repeats the heading. Keep the fuller copy where the reader reaches it first.
   - history, unless the doc is a changelog or migration guide.
   - sections the project type does not need (see the README reference).

   Keep the reasons and decisions inside a cut section: why a default was chosen, the limit no code comment states, the gotcha.

4. **Verify.** Check every claim in the text you kept against the repo: commands, paths, script names, ports, versions, env vars, and also behaviour and defaults ("optional", "on by default", "opens Prod first", "needs only the Command Line Tools"). Read the code that implements the claim, not just the name. Done when each claim is confirmed, corrected or listed as unconfirmed:
   - **Disproved:** fix it in the doc, prose and code alike, and list the fix in the report. Prefer a wording that will not go stale ("every app" over "thirteen apps").
   - **Unconfirmed:** leave it in the doc and list it in the report. Flags go in the report, never in the doc.
   - **Missing:** add a fact the repo shows only when a reader would fail without it (a required setup step, a feature that is off by default). List each addition.

5. **Lock.** List what must survive the rewrite in the kept text: names, numbers, units, versions, dates, commands, code blocks, inline code, paths, URLs, link targets, quoted strings, and qualifiers that carry scope or risk ("only on the VPN", "needs 14.2+"). Code blocks may move between sections; their contents change only when step 4 proved them wrong.

6. **Rewrite.** Work through [references/tells.md](references/tells.md) on what is left. A **strong** tell justifies an edit on one sighting; a **weak** tell needs a second tell in the same passage. Rewrite each paragraph around its point instead of swapping words one at a time. Where the text is vague, use a specific fact from the repo; where the repo has no fact, write a plainer sentence. Concrete detail is never invented. [references/examples.md](references/examples.md) has before/after pairs, including passages to leave alone.

7. **Check.** Run the tells over your own rewrite: a new triad, a new not-X-but-Y or a new dash cluster is the same failure in different words. Search the result for each locked item. Done when every section has been reviewed and every locked item is present and unchanged.

## Output

- **File** (the user names a file, or the doc lives in the repo): write the final text to the file. Report: the number of sections reviewed and any not covered; each cut with its reason, one line each; each correction and addition from step 4; each unconfirmed claim; problems found outside the doc (stale strings in the app, orphaned assets).
- **Pasted text:** return the rewrite, then a short list of tells kept on purpose and why.
- **Embedded** (another task, such as writing a PR description or a new README, uses this skill): return only the final text.
- **Writing from scratch:** apply steps 1, 2, 4 and 7 to your draft. The reference for the doc type gives the shape.

## When to leave it alone

Text that is already lean gets a light edit or none; "this is fine, two small changes" is a valid result. Over-editing good prose is a failure, not thoroughness. Keep what carries the author's voice and reasoning:

- a deliberate first-person remark ("This app is fully vibe coded.")
- a specific, odd detail that explains a choice
- the reason behind a gotcha, even when it makes a sentence longer
- a watched word that the sentence earns ("robust because each job has an idempotency key")
- quotations, titles, proper names, and text that discusses a phrase rather than uses it

Dense reference that states values and conditions the code does not state plainly (limits, status codes, what fails when) is usually lean already: check it for drift, not style. Reference that restates names and signatures readable in the source is a cache: cut it in step 3.
