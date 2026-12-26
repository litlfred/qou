import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
# QOU.Core.ConcaveChordEnvelope — envelopes of a concave function from bracketed point values

Step C2 of the certified H₂⁺ chain (issue 14736, `computations/probes/h2plus/certify_c2_envelope.py`)
turns proved intervals for `h(R) = R² E_el(R)` at grid points into bounds between them. It uses
two facts, both proved here over an ordered commutative ring with no division:

* `chordConcave_inf'_affine` — a minimum of finitely many affine functions `s ↦ T i + s · V i`
  is concave. For H₂⁺, dilating the electron coordinates by `s` turns `H(sR)` into
  `s⁻² T + s⁻¹ V_R`, so `s² E_el(sR) = min_ψ (⟨T⟩ + s ⟨V_R⟩)`; on a finite trial space this is
  exactly the minimum here, and the general case is its infimum.
* the chord lemmas: below a concave function lies the chord through lower bounds at the cell
  ends (`chord_lower`), and above it lies a neighbouring chord extended into the cell, built
  from an upper bound at the near end and a lower bound at the far end
  (`extended_chord_upper_right`, `extended_chord_upper_left`).

Concavity is used in its three-point, division-free form `ChordConcave`.

## Results (no axiom, no `sorry`)
-/

namespace QOU.Core.ConcaveChordEnvelope

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Three-point concavity without division: for `a < m < x`,
`(x − m) h a + (m − a) h x ≤ (x − a) h m`. -/
def ChordConcave (h : R → R) : Prop :=
  ∀ a m x : R, a < m → m < x → (x - m) * h a + (m - a) * h x ≤ (x - a) * h m

/-- A minimum of finitely many affine functions is concave. -/
theorem chordConcave_inf'_affine {ι : Type*} (S : Finset ι) (hS : S.Nonempty) (T V : ι → R) :
    ChordConcave (fun s => S.inf' hS (fun i => T i + s * V i)) := by
  intro a m x ham hmx
  obtain ⟨j, hj, hjm⟩ := S.exists_mem_eq_inf' hS (fun i => T i + m * V i)
  simp only
  rw [hjm]
  have ha : S.inf' hS (fun i => T i + a * V i) ≤ T j + a * V j := Finset.inf'_le _ hj
  have hx : S.inf' hS (fun i => T i + x * V i) ≤ T j + x * V j := Finset.inf'_le _ hj
  have h1 := mul_le_mul_of_nonneg_left ha (sub_nonneg.mpr hmx.le)
  have h2 := mul_le_mul_of_nonneg_left hx (sub_nonneg.mpr ham.le)
  nlinarith [h1, h2]

variable {h : R → R}

/-- **Chord below.** On a cell `a < x < b`, the chord through lower bounds `la ≤ h a`,
`lb ≤ h b` lies below `h`: `(b − x) la + (x − a) lb ≤ (b − a) h x`. -/
theorem chord_lower (hc : ChordConcave h) {a x b la lb : R} (hax : a < x) (hxb : x < b)
    (hla : la ≤ h a) (hlb : lb ≤ h b) :
    (b - x) * la + (x - a) * lb ≤ (b - a) * h x := by
  have := hc a x b hax hxb
  nlinarith [mul_le_mul_of_nonneg_left hla (sub_nonneg.mpr hxb.le),
    mul_le_mul_of_nonneg_left hlb (sub_nonneg.mpr hax.le)]

/-- **Left chord extended to the right.** For `a < b < x`, with `h a ≥ la` and `h b ≤ ub`:
`(b − a) h x ≤ (x − a) ub − (x − b) la`. -/
theorem extended_chord_upper_right (hc : ChordConcave h) {a b x la ub : R} (hab : a < b)
    (hbx : b < x) (hla : la ≤ h a) (hub : h b ≤ ub) :
    (b - a) * h x ≤ (x - a) * ub - (x - b) * la := by
  have := hc a b x hab hbx
  nlinarith [mul_le_mul_of_nonneg_left hla (sub_nonneg.mpr hbx.le),
    mul_le_mul_of_nonneg_left hub (sub_nonneg.mpr (hab.trans hbx).le)]

/-- **Right chord extended to the left.** For `x < a < b`, with `h a ≤ ua` and `h b ≥ lb`:
`(b − a) h x ≤ (b − x) ua − (a − x) lb`. -/
theorem extended_chord_upper_left (hc : ChordConcave h) {x a b ua lb : R} (hxa : x < a)
    (hab : a < b) (hua : h a ≤ ua) (hlb : lb ≤ h b) :
    (b - a) * h x ≤ (b - x) * ua - (a - x) * lb := by
  have := hc x a b hxa hab
  nlinarith [mul_le_mul_of_nonneg_left hlb (sub_nonneg.mpr hxa.le),
    mul_le_mul_of_nonneg_left hua (sub_nonneg.mpr (hxa.trans hab).le)]

end QOU.Core.ConcaveChordEnvelope
