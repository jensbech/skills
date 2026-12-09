# Tells

Patterns that mark text as padded or machine-written, merged from humanizer, stop-slop, anti-slop-writing, slopbeth and Strunk, and narrowed to docs.

Each one is a default choice: the phrasing that fits the widest range of readers and subjects. A person writing for one reader about one thing chooses something specific. So every fix has the same shape: state the specific thing the pattern was standing in for.

**Strong** tells justify an edit on one sighting. **Weak** tells need a second tell in the same passage. Every tell is a hypothesis: if the sentence earns the pattern (the contrast corrects a real belief, the triad really has three items, "robust" is backed by a mechanism), keep it and move on. Word lists date fast as models change; the structural tells last, so they come first.

## Strong

### Not X but Y

**Watch for:** "not just X, but Y"; "it's not X, it's Y"; "X rather than Y" where nobody claimed X; the split form ("This doesn't mean X. It means Y."); a clipped tail (", no guessing", ", no restart needed").

**Write instead:** Y, stated directly. Keep a contrast only when the reader actually holds belief X, or both halves carry information.

> It's not just a theme, it's a complete visual system.
> → One palette for editor UI and syntax highlighting, ported to VS Code, Zed and eight other apps.

### Closers, fragments and quotables

**Watch for:** a short punchy line that ends a paragraph by restating it ("Simple as that.", "That's the point."); dramatic fragments ("Fast. Private. Yours."); a sentence that sounds like a pull-quote.

**Write instead:** end on the last fact. If the paragraph's point needs saying, say it once, in the first sentence.

### Staged run-up

**Watch for:** throat-clearing before the point: "Here's the thing:", "Let's dive in", "It's worth noting that", "It's important to understand", "The short answer is", "When it comes to X", a question the text then answers ("So how does it work?").

**Write instead:** the point. The sentence usually starts after the colon.

### Writing about the document

**Watch for:** "This README explains", "This section covers", "The table below shows", "As mentioned above", "In this guide we will"; a heading repeated in the next sentence; a legend for a layout the reader can see; how the doc was made ("compiled from", "unconfirmed items are flagged").

**Write instead:** the subject. Keep a convention the reader cannot infer, stated once. Keep a caveat that changes what the reader does.

### Inflated significance

**Watch for:** "plays a crucial role", "is a testament to", "powerful", "seamless", "cutting-edge", "blazing fast", "robust" (without a mechanism), "game-changing", "unlock", "empower", "elevate", "supercharge", "effortlessly"; importance claimed without a stake, number or mechanism.

**Write instead:** the mechanism, number or limit that would make someone believe it. If there is none, delete the claim.

> ComfyDark is a powerful, seamless theme for all your tools.
> → ComfyDark is one dark color scheme, ported to each editor and app in the repo.

### Chat residue

**Watch for:** "Great question", "Certainly!", "I hope this helps", "Let me know if", "Feel free to", "Happy coding!", "As an AI", knowledge-cutoff disclaimers, leftover citation markup (`oaicite`, `contentReference`, `utm_source=`).

**Write instead:** nothing. Delete it.

## Weak

### Triads

**Watch for:** three adjectives, three examples or three parallel clauses used for rhythm ("fast, frosted, and fully keyboard-driven"); every list exactly three long.

**Write instead:** the real number of items. Two is fine. One is often better.

### Dashes as the universal connector

**Watch for:** em dashes (—) used for emphasis, for "and", for a colon, or to bolt a clause on; more than one per paragraph.

**Write instead:** a comma, colon, parentheses or a new sentence. Keep a dash for a real aside or an inline definition, about one per section. In Norwegian, the spaced en dash (` – `) is ordinary punctuation; the em dash is not.

> A static theme that applies the palette to the Firefox UI itself — tabs, toolbars, URL bar, menus.
> → A static theme for the Firefox UI itself: tabs, toolbars, URL bar, menus.

### Bold and formatting by rule

**Watch for:** a bold label at the start of every bullet ("**Fast** — …"); bold on phrases that are not terms or UI labels; Title Case Headings for ordinary sections; decorative emoji; tables with one column of content; a heading over a single sentence.

**Write instead:** bold for UI labels the reader clicks (**Settings → Theme**) and terms being defined. Sentence-case headings. A table only for comparisons across two or more attributes. Prose when there are fewer than three items.

### Actorless sentences

**Watch for:** "This ensures that", "It allows you to", "This enables"; passive voice that hides who acts ("The config is loaded and the cache is warmed"); abstractions doing human things ("the system decides").

**Write instead:** the actor and the verb: "Sift loads the config at launch." In docs the actor is usually the program or the reader ("you"). Keep passive when the actor is unknown or irrelevant ("Migrations run at boot" is fine).

