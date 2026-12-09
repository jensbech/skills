# Explanations and other docs

Docs come in four kinds (Diátaxis). Each serves a different need, and most padding comes from mixing them: a how-to that stops to explain history, a reference page that tells a story.

| Kind | Reader's question | Shape |
|---|---|---|
| How-to | How do I do X? | Numbered steps, each one action, commands in code blocks, ends when X is done |
| Reference | What exactly is X? | Lists or tables of facts: names, types, defaults, limits; no narrative |
| Explanation | Why is X like this? How does it work? | Prose: the answer first, then the mechanism, then the trade-off |
| Tutorial | Teach me X from zero | Guided steps toward one working result; rare in a personal repo |

When a doc mixes kinds, split it or move the stray part to where it belongs (the "why" of a how-to step goes into one clause or a linked explanation).

## Explanations

- **Answer first.** The first sentence answers the question the heading asks. Background comes after, and only the background the answer needs.
- **One mechanism per paragraph.** Say what happens, in order, with the actors named: "The tap reads every audio process; Sift computes RMS and peak per frame and draws the bars."
- **Show relations with connectives.** Use because, so, when, unless, although, once to say which idea depends on which. Two clauses side by side imply a relation; a connective states it. If you cannot name the connective, the relation was not there.
- **Name the trade-off.** What the design costs and what it buys. "WAL mode lets reads continue during the nightly dump; the cost is two extra files to delete on restore."
- **Use one concrete case** to carry an abstract point, from the actual system, not a generic example.
- **Stop when the question is answered.** No summary paragraph, no "In short", no closing line about why it matters.

## Replies, PR and issue text

The reader already has the context. Lead with the decision or the change, then only the reasoning that would change whether they agree: usually one fact they lack and a link to act on. Leave the diagnosis for the ticket.

> Agreed, this is a workaround. I'd keep this PR scoped to the account and open a ticket for the `MergeService` fix, since that code is shared by every account.

A PR description: what changed and why, in two to five lines; how it was tested; anything the reviewer must look at. A file-by-file tour of the diff is already in the diff.

## Design notes and ADRs

Context (two or three sentences of the forces at play), the decision, the alternatives rejected with one reason each, the consequences. Write it so it is still true in a year: no "currently", "recently" or "the new approach".

## Comments in code

Only the why the code cannot say: the constraint, the workaround and what it works around, the non-obvious invariant. Delete comments that narrate the next line.
