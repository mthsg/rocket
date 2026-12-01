# Pricing design: self-service rescheduling in Pro
<!-- rocket:template pricing-design -->

Narrow pass for a feature: the question is its place in the offer. No price change is proposed (slotwise-context.md), and the business case was decided on that basis (decision:w5hn).

- Owner of the pricing decision (revenue owner): not named (`question:s7bm`); PMM feeds it
- Date, decision at stake: 2026-12-01; place in the offer and entitlements, at the offer gate
- Real alternative and price ceiling: the phone call to the dispatcher; ceiling unknown, dispatcher time is not measured

## 1. Value metric

No new value metric: Pro's existing metric is kept. Not documented in `PMM.md`.

## 2. Model

- Access: included in Pro, opt-in per account, at no extra charge.
- Delivery cost per customer tracked from day one: required. SlotLink charges per use, so each account that opts in costs Slotwise something; Finance's 70% contribution already includes those charges (Marc Petit), but only if usage per account stays within what Finance assumed. Per-account metering of SlotLink calls is a commercial requirement.
- Guardrail: if SlotLink usage on one account exceeds what the 70% assumes, the revenue owner decides (fair-use limit, or move to an add-on). Not set.

## 3. Packaging

Placement options, read on the same criteria:

| Option | Short-term revenue | Medium-term revenue | Main risk | Fits the case decided? |
|---|---|---|---|---|
| Included in Pro, opt-in (recommended) | New wins only, €0 to €15,120 contribution year one | Wins and possibly retention | Usage cost per account unbounded | Yes: the case is built on new Pro wins |
| Paid add-on to Pro | Add-on revenue from existing accounts, unknown | Expansion | No willingness-to-pay evidence; weakens the deal argument against the competitor; reopens the case | No: a different case |
| Included in all plans | None | Unknown | SlotLink charges spread over accounts outside the case; cannibalises Pro's difference | No |

Entitlements: Pro only; off by default, turned on by the account admin. Other plans: not entitled.

Price points: not applicable, no price is set.

## 4. Governance

- Discount rules: no new rule; the capability is never discounted or given as a concession outside Pro.
- Launch offer: none.
- Migration: existing Pro accounts get it at no change; nothing to grandfather.
- The add-on option is kept as the fallback if attribution fails at the go / no-go and usage proves valuable to existing accounts.

## 5. Price test plan

None: no price to test. The sales test reads deal outcomes, not willingness to pay.

## 6. Alignment check

Not run.

## 7. Decision and measure

- Decision: place in the offer recommended at the offer gate; signature of price and entitlements by the revenue owner, not named.
- Measure: SlotLink usage per opted-in account against Finance's assumption; new wins in eligible deals.

## Partner-paid revenue

Not applicable: SlotLink does not set the customer's price; it charges Slotwise per use.

## Blind spots and open questions

- SlotLink's per-use rate and how much usage Finance assumed per account: not in the files.
- No revenue owner to sign.

## Changes

| Date | What changed | Evidence behind it |
|---|---|---|
| 2026-12-01 | First version, at the offer gate | decision:w5hn, decision:p4tw, Finance drivers |