### Shallow -ing tails

**Watch for:** a clause tacked on with -ing that claims a benefit: ", ensuring consistency", ", making it easy to", ", allowing for flexibility".

**Write instead:** cut the tail, or make the benefit its own sentence with the mechanism.

### Avoiding is and has

**Watch for:** "serves as", "stands as", "acts as", "features", "boasts", "represents", "offers" where "is" or "has" would do.

**Write instead:** is, are, has. Keep the fancier verb when it does real work.

### Hedged symmetry and ranges

**Watch for:** "Whether you're a beginner or an expert"; "from small scripts to large apps"; "While X, Y is also important"; stacked qualifiers ("may potentially help in some cases").

**Write instead:** the actual reader, the actual condition, one qualifier where the scope needs it.

### Condescending ease

**Watch for:** "simply", "just", "easily", "obviously", "of course", "straightforward" in instructions.

**Write instead:** the instruction. If a step is easy, it will look easy.

### Stock words

**Watch for, in clusters:** delve, realm, landscape, tapestry, ecosystem (outside biology and package registries), journey, leverage, utilize, facilitate, foster, bolster, showcase, highlight, underscore, intricate, meticulous, comprehensive, holistic, nuanced, pivotal, crucial, streamline, harness, embark.

**Write instead:** the plain word: use, help, show, has, important (or the reason it is). This list goes stale; trust the structural tells over it.

## Docs-specific

### Caching the environment

**Watch for:** a file list that mirrors the tree; every flag of a CLI copied from `--help`; every recipe from `justfile` or `package.json`; default values copied from a config file; version numbers copied from a lockfile.

**Write instead:** a pointer ("`just` lists all tasks"). Keep what the environment cannot say: why a choice was made, the order steps must run in, the gotcha no config confesses, which of twenty recipes the reader needs first.

### Describing instead of showing

**Watch for:** prose that explains what a command does in place of the command; "run the build script with the release flag".

**Write instead:** the command in a code block, with a one-line comment only when the effect is not obvious.

### Marketing voice in a README

**Watch for:** taglines, "Why X?" sections, adjectives about the project's own quality, badges on a personal repo, a features list longer than the usage section.

**Write instead:** what it does, for whom, and how to run it. Readers who opened the README already decided to look.

### Future and hypothetical tense

**Watch for:** "will" for things that happen now ("The server will start on port 3000"); "you might want to".

**Write instead:** present tense ("The server starts on port 3000"); an instruction ("Set `PORT` to change it").

## Norwegian

Everything above applies to Norwegian prose; the forms translate directly ("ikke bare X, men også Y", "Det er verdt å merke seg at", "spiller en avgjørende rolle", "sømløs", "kraftig", "robust", "Enten du er X eller Y", "Håper dette hjelper!"). These come on top:

### Title Case and English punctuation

**Watch for:** "Slik Installerer Du Appen"; English quote marks in prose; decimal point and comma thousands separator in prose numbers; em dashes.

**Write instead:** sentence case ("Slik installerer du appen"); «sitater»; decimal comma and space as thousands separator (2,5 GB, 10 000 filer); spaced en dash ( – ). Values inside code, config and commands stay exactly as they are.

### Særskriving

**Watch for:** compounds split in two the English way: "kode blokk", "bruker navn", "API nøkkel", "README fil".

**Write instead:** one word ("kodeblokk", "brukernavn"), with a hyphen after an abbreviation or code term ("API-nøkkel", "README-fil", "`config.json`-fila").

### Translationese

**Watch for:** calques of English stock phrases: "når det kommer til" (when it comes to), "på slutten av dagen", "La oss dykke ned i", "ta en titt på", "adressere et problem", "gjøre en forskjell", "Dette sikrer at", "i dagens raskt skiftende landskap", "basert på" in every sentence.

**Write instead:** the Norwegian way of saying it, or nothing: "når det gjelder" (or cut), "løse et problem", "se på", "slik at".

### Nominalisation and passive stacks

**Watch for:** verbs turned into nouns ("foreta en gjennomgang av", "gjennomføre installasjon av", "utføre en omstart"); s-passive and blir-passive stacked ("Filen leses inn og konfigurasjonen blir validert"); "man" as the reader.

**Write instead:** the verb ("gå gjennom", "installere", "starte på nytt"); an actor ("Appen leser fila og sjekker konfigurasjonen"); "du" for the reader, never "De".

### Mixed language

Keep established English technical terms the source uses (commit, pull request, container) and every code identifier as it is. Use one form consistently per doc (bokmål or nynorsk; "fila" or "filen") and follow the source.
