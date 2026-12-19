import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# N44 at cell level: what gluing (N18 per cell) fixes on the closed layers `L_n`

Closed layers `L_n` of the corpus (`FccAlphaClusterSimplicialAndDimensionlessRatiosN44N47F4`)
have exactly four `(t_e, o_e)` edge classes: `(1,0)` (6 edges), `(0,1)` (`12(n-1)`), `(1,1)`
(`12 n (n-1)`) and `(2,2)` (`E_{n-1} = 2(n-1)(2n-3)(n+1)`). No `k = 0` and no `k = 3` edge occurs.
So the layer edge energy is a cubic in `n` whose coefficients are triangular in the four class
shares `s10, s01, s11, s22` (`layerEdgeEnergy_coeffs`).

"Cost additive over independent parts" (N18) read per cell is the corpus' `CellGluing`
(`QOU.Nuclear.EdgeShareGluing`): one factor per present cell, multiplicatively
(`MultCellValuation`), or additively for the share itself (`AddCellValuation`). In either form:

* the balanced class `(1,1)` is the mean of the open class `(0,0)` and the closed class `(2,2)`,
  whatever the tetrahedron/octahedron split (`add_balanced_midpoint`, `mult_balanced_midpoint`);
* on `L_n` the four class shares obey one relation (`add_layer_relation`,
  `mult_layer_relation`), so they carry three numbers, not four;
* with the corpus endpoints (open `z_D`, `[2]_q z_D = q²`; closed mirror `g`, `[2]_q g = 1`)
  the `(1,1)` share is `q·g = q/[2]_q` (multiplicative, `mult_terrace_eq_q_mul_g`) or `q/2`
  (additive, `add_terrace_two_mul`), and the `n²` coefficient of the layer energy is fixed:
  `6 g (2q - 1)` resp. `6 z_D` (`mult_surface_coeff`, `add_surface_coeff`).
* The `K₄` unit share cannot be a cell-class value of a glued rule that is open at `z_D < 1`:
  it forces the tetrahedral factor above `1`, i.e. a cell that raises the share
  (`mult_k4_anchor_raises`, `add_k4_anchor_raises`).

Also: the count-only affine rule anchored at `s₁ = 1`, `s₄ = z` is exactly the corpus' dihedral
closure weighting `α_k = (k-1)/3` (`kOnly_affine_shares`, `kOnly_affine_layer_energy`).

Ring-first (`CommRing`; ordered ring only where a sign is used), division-free, no measured value.
-/

namespace QOU.PreTranscription.T2N44CellGluingLayers

section Ring

variable {R : Type*} [CommRing R]

/-- Edge energy of the closed layer `L_n` with class shares `s10, s01, s11, s22`
(class counts from the corpus: `6`, `12(n-1)`, `12n(n-1)`, `2(n-1)(2n-3)(n+1)`). -/
def layerEdgeEnergy (s10 s01 s11 s22 n : R) : R :=
  6 * s10 + 12 * (n - 1) * s01 + 12 * n * (n - 1) * s11 + 2 * (n - 1) * (2 * n - 3) * (n + 1) * s22

/-- The layer energy is a cubic in `n`; its coefficients are triangular in the class shares:
`n³ ↔ s22`, `n² ↔ s11`, `n ↔ s01`, `1 ↔ s10`. -/
theorem layerEdgeEnergy_coeffs (s10 s01 s11 s22 n : R) :
    layerEdgeEnergy s10 s01 s11 s22 n =
      (4 * s22) * n ^ 3 + (12 * s11 - 6 * s22) * n ^ 2 + (12 * s01 - 12 * s11 - 4 * s22) * n +
        (6 * s10 - 12 * s01 + 6 * s22) := by
  unfold layerEdgeEnergy; ring

/-- At `n = 1` only the six `K₄` edges remain. -/
theorem layerEdgeEnergy_one (s10 s01 s11 s22 : R) :
    layerEdgeEnergy s10 s01 s11 s22 1 = 6 * s10 := by
  unfold layerEdgeEnergy; ring

/-- Additive cell valuation: the share is an open value plus one term per present cell. -/
structure AddCellValuation (s : ℕ → ℕ → R) (c x y : R) : Prop where
  eq : ∀ t o : ℕ, s t o = c + (t : R) * x + (o : R) * y

