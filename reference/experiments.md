# Experiments: a test built to change a decision

A test exists to change a decision, not to collect a good story. Choose the cheapest credible test of the assumption that is both the most uncertain and the one the money depends on most. A test card has the parts below; on a project it is a plan line, with its owner.

## Before it starts

1. **The decision at stake, and a hypothesis that can fail**: for [segment], [change] should improve [customer outcome], then [money indicator], because [mechanism]. Say what result would refute it.
2. **The comparison**: the baseline, and what the result is compared with. For a randomised test, the unit randomised, the assignment, who is eligible and how exposure could leak between groups. For an observed test, the selection bias and what must be assumed to read a cause.
3. **One primary indicator**: numerator, denominator, when the count starts, the window after which it is mature, the expected direction, and the smallest difference that would change the decision, set by the team. Then the guardrails: quality, churn, complaints, reliability, margin.
4. **The size and the end, decided before the data**: the sample or the precision needed when a figure must be proven, the duration, the rule to stop, and what to do with several readings. A small qualitative pilot cannot prove a gain in conversion; it can show why.
5. **The measure checked before launch**: tracking, identity, exposure ([instrumentation.md](instrumentation.md)). A test on price, eligibility or a regulated outcome is reviewed for privacy and fair treatment first.
6. **The money**: the cost of the test and what the hypothesis would be worth if it holds, both from the team or a source, and the threshold the team authorised. The skill never estimates them.

## Which test for which doubt

| Doubt | Test that helps | What it cannot show |
|---|---|---|
| Is the problem urgent? | Observed workflow, interviews, what is already spent on it | A purchase rate, without a sample |
| Is the promise understood? | Concept test, message interview, a page that measures the click | That anyone will pay |
| Will they pay? | Real offers, paid pilots, controlled price tests | Survey answers are hypothetical; price tests need fairness by segment |
| Can it be built, at what cost? | A technical spike, a sandbox, a supplier's quote | That anyone wants it |
| Do they reach first value? | Usability study, an instrumented experiment | A first click is not first value |
| Do they stay? | Cohorts over time, a held-out group when it is fair | Adopters staying longer is not proof the object kept them |
| Does the route work? | Held-out group, incrementality test, by region or segment | Last-touch attribution is not incrementality |

## The reading

Report the comparison as run, the denominators, the effect, its uncertainty, what looked odd, the guardrails, the money and the limits. Then one choice for a named person: act on it, adjust and test again, test further, or drop the hypothesis. A test without the power to conclude says how uncertain it is, never success or failure. The forecast written before stays visible next to the new one, with why they differ. Close on what changes: an assumption of the case, a message, the product, the offer or where the money goes.
