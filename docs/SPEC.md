# Project Specification

> Fill in before writing any analysis code. The spec is the contract; the
> notebooks are the implementation. If the spec and the code disagree,
> the spec is wrong — update it and record the date.

## Header

- **Project:** _(short name — same as repo)_
- **Owner:** _(your name + email)_
- **Stakeholder / reviewer:** _(who consumes the deliverable)_
- **Deadline:** _(YYYY-MM-DD)_
- **Status:** draft | active build | frozen

## Question

One sentence. Avoid hedging. The question should map 1:1 to a single
quantitative result a stakeholder can act on.

> e.g. _"What is the population-weighted distance to the nearest abortion
> facility for victims of intimate-partner homicide, by census division
> and year, 2009–2022?"_

## Deliverable

What artifact ships, in what file format, to whom.

> e.g. _`reports/2026-MM-DD_<name>.xlsx`, emailed to <stakeholder>._

## Inputs (read-only)

List every upstream dataset with its **absolute path or URL**, its
**owner**, and **what columns this project depends on**.

| Source | Path | Owner | Used columns |
|---|---|---|---|
|   |   |   |   |

## Outputs

| File | Purpose | Audience |
|---|---|---|
| `reports/...` | Final deliverable | _stakeholder_ |
| `data/derived/...` | Reusable analytic panel | future-self |
| `output/figures/...` | Manuscript figures | _stakeholder_ |
| `output/tables/...` | Manuscript tables | _stakeholder_ |

## Method (≤ 1 page)

1. Joins and key definitions
2. Primary outcome (numerator + denominator)
3. Inferential procedure(s)
4. Multiple-testing / sensitivity policy

## Decision log

Append rows. Never edit history.

| Date | Decision | Rationale | Reviewed with |
|---|---|---|---|
| YYYY-MM-DD |   |   |   |

## Open questions

- [ ] _(non-blocking question)_
- [ ] _(question awaiting stakeholder response)_
