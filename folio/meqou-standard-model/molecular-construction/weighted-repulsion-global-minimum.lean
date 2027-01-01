import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic

/-!
# QOU.Molecular.weighted_repulsion_global_minimum — a rank-one certificate proves global minimality

Electron domains are unit vectors `p i` with positive weights `w i`; their repulsion energy is
`E(p) = ∑_{i<j} w i * w j / ‖p i - p j‖`. Here we work with the ordered-pair sum
`pairEnergy w p = ∑_{i ≠ j} w i * w j / ‖p i - p j‖ = 2 E(p)`.

A **certificate** at a configuration `p₀` is a number `μ ≥ 0` and coefficients `v` with
`∑ v i • p₀ i = 0` and `w i * w j / ‖p₀ i - p₀ j‖³ = μ * v i * v j` for all `i ≠ j`.

**Energy identity.** For every configuration `p` of unit vectors with no collision,

  `pairEnergy w p - pairEnergy w p₀
     = ∑_{i ≠ j} w i w j (d - e)² (d + 2e) / (2 d e³) + μ ‖∑ v i • p i‖²`

with `d = ‖p i - p j‖`, `e = ‖p₀ i - p₀ j‖`. Both terms on the right are `≥ 0`, so `p₀` is a
global minimum over all such configurations, in any real inner product space (so on `S²` and on
every larger sphere). If all weights are positive, equality forces every distance to agree:
the minimum is unique up to isometry.

The identity is algebra: per pair it is
`1/d - 1/e = (d - e)² (d + 2e)/(2 d e³) - (d² - e²)/(2 e³)`, and the second terms sum, by the
certificate and `‖p i - p j‖² = 2 - 2⟪p i, p j⟫`, to `μ ‖∑ v i • p i‖²` because
`∑ v i • p₀ i = 0`.

Where the certificate comes from (narrative, `prop:weighted-repulsion-global-minimum`): the energy
is a convex function of the Gram matrix; at a critical point whose vectors satisfy exactly one
linear relation `∑ v i p₀ i = 0`, the Lagrange multiplier matrix has rank one: it is a positive multiple of `v vᵀ`,
which gives the certificate up to a constant factor. The molecular producer checks the certificate for CH₄, NH₃, H₂O
and C₂H₄.

## References
- [leitner2026] Ch. 12, Proposition: weighted repulsion global minimum
-/

namespace QOU.Molecular

open scoped RealInnerProductSpace

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] {n : ℕ}

/-- Ordered-pair repulsion energy `∑_{i ≠ j} w i w j / ‖p i - p j‖` (twice the usual
unordered sum). -/
noncomputable def pairEnergy (w : Fin n → ℝ) (p : Fin n → E) : ℝ :=
  ∑ i, ∑ j, if i = j then 0 else w i * w j / ‖p i - p j‖

/-- The nonnegative per-pair gap `w i w j (d - e)² (d + 2e) / (2 d e³)`. -/
noncomputable def pairGap (w : Fin n → ℝ) (p p₀ : Fin n → E) (i j : Fin n) : ℝ :=
  if i = j then 0 else
    w i * w j * (‖p i - p j‖ - ‖p₀ i - p₀ j‖) ^ 2 * (‖p i - p j‖ + 2 * ‖p₀ i - p₀ j‖) /
      (2 * ‖p i - p j‖ * ‖p₀ i - p₀ j‖ ^ 3)

/-- **Tangent identity for `1/d`.** For `d, e > 0`,
`1/d - 1/e = (d - e)² (d + 2e)/(2 d e³) - (d² - e²)/(2 e³)`. -/
theorem inv_sub_inv_tangent (d e : ℝ) (hd : 0 < d) (he : 0 < e) :
    1 / d - 1 / e = (d - e) ^ 2 * (d + 2 * e) / (2 * d * e ^ 3) - (d ^ 2 - e ^ 2) / (2 * e ^ 3) := by
  field_simp
  ring

