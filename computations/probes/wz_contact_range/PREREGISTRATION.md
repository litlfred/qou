# Preregistration: can the electroweak mass map supply the W/Z contact range?

Written 2026-12-13 before any code in this directory was run. Bean `qou-7kxf` (contact-range half;
owner card "All three, in that order", third item). Scope (a). Nothing wired, no Derived row.
Measured values appear only in the comparison column, never in a proof or an assertion's premise.

## Setting (taken from the corpus, not redone)

* Catalogue row "Weak" (forces catalogue 2026-12-12): no contact range; reaching the W range with the
  linear strand law range = λ̄_π / k (`StrandPairBondRange`, Conditional) needs k ≈ m_W/m_π ≈ 576.
* Electroweak block: masses from 2P_m(h) = Σ_{j≤m} C(m+j,2j) h^{2j}, W at m = 2, Z at m = 3, H at m = 4
  (`electroweak-higgs-torus-link-triplet`, `WZSlotFromMixing`, PR #14160 `WZMassFromLoop`).
* Contact (Fermi) limit: a mediator of mass M gives range ħ/(Mc); ranges scale as 1/M (textbook).

## Claims (pass/fail fixed now)

1. Exact identity (symbolic in q): [2]_q · 2P_m(q − q⁻¹) = q^{2m+1} + q^{−(2m+1)} for m = 0..40
   (the block already states it; re-checked exactly with sympy rationals in q). So the mass map is
   exponential in the slot index: 2P_{m+s}/2P_m → q^{2s}.
2. Span of the block: 2P_4(h₀)/2P_0(h₀) at the proton-pinned q₀ (computed at 60 dps). Prediction: well
   below 2, so the block's own slots cannot produce a hierarchy anywhere near m_W/m_π.
3. Slot gap that an exponential law would need for a mass ratio R: Δm(R) = smallest s with
   2P_{m+s}/2P_m ≥ R, starting from m = 0, at q₀. Reported for R = m_W/m_π (comparison only) next to
   the linear strand law's k = R. Prediction: Δm ≈ ln R / (2 ln q₀) ≈ 30, far fewer than 576 but still
   not the block's m = 2.
4. Conclusion to report either way: under both laws the W/Z range needs one new input (an absolute
   step, or a slot assignment for the pion), so the contact range stays a Gap. Choosing the pion slot
   so that Δm matches R would be selection against the target and is not done.
