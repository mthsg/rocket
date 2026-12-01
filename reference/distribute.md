# distribute: Design Your Distribution (discipline 05)

"The best product loses to the best distributed one." Design how the product reaches the customer with as much care as the product. The motion (self-serve, inside sales, field, channel, embedded, API) sets the cost to acquire a customer, the cost to serve, payback and reach, before a single price line is written. The same product can be a healthy business with one motion and underwater with another. Choose the one the contract value can pay for.

## Run it when

Payback is long or unknown, the motion was inherited from the first sales hire, a partner or marketplace route is considered, a free plan or product-led motion is discussed, a dominant platform threatens to bundle a "good enough" version, or the audit scored 05 at 0 or 1.

## Context needed

From PMM.md: motion, segments, prices, metrics on hand (contract value, gross margin, acquisition cost, payback by segment). If missing (in Assist, assume and name; in Decision, ask after the provisional assessment), the request: annual contract value and gross margin by segment and how deals close today. Without those, the passes produce the questions to answer, labelled as such.

## Reflex question

On a project, ask the question of the stage the project stands at ([journey.md](journey.md)). On a topic worked alone, ask: which decision does this serve, who takes it, and what evidence does it rest on?

## The starting tool: Designing the Motion

### 1. Read the imposed economics, by segment, with no average

Averages flatter. Per segment: annual contract value, gross margin, fully loaded acquisition cost, margin-adjusted payback (acquisition cost divided by revenue per account multiplied by gross margin). The constraint does not bend: at a healthy margin and a twelve-month payback target, acquisition cost should not exceed about 80 % of annual contract value (a rule derived in rocket.pm practice, not a statistic). Above the ceiling, the answer is not "sell harder": change the motion or raise the price.

Cost above the ceiling can be a legitimate investment if someone has dated the return path below the ceiling and written down the retention it assumes; otherwise you have turned your acquisition strategy into a retention bet nobody accepted. The arithmetic did not constrain the strategy. The arithmetic was the strategy. Every segment beyond eighteen months of payback has a named owner and a date to get back under the threshold.

### 2. Fit the buying mode, not just the price

Indicative bands by annual value: self-serve under 10,000; inside sales from 10,000 to 50,000; field beyond 100,000. Between 50,000 and 100,000 is the awkward middle: two human motions exist and neither fits. Around 12,000 is a hard zone: too expensive for pure self-serve, too small to pay humans. These are practitioner conventions, to adapt.

Two correctors: time to value (value in minutes, self-serve works; 90 days of integration, you need humans even at a low price) and the buying table (a committee of five with security, procurement and finance stays a committee, whatever the contract value).

Then name one primary motion per segment, and at most one secondary, chosen from the price and the complexity of the purchase, not from habit. Each motion is judged on its own main metric:

| Motion | Fits when | Main metric |
|---|---|---|
| Self-serve in the product | Low price, the user is the buyer, value visible in minutes | Trial or free-to-paid conversion |
| Product-led with sales assist | Mid price, usage reveals intent | Close rate on product-qualified leads |
| Inside or field sales | High price, several seats at the table, a contract to change | Win rate against the alternative, deal size, cycle |
| CS-led expansion | A feature or offer for existing customers, sold at renewal or account review | Attach rate on the installed base |
| Partner, channel or marketplace | Someone else owns the relationship or the complementary product | Partner-sourced revenue, net of the margin given up |

For a feature, the installed base is often the first segment and CS the primary motion; the expansion mechanics belong to `expand`. Each segment's plan also names its entry offer (trial, free plan, pilot, add-on, tier), set with `price`.

### 3. Light before heavy: be the rails, not the train

