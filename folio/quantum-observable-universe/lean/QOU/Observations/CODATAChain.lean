import QOU.MassTheory.ArchimedeanMassFormula
import QOU.MassTheory.MassDerivation
import QOU.BraidsAndKnots.KnotRegistry
import QOU.Observations.Calculations
import QOU.MassTheory.HadronicMass
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# QOU.CODATAChain — End-to-End: QOU Theory → CODATA Observables

This module constructs the complete proved chain from the QOU categorical
framework to agreement with NIST CODATA 2022 experimental values.

## Dependency structure

```
ArchimedeanMassFormula          (conj: two evaluation hypotheses)
  ├─ extends TopologicalMassDecomposition   (proved: Torsion.lean)
  │
  ▼  mass_eq_vol_div_h_q_sq    (proved: algebra)
  │
TopologicalMassFormula          (constructed from ArchimedeanMassFormula)
  │
  ▼  + KnotRegistry ansatz      (data: muon = figure-eight knot 4₁)
  │
MassDerivation constants        (Vol(4₁); mass ratio R symbolic)
  │
  ▼  derive_substrate_q         (proved: algebra, symbolic in R)
  │
q = 1/(1 − v), v² = Vol(4₁)/R  (evaluation at CODATA R in prose)
  │
  ×  (the former CODATA-pinned nucleon rows held by construction and were
     removed; see QOU.MassTheory.PairSkeinNucleon for what the pair Skein
     formula determines)
```

## What is assumed vs proved

| Layer | Status | Justification |
|-------|--------|---------------|
| TopologicalMassDecomposition | **Proved** | Structure fields + decomposition identity |
| ArchimedeanMassFormula.baseline_eq_volume | **Hypothesis** | Chern–Simons/Volume correspondence |
| ArchimedeanMassFormula.exceptional_sum_eq | **Hypothesis** | Dilogarithm evaluation |
| mass = Vol(K)/ℏ_q² | **Proved** | From hypotheses by field_simp; ring |
| Knot–particle identification | **Ansatz** (data) | KnotRegistry declares muon = 4₁ |
| q = 1/(1 − v), v² = Vol/R | **Proved** | Algebra, symbolic in R; CODATA evaluation in prose |
| CODATA-pinned table | **By construction** | values are defined from the CODATA constants they are compared with; not a prediction |

## References

- [codata2022] https://physics.nist.gov/cuu/Constants/
- [turaev2010] https://doi.org/10.1515/9783110221831
-/


open QOU.Torsion QOU.MassDerivation QOU.KnotRegistry
open QOU.Calculations QOU.HadronicMass

namespace QOU.CODATAChain

/-! ## §1 From ArchimedeanMassFormula to TopologicalMassFormula

Given an `ArchimedeanMassFormula` instance (which bundles the two
evaluation hypotheses on top of the proved decomposition), we construct
a `TopologicalMassFormula` — the interface consumed by the numerical
calculation chain. -/

/-- Construct a `TopologicalMassFormula` from any `ArchimedeanMassFormula`.

    This is the key bridge: the categorical decomposition theorem
    (with its two evaluation hypotheses) produces the closed-form
    formula that the numerical chain requires. -/
noncomputable def toTopologicalMassFormula {M : Type*}
    (amf : ArchimedeanMassFormula M) : TopologicalMassFormula where
  mass := amf.totalMass
  vol := amf.knotVolume
  h_q := amf.h_q
  h_q_ne_zero := amf.h_q_ne_zero
  vol_pos := amf.knotVolume_pos
  mass_eq := amf.mass_eq_vol_div_h_q_sq

/-- The constructed `TopologicalMassFormula` recovers the original mass. -/
theorem toTopologicalMassFormula_mass {M : Type*}
    (amf : ArchimedeanMassFormula M) :
    (toTopologicalMassFormula amf).mass = amf.totalMass :=
  rfl

/-- The constructed formula uses the knot volume as its volume parameter. -/
theorem toTopologicalMassFormula_vol {M : Type*}
    (amf : ArchimedeanMassFormula M) :
    (toTopologicalMassFormula amf).vol = amf.knotVolume :=
  rfl

/-! ## §2 Muon mass ratio from the ansatz

The knot registry identifies the muon with the figure-eight knot (4₁).
This is *data* (an ansatz), not a proved theorem.  We use it to
instantiate the mass formula for the muon–electron ratio. -/

/-- **Mass ratio theorem (muon/electron).**

    Given an `ArchimedeanMassFormula` whose knot volume equals
    `Vol(4₁)` (the figure-eight knot — the muon ansatz), the
    mass ratio `m_μ / m_e` equals `Vol(4₁) / ℏ_q²`.

    The denominator `m_e` is the electron mass, the unit of the
    ratio (set to 1). -/
