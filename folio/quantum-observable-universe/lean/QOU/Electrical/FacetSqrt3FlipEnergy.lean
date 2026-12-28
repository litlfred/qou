import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination
import MathlibExt.RingInversePos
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
* `flip_normal_eqs`: `x₄*, x₅*` solve the normal equations of `E_flip`.
* `flipEnergy_eq_min_add`: `E_flip(x₄, x₅) = E_flip(x₄*, x₅*)` plus a sum of positively weighted squares in
  `x − x*`, so `x*` is the minimiser (the Kron reduction).
* `flip_energy_ge`: for every interior assignment, `E_flip ≥ E_coarse − λ·kink²`, with equality at `x*`.

The kink `φ₁ + φ₂ − φ₀ − φ₃` vanishes exactly on restrictions of affine functions to the parallelogram, so the flip
keeps the energy of affine data and lowers every other datum's energy by `λ·kink²` (Rippa 1990: a flip toward Delaunay
does not raise the Dirichlet energy). The identities hold over every commutative ring in which `q`, `q² + q + 1`
and `q⁴ + 2q³ + q² + 2q + 1` are units; only the inequality uses an order. Issue #11170, bean `qou-fvb0`.
-/

namespace MathlibExt.Electrical.FacetSqrt3FlipEnergy

variable {K : Type*} [CommRing K]

/-- Coarse two-facet energy. -/
noncomputable def coarseEnergy (q φ₀ φ₁ φ₂ φ₃ : K) : K :=
  Ring.inverse q * (φ₀ - φ₁) ^ 2 + q * (φ₀ - φ₂) ^ 2 + 2 * (φ₁ - φ₂) ^ 2 + q * (φ₁ - φ₃) ^ 2 + Ring.inverse q * (φ₂ - φ₃) ^ 2

/-- Energy after refining both facets at their q-barycentres `x₄, x₅` and flipping the hinge to `x₄x₅`. -/
noncomputable def flipEnergy (q φ₀ φ₁ φ₂ φ₃ x₄ x₅ : K) : K :=
  -Ring.inverse q * (φ₀ - φ₁) ^ 2 - q * (φ₀ - φ₂) ^ 2 - q * (φ₁ - φ₃) ^ 2 - Ring.inverse q * (φ₂ - φ₃) ^ 2
    + 2 * (q ^ 2 + q + 1) * Ring.inverse q * (φ₀ - x₄) ^ 2 + 2 * (q + 1) * Ring.inverse q ^ 2 * (φ₁ - x₄) ^ 2
    + 2 * q * (q + 1) * (φ₂ - x₄) ^ 2
    + 2 * q * (q + 1) * (φ₁ - x₅) ^ 2 + 2 * (q + 1) * Ring.inverse q ^ 2 * (φ₂ - x₅) ^ 2
    + 2 * (q ^ 2 + q + 1) * Ring.inverse q * (φ₃ - x₅) ^ 2 + 2 * (x₄ - x₅) ^ 2

/-- The common denominator `q⁴ + 2q³ + q² + 2q + 1 = q² (s² − 2)`. -/
def den (q : K) : K := q ^ 4 + 2 * q ^ 3 + q ^ 2 + 2 * q + 1

/-- The drop constant `λ(q) = 2q² / den q`. -/
noncomputable def lam (q : K) : K := 2 * q ^ 2 * Ring.inverse (den q)

/-- Harmonic value at `x₄`. -/
noncomputable def x4s (q φ₀ φ₁ φ₂ φ₃ : K) : K :=
  (φ₀ * (q ^ 5 + 2 * q ^ 4 + 2 * q ^ 3 + 2 * q ^ 2 + q) + φ₁ * (q ^ 4 + q ^ 3 + q ^ 2 + 2 * q + 1)
    + φ₂ * (q ^ 6 + 2 * q ^ 5 + q ^ 4 + q ^ 3 + q ^ 2) + φ₃ * q ^ 3) * (Ring.inverse (q ^ 2 + q + 1) * Ring.inverse (den q))

/-- Harmonic value at `x₅`. -/
noncomputable def x5s (q φ₀ φ₁ φ₂ φ₃ : K) : K :=
  (φ₀ * q ^ 3 + φ₁ * (q ^ 6 + 2 * q ^ 5 + q ^ 4 + q ^ 3 + q ^ 2) + φ₂ * (q ^ 4 + q ^ 3 + q ^ 2 + 2 * q + 1)
    + φ₃ * (q ^ 5 + 2 * q ^ 4 + 2 * q ^ 3 + 2 * q ^ 2 + q)) * (Ring.inverse (q ^ 2 + q + 1) * Ring.inverse (den q))

