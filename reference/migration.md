# Migration: from rocket 3.x and from the product-marketing skill

Load this when a command finds files written by rocket 3.x or by the older `product-marketing` skill. Nothing is deleted or moved without the user's agreement. Interactive: propose the migration once, at the first command, and wait. Batch: move nothing; read the old files in place, index them in the project, and put the migration in "Questions for you". The one exception, in both modes: `init` may add the "Projects" section and the project's line to an older `PMM.md` ([project.md](project.md), "PMM.md written by several commands").

## Detecting old files

| Sign | Origin |
|---|---|
| `PMM.md` with `<!-- rocket:pmm-schema 2 -->`, `schema 1`, or no marker and a "# PMM context" title | rocket 3.x |
| Deliverables directly under `pmm/` (`pmm/<template>.md`, `pmm/challenge-<topic>.md`, `pmm/end-to-end-<topic>.md`), with no marker | rocket 3.x |
| An audit report saved as a file: `pmm/audit.md`, `pmm/audit-<date>.md`, `pmm/diagnostic*.md`, or any file whose title or headings match the audit rows below | rocket 3.x or `product-marketing` |
| Titles or section headings from the tables below, wherever the user keeps them | `product-marketing`, or rocket 3.x outside `pmm/` |
| Paths the user declares ("our positioning is in docs/positioning.md") | Any: record them with their template name |

### Normalise before matching

Compare headings, at any level (`#` to `####`), after normalising both sides: lowercase; accents removed (é to e, à to a, ç to c); typographic apostrophes and quotes made straight; a space before a colon removed (French "Titre :" reads as "titre:"); numbering removed ("2. Tier" reads as "tier"); brackets and parentheses removed, their content kept; repeated spaces collapsed.

Then match by inclusion, in the whole heading, before and after the colon: a heading matches a name when it contains that name as whole words. "# Brief de positionnement : offre Pro", "## Positioning brief: Pro", "## Sujet : lecture du terrain (Terrain Read)", "## Messaging house (provisoire)" and "### Battlecard (extrait)" all match. When a heading contains two template names, the longer match wins; when it is still ambiguous, index both and say so. Single-word names ("audit", "tier", "concurrence") match only when they are the whole heading or the whole part before or after the colon, never inside a longer phrase.

### Scan the headings, not only the first line

Read every heading of each candidate file, not only its title. A file matches a template when:

1. a heading matches a **template name** in the table below (English or French), or
2. it holds at least two of that template's **signature headings**, or
3. a heading matches a **discipline, starting tool or pillar name** (table below), and the section under it is read as that discipline's deliverable.

### One file, several index lines

An old file can group several deliverables: the `product-marketing` skill often wrote one file per pillar, with several templates inside (a Terrain Read and a Buying Table in one Understand file; a Forces Brief followed by a Market Map). Index each template found as its own line, with the file path and the anchor of the heading where it starts (`docs/understand.md#buying-table`). Each line is refreshed on its own, by a delta refresh ([project.md](project.md)).

### Template names and signature headings

Matched after normalisation, so case, accents and the space before the colon do not matter.

