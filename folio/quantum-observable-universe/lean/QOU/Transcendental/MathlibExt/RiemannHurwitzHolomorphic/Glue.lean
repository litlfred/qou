import QOU.Transcendental.MathlibExt.SingularOpenMayerVietoris
import Mathlib.Algebra.BigOperators.Finprod

/-!
# Gluing the Riemann–Hurwitz formula

For a map `p : E → B`, a number `d` and weights `w` on `E` with finite support, an open set `V` of `B`
is *balanced* when `V` and `p⁻¹(V)` have finite singular homology and
`χ(p⁻¹(V)) + ℓ(k) ∑ w(x) = d χ(V)`, summed over `x ∈ p⁻¹(V)`. If `A`, `B` and `A ∩ B` are balanced, then
so is `A ∪ B` (`Balanced.union`), by Mayer–Vietoris in the base and in the total space.

Archimedean step: T3 Balanced.union
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.RiemannHurwitzHolomorphic

open Set MathlibExt.EulerCharFinite MathlibExt.SingularOpenMayerVietoris

universe u

variable (k : Type u) [CommRing k] {E B : Type u} [TopologicalSpace E] [TopologicalSpace B]

local notation "χ" => EulerCharExactSequence.eulerChar

/-- The Riemann–Hurwitz formula over the open set `V`. -/
def Balanced (p : C(E, B)) (d : ℕ) (w : E → ℕ) (V : Set B) : Prop :=
  FinLen (cpx k V) ∧ FinLen (cpx k (p ⁻¹' V)) ∧ ∃ M, Bdd (cpx k V) M ∧
    Bdd (cpx k (p ⁻¹' V)) M ∧ ∀ M', M ≤ M' →
      χ (cpx k (p ⁻¹' V)) M' + (∑ᶠ x ∈ p ⁻¹' V, w x : ℕ) * EulerCharExactSequence.len (k := k) k =
        d * χ (cpx k V) M'

/-- **The union of two balanced open sets with balanced intersection is balanced.** -/
theorem Balanced.union {p : C(E, B)} {d : ℕ} {w : E → ℕ} (hw : (Function.support w).Finite)
    {A B' : Set B} (hA : IsOpen A) (hB : IsOpen B') (gA : Balanced k p d w A)
    (gB : Balanced k p d w B') (gI : Balanced k p d w (A ∩ B')) : Balanced k p d w (A ∪ B') := by
  obtain ⟨fA, fEA, MA, bA, bEA, hχA⟩ := gA
  obtain ⟨fB, fEB, MB, bB, bEB, hχB⟩ := gB
  obtain ⟨fI, fEI, MI, bI, bEI, hχI⟩ := gI
  set M₀ := max MA (max MB MI)
  have h1 : MA ≤ M₀ := le_max_left _ _
  have h2 : MB ≤ M₀ := (le_max_left _ _).trans (le_max_right _ _)
  have h3 : MI ≤ M₀ := (le_max_right _ _).trans (le_max_right _ _)
  obtain ⟨f, b, hχ⟩ := open_mayerVietoris k hA hB fA fB fI (bA.mono h1) (bB.mono h2)
    (bI.mono h3)
  rw [preimage_inter] at fEI bEI hχI
  obtain ⟨fE, bE, hχE⟩ := open_mayerVietoris k (hA.preimage p.continuous)
    (hB.preimage p.continuous) fEA fEB fEI (bEA.mono h1) (bEB.mono h2) (bEI.mono h3)
  refine ⟨f, by rw [preimage_union]; exact fE, M₀ + 1, b, by rw [preimage_union]; exact bE,
    fun M' hM' => ?_⟩
  have hsum : (∑ᶠ x ∈ p ⁻¹' A ∪ p ⁻¹' B', w x) + ∑ᶠ x ∈ p ⁻¹' A ∩ p ⁻¹' B', w x =
      (∑ᶠ x ∈ p ⁻¹' A, w x) + ∑ᶠ x ∈ p ⁻¹' B', w x :=
    finsum_mem_union_inter' (hw.subset inter_subset_right) (hw.subset inter_subset_right)
  have hsum' := congrArg (Nat.cast (R := ℤ)) hsum
  push_cast at hsum'
  rw [preimage_union, hχE M' hM', hχ M' hM']
  linear_combination hχA M' (by omega) + hχB M' (by omega) - hχI M' (by omega) +
    EulerCharExactSequence.len (k := k) k * hsum'

end MathlibExt.RiemannHurwitzHolomorphic

end