lemma den_pos [LinearOrder K] [IsStrictOrderedRing K] {q : K} (hq : 0 < q) : 0 < den q := by
  unfold den; have := pow_pos hq 2; have := pow_pos hq 3; have := pow_pos hq 4; linarith

lemma lam_pos [LinearOrder K] [IsStrictOrderedRing K] {q : K} (hq : 0 < q)
    (hd : IsUnit (den q)) : 0 < lam q := by
  unfold lam
  exact mul_pos (by have := pow_pos hq 2; linarith)
    (MathlibExt.RingInversePos.ringInverse_pos (den_pos hq) hd)

/-- `λ(q) = 2 / (s² − 2)` with `s = q + 1 + q⁻¹`, and `λ(1) = 2/7`. -/
theorem lam_eq_s {q : K} (hq : IsUnit q) :
    lam q = 2 * Ring.inverse ((q + 1 + Ring.inverse q) ^ 2 - 2) := by
  have e := Ring.mul_inverse_cancel _ hq
  have hs : (q + 1 + Ring.inverse q) ^ 2 - 2 = den q * Ring.inverse q ^ 2 := by
    unfold den
    linear_combination (-(q ^ 3 * Ring.inverse q) - q ^ 2 - 2 * q ^ 2 * Ring.inverse q
      - 2 * q - q * Ring.inverse q - 1 + 2 - 2 * Ring.inverse q) * e
  have hi : Ring.inverse (Ring.inverse q ^ 2) = q ^ 2 := by
    obtain ⟨u, rfl⟩ := hq
    rw [Ring.inverse_unit, ← Units.val_pow_eq_pow_val, Ring.inverse_unit, inv_pow, inv_inv,
      Units.val_pow_eq_pow_val]
  rw [hs, Ring.mul_inverse_rev, hi, lam]
  ring

theorem lam_one : lam (1 : K) = 2 * Ring.inverse 7 := by unfold lam den; norm_num

/-- `λ(q⁻¹) = λ(q)`. -/
theorem lam_inv {q : K} (hq : IsUnit q) : lam (Ring.inverse q) = lam q := by
  have e := Ring.mul_inverse_cancel _ hq
  have hs : den (Ring.inverse q) = den q * Ring.inverse q ^ 4 := by
    have e2 : q ^ 2 * Ring.inverse q ^ 2 = 1 := by rw [← mul_pow, e, one_pow]
    have e3 : q ^ 3 * Ring.inverse q ^ 3 = 1 := by rw [← mul_pow, e, one_pow]
    have e4 : q ^ 4 * Ring.inverse q ^ 4 = 1 := by rw [← mul_pow, e, one_pow]
    unfold den
    linear_combination -e4 - 2 * Ring.inverse q * e3 - Ring.inverse q ^ 2 * e2
      - 2 * Ring.inverse q ^ 3 * e
  have hi : Ring.inverse (Ring.inverse q ^ 4) = q ^ 4 := by
    obtain ⟨u, rfl⟩ := hq
    rw [Ring.inverse_unit, ← Units.val_pow_eq_pow_val, Ring.inverse_unit, inv_pow, inv_inv,
      Units.val_pow_eq_pow_val]
  rw [lam, hs, Ring.mul_inverse_rev, hi, lam]
  linear_combination 2 * q ^ 2 * Ring.inverse (den q) * (q * Ring.inverse q + 1) * e

