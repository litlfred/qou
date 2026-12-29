import Mathlib.Algebra.Module.BigOperators
import Mathlib.Algebra.Module.Equiv.Basic
import Mathlib.Algebra.Module.Submodule.LinearMap
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring

/-!
# Rescaling one block of a q-difference gauge equation

One block of the equation `F(qz) A₀(z) = A(z) F(z)` for a unipotent block matrix `F` reads
`z^m ρ(F') = z^k α(F) + ∑ₗ uₗ(Fₗ)`, with `F' = F(qz)`. If `θ' = (z/c) θ` is the rule of a theta
function, the blocks `θ^{m-k} F` and `θ^{m-ν l} Fₗ` satisfy an equation without `z` in the first
term. Everything takes place over a commutative ring, with units `z`, `c` and `θ`.
-/

set_option autoImplicit false

namespace MathlibExt.QDiffGauge

open Finset

variable {R X ι : Type*} [CommRing R] [AddCommGroup X] [Module R X] {Y : ι → Type*}
  [∀ l, AddCommGroup (Y l)] [∀ l, Module R (Y l)]

theorem rescaled_iff (ρ : X ≃ₗ[R] X) (α : X →ₗ[R] X) (u : ∀ l, Y l →ₗ[R] X) (z c θ : Rˣ)
    (m k : ℤ) (ν : ι → ℤ) (s : Finset ι) (F F' : X) (G : ∀ l, Y l) :
    (z / c * θ) ^ (m - k) • F' = c ^ (k - m) • ρ.symm (α (θ ^ (m - k) • F)) +
        ∑ l ∈ s, (z ^ (-k) * c ^ (k - m) * θ ^ (ν l - k)) • ρ.symm (u l (θ ^ (m - ν l) • G l)) ↔
      z ^ m • ρ F' = z ^ k • α F + ∑ l ∈ s, u l (G l) := by
  have hρ : ∀ (a : Rˣ) (x : X), ρ.symm (a • x) = a • ρ.symm x := fun a x => by
    rw [Units.smul_def, Units.smul_def, map_smul]
  have h1 : (z / c * θ) ^ (m - k) • F' =
      (z ^ (-k) * c ^ (k - m) * θ ^ (m - k)) • ρ.symm (z ^ m • ρ F') := by
    rw [hρ, ρ.symm_apply_apply, smul_smul]
    congr 1
    rw [mul_zpow, div_zpow, div_eq_mul_inv, ← zpow_neg, neg_sub, sub_eq_add_neg m k, zpow_add z]
    simp only [mul_comm, mul_left_comm, mul_assoc]
  have h2 : c ^ (k - m) • ρ.symm (α (θ ^ (m - k) • F)) +
        ∑ l ∈ s, (z ^ (-k) * c ^ (k - m) * θ ^ (ν l - k)) • ρ.symm (u l (θ ^ (m - ν l) • G l)) =
      (z ^ (-k) * c ^ (k - m) * θ ^ (m - k)) •
        ρ.symm (z ^ k • α F + ∑ l ∈ s, u l (G l)) := by
    rw [map_add, map_sum, smul_add, smul_sum]
    congr 1
    · rw [Units.smul_def _ F, map_smul, ← Units.smul_def, hρ, hρ, smul_smul, smul_smul]
      congr 1
      rw [mul_right_comm, mul_right_comm _ _ (z ^ k), ← zpow_add z, neg_add_cancel, zpow_zero,
        one_mul, mul_comm]
    · refine sum_congr rfl fun l _ => ?_
      rw [Units.smul_def _ (G l), map_smul, ← Units.smul_def, hρ, smul_smul,
        mul_assoc _ (θ ^ _) (θ ^ _), ← zpow_add θ]
      congr 3; ring
  rw [h1, h2, smul_left_cancel_iff, ρ.symm.injective.eq_iff]

end MathlibExt.QDiffGauge