theorem mass_ratio_from_ansatz {M : Type*}
    (amf : ArchimedeanMassFormula M)
    (h_vol : amf.knotVolume = vol_figure_eight) :
    amf.totalMass = vol_figure_eight / amf.h_q ^ 2 := by
  rw [amf.mass_eq_vol_div_h_q_sq, h_vol]

/-! ## §3 Substrate parameter derivation

The `Calculations` module already proves that from `Vol(4₁)` and the
mass ratio `R`, we recover `q = 1/(1 − v)` with `v² = Vol(4₁)/R`.  Here we show the
`ArchimedeanMassFormula` is consistent with that derivation. -/

/-- The `ArchimedeanMassFormula` h_q definition is consistent with
    `MassDerivation.quantum_planck`, via the `h_q_def` constraint. -/
theorem h_q_eq_quantum_planck {M : Type*}
    (amf : ArchimedeanMassFormula M) :
    amf.h_q = 1 - 1 / amf.q := amf.h_q_def

/- The former `Real.sqrt` restatement `substrate_from_archimedean_formula` (a CODATA window)
   is archived in fsh-guts, `retired-lean/mass-derivation-2026-12-11/`. -/

/-! ## §4 Terminal Resolution: the complete chain

Restate the terminal resolution theorem, making explicit that it
sits at the end of a chain starting from the `ArchimedeanMassFormula`. -/

/-- **End-to-end theorem**, symbolic in the mass ratio: any substrate parameter `q > 1` and
    nonzero ratio `R` satisfying the CAL-2 figure-eight mass ratio equation
    `R = Vol(4₁) / ℏ_q²` give `q = 1 / (1 - v)` with `0 < v < 1` and `v² = Vol(4₁) / R`
    (`Calculations.full_derivation_chain_of_mass_eq`). The evaluation at CODATA `m_μ / m_e`
    (`q ≈ 1.10998`) is prose; the window `|q - 1.1097| < 0.001` is archived in fsh-guts
    (owner card 2026-12-11, "Restate symbolic, retire windows").

    This theorem used to also carry four CODATA nucleon rows. Those held by
    construction (the values were defined as the CODATA constants) and were
    removed (owner decision, PR #8897). See `QOU.MassTheory.PairSkeinNucleon`
    for what the pair Skein formula actually determines. -/
theorem end_to_end (q R : ℝ) (hq : q > 1) (hR : R ≠ 0)
    (heq : R = figureEightEntry.volume.value / (quantum_planck q) ^ 2) :
    ∃ v : ℝ, 0 < v ∧ v < 1 ∧ v ^ 2 = figureEightEntry.volume.value / R ∧ q = 1 / (1 - v) :=
  full_derivation_chain_of_mass_eq q R hq hR heq

/-! ## §5 Dependency audit

The theorems in this file depend on:

### Proved (no sorry, no axiom)
- `ArchimedeanMassFormula.mass_eq_vol_div_h_q_sq` — algebra
- `ArchimedeanMassFormula.h_q_ne_zero` — arithmetic
- `ArchimedeanMassFormula.mass_pos` — positivity
- `Calculations.full_derivation_chain_of_mass_eq` — algebra, symbolic in `R`
- All bridge theorems in §1–§2 — rfl / rw

### Conjectured (hypotheses in ArchimedeanMassFormula)
- `baseline_eq_volume` — Chern–Simons/Volume for hyperbolic knots
- `exceptional_sum_eq` — Dilogarithm evaluation in Briggs–Klein coords

### Ansatz (data, not axiom)
- `KnotRegistry.figureEightEntry` — muon = figure-eight (4₁)
- Electron: σ₀σ₁σ₀ ∈ B₃ with Hopf-link closure (owner ruling, see
  `docs/coordination/owner-rulings.md`); the trefoil entry
  `KnotRegistry.trefoilEntry` is the kept backup. No theorem in this file
  uses either: `m_e` enters only as the unit of the ratio.
- `KnotRegistry.borromeanRingsEntry` — nucleon = Borromean (6₂³)

### Removed (owner decision, PR #8917)

The two pair-Skein agreement bounds that once sat here were removed with the
other model-vs-CODATA comparisons. Their side hypothesis
(`|q^{1/2} + q^{-1/2} − 2.00228| < 1e-4`) is false by about 4× at the substrate; that
evaluation is prose in `HadronicMassData` (its decimal-`q` lemma is archived in fsh-guts,
`retired-lean/hadronic-mass-data-2026-12-11/`). Nothing in this file used them.
-/

end QOU.CODATAChain