/-- The minimiser solves the two normal equations of the flip energy. -/
theorem flip_normal_eqs {q : K} (hq : IsUnit q)
    (h3 : IsUnit (q ^ 2 + q + 1)) (hd : IsUnit (den q)) (φ₀ φ₁ φ₂ φ₃ : K) :
    (2 * (q ^ 2 + q + 1) * Ring.inverse q + 2 * (q + 1) * Ring.inverse q ^ 2 + 2 * q * (q + 1)) *
        x4s q φ₀ φ₁ φ₂ φ₃ + 2 * (x4s q φ₀ φ₁ φ₂ φ₃ - x5s q φ₀ φ₁ φ₂ φ₃) =
      2 * (q ^ 2 + q + 1) * Ring.inverse q * φ₀ + 2 * (q + 1) * Ring.inverse q ^ 2 * φ₁
        + 2 * q * (q + 1) * φ₂ ∧
    (2 * (q ^ 2 + q + 1) * Ring.inverse q + 2 * (q + 1) * Ring.inverse q ^ 2 + 2 * q * (q + 1)) *
        x5s q φ₀ φ₁ φ₂ φ₃ - 2 * (x4s q φ₀ φ₁ φ₂ φ₃ - x5s q φ₀ φ₁ φ₂ φ₃) =
      2 * q * (q + 1) * φ₁ + 2 * (q + 1) * Ring.inverse q ^ 2 * φ₂
        + 2 * (q ^ 2 + q + 1) * Ring.inverse q * φ₃ := by
  have e1 := Ring.mul_inverse_cancel _ hq
  have e2 := Ring.mul_inverse_cancel _ h3
  have e3 := Ring.mul_inverse_cancel _ hd
  unfold x4s x5s
  generalize Ring.inverse q = r at *
  generalize Ring.inverse (q ^ 2 + q + 1) = w at *
  generalize Ring.inverse (den q) = d at *
  unfold den at e3
  constructor
  · linear_combination
      (-2*(d*q^9*r*w*φ₂ + d*q^8*r*w*φ₀ + 4*d*q^8*r*w*φ₂ + d*q^8*w*φ₂ + 4*d*q^7*r*w*φ₀ +
      7*d*q^7*r*w*φ₂ + d*q^7*w*φ₀ + 3*d*q^7*w*φ₂ + 8*d*q^6*r*w*φ₀ + d*q^6*r*w*φ₁ +
      8*d*q^6*r*w*φ₂ + 3*d*q^6*w*φ₀ + 4*d*q^6*w*φ₂ + 11*d*q^5*r*w*φ₀ + 4*d*q^5*r*w*φ₁ +
      6*d*q^5*r*w*φ₂ + 5*d*q^5*w*φ₀ + 4*d*q^5*w*φ₂ + 10*d*q^4*r*w*φ₀ + 6*d*q^4*r*w*φ₁ +
      4*d*q^4*r*w*φ₂ + 6*d*q^4*w*φ₀ + 2*d*q^4*w*φ₁ + 2*d*q^4*w*φ₂ - d*q^4*w*φ₃ +
      8*d*q^3*r*w*φ₀ + 7*d*q^3*r*w*φ₁ + 2*d*q^3*r*w*φ₂ - d*q^3*r*w*φ₃ + 4*d*q^3*w*φ₀ +
      3*d*q^3*w*φ₁ + d*q^3*w*φ₂ - d*q^3*w*φ₃ + 4*d*q^2*r*w*φ₀ + 7*d*q^2*r*w*φ₁ -
      d*q^2*r*w*φ₂ - d*q^2*r*w*φ₃ + 3*d*q^2*w*φ₀ + 3*d*q^2*w*φ₁ - 2*d*q^2*w*φ₃ +
      d*q*r*w*φ₀ + 4*d*q*r*w*φ₁ - d*q*r*w*φ₂ + d*q*w*φ₀ + 3*d*q*w*φ₁ - 2*d*q*w*φ₂ -
      d*q*w*φ₃ + d*r*w*φ₁ + d*w*φ₁ - d*w*φ₂ - q^3*r*φ₂ - q^2*r*φ₀ - q^2*r*φ₂ - q^2*φ₂ -
      q*r*φ₀ - q*φ₂ - r*φ₀)) * e1 + (2*r^2*(q^4*φ₂ + q^3*φ₀ + q^3*φ₂ + q^2*φ₀ + q*φ₀ +
      q*φ₁ + φ₁)) * e2 + (2*r^2*w*(q^2 + q + 1)*(q^4*φ₂ + q^3*φ₀ + q^3*φ₂ + q^2*φ₀ + q*φ₀
      + q*φ₁ + φ₁)) * e3
  · linear_combination
      (-2*(d*q^9*r*w*φ₁ + 4*d*q^8*r*w*φ₁ + d*q^8*r*w*φ₃ + d*q^8*w*φ₁ + 7*d*q^7*r*w*φ₁ +
      4*d*q^7*r*w*φ₃ + 3*d*q^7*w*φ₁ + d*q^7*w*φ₃ + 8*d*q^6*r*w*φ₁ + d*q^6*r*w*φ₂ +
      8*d*q^6*r*w*φ₃ + 4*d*q^6*w*φ₁ + 3*d*q^6*w*φ₃ + 6*d*q^5*r*w*φ₁ + 4*d*q^5*r*w*φ₂ +
      11*d*q^5*r*w*φ₃ + 4*d*q^5*w*φ₁ + 5*d*q^5*w*φ₃ + 4*d*q^4*r*w*φ₁ + 6*d*q^4*r*w*φ₂ +
      10*d*q^4*r*w*φ₃ - d*q^4*w*φ₀ + 2*d*q^4*w*φ₁ + 2*d*q^4*w*φ₂ + 6*d*q^4*w*φ₃ -
      d*q^3*r*w*φ₀ + 2*d*q^3*r*w*φ₁ + 7*d*q^3*r*w*φ₂ + 8*d*q^3*r*w*φ₃ - d*q^3*w*φ₀ +
      d*q^3*w*φ₁ + 3*d*q^3*w*φ₂ + 4*d*q^3*w*φ₃ - d*q^2*r*w*φ₀ - d*q^2*r*w*φ₁ +
      7*d*q^2*r*w*φ₂ + 4*d*q^2*r*w*φ₃ - 2*d*q^2*w*φ₀ + 3*d*q^2*w*φ₂ + 3*d*q^2*w*φ₃ -
      d*q*r*w*φ₁ + 4*d*q*r*w*φ₂ + d*q*r*w*φ₃ - d*q*w*φ₀ - 2*d*q*w*φ₁ + 3*d*q*w*φ₂ +
      d*q*w*φ₃ + d*r*w*φ₂ - d*w*φ₁ + d*w*φ₂ - q^3*r*φ₁ - q^2*r*φ₁ - q^2*r*φ₃ - q^2*φ₁ -
      q*r*φ₃ - q*φ₁ - r*φ₃)) * e1 + (2*r^2*(q^4*φ₁ + q^3*φ₁ + q^3*φ₃ + q^2*φ₃ + q*φ₂ +
      q*φ₃ + φ₂)) * e2 + (2*r^2*w*(q^2 + q + 1)*(q^4*φ₁ + q^3*φ₁ + q^3*φ₃ + q^2*φ₃ + q*φ₂
      + q*φ₃ + φ₂)) * e3

