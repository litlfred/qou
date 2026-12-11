# Preregistration: does the weak-current loop supply the missing strong n–p unit?

Dec 5 2026, thread "Derive n–p flavour ranks and EM term" (beans qou-1j51, qou-tcl1, qou-tcl3).
Committed alone, before the probe is run.

## Question

The strong part of `m_n − m_p` needs about ×1.75 to ×1.94 of the per-state flavour cell
(0.948 MeV; PR #11717, model EM rows). The sector no-go (#11717, `NucleonSectorCountRigidity`)
says no spectral per-state reading of `V³` moves the cell by more than O(h⁴).
The weak-current loop `J = Δ(E)Δ(F)` on `W_p` (`Δ(F)Δ(E)` on `W_n`) of
`docs/audits/2026-12-04-flavour-c1-labelled-trace.md` §11 is not a function of `V³`, and §11
recorded that it doubles C1 at q = 1 (2.0165 at q₀) under the whole-space normalisation.
Nobody has compared it with the strong target under the owner's per-state normalisation.

## Predictions (before running)

* P1. `J` commutes with `V³` on `W_p` and on `W_n` (exact).
* P2. Unnormalised per-state loop functional, (tr_n(K FE V³) − tr_p(K EF V³))/3, divided by
  the per-state C1 (−h·t/3), tends to 2 at q = 1.
* P3. At q₀ with the canonical unit (`m_e/f/(1 − ħ²)`, 8.8944 m_e), the unnormalised loop cell is
  about 1.91 MeV.
* P4. The unnormalised loop functional is not a state: it gives `1_W` the value
  `(3 + [3])/3`, which is 2 at q = 1. So it breaks the per-state premise of
  `def:sector-labelled-mass` (owner card, PR #11699).
* P5. The unital (normalised) loop state `tr(J·)/tr J` gives a cell inside the sector no-go window
  [0.9474, 0.9502] MeV.

## Verdict rule (fixed now)

Whatever P3 gives, the loop is **not adoptable as the strong unit** if P4 holds: a functional
that fails unitality is a unit change by `tr J / dim W`, and choosing it because it lands is
selection against the target. The literature operator for the strong n–p shift is the
isovector **scalar** charge `g_S^{u−d}` (≈ 1, lattice), while §11/§12 tie the loop to the
**axial** structure (`g_A`). A P3 within 5 % of a target is reported as a near-hit with its
look-elsewhere count, not as a result.
