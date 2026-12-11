import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-!
# Energy lost by the √3 hinge flip of the chiral q-tetrahedron

Two facets of the chiral q-tetrahedron share the hinge `v₁v₂` (conductance `1`). Unfolded flat, the outer corners
`v₀, v₃` and the hinge ends form a parallelogram. The coarse network has conductances `c₀₁ = q⁻¹`, `c₀₂ = q`,
`c₁₂ = 2` (one from each facet), `c₁₃ = q`, `c₂₃ = q⁻¹`.

Refine both facets at their q-barycentres `x₄, x₅` and flip the hinge to `x₄x₅`. The flipped network's cotangent
weights (computed exactly in `computations/probes/facet-q-spiral/flip_energy_exact.py`; the cotangent formula itself
is the input, not formalised here) are listed in `flipEnergy`. The two outer old edges keep the negative weights
`−q⁻¹, −q` of the refinement; the full √3 mesh flips those too (`FacetSqrt3Flip.lean`).

* `flip_energy_drop`: with the interior nodes at their harmonic values `x₄*, x₅*`,
  `E_coarse − E_flip = λ(q) · (φ₁ + φ₂ − φ₀ − φ₃)²`, `λ(q) = 2q² / (q⁴ + 2q³ + q² + 2q + 1) = 2 / (s² − 2)`,
  `s = q + 1 + q⁻¹`. So `λ(1) = 2/7`, and `λ` is invariant under `q ↦ q⁻¹`.
* `flipEnergy_eq_min_add`: `E_flip(x₄, x₅) = E_flip(x₄*, x₅*)` plus a sum of positively weighted squares in
  `x − x*`, so `x*` is the minimiser (the Kron reduction).
* `flip_energy_ge`: for every interior assignment, `E_flip ≥ E_coarse − λ·kink²`, with equality at `x*`.

The kink `φ₁ + φ₂ − φ₀ − φ₃` vanishes exactly on restrictions of affine functions to the parallelogram, so the flip
keeps the energy of affine data and lowers every other datum's energy by `λ·kink²` (Rippa 1990: a flip toward Delaunay
does not raise the Dirichlet energy). Issue #11170, bean `qou-fvb0`.
-/

namespace MathlibExt.Electrical.FacetSqrt3FlipEnergy

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Coarse two-facet energy. -/
def coarseEnergy (q φ₀ φ₁ φ₂ φ₃ : K) : K :=
  q⁻¹ * (φ₀ - φ₁) ^ 2 + q * (φ₀ - φ₂) ^ 2 + 2 * (φ₁ - φ₂) ^ 2 + q * (φ₁ - φ₃) ^ 2 + q⁻¹ * (φ₂ - φ₃) ^ 2

/-- Energy after refining both facets at their q-barycentres `x₄, x₅` and flipping the hinge to `x₄x₅`. -/
def flipEnergy (q φ₀ φ₁ φ₂ φ₃ x₄ x₅ : K) : K :=
  -q⁻¹ * (φ₀ - φ₁) ^ 2 - q * (φ₀ - φ₂) ^ 2 - q * (φ₁ - φ₃) ^ 2 - q⁻¹ * (φ₂ - φ₃) ^ 2
    + 2 * (q ^ 2 + q + 1) / q * (φ₀ - x₄) ^ 2 + 2 * (q + 1) / q ^ 2 * (φ₁ - x₄) ^ 2
    + 2 * q * (q + 1) * (φ₂ - x₄) ^ 2
    + 2 * q * (q + 1) * (φ₁ - x₅) ^ 2 + 2 * (q + 1) / q ^ 2 * (φ₂ - x₅) ^ 2
    + 2 * (q ^ 2 + q + 1) / q * (φ₃ - x₅) ^ 2 + 2 * (x₄ - x₅) ^ 2

/-- The common denominator `q⁴ + 2q³ + q² + 2q + 1 = q² (s² − 2)`. -/
def den (q : K) : K := q ^ 4 + 2 * q ^ 3 + q ^ 2 + 2 * q + 1

/-- The drop constant `λ(q) = 2q² / den q`. -/
def lam (q : K) : K := 2 * q ^ 2 / den q

/-- Harmonic value at `x₄`. -/
def x4s (q φ₀ φ₁ φ₂ φ₃ : K) : K :=
  (φ₀ * (q ^ 5 + 2 * q ^ 4 + 2 * q ^ 3 + 2 * q ^ 2 + q) + φ₁ * (q ^ 4 + q ^ 3 + q ^ 2 + 2 * q + 1)
    + φ₂ * (q ^ 6 + 2 * q ^ 5 + q ^ 4 + q ^ 3 + q ^ 2) + φ₃ * q ^ 3) / ((q ^ 2 + q + 1) * den q)

/-- Harmonic value at `x₅`. -/
def x5s (q φ₀ φ₁ φ₂ φ₃ : K) : K :=
  (φ₀ * q ^ 3 + φ₁ * (q ^ 6 + 2 * q ^ 5 + q ^ 4 + q ^ 3 + q ^ 2) + φ₂ * (q ^ 4 + q ^ 3 + q ^ 2 + 2 * q + 1)
    + φ₃ * (q ^ 5 + 2 * q ^ 4 + 2 * q ^ 3 + 2 * q ^ 2 + q)) / ((q ^ 2 + q + 1) * den q)

lemma den_pos {q : K} (hq : 0 < q) : 0 < den q := by
  unfold den; have := pow_pos hq 2; have := pow_pos hq 3; have := pow_pos hq 4; linarith