/-- The Kron-reduced flip energy is the coarse energy minus `λ` times the squared kink. -/
theorem flip_energy_drop {q : K} (hq : IsUnit q)
    (h3 : IsUnit (q ^ 2 + q + 1)) (hd : IsUnit (den q)) (φ₀ φ₁ φ₂ φ₃ : K) :
    coarseEnergy q φ₀ φ₁ φ₂ φ₃
      - flipEnergy q φ₀ φ₁ φ₂ φ₃ (x4s q φ₀ φ₁ φ₂ φ₃) (x5s q φ₀ φ₁ φ₂ φ₃)
      = lam q * (φ₁ + φ₂ - φ₀ - φ₃) ^ 2 := by
  obtain ⟨g4, g5⟩ := flip_normal_eqs hq h3 hd φ₀ φ₁ φ₂ φ₃
  have e1 := Ring.mul_inverse_cancel _ hq
  have e2 := Ring.mul_inverse_cancel _ h3
  have e3 := Ring.mul_inverse_cancel _ hd
  -- at the minimiser the energy is linear in the new vertex values
  have hmin : coarseEnergy q φ₀ φ₁ φ₂ φ₃
      - flipEnergy q φ₀ φ₁ φ₂ φ₃ (x4s q φ₀ φ₁ φ₂ φ₃) (x5s q φ₀ φ₁ φ₂ φ₃)
      = coarseEnergy q φ₀ φ₁ φ₂ φ₃ - flipEnergy q φ₀ φ₁ φ₂ φ₃ 0 0
        + x4s q φ₀ φ₁ φ₂ φ₃ * (2 * (q ^ 2 + q + 1) * Ring.inverse q * φ₀
          + 2 * (q + 1) * Ring.inverse q ^ 2 * φ₁ + 2 * q * (q + 1) * φ₂)
        + x5s q φ₀ φ₁ φ₂ φ₃ * (2 * q * (q + 1) * φ₁ + 2 * (q + 1) * Ring.inverse q ^ 2 * φ₂
          + 2 * (q ^ 2 + q + 1) * Ring.inverse q * φ₃) := by
    unfold flipEnergy
    linear_combination -x4s q φ₀ φ₁ φ₂ φ₃ * g4 - x5s q φ₀ φ₁ φ₂ φ₃ * g5
  rw [hmin]
  clear hmin g4 g5
  unfold coarseEnergy flipEnergy x4s x5s lam
  generalize Ring.inverse q = r at *
  generalize Ring.inverse (q ^ 2 + q + 1) = w at *
  generalize Ring.inverse (den q) = d at *
  unfold den at e3
  linear_combination
    (-2*(d*q^9*r*w*φ₁^2 + d*q^9*r*w*φ₂^2 + 2*d*q^8*r*w*φ₀*φ₂ + 3*d*q^8*r*w*φ₁^2 +
    2*d*q^8*r*w*φ₁*φ₃ + 3*d*q^8*r*w*φ₂^2 + d*q^8*w*φ₁^2 + d*q^8*w*φ₂^2 + d*q^7*r*w*φ₀^2 +
    6*d*q^7*r*w*φ₀*φ₂ + 3*d*q^7*r*w*φ₁^2 + 2*d*q^7*r*w*φ₁*φ₂ + 6*d*q^7*r*w*φ₁*φ₃ +
    3*d*q^7*r*w*φ₂^2 + d*q^7*r*w*φ₃^2 + d*q^7*w*φ₀*φ₂ + 3*d*q^7*w*φ₁^2 + d*q^7*w*φ₁*φ₃ +
    3*d*q^7*w*φ₂^2 + 3*d*q^6*r*w*φ₀^2 + 2*d*q^6*r*w*φ₀*φ₁ + 8*d*q^6*r*w*φ₀*φ₂ +
    2*d*q^6*r*w*φ₁^2 + 4*d*q^6*r*w*φ₁*φ₂ + 8*d*q^6*r*w*φ₁*φ₃ + 2*d*q^6*r*w*φ₂^2 +
    2*d*q^6*r*w*φ₂*φ₃ + 3*d*q^6*r*w*φ₃^2 + 3*d*q^6*w*φ₀*φ₂ + 3*d*q^6*w*φ₁^2 +
    2*d*q^6*w*φ₁*φ₂ + 3*d*q^6*w*φ₁*φ₃ + 3*d*q^6*w*φ₂^2 + 5*d*q^5*r*w*φ₀^2 +
    3*d*q^5*r*w*φ₀*φ₁ + 8*d*q^5*r*w*φ₀*φ₂ + 2*d*q^5*r*w*φ₀*φ₃ + 2*d*q^5*r*w*φ₁^2 +
    4*d*q^5*r*w*φ₁*φ₂ + 8*d*q^5*r*w*φ₁*φ₃ + 2*d*q^5*r*w*φ₂^2 + 3*d*q^5*r*w*φ₂*φ₃ +
    5*d*q^5*r*w*φ₃^2 + d*q^5*w*φ₀*φ₁ + 4*d*q^5*w*φ₀*φ₂ + 2*d*q^5*w*φ₁^2 + 4*d*q^5*w*φ₁*φ₂ +
    4*d*q^5*w*φ₁*φ₃ + 2*d*q^5*w*φ₂^2 + d*q^5*w*φ₂*φ₃ + 6*d*q^4*r*w*φ₀^2 + 3*d*q^4*r*w*φ₀*φ₁
    + 6*d*q^4*r*w*φ₀*φ₂ + 2*d*q^4*r*w*φ₀*φ₃ + d*q^4*r*w*φ₁^2 + 6*d*q^4*r*w*φ₁*φ₂ +
    6*d*q^4*r*w*φ₁*φ₃ + d*q^4*r*w*φ₂^2 + 3*d*q^4*r*w*φ₂*φ₃ + 6*d*q^4*r*w*φ₃^2 +
    d*q^4*w*φ₀*φ₁ + 4*d*q^4*w*φ₀*φ₂ + 2*d*q^4*w*φ₁^2 + 4*d*q^4*w*φ₁*φ₂ + 4*d*q^4*w*φ₁*φ₃ +
    2*d*q^4*w*φ₂^2 + d*q^4*w*φ₂*φ₃ + 5*d*q^3*r*w*φ₀^2 + 4*d*q^3*r*w*φ₀*φ₁ +
    3*d*q^3*r*w*φ₀*φ₂ + 2*d*q^3*r*w*φ₀*φ₃ + 6*d*q^3*r*w*φ₁*φ₂ + 3*d*q^3*r*w*φ₁*φ₃ +
    4*d*q^3*r*w*φ₂*φ₃ + 5*d*q^3*r*w*φ₃^2 - d*q^3*r*φ₀^2 + 2*d*q^3*r*φ₀*φ₁ + 2*d*q^3*r*φ₀*φ₂
    - 2*d*q^3*r*φ₀*φ₃ - d*q^3*r*φ₁^2 - 2*d*q^3*r*φ₁*φ₂ + 2*d*q^3*r*φ₁*φ₃ - d*q^3*r*φ₂^2 +
    2*d*q^3*r*φ₂*φ₃ - d*q^3*r*φ₃^2 + 3*d*q^3*w*φ₀*φ₂ + d*q^3*w*φ₁^2 + 6*d*q^3*w*φ₁*φ₂ +
    3*d*q^3*w*φ₁*φ₃ + d*q^3*w*φ₂^2 + 3*d*q^2*r*w*φ₀^2 + 4*d*q^2*r*w*φ₀*φ₁ + d*q^2*r*w*φ₀*φ₂
    + 2*d*q^2*r*w*φ₁*φ₂ + d*q^2*r*w*φ₁*φ₃ + 4*d*q^2*r*w*φ₂*φ₃ + 3*d*q^2*r*w*φ₃^2 +
    d*q^2*w*φ₀*φ₂ + 6*d*q^2*w*φ₁*φ₂ + d*q^2*w*φ₁*φ₃ - d*q^2*φ₀^2 + 2*d*q^2*φ₀*φ₁ +
    2*d*q^2*φ₀*φ₂ - 2*d*q^2*φ₀*φ₃ - d*q^2*φ₁^2 - 2*d*q^2*φ₁*φ₂ + 2*d*q^2*φ₁*φ₃ - d*q^2*φ₂^2
    + 2*d*q^2*φ₂*φ₃ - d*q^2*φ₃^2 + d*q*r*w*φ₀^2 + 3*d*q*r*w*φ₀*φ₁ + 3*d*q*r*w*φ₂*φ₃ +
    d*q*r*w*φ₃^2 + 2*d*q*w*φ₁*φ₂ + d*r*w*φ₀*φ₁ + d*r*w*φ₂*φ₃ - q^3*r*φ₁^2 - q^3*r*φ₂^2 -
    2*q^2*r*φ₀*φ₂ - 2*q^2*r*φ₁*φ₃ - q^2*φ₁^2 - q^2*φ₂^2 - q*r*φ₀^2 + q*r*φ₁^2 - 2*q*r*φ₁*φ₂
    + q*r*φ₂^2 - q*r*φ₃^2 + q*φ₀^2 - 2*q*φ₀*φ₂ - 2*q*φ₁*φ₃ + q*φ₃^2 - 2*r*φ₀*φ₁ + r*φ₁^2 +
    r*φ₂^2 - 2*r*φ₂*φ₃ + φ₁^2 - 2*φ₁*φ₂ + φ₂^2)) * e1 + (2*r^2*(d*q^4*φ₀^2 - 2*d*q^4*φ₀*φ₁ -
    2*d*q^4*φ₀*φ₂ + 2*d*q^4*φ₀*φ₃ + d*q^4*φ₁^2 + 2*d*q^4*φ₁*φ₂ - 2*d*q^4*φ₁*φ₃ + d*q^4*φ₂^2
    - 2*d*q^4*φ₂*φ₃ + d*q^4*φ₃^2 + q^4*φ₁^2 + q^4*φ₂^2 + 2*q^3*φ₀*φ₂ + 2*q^3*φ₁*φ₃ +
    q^2*φ₀^2 - q^2*φ₁^2 + 2*q^2*φ₁*φ₂ - q^2*φ₂^2 + q^2*φ₃^2 + 2*q*φ₀*φ₁ + 2*q*φ₂*φ₃ + φ₁^2 +
    φ₂^2)) * e2 + (2*r^2*w*(q^2 + q + 1)*(q^4*φ₁^2 + q^4*φ₂^2 + 2*q^3*φ₀*φ₂ + 2*q^3*φ₁*φ₃ +
    q^2*φ₀^2 - q^2*φ₁^2 + 2*q^2*φ₁*φ₂ - q^2*φ₂^2 + q^2*φ₃^2 + 2*q*φ₀*φ₁ + 2*q*φ₂*φ₃ + φ₁^2 +
    φ₂^2)) * e3