Before hiring a sales army, try in this order: marketplace (the customer's already committed cloud budget), partner or channel (who already owns trust and deployment, against a share of margin), integration into a host platform, API (documentation replaces the pitch, the free tier the demo, usage the annual negotiation, the developer becomes the champion), prescriber; and only then direct headcount, for the deals nothing lighter reaches.

Go through a partner if deals close faster there and the margin given up stays below the direct acquisition cost; name the three costs (margin, customer relationship, channel conflict). Low-touch still means some touch: you avoid owning expensive delivery you could rent, not humans. The prescriber does not transfer: the question is which door the company already stands beside; copying a rival's channel is an expensive way to find out you were not invited. What crosses a border is the method (the sequence, the questions to ask first, the mistakes already paid for), not the channel.

### 4. Stress-test the bundle, every quarter

If a dominant player bundled a "good enough" version free tomorrow into a suite your customers already buy, would your motion and economics survive? Who defends you at the table when IT sees one vendor fewer and finance a line to cut? You cannot out-discount free. Three counters: openness and interoperability, depth on a neglected segment, embedding where the bundle does not reach. The counter loses if it starts after the bundle arrives.

Reassess the motion when contract value changes band, margin moves materially, payback crosses a set threshold, or a bundler arrives. Model when a channel saturates and prepare the next motion before the current one stalls. Reading markers (see sources): magic number, payback by contract size, gross margin by delivery mode.

## PMM's role in distribution

Message and conversion triggers by channel, discovery journeys, a value proposition specific to prescribers and partners, a doctrine towards prescribers (feed their mission or bypass it), and equipping a network: if you do not equip your channel, it invents your positioning. Channel economics (commissions, revenue shares) usually belong to the revenue team and finance; the PMM is consulted. Distribution requirements (self-serve onboarding, partner APIs, admin features) are product work with a return, not distractions.

## Option: product-led readiness

When the question is "should we go product-led?", score seven axes from 0 to 5 (total out of 35). Adding a free plan doesn't make you product-led: a sales model with a free wrapper is still a sales model. Product-led is a go-to-market strategy that engages every team and often combines with assisted sales.

| Axis | What to look at | Indicative scale | If under 3 |
|---|---|---|---|
| 1. Product motion | Is value created without human help? Share of users reaching value in the first session; onboarding length; dedicated flow; tracked drop-offs | Value without help: 1; share reaching value in first session: under 20 % = 0, 20 to 50 % = 1, 51 to 80 % = 2, over 80 % = 3; short onboarding (about a quarter of an hour): +1 | Onboarding teardown, PQL signal map, audit of in-app help |
| 2. Product architecture | Activation per user or per account; access granularity (none, by plan, by feature, by usage); feature flags; monolith or modular | Gating: 1; granularity: 0 to 3; flags: 1; modular: 1 (mixed: 0.5) | Decoupling plan, feature flag pilot |
| 3. Pricing and billing | Model (flat, tiers, usage, credits); upgrade without a seller; billing driven from the product; speed to test a price | Usage or credits: 2; self-serve: 1; in-product billing: 1; price test in under a week: 1 | In-product billing, price experiment backlog |
| 4. Value access | Trial or freemium; time or usage trial; in-product conversion; identified value moment; conversion rate | Free access: 1 (freemium: 2); usage trial: 1; in-product conversion: 1; high conversion: 1 | Reverse trial or discreet free plan pilot |
| 5. Mindset and organisation | Do product teams own activation and retention metrics? Test velocity; growth cadence; PMM embedded in product teams | Ownership: 1; tests per cycle: 0 to 3; cadence: 1; embedded PMM: 1 | A cross-functional growth team |
| 6. Leadership alignment | Is product-led in leadership objectives? Go-to-market, product, data alignment; pilot already run; measurement in place | 1 per yes, plus a judgement on open answers | Leadership education session, or a note justifying a pilot |
| 7. Data and infrastructure | Tracking from activation to revenue; tools; data accessible without an analyst; PQL segmentation and automatic triggering | Tracking: 1; tools: 1; self-serve data: 1; triggered PQLs: 2 | Analytics audit, PQL definition |

The scale bounds are practitioner markers to adapt, not sourced benchmarks. Restitution: total, map by axis, a maturity label that names the imbalance ("motion ready, infrastructure behind"), the three highest-impact fixes tied to ARR, test velocity or retention; reassess every three to six months. Then track PQL and PQA and their win rate, time to first value (median and spread), adoption at day 7 and 30 by segment, upgrades after hitting a limit versus without, depth of use, health score, net retention, share of self-serve revenue.

PMM's role along a product-led funnel: acquisition (positioning, value proposition by persona, use cases by role or vertical); activation (features served through benefits, educational rather than promotional content); retention (engaging in-product actions, in-app channels, reading pre-churn behaviour, feedback loop); revenue (product knowledge to build plans, jobs tied to value, data to spot upsell, content that pushes paid plans); referral (easy sharing, rewards, only once the product has proved its value). Moving to PQLs refocuses Sales on usage-qualified accounts, upsell and cross-sell. Product-led is harder in heavily regulated sectors or with many buyers: the buying table beats the mechanics.

Modelling a transition: start from the current assisted base (costs, headcount, metrics, constraints); price the three-year investment (product and engineering, data, organisation); project acquisition in three scenarios; project revenue (eroding existing base, new product-led customers, expansion); derive adjusted return, ROI, payback and break-even; keep a risk register and a sensitivity analysis; set success criteria at three levels (minimum, target, ambitious). Blended acquisition cost = assisted cost x (1 minus product-led share) + product-led cost x product-led share. Every value in such a model is a hypothesis, labelled as such.

## Cover everything

Walk this list by segment, never as an average; each line is covered, not applicable (say why), or a gap.

| Input or signal | What to look at | What it reveals | Cadence |
|---|---|---|---|
| Unit economics by segment | Annual contract value, gross margin, fully loaded acquisition cost (salaries, tools, commissions, partner shares), margin-adjusted payback | The constraint the motion must fit | Quarterly |
| Funnel by channel | Visits, sign-ups, trials, product-qualified leads, opportunities and wins by source | Where each channel breaks | Monthly |
| Sales capacity and productivity | Ramp time, attainment, cycle by segment, deals per seller, presales load | The real cost of a human touch | Quarterly |
| Time to value and implementation | Onboarding duration, setup steps, services hours per account | Whether humans are needed whatever the price | Quarterly |
| Buying mode | Committee size, procurement and security reviews by segment (from `buyers`) | Whether the motion fits how they buy | Per segment |
| Partner and channel results | Partner-sourced and influenced pipeline, close rate, cycle, margin given up, conflict cases | Whether a rail earns its share | Quarterly |
| Marketplaces | Cloud marketplaces, app stores, integration directories: listing terms, fees, installs, reviews, co-selling programmes | Light rails available, and their cost | Twice a year |
| Host platforms and integrations | Platforms customers already run, usage of your integrations, partner programme terms | An embedding route where trust already exists | Twice a year |
| Prescribers | Referral sources, prescribers' professional rules and incentives | A prescriber route, and the stance to take (feed or bypass) | Quarterly |
| Developer signals | API keys created, docs traffic, developer community activity | Whether an API motion is real | Quarterly |
| Bundling threat | Suites announcing a "good enough" module, their bundle pricing, their event calendar (from `compete`) | The stress test's inputs | Quarterly |
| Rivals' distribution | Their channels, partners, marketplace listings, sales hiring in job postings | Where they reach buyers you do not | Quarterly |
| Installed base | Renewal and account review calendar, accounts that fit the new offer, CS capacity | Whether CS-led expansion can carry it, and when | Per launch |
| Cost to serve | Tickets and CS hours per account, onboarding cost, by segment | The margin side of payback | Quarterly |
| Self-serve readiness | Onboarding completion, upgrades without a seller, in-product billing, the seven product-led axes | Whether a product-led option is real | Every three to six months |
| Geography | Local partners, payment methods, invoicing rules, language support | The channel each country needs | Per market |
| Channel saturation | Acquisition cost and conversion trend by channel | When to prepare the next motion | Quarterly |
| Compensation | How sellers and partners are paid (signature, adoption, margin) | Behaviour the motion will produce | Yearly |

## Data to pull (connectors and files)

If the matching connector or file is available, pull it before asking:
- **CRM**: source, segment, contract value, cycle and seller productivity; partner and referral fields; expansion by segment.
- **Billing or finance files**: gross margin, commissions, partner payouts, cost to serve by segment.
- **Analytics**: the self-serve funnel, product-qualified leads, time to value, upgrades without a seller.
- **Support tool**: tickets per account and per segment, as a cost-to-serve input.
- **Docs and wiki**: partner agreements, sales compensation plans, past channel decisions.
- **Web search**: marketplace listings and fees, partner programmes, rivals' channels and bundle announcements.

A payback figure is settled with finance's own number beside yours: a large gap is itself a finding.

## Deliverable

Fill [templates/motion-design.md](../templates/motion-design.md): economics by segment, band fit, light rails tried, bundle stress test, the plan by segment (primary and secondary motion, main metric, entry offer, owner, target). For the product-led question, add the readiness score above.

## Checks

Count four proofs: band aligned with contract value; payback by segment; a light rail tested before the last hire; the bundle question asked last quarter. Each missing proof is a piece of inherited motion.

Traps: motion inherited from the first sales hire; one motion stretched across every segment, or three run at once with no primary; averaging across segments; a heavy asset grafted on a light core; a rail that delivers access without usage.

## Next command

- The motion implies a different price or packaging: `rocket price`.
- The motion depends on activation without humans: `rocket land`.
- A partner channel needs equipping: `rocket message` (partner kit), then `rocket launch`.