lemma lam_pos {q : K} (hq : 0 < q) : 0 < lam q := by
  unfold lam; exact div_pos (by have := pow_pos hq 2; linarith) (den_pos hq)

/-- `λ(q) = 2 / (s² − 2)` with `s = q + 1 + q⁻¹`, and `λ(1) = 2/7`. -/
theorem lam_eq_s {q : K} (hq : 0 < q) :
    lam q = 2 / ((q + 1 + q⁻¹) ^ 2 - 2) := by
  have hq0 : q ≠ 0 := hq.ne'
  have hd : den q ≠ 0 := (den_pos hq).ne'
  have hs : (q + 1 + q⁻¹) ^ 2 - 2 = den q / q ^ 2 := by unfold den; field_simp; ring
  rw [hs, lam]; field_simp

theorem lam_one : lam (1 : K) = 2 / 7 := by unfold lam den; norm_num

/-- `λ(q⁻¹) = λ(q)`. -/
theorem lam_inv {q : K} (hq : 0 < q) : lam q⁻¹ = lam q := by
  have hq0 : q ≠ 0 := hq.ne'
  have hd : den q ≠ 0 := (den_pos hq).ne'
  have hd' : den q⁻¹ ≠ 0 := (den_pos (inv_pos.mpr hq)).ne'
  unfold lam at *; unfold den at *; field_simp; ring

/-- The Kron-reduced flip energy is the coarse energy minus `λ` times the squared kink. -/
theorem flip_energy_drop {q : K} (hq : 0 < q) (φ₀ φ₁ φ₂ φ₃ : K) :
    coarseEnergy q φ₀ φ₁ φ₂ φ₃
      - flipEnergy q φ₀ φ₁ φ₂ φ₃ (x4s q φ₀ φ₁ φ₂ φ₃) (x5s q φ₀ φ₁ φ₂ φ₃)
      = lam q * (φ₁ + φ₂ - φ₀ - φ₃) ^ 2 := by
  have hq0 : q ≠ 0 := hq.ne'
  have hd : den q ≠ 0 := (den_pos hq).ne'
  have h3 : q ^ 2 + q + 1 ≠ 0 := by positivity
  unfold coarseEnergy flipEnergy x4s x5s lam
  unfold den at hd ⊢
  field_simp
  ring

/-- Completing the square: away from `x*` the flip energy grows by a positively weighted sum of squares. -/
theorem flipEnergy_eq_min_add {q : K} (hq : 0 < q) (φ₀ φ₁ φ₂ φ₃ x₄ x₅ : K) :
    flipEnergy q φ₀ φ₁ φ₂ φ₃ x₄ x₅
      = flipEnergy q φ₀ φ₁ φ₂ φ₃ (x4s q φ₀ φ₁ φ₂ φ₃) (x5s q φ₀ φ₁ φ₂ φ₃)
        + (2 * (q ^ 2 + q + 1) / q + 2 * (q + 1) / q ^ 2 + 2 * q * (q + 1)) * (x₄ - x4s q φ₀ φ₁ φ₂ φ₃) ^ 2
        + (2 * (q ^ 2 + q + 1) / q + 2 * (q + 1) / q ^ 2 + 2 * q * (q + 1)) * (x₅ - x5s q φ₀ φ₁ φ₂ φ₃) ^ 2
        + 2 * ((x₄ - x4s q φ₀ φ₁ φ₂ φ₃) - (x₅ - x5s q φ₀ φ₁ φ₂ φ₃)) ^ 2 := by
  have hq0 : q ≠ 0 := hq.ne'
  have hd : den q ≠ 0 := (den_pos hq).ne'
  have h3 : q ^ 2 + q + 1 ≠ 0 := by positivity
  unfold flipEnergy x4s x5s
  unfold den at hd ⊢
  field_simp
  ring

/-- For every interior assignment the flip energy is at least `E_coarse − λ·kink²`, with equality at `x*`:
the Kron-reduced flipped network loses exactly `λ(q)·(φ₁ + φ₂ − φ₀ − φ₃)²`. -/
theorem flip_energy_ge {q : K} (hq : 0 < q) (φ₀ φ₁ φ₂ φ₃ x₄ x₅ : K) :
    coarseEnergy q φ₀ φ₁ φ₂ φ₃ - lam q * (φ₁ + φ₂ - φ₀ - φ₃) ^ 2
      ≤ flipEnergy q φ₀ φ₁ φ₂ φ₃ x₄ x₅ := by
  rw [flipEnergy_eq_min_add hq, ← flip_energy_drop hq]
  have hq2 := pow_pos hq 2
  have hw : 0 < 2 * (q ^ 2 + q + 1) / q + 2 * (q + 1) / q ^ 2 + 2 * q * (q + 1) := by
    have h1 : 0 < 2 * (q ^ 2 + q + 1) / q := div_pos (by linarith) hq
    have h2 : 0 < 2 * (q + 1) / q ^ 2 := div_pos (by linarith) hq2
    have h3 : 0 < 2 * q * (q + 1) := by nlinarith
    linarith
  have a := mul_nonneg hw.le (sq_nonneg (x₄ - x4s q φ₀ φ₁ φ₂ φ₃))
  have b := mul_nonneg hw.le (sq_nonneg (x₅ - x5s q φ₀ φ₁ φ₂ φ₃))
  have c := mul_nonneg (by norm_num : (0 : K) ≤ 2) (sq_nonneg ((x₄ - x4s q φ₀ φ₁ φ₂ φ₃) - (x₅ - x5s q φ₀ φ₁ φ₂ φ₃)))
  linarith

end MathlibExt.Electrical.FacetSqrt3FlipEnergy