/-- Completing the square: away from `x*` the flip energy grows by a positively weighted sum of squares. -/
theorem flipEnergy_eq_min_add {q : K} (hq : IsUnit q)
    (h3 : IsUnit (q ^ 2 + q + 1)) (hd : IsUnit (den q)) (φ₀ φ₁ φ₂ φ₃ x₄ x₅ : K) :
    flipEnergy q φ₀ φ₁ φ₂ φ₃ x₄ x₅
      = flipEnergy q φ₀ φ₁ φ₂ φ₃ (x4s q φ₀ φ₁ φ₂ φ₃) (x5s q φ₀ φ₁ φ₂ φ₃)
        + (2 * (q ^ 2 + q + 1) * Ring.inverse q + 2 * (q + 1) * Ring.inverse q ^ 2 + 2 * q * (q + 1)) * (x₄ - x4s q φ₀ φ₁ φ₂ φ₃) ^ 2
        + (2 * (q ^ 2 + q + 1) * Ring.inverse q + 2 * (q + 1) * Ring.inverse q ^ 2 + 2 * q * (q + 1)) * (x₅ - x5s q φ₀ φ₁ φ₂ φ₃) ^ 2
        + 2 * ((x₄ - x4s q φ₀ φ₁ φ₂ φ₃) - (x₅ - x5s q φ₀ φ₁ φ₂ φ₃)) ^ 2 := by
  obtain ⟨g4, g5⟩ := flip_normal_eqs hq h3 hd φ₀ φ₁ φ₂ φ₃
  unfold flipEnergy
  linear_combination 2 * (x₄ - x4s q φ₀ φ₁ φ₂ φ₃) * g4 + 2 * (x₅ - x5s q φ₀ φ₁ φ₂ φ₃) * g5

