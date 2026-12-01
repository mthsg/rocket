# Context profiles: the passes that change with the context

The method is the same everywhere; what a senior PMM checks is not. `init` records the context profile in `PROJECT.md` (ownership, revenue, customer, route; mixed answers allowed, one line per part). Every command that reads a profile line below runs its pass, in addition to its own reference. A pass that does not apply is skipped without a word. The skill states the questions; the numbers come from the team, the company's documents or sourced facts.

## App stores in the route (mobile)

- **Net revenue.** Revenue sold through an app store is counted net of the store's fee, with the fee rate and its source; a figure left gross says so. Applies to the worth-it test, `price` and `invest`.
- **Platform rules.** What the stores allow for this object: in-app purchase obligations or exemptions, rules for apps that move money, health or personal data, subscription and trial mechanics, refund handling, review delays. Read in the constraints of the business case gate and in `price` and `launch`.
- **Store signals.** Store search, ratings and reviews are a source for `triage`, `market` and `loop`: what users ask for and complain about, in their words.
- **Pricing mechanics.** Monthly and annual subscriptions, introductory offers and trials are set by the store's mechanics; an annual discount is a pricing design choice read against churn, not a sales discount to cap.

## Consumers (B2C)

- **The buying unit** is the individual or the household, not a committee: who decides, who pays, who uses, who influences (partner, parent, friends, a prescriber), and the moment of decision. `buyers` fills the seats that exist and drops the others; the Buying Table's committee grid is replaced by that unit.
- **Trust** is often the first barrier: with money, health, children or personal data, read what makes the person trust or refuse (brand, regulation, guarantees, peers) before reading features.
- **Measures change**: no deal size or win rate; use conversion, trial to paid, churn, retention by cohort, lifetime value, reviews. `compete` reads the field in switching and in what people do instead, not in deals lost.
- **Distribution** is chosen from acquisition cost and virality (store search, referral, content, paid social, partnerships), not from contract value bands.

## A product or service held by a partner

When a third party holds the product, the money, the data or the licence (a partner bank, an insurer, a marketplace seller, a white-label provider):

- **Who owns the customer**: whose customer it is contractually and in the customer's mind, who holds the data, who talks to the customer, what happens to the customer if the partnership ends. In the path gate's build, buy or partner comparison this is a must-have criterion, read before the others.
- **Partner-paid revenue**: the base of the share (volume, margin, fee per account), who sets the price the customer pays, what moves it (a rate change, a renegotiation), the minimum and the exit terms. The partner's own revenue is never counted as ours. `price` runs this pass instead of designing a price the partner sets.
- **Dependency** is read in the business case gate's risks and in `compare`: what the partner controls, whether it could serve our customers without us, what we keep if it leaves.

## Regulated products and claims

When the object touches money held or moved for customers, credit, insurance, investment, health, data about minors, or any licensed activity (personal data in general: below):

- **Who holds the licence** and who does what under it (holds the funds, moves them, advises, sells). Read in the business case gate's constraints, with the source of each answer (counsel, regulator text, partner's licence).
- **Regulated claims**: what the message may and may not say (rate display, risk warnings, guarantees, comparisons, words reserved by law). `position`, `message` and `launch` check them; a claim not cleared by counsel is not written as final.
- **Duties to the customer**: suitability or advice duties, disclosures, cooling-off periods, complaints handling, by country. Read in `launch`'s readiness.

## Personal data

When the object collects, shows or keeps data about people (customers, their own customers, people who appear in content):

- **At the business case**, in its constraints: the legal basis, whose data it is, and whether people who are not customers are concerned; each answer with its source (counsel, the data protection owner).
- **At readiness**: the notice shown to people, how long data is kept and who set it, how it is deleted and on whose request, access rights; the Data and Legal lines of the readiness table carry the evidence.
- **At each first reading and at the review**: requests to delete or to access, and complaints, read as their own line, not as support tickets.

## Usage, commission and platform revenue

What to measure for each revenue model, and the pair of indicators to choose: [business-models.md](business-models.md).


- **Usage-based**: the value metric and its predictability for the customer; the worth-it test reads volume ranges, not seats.
- **Commission or revenue share**: the take rate and who sets it; counted as acquisition on customers new to the company, as expansion on existing ones (see [case.md](case.md)).
- **Two-sided platforms**: two buying units and two field reads, one per side, and the side that must come first.
