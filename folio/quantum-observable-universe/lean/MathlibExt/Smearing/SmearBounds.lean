/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.Smearing.Smear
import MathlibExt.GromovChains

/-!
# The norm of a smeared chain, and its value under a cochain

Over a linearly ordered commutative ring, with a nonnegative mean, let `V` be the size of
`{g | κ (g v₀) = 1}`. The weights of `v` are nonnegative with sum `V`, and likewise those of `v'`.

* The smeared chain of `v` and `v'` has ℓ¹ norm at most `2V` (`Rounding.l1_smear_le`).
* A cochain that is at least `b` on the rounded translates of `v` and at most `-b` on those of `v'`
  has value at least `2Vb` on it (`Rounding.le_smear`).

So the ratio of the value to the norm is at least `b`, and `V` has dropped out: no relation between
the mean on the group and a volume on the quotient is needed.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.Smearing.Rounding

open Finsupp MathlibExt.SingularSubdivision GromovNorm

variable {G : Type*} {Γ Y : Type} [Group G] [Group Γ] [MulAction G Y] [MulAction Γ Y]
  {k : Type} [CommRing k] [LinearOrder k] [IsStrictOrderedRing k]
  {M : InvariantMean G k} (hM : ∀ A, 0 ≤ M.m A) (R : Rounding Y Γ M) {n : ℕ}

include hM

theorem coeff_nonneg (v : Fin (n + 1) → Y) (x : Orb Γ n) : 0 ≤ R.coeff v x := by
  obtain ⟨γ, rfl⟩ := orb_surjective x
  exact hM _

theorem l1_coeff (v : Fin (n + 1) → Y) : l1 (R.coeff v) = M.m {g : G | R.κ (g • v 0) = 1} := by
  rw [← R.sum_coeff v, l1]
  exact Finsupp.sum_congr fun x _ => abs_of_nonneg (R.coeff_nonneg hM v x)

omit hM [LinearOrder k] [IsStrictOrderedRing k] in
/-- `V` is the same for `v` and for `v'`. -/
theorem size_eq {v v' : Fin (n + 1) → Y} {g₀ : G} (h : g₀ • v 0 = v' 0) :
    M.m {g : G | R.κ (g • v' 0) = 1} = M.m {g : G | R.κ (g • v 0) = 1} := by
  rw [← M.right g₀ (R.cell (v 0) 1)]
  congr 1
  ext g
  simp only [Set.mem_setOf_eq, Set.mem_preimage, MulAction.mul_smul, h]

/-- **The norm of the smeared chain is at most `2V`.** -/
theorem l1_smear_le {A : AffineSimplicial.{0}} (F : Family Γ A) {v v' : Fin (n + 1) → Y} {g₀ : G}
    (h : g₀ • v 0 = v' 0) : l1 (R.smear F v v') ≤ 2 * M.m {g : G | R.κ (g • v 0) = 1} := by
  refine (l1_mapDomain_le (F.T n) _).trans ?_
  rw [sub_eq_add_neg]
  refine (l1_add_le _ _).trans ?_
  rw [l1_neg, R.l1_coeff hM, R.l1_coeff hM, R.size_eq h, two_mul]

/-- **The value of a cochain on the smeared chain.** -/
theorem le_smear {A : AffineSimplicial.{0}} (F : Family Γ A) {v v' : Fin (n + 1) → Y} {g₀ : G}
    (h : g₀ • v 0 = v' 0) (Φ : SC A k n →ₗ[k] k) {b : k}
    (hv : ∀ g : G, b ≤ Φ (single (F.T n (orb fun i => R.κ (g • v i))) 1))
    (hv' : ∀ g : G, Φ (single (F.T n (orb fun i => R.κ (g • v' i))) 1) ≤ -b) :
    2 * M.m {g : G | R.κ (g • v 0) = 1} * b ≤ Φ (R.smear F v v') := by
  have key : ∀ w : Fin (n + 1) → Y, Φ (F.chain n (R.coeff w)) =
      (R.coeff w).sum fun x a => a * Φ (single (F.T n x) 1) := by
    intro w
    conv_lhs => rw [← Finsupp.sum_single (R.coeff w)]
    simp only [Finsupp.sum, map_sum]
    refine Finset.sum_congr rfl fun x _ => ?_
    rw [Family.chain, lmapDomain_apply, mapDomain_single, ← smul_single_one, map_smul, smul_eq_mul]
  have occurs : ∀ (w : Fin (n + 1) → Y), ∀ x ∈ (R.coeff w).support,
      ∃ g : G, x = orb fun i => R.κ (g • w i) := by
    intro w x hx
    obtain ⟨γ, rfl⟩ := orb_surjective x
    obtain ⟨g, hg⟩ := R.exists_of_weight_ne_zero (Finsupp.mem_support_iff.1 hx)
    exact ⟨g, congrArg orb (funext fun i => (hg i).symm)⟩
  have h1 : M.m {g : G | R.κ (g • v 0) = 1} * b ≤ Φ (F.chain n (R.coeff v)) := by
    rw [key, ← R.sum_coeff v, Finsupp.sum, Finsupp.sum, Finset.sum_mul]
    refine Finset.sum_le_sum fun x hx => ?_
    obtain ⟨g, rfl⟩ := occurs v x hx
    exact mul_le_mul_of_nonneg_left (hv g) (R.coeff_nonneg hM _ _)
  have h2 : Φ (F.chain n (R.coeff v')) ≤ M.m {g : G | R.κ (g • v 0) = 1} * -b := by
    rw [key, ← R.size_eq h, ← R.sum_coeff v', Finsupp.sum, Finsupp.sum, Finset.sum_mul]
    refine Finset.sum_le_sum fun x hx => ?_
    obtain ⟨g, rfl⟩ := occurs v' x hx
    exact mul_le_mul_of_nonneg_left (hv' g) (R.coeff_nonneg hM _ _)
  rw [smear, map_sub, map_sub]
  linarith

end MathlibExt.Smearing.Rounding