/-- For every interior assignment the flip energy is at least `E_coarse − λ·kink²`, with equality at `x*`:
the Kron-reduced flipped network loses exactly `λ(q)·(φ₁ + φ₂ − φ₀ − φ₃)²`. -/
theorem flip_energy_ge [LinearOrder K] [IsStrictOrderedRing K] {q : K} (hq : 0 < q)
    (hu : IsUnit q) (h3 : IsUnit (q ^ 2 + q + 1)) (hd : IsUnit (den q)) (φ₀ φ₁ φ₂ φ₃ x₄ x₅ : K) :
    coarseEnergy q φ₀ φ₁ φ₂ φ₃ - lam q * (φ₁ + φ₂ - φ₀ - φ₃) ^ 2
      ≤ flipEnergy q φ₀ φ₁ φ₂ φ₃ x₄ x₅ := by
  rw [flipEnergy_eq_min_add hu h3 hd, ← flip_energy_drop hu h3 hd]
  have hr := MathlibExt.RingInversePos.ringInverse_pos hq hu
  have hq2 := pow_pos hq 2
  have hw : 0 < 2 * (q ^ 2 + q + 1) * Ring.inverse q + 2 * (q + 1) * Ring.inverse q ^ 2 + 2 * q * (q + 1) := by
    have h1 : 0 < 2 * (q ^ 2 + q + 1) * Ring.inverse q := mul_pos (by linarith) hr
    have h2 : 0 < 2 * (q + 1) * Ring.inverse q ^ 2 := mul_pos (by linarith) (pow_pos hr 2)
    have h3 : 0 < 2 * q * (q + 1) := by nlinarith
    linarith
  have a := mul_nonneg hw.le (sq_nonneg (x₄ - x4s q φ₀ φ₁ φ₂ φ₃))
  have b := mul_nonneg hw.le (sq_nonneg (x₅ - x5s q φ₀ φ₁ φ₂ φ₃))
  have c := mul_nonneg (by norm_num : (0 : K) ≤ 2) (sq_nonneg ((x₄ - x4s q φ₀ φ₁ φ₂ φ₃) - (x₅ - x5s q φ₀ φ₁ φ₂ φ₃)))
  linarith

end MathlibExt.Electrical.FacetSqrt3FlipEnergy