| Template name (English, French) | Signature headings (two are enough) | Template in rocket 4 |
|---|---|---|
| Terrain Read, Lecture du terrain, Market Map, Carte de marche | sizing par segment, forces d'acces, profit pool, maturite, eligible base | terrain-read |
| Forces Brief | what changed, so what, now what, liste de surveillance, watch list | forces-brief |
| Competitive landscape, Competitive analysis, Competitive benchmark, Paysage concurrentiel, Analyse concurrentielle, Benchmark concurrentiel, Veille concurrentielle, Concurrence, Competition | concurrents, competitors, alternatives, forces et faiblesses, strengths and weaknesses, positionnement des concurrents, tarifs des concurrents | the ranked field of `compete`: read as input to battlecard (one card per alternative) |
| Battlecard | ou elle casse, where it breaks, objections et reponses, pieges a questions, si l'alternative est le statu quo | battlecard |
| Win/loss, Win-loss | synthese du trimestre, audit rapide du crm, fiche par deal, guide d'entretien, agregats par alternative | win-loss |
| Buying Table, Table d'achat | trigger, declencheur, champion, blocker, bloqueur, fault line, ligne de faille | buying-table |
| Positioning brief, Brief de positionnement | les cinq mouvements, the five moves, gate de defense, enonce de positionnement, positioning statement | positioning-brief |
| Benefit Ladder, Echelle de benefices | l'echelle, the ladder, en arbre, controles | benefit-ladder |
| Messaging house, Maison de message | le toit, the roof, les piliers, les fondations, lexique, lexicon, pitchs | messaging-house |
| Motion design, Design de la distribution | route by segment, route par segment, count of proofs, plg readiness | motion-design |
| Pricing design, Design du prix, Tarification | value metric, metrique de valeur, packaging, discount governance, gouvernance des remises | pricing-design |
| Offer decision note, Note de decision d'offre | options, blocking prerequisites, prerequis bloquants | offer-decision-note |
| Investment line, Ligne d'investissement, Ligne investment board | enveloppe du trimestre, souscription, underwriting, co-investissement, co-investment, tranches | investment-line |
| Discovery due diligence | risque strategique, confiance par pilier, matrice des experts, tests priorises, appetit de discovery | discovery-due-diligence |
| Launch plan, Plan de lancement | launch brief, tier, phasage, phasing, definition du land, readiness, work-back, go / no-go | launch-plan |
| Feature Bible, Launch bible, Bible de lancement | (an old bible holds content: keep it as the Feature Bible's content and build the structure around it; a file or section named "launch bible" is read as is and called the Feature Bible from now on, said once in the reply) | launch-bible |
| Demand Engine, Moteur de demande | create, capture, runway | demand-engine |
| Value Ladder, Echelle de valeur | activation, path, ascent, gauge, jauge | value-ladder |
| Evidence Loop, Boucle de preuve | measure, settle, reallocate, north star, seuils | evidence-loop |
| Audit, Product Marketing maturity diagnostic, Diagnostic de maturite, Last audit, Dernier audit | maturity score, score de maturite, weakest link, maillon faible, findings by severity, les 12 questions, grille de maturite | an old audit: see "Old audit reports" below |
| RACI, Product Marketing function scorecard, Scorecard de la fonction, Job description, Fiche de poste, Career ladder, Operating Contract | mandat, raison d'etre, matrice, lignes a trancher | Outside rocket 4's scope: kept, indexed as "outside scope, not refreshed" |

### Discipline, starting tool and pillar names

Both older versions kept the discipline and starting tool names in English, also in French files. A heading that names one marks the section under it as that discipline's deliverable, even with no template name:

| Discipline or starting tool named in the heading | Template in rocket 4 |
|---|---|
| Map the Terrain, The Terrain Read | terrain-read |
| Get Ready for a Fight, Reading the Real Competitor | battlecard, or win-loss when the section reads losses |
| Know Who's Paying, The Buying Table | buying-table |
| Own Your Unfair Advantage, The Positioning Build, The Power Audit | positioning-brief, or messaging-house when the section is the message |
| Design Your Distribution, Designing the Motion | motion-design |
| Design Your Revenue, Designing the Price | pricing-design |
| Fund What Moves the Business, The Investment Board | investment-line |
| Orchestrate the Landing, The Landing Plan | launch-plan |
| Build Your Demand Engine | demand-engine |
| Activate, then Expand | value-ladder |
| Close the Feedback Loop | evidence-loop |
| Run the Operating Model, The Operating Contract | Outside rocket 4's scope |

A heading that names a pillar (Understand, Shape, Launch, Grow) marks a pillar file: scan its sub-headings for the templates and disciplines above, one index line each. When a section does not read as a deliverable (notes, a list of ideas), index it as "input, not a deliverable".

### Old audit reports

A 3.x or `product-marketing` audit saved as a file (`pmm/audit.md` and the like) or kept in the "Last audit" block of `PMM.md` is archived, never refreshed or compared: propose to move it to `pmm/<project>/audit-<its date>-maturity.md` (the date from the file, else its modification date), marked "rocket 3.x maturity scale, not comparable with the evidence scale". Batch: leave it in place and index it under that label. Its findings can be read as inputs to "What we know to date"; its scores are never carried over.

## From rocket 3.x

1. **`PMM.md` to schema 3.** Keep the company sections, renamed where needed: "Company and stage" and "Product and offer" become "Company and offer"; "Motion" becomes "Routes to the customer"; "Real alternative and rivals" becomes "Alternatives and rivals"; "Current positioning and promise" becomes "Current positioning and lexicon"; "Metrics on hand" and "Evidence on hand" become "Metrics and evidence on hand". Add "Projects". Every entry keeps its status; an entry with none becomes a hypothesis "inferred from PMM.md 3.x".
2. **A whole-product project.** The project-like sections move to `pmm/whole-product/PROJECT.md`, unless the user names the project they belong to: "Working hypotheses" go to its working hypotheses; "Open questions" to its questions for you; the named people of "Who carries each discipline" to its owners list (the table itself is kept at the end of that file, marked "rocket 3.x, archived").
3. **The last audit.** The "Last audit" block, and any audit report saved as a file, are kept unchanged in `pmm/whole-product/audit-<its date>-maturity.md`, as set in "Old audit reports". The next `rocket audit` scores the evidence from scratch.
4. **Deliverables.** Propose moving each `pmm/<template>.md` into the project it belongs to (by default `pmm/whole-product/`), adding its marker and its index line. Old challenge reports and end-to-end summaries move the same way. Files outside the scope stay where they are.
5. **Commands.** `critique` is now `challenge` (the alias still works). `team`, `hire` and `operate` are gone: organising, measuring and hiring for the PMM function and the company operating model are covered by rocket.pm and Altitude; say so in one line when asked. An end-to-end request is now a project that covers several stages. The audit has one scale, the evidence for the decision, with no quick or standard depth.

## From the product-marketing skill

The older skill carries the same method, in French and driven by natural language. rocket 4 replaces it: it answers in the language of the request and writes French deliverables when the project's language is French, so no second skill is needed.

- Its deliverables are found by the titles, signature headings and discipline names above, French or English, one index line per template found. Refresh each one by a delta refresh in the project, in the project's language; the old file stays as it is.
- Its maturity diagnostics are archived like a 3.x audit: kept, marked as the old scale, not compared.
- Its function deliverables (RACI, function scorecard, job description, career ladder) are outside rocket 4's scope: kept, not refreshed.
- Both skills answer the same requests. Tell the user once that uninstalling `product-marketing` where it is installed avoids two skills competing for the same request; do not do it for them.