/-- Multiplicative cell valuation (the corpus' `CellGluing` in exponentiated form). -/
structure MultCellValuation (s : ℕ → ℕ → R) (c u v : R) : Prop where
  eq : ∀ t o : ℕ, s t o = c * u ^ t * v ^ o

variable {s : ℕ → ℕ → R} {c x y u v : R}

theorem add_balanced_midpoint (h : AddCellValuation s c x y) :
    2 * s 1 1 = s 0 0 + s 2 2 := by
  rw [h.eq, h.eq, h.eq]; push_cast; ring

theorem add_layer_relation (h : AddCellValuation s c x y) :
    s 1 0 + s 0 1 + s 2 2 = 3 * s 1 1 := by
  rw [h.eq, h.eq, h.eq, h.eq]; push_cast; ring

theorem mult_balanced_midpoint (h : MultCellValuation s c u v) :
    s 1 1 ^ 2 = s 0 0 * s 2 2 := by
  rw [h.eq, h.eq, h.eq]; ring

theorem mult_layer_relation (h : MultCellValuation s c u v) :
    s 1 0 * s 0 1 * s 2 2 = s 1 1 ^ 3 := by
  rw [h.eq, h.eq, h.eq, h.eq]; ring

theorem mult_k1_product (h : MultCellValuation s c u v) :
    s 1 0 * s 0 1 = s 0 0 * s 1 1 := by
  rw [h.eq, h.eq, h.eq, h.eq]; ring

/-- Under additive gluing the `n²` coefficient of the layer energy is `6 s00`, the open share. -/
theorem add_surface_coeff (h : AddCellValuation s c x y) :
    12 * s 1 1 - 6 * s 2 2 = 6 * s 0 0 := by
  linear_combination 6 * add_balanced_midpoint h

/-- Corpus endpoints: from `[2]_q z = q²` and `[2]_q g = 1`, the open share is `z = q² g`. -/
theorem open_eq_sq_mul_mirror {q two_q z g : R} (hz : two_q * z = q ^ 2) (hg : two_q * g = 1) :
    z = q ^ 2 * g := by
  linear_combination g * hz - z * hg

/-- Additive gluing with the corpus endpoints: the `(1,1)` share is `q/2`. -/
theorem add_terrace_two_mul {q q_inv two_q g : R} (h : AddCellValuation s c x y)
    (hq : q * q_inv = 1) (htwo : two_q = q + q_inv) (hz : two_q * s 0 0 = q ^ 2)
    (hg : two_q * g = 1) (h22 : s 2 2 = g) :
    2 * s 1 1 = q := by
  have hmid := add_balanced_midpoint h
  have hopen := open_eq_sq_mul_mirror hz hg
  rw [hmid, hopen, h22]
  linear_combination q * hg - q * g * htwo - g * hq

end Ring

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
variable {s : ℕ → ℕ → R} {c x y u v : R}

/-- Multiplicative gluing with the corpus endpoints: the positive `(1,1)` share is `q·g`
(`= q/[2]_q`), independent of the tetrahedron/octahedron split. -/
theorem mult_terrace_eq_q_mul_g {q two_q g : R} (h : MultCellValuation s c u v)
    (hz : two_q * s 0 0 = q ^ 2) (hg : two_q * g = 1) (h22 : s 2 2 = g)
    (hpos : 0 < s 1 1) (hqg : 0 < q * g) :
    s 1 1 = q * g := by
  have hsq : s 1 1 ^ 2 = (q * g) ^ 2 := by
    rw [mult_balanced_midpoint h, open_eq_sq_mul_mirror hz hg, h22]; ring
  have hfac : (s 1 1 - q * g) * (s 1 1 + q * g) = 0 := by linear_combination hsq
  rcases mul_eq_zero.mp hfac with h0 | h0
  · linear_combination h0
  · exfalso; linarith

/-- Multiplicative gluing with the corpus endpoints: the `n²` coefficient is `6 g (2q - 1)`. -/
theorem mult_surface_coeff {q two_q g : R} (h : MultCellValuation s c u v)
    (hz : two_q * s 0 0 = q ^ 2) (hg : two_q * g = 1) (h22 : s 2 2 = g)
    (hpos : 0 < s 1 1) (hqg : 0 < q * g) :
    12 * s 1 1 - 6 * s 2 2 = 6 * g * (2 * q - 1) := by
  rw [mult_terrace_eq_q_mul_g h hz hg h22 hpos hqg, h22]; ring

/-- Reading the `K₄` unit share as the value of the class `(1,0)` of a multiplicative glued rule
with open value `0 < s00 < 1` forces the tetrahedral factor above `1`. -/
theorem mult_k4_anchor_raises (h : MultCellValuation s c u v) (hc0 : 0 < s 0 0)
    (hc1 : s 0 0 < 1) (hK4 : s 1 0 = 1) : 1 < u := by
  have e0 : s 0 0 = c := by rw [h.eq]; ring
  have e1 : s 1 0 = c * u := by rw [h.eq]; ring
  rw [e0] at hc0 hc1
  rw [e1] at hK4
  by_contra hu
  push_neg at hu
  have : c * u ≤ c * 1 := mul_le_mul_of_nonneg_left hu hc0.le
  linarith

theorem add_k4_anchor_raises (h : AddCellValuation s c x y) (hc1 : s 0 0 < 1)
    (hK4 : s 1 0 = 1) : 0 < x := by
  have e0 : s 0 0 = c := by rw [h.eq]; push_cast; ring
  have e1 : s 1 0 = c + x := by rw [h.eq]; push_cast; ring
  linarith

end Ordered

section KOnly

variable {R : Type*} [CommRing R]

/-- Count-only affine shares `s k = c + w k` with `s 1 = 1`, `s 4 = z`: all shares are fixed,
`3 s k = 3 + (k - 1)(z - 1)`, i.e. `s k = (1 - α_k) + α_k z` with `3 α_k = k - 1`. -/
theorem kOnly_affine_shares {c w z : R} (h1 : c + w = 1) (h4 : c + 4 * w = z) (k : ℕ) :
    3 * (c + (k : R) * w) = 3 + ((k : R) - 1) * (z - 1) := by
  linear_combination (4 - (k : R)) * h1 + ((k : R) - 1) * h4

theorem kOnly_affine_s0_s2_s3 {c w z : R} (h1 : c + w = 1) (h4 : c + 4 * w = z) :
    3 * c = 4 - z ∧ 3 * (c + 2 * w) = 2 + z ∧ 3 * (c + 3 * w) = 1 + 2 * z := by
  exact ⟨by linear_combination 4 * h1 - h4, by linear_combination 2 * h1 + h4,
    by linear_combination h1 + 2 * h4⟩

/-- Under the count-only affine rule the layer energy is `E_n (1 - α_dih) + E_n α_dih z`:
`3 E = 3 E_n + (z - 1) · 6 (n-1)² (2n+3)`, with `E_n = 2n(2n-1)(n+2)` and the corpus'
`Σ (k_e - 1) = 6 (n-1)² (2n+3)`. -/
theorem kOnly_affine_layer_energy {s1 s2 s4 z n : R} (h1 : s1 = 1) (h2 : 3 * s2 = 2 + z)
    (h4 : s4 = z) :
    3 * layerEdgeEnergy s1 s1 s2 s4 n =
      3 * (2 * n * (2 * n - 1) * (n + 2)) + (z - 1) * (6 * (n - 1) ^ 2 * (2 * n + 3)) := by
  unfold layerEdgeEnergy
  rw [h1, h4]
  linear_combination 12 * n * (n - 1) * h2

end KOnly

end QOU.PreTranscription.T2N44CellGluingLayers

#print axioms QOU.PreTranscription.T2N44CellGluingLayers.layerEdgeEnergy_coeffs
#print axioms QOU.PreTranscription.T2N44CellGluingLayers.add_layer_relation
#print axioms QOU.PreTranscription.T2N44CellGluingLayers.mult_layer_relation
#print axioms QOU.PreTranscription.T2N44CellGluingLayers.add_terrace_two_mul
#print axioms QOU.PreTranscription.T2N44CellGluingLayers.mult_terrace_eq_q_mul_g
#print axioms QOU.PreTranscription.T2N44CellGluingLayers.mult_surface_coeff
#print axioms QOU.PreTranscription.T2N44CellGluingLayers.mult_k4_anchor_raises
#print axioms QOU.PreTranscription.T2N44CellGluingLayers.add_k4_anchor_raises
#print axioms QOU.PreTranscription.T2N44CellGluingLayers.kOnly_affine_shares
#print axioms QOU.PreTranscription.T2N44CellGluingLayers.kOnly_affine_layer_energy
