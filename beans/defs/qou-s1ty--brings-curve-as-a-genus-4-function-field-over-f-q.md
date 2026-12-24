---
# qou-s1ty
$schema: bean/1.0.0
title: Bring's curve as a genus-4 function field over F_q in Lean
status: completed
type: task
priority: normal
tags:
created_at: 2026-12-22T23:26:27Z
updated_at: 2026-12-24T00:52:22Z
parent: qou-pcit
blocking:
    - qou-8e6n
---

Lean files K1-K11 with K-README.md in the project folder weil-riemann-roch/ (not in qou yet; port needs an owner card).

Proved, no sorry, standard axioms: for every field k with 10 nonzero there is a function field F generated over k by the ratios of a solution of e1 = e2 = e3 = 0 in P^4, finite separable over k(x), with genus k F = 4 and constant field k; genus 4 holds for every separating coordinate; the field is unique up to isomorphism. For finite k its zeta function is a LocalQZetaFunction, and IsWeilZeta follows from OneFieldLowerBound (still an input).

## Done when
- [x] genus 4 in Lean for every characteristic except 2 and 5
- [ ] ported into qou after the owner's card
- [ ] OneFieldLowerBound discharged, so IsWeilZeta is unconditional



## 2026-12-22 23:5xZ
K12-K14: genus over subconstants; K(s) has genus 0; characteristic 5 gives k(s), characteristic 2 gives k(omega)(s); IsBring.genus_eq_four_iff: genus 4 iff 10 nonzero. IsWeilZeta for Bring's curve now needs only PlacesDecidable (W9).

2026-12-24, reread against main 6dec31ca1a8 (thread "Clear the stabilization platform chores"): the work recorded above is on main, so nothing here waits for a pull request. BringGenus and CurveRH/BringZeta are on main and OneFieldLowerBound is a theorem (CurveRH/Main.lean). Next: check that the genus-4 statement itself (K1-K14 in weil-riemann-roch) was ported; if so, close this item.

2026-12-24: checked: QOU/MathlibExt/BringGenus/Genus.lean proves IsBring.genus_eq (genus 4, constants k) on main, so all three conditions are met. Closed.
