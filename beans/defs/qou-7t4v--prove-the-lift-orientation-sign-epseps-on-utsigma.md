---
# qou-7t4v
$schema: bean/1.0.0
title: Prove the lift orientation sign eps*eps on UT(Sigma_4) in Lean (replaces the liftSign modelling input)
status: completed
type: task
priority: normal
tags:
    - result-completeness
created_at: 2026-12-08T00:30:16Z
updated_at: 2026-12-15T12:47:14Z
parent: qou-8lxd
---

braid-chirality-blind-to-hypercharge-sign and complex-volume-sign-placement (appendix-standard-model) take liftSign := eps*eps (BraidChiralityBlindToHyperchargeSign.lean:39) as a stated modelling input since #13209. Open work: prove the Jacobian sign of the lift (e.g. z -> -conj z in the UT coordinates) so the input becomes a theorem.

2026-12-15: liftSign proved (fibre_factor, fibre_factor_unique, lift_orientation_sign_of_area, no_equivariant_hypercharge_from_lift) over an R-algebra, no Matrix; PR #14658 / issue #14657. Needs independent narrative-Lean agreement review (agreement:stale). Complete on merge.

2026-12-15: PR #14658 merged.