/-- The Gram sum `∑ᵢ ∑ⱼ vᵢ vⱼ ⟪pᵢ, pⱼ⟫` is the squared norm of `∑ vᵢ pᵢ`. -/
theorem sum_sum_inner_eq_norm_sq (v : Fin n → ℝ) (p : Fin n → E) :
    ∑ i, ∑ j, v i * v j * ⟪p i, p j⟫ = ‖∑ i, v i • p i‖ ^ 2 := by
  rw [← real_inner_self_eq_norm_sq, sum_inner]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [inner_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [real_inner_smul_left, real_inner_smul_right]
  ring

/-- For unit vectors, `∑ᵢ ∑ⱼ vᵢ vⱼ ‖pᵢ - pⱼ‖² = 2 (∑ vᵢ)² - 2 ‖∑ vᵢ pᵢ‖²`. -/
theorem sum_sum_sq_dist (v : Fin n → ℝ) (p : Fin n → E) (hp : ∀ i, ‖p i‖ = 1) :
    ∑ i, ∑ j, v i * v j * ‖p i - p j‖ ^ 2 = 2 * (∑ i, v i) ^ 2 - 2 * ‖∑ i, v i • p i‖ ^ 2 := by
  have h : ∀ i j, v i * v j * ‖p i - p j‖ ^ 2 = 2 * (v i * v j) - 2 * (v i * v j * ⟪p i, p j⟫) := by
    intro i j
    rw [norm_sub_sq_real, hp i, hp j]
    ring
  have hsq : (∑ i, v i) ^ 2 = ∑ i, ∑ j, v i * v j := by rw [sq, Finset.sum_mul_sum]
  calc ∑ i, ∑ j, v i * v j * ‖p i - p j‖ ^ 2
      = ∑ i, ∑ j, (2 * (v i * v j) - 2 * (v i * v j * ⟪p i, p j⟫)) := by simp_rw [h]
    _ = 2 * ∑ i, ∑ j, v i * v j - 2 * ∑ i, ∑ j, v i * v j * ⟪p i, p j⟫ := by
        simp only [Finset.sum_sub_distrib, Finset.mul_sum]
    _ = 2 * (∑ i, v i) ^ 2 - 2 * ‖∑ i, v i • p i‖ ^ 2 := by
        rw [sum_sum_inner_eq_norm_sq, hsq]

/-- **Energy identity.** Under a certificate `(μ, v)` at `p₀`, for every collision-free
configuration `p` of unit vectors,
`pairEnergy w p - pairEnergy w p₀ = ∑ pairGap + μ ‖∑ v i • p i‖²`. -/
theorem pairEnergy_sub_eq (w : Fin n → ℝ) (p p₀ : Fin n → E)
    (hp : ∀ i, ‖p i‖ = 1) (hp₀ : ∀ i, ‖p₀ i‖ = 1)
    (hsep : ∀ i j, i ≠ j → p i ≠ p j) (hsep₀ : ∀ i j, i ≠ j → p₀ i ≠ p₀ j)
    (μ : ℝ) (v : Fin n → ℝ) (hv : ∑ i, v i • p₀ i = 0)
    (hcert : ∀ i j, i ≠ j → w i * w j / ‖p₀ i - p₀ j‖ ^ 3 = μ * v i * v j) :
    pairEnergy w p - pairEnergy w p₀ =
      (∑ i, ∑ j, pairGap w p p₀ i j) + μ * ‖∑ i, v i • p i‖ ^ 2 := by
  -- per-pair identity
  have hterm : ∀ i j,
      ((if i = j then 0 else w i * w j / ‖p i - p j‖) -
        (if i = j then 0 else w i * w j / ‖p₀ i - p₀ j‖)) =
      pairGap w p p₀ i j -
        μ / 2 * (v i * v j * ‖p i - p j‖ ^ 2 - v i * v j * ‖p₀ i - p₀ j‖ ^ 2) := by
    intro i j
    by_cases hij : i = j
    · subst hij; simp [pairGap]
    · have hd : 0 < ‖p i - p j‖ := norm_pos_iff.mpr (sub_ne_zero.mpr (hsep i j hij))
      have he : 0 < ‖p₀ i - p₀ j‖ := norm_pos_iff.mpr (sub_ne_zero.mpr (hsep₀ i j hij))
      have hc := hcert i j hij
      simp only [pairGap, if_neg hij]
      set d := ‖p i - p j‖
      set e := ‖p₀ i - p₀ j‖
      have key := inv_sub_inv_tangent d e hd he
      have h1 : w i * w j / d - w i * w j / e = w i * w j * (1 / d - 1 / e) := by ring
      rw [h1, key, show μ / 2 * (v i * v j * d ^ 2 - v i * v j * e ^ 2)
          = μ * v i * v j * (d ^ 2 - e ^ 2) / 2 by ring, ← hc]
      field_simp
  have hsum : pairEnergy w p - pairEnergy w p₀ =
      ∑ i, ∑ j, (pairGap w p p₀ i j -
        μ / 2 * (v i * v j * ‖p i - p j‖ ^ 2 - v i * v j * ‖p₀ i - p₀ j‖ ^ 2)) := by
    simp only [pairEnergy, ← Finset.sum_sub_distrib, hterm]
  rw [hsum]
  simp only [Finset.sum_sub_distrib, ← Finset.mul_sum]
  rw [sum_sum_sq_dist v p hp, sum_sum_sq_dist v p₀ hp₀, hv, norm_zero]
  ring

/-- **Global minimum.** Under a certificate with `μ ≥ 0` and nonnegative weights, `p₀`
minimises the repulsion energy over every collision-free configuration of unit vectors. -/
theorem pairEnergy_global_min (w : Fin n → ℝ) (hw : ∀ i, 0 ≤ w i) (p p₀ : Fin n → E)
    (hp : ∀ i, ‖p i‖ = 1) (hp₀ : ∀ i, ‖p₀ i‖ = 1)
    (hsep : ∀ i j, i ≠ j → p i ≠ p j) (hsep₀ : ∀ i j, i ≠ j → p₀ i ≠ p₀ j)
    (μ : ℝ) (hμ : 0 ≤ μ) (v : Fin n → ℝ) (hv : ∑ i, v i • p₀ i = 0)
    (hcert : ∀ i j, i ≠ j → w i * w j / ‖p₀ i - p₀ j‖ ^ 3 = μ * v i * v j) :
    pairEnergy w p₀ ≤ pairEnergy w p := by
  have hid := pairEnergy_sub_eq w p p₀ hp hp₀ hsep hsep₀ μ v hv hcert
  have hgap : 0 ≤ ∑ i, ∑ j, pairGap w p p₀ i j := by
    refine Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ => ?_
    unfold pairGap
    split_ifs with hij
    · exact le_rfl
    · have hd : 0 < ‖p i - p j‖ := norm_pos_iff.mpr (sub_ne_zero.mpr (hsep i j hij))
      have he : 0 < ‖p₀ i - p₀ j‖ := norm_pos_iff.mpr (sub_ne_zero.mpr (hsep₀ i j hij))
      have := hw i
      have := hw j
      positivity
  have : 0 ≤ μ * ‖∑ i, v i • p i‖ ^ 2 := by positivity
  linarith

/-- **Uniqueness up to isometry.** With positive weights, a configuration with the same energy
as the certified `p₀` has every pairwise distance equal to that of `p₀`. -/
theorem pairEnergy_eq_imp_dist_eq (w : Fin n → ℝ) (hw : ∀ i, 0 < w i) (p p₀ : Fin n → E)
    (hp : ∀ i, ‖p i‖ = 1) (hp₀ : ∀ i, ‖p₀ i‖ = 1)
    (hsep : ∀ i j, i ≠ j → p i ≠ p j) (hsep₀ : ∀ i j, i ≠ j → p₀ i ≠ p₀ j)
    (μ : ℝ) (hμ : 0 ≤ μ) (v : Fin n → ℝ) (hv : ∑ i, v i • p₀ i = 0)
    (hcert : ∀ i j, i ≠ j → w i * w j / ‖p₀ i - p₀ j‖ ^ 3 = μ * v i * v j)
    (heq : pairEnergy w p = pairEnergy w p₀) :
    ∀ i j, ‖p i - p j‖ = ‖p₀ i - p₀ j‖ := by
  have hid := pairEnergy_sub_eq w p p₀ hp hp₀ hsep hsep₀ μ v hv hcert
  have hnn : ∀ i j, 0 ≤ pairGap w p p₀ i j := by
    intro i j
    unfold pairGap
    split_ifs with hij
    · exact le_rfl
    · have hd : 0 < ‖p i - p j‖ := norm_pos_iff.mpr (sub_ne_zero.mpr (hsep i j hij))
      have he : 0 < ‖p₀ i - p₀ j‖ := norm_pos_iff.mpr (sub_ne_zero.mpr (hsep₀ i j hij))
      have := hw i
      have := hw j
      positivity
  have hgap : 0 ≤ ∑ i, ∑ j, pairGap w p p₀ i j :=
    Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ => hnn i j
  have hsq : 0 ≤ μ * ‖∑ i, v i • p i‖ ^ 2 := by positivity
  have hzero : ∑ i, ∑ j, pairGap w p p₀ i j = 0 := by linarith
  intro i j
  by_cases hij : i = j
  · subst hij; simp
  have hi : ∑ j, pairGap w p p₀ i j = 0 :=
    (Finset.sum_eq_zero_iff_of_nonneg fun i _ =>
      Finset.sum_nonneg fun j _ => hnn i j).mp hzero i (Finset.mem_univ i)
  have hij0 : pairGap w p p₀ i j = 0 :=
    (Finset.sum_eq_zero_iff_of_nonneg fun j _ => hnn i j).mp hi j (Finset.mem_univ j)
  have hd : 0 < ‖p i - p j‖ := norm_pos_iff.mpr (sub_ne_zero.mpr (hsep i j hij))
  have he : 0 < ‖p₀ i - p₀ j‖ := norm_pos_iff.mpr (sub_ne_zero.mpr (hsep₀ i j hij))
  simp only [pairGap, if_neg hij] at hij0
  have hden : 0 < 2 * ‖p i - p j‖ * ‖p₀ i - p₀ j‖ ^ 3 := by positivity
  have hnum : w i * w j * (‖p i - p j‖ - ‖p₀ i - p₀ j‖) ^ 2 *
      (‖p i - p j‖ + 2 * ‖p₀ i - p₀ j‖) = 0 := by
    rcases div_eq_zero_iff.mp hij0 with h | h
    · exact h
    · exact absurd h hden.ne'
  have hw2 : w i * w j ≠ 0 := (mul_pos (hw i) (hw j)).ne'
  have hs : ‖p i - p j‖ + 2 * ‖p₀ i - p₀ j‖ ≠ 0 := by positivity
  have : (‖p i - p j‖ - ‖p₀ i - p₀ j‖) ^ 2 = 0 := by
    rcases mul_eq_zero.mp hnum with h | h
    · rcases mul_eq_zero.mp h with h | h
      · exact absurd h hw2
      · exact h
    · exact absurd h hs
  have := pow_eq_zero_iff (n := 2) (by norm_num) |>.mp this
  linarith

end QOU.Molecular
