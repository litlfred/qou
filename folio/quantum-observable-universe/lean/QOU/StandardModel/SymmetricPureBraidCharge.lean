/-
# Why the charge is linear in the linking number

A charge that adds up under stacking of pure braids is a homomorphism `P_n → ZMod 5`. Any such
homomorphism factors through the abelianisation `P_n^{ab} ≅ ℤ^{C(n,2)}`, whose coordinates are the
pairwise linking numbers `lk_{ij}` of the closure (Artin 1947; Kassel–Turaev, *Braid Groups*,
§1.4; cited, not formalised here). So such a charge is `Σ_{i<j} u_{ij} · lk_{ij}`.

If the charge does not depend on how the strands are labelled, the symmetric group acts
transitively on the pairs, and every `u_{ij}` is the same `u`. Then the charge is
`u · (total linking number)`. This file proves the last step: an additive map on `ℤ^m` that is
invariant under all permutations of the coordinates is `u · (sum of coordinates)`.
-/
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Data.ZMod.Basic
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Tactic

namespace QOU.StandardModel.SymmetricPureBraidCharge

open Finset

variable {m : ℕ}

/-- An additive charge on the pairwise linking numbers that ignores how pairs are labelled. -/
def IsSymmetric (φ : (Fin m → ℤ) →+ ZMod 5) : Prop :=
  ∀ (σ : Equiv.Perm (Fin m)) (x : Fin m → ℤ), φ (x ∘ σ) = φ x

theorem single_comp_swap (i j : Fin m) :
    (Pi.single i (1 : ℤ)) ∘ (Equiv.swap j i) = Pi.single j 1 := by
  funext k
  simp only [Function.comp_apply, Pi.single_apply, Equiv.swap_apply_eq_iff, Equiv.swap_apply_right]

/-- **A symmetric additive charge is `u · Σ lk`**, with `u` its value on one unit linking. -/
theorem symmetric_charge_eq (φ : (Fin m → ℤ) →+ ZMod 5) (hφ : IsSymmetric φ)
    (i₀ : Fin m) (x : Fin m → ℤ) :
    φ x = φ (Pi.single i₀ 1) * ((∑ i, x i : ℤ) : ZMod 5) := by
  have hx : x = ∑ i, (x i) • (Pi.single i (1 : ℤ) : Fin m → ℤ) := by
    funext k; simp [Finset.sum_apply, Pi.single_apply]
  have hu : ∀ i, φ (Pi.single i 1) = φ (Pi.single i₀ 1) := by
    intro i
    rw [← hφ (Equiv.swap i₀ i) (Pi.single i 1), single_comp_swap]
  conv_lhs => rw [hx]
  rw [map_sum]
  have h1 : ∀ i, φ ((x i) • (Pi.single i (1 : ℤ) : Fin m → ℤ)) =
      φ (Pi.single i₀ 1) * ((x i : ℤ) : ZMod 5) := by
    intro i; rw [map_zsmul, hu, zsmul_eq_mul, mul_comm]
  rw [Finset.sum_congr rfl (fun i _ => h1 i), ← Finset.mul_sum]
  push_cast; rfl

end QOU.StandardModel.SymmetricPureBraidCharge
