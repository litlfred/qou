---
# qou-elyc
$schema: bean/1.0.0
title: "Reduced Alexander polynomial of a two-component link is the linking number at t = 1"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-29T04:25:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-pcg3
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21477

Page: organic-chemistry/threading-link-alexander.

## Done when
- [ ] One Lean theorem states the corrected claims.
- [ ] Second reading (signed 2027-01-02 at dead94eb323c); owner card (wording changes); merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at dead94eb323c: `ex:threading-link-alexander` against `threading_link_alexander_every_item`.

Agree, no open clause. Existence and uniqueness of the Conway-normalised polynomial; the formula for `T(2, 2m)`, its two components and linking number `m`;
the relation to `(1 - t)(1 + t^2 + ...)`; the values `1` and `0` at `t = 1`; divisibility, the unique reduced polynomial and its value `lk` for every closed
braid with two components; the four rows of the table. I checked the skein step of the written proof in all four cases, modulo `z^2`.

How it was checked: the theorem compiles here on Lean 4.24 in the version before the port (commit 409ce42ff3) and uses only `propext`,
`Classical.choice`, `Quot.sound`. Its statement is the same at dead94eb323c; I compared the texts. I did not compile the Lean 4.35 version.
The braid groups and the Markov moves moved to the package `MathlibContrib` in the port. I cannot read that repository here, so I did not
compare these definitions.
