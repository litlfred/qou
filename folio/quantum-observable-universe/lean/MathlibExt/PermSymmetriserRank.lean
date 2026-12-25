import Mathlib.LinearAlgebra.Dimension.Finite
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
import Mathlib.GroupTheory.GroupAction.Defs
import Mathlib.Algebra.GroupWithZero.NonZeroDivisors
import Mathlib.GroupTheory.Coset.Card
import Mathlib.Data.Fintype.Card
import Mathlib.RingTheory.Noetherian.Basic
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition

/-!
# The symmetriser of a permutation representation has rank at least the number of orbits

A finite group `G` acts on a finite set `X`, and so on functions `X → R` by `(g f)(x) = f(g⁻¹ x)`.
The symmetriser `Σ_g g` sends the indicator of `x` to `y ↦ #{g : g⁻¹ y = x}`, which vanishes off the
orbit of `x` and is `#Stab(x)` at `x`. So for points `T` in distinct orbits these images are
linearly independent as soon as each `#Stab(x)` is a non-zero-divisor of `R`
(**`linearIndependent_symm_single`**, over any commutative ring), hence
**`card_le_finrank_range_symm`**. The condition is necessary: if `a · #Stab(x) = 0` with `a ≠ 0`,
then `a` kills the image of `x`. It holds when `|G|` is a non-zero-divisor, since `#Stab(x)` divides
`|G|` (`linearIndependent_symm_single_of_card`).
-/

namespace MathlibExt.PermSymm

variable {R : Type*} [CommRing R] {G X : Type*} [Group G] [Fintype G] [MulAction G X]
  [Fintype X] [DecidableEq X]

/-- `g` acting on functions: `(g f)(x) = f(g⁻¹ x)`. -/
def act (g : G) : Module.End R (X → R) where
  toFun f x := f (g⁻¹ • x)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- The symmetriser `Σ_g g`. -/
def symm : Module.End R (X → R) := ∑ g : G, act g

theorem symm_single_apply (x y : X) :
    (symm (R := R) (G := G)) (Pi.single x 1) y =
      ((Finset.univ.filter fun g : G => g⁻¹ • y = x).card : R) := by
  simp only [symm, LinearMap.sum_apply, Finset.sum_apply, act, LinearMap.coe_mk, AddHom.coe_mk]
  rw [Finset.card_eq_sum_ones, Nat.cast_sum, Finset.sum_filter]
  refine Finset.sum_congr rfl fun g _ => ?_
  by_cases h : g⁻¹ • y = x
  · simp [h, Pi.single_apply]
  · simp [h, Pi.single_apply]

/-- **The symmetrised points of distinct orbits are independent.** -/
theorem linearIndependent_symm_single (T : Finset X)
    (hT : ∀ x ∈ T, ∀ y ∈ T, ∀ g : G, g • x = y → x = y)
    (hstab : ∀ x ∈ T, ((Finset.univ.filter fun g : G => g⁻¹ • x = x).card : R) ∈ nonZeroDivisors R) :
    LinearIndependent R fun x : T => symm (R := R) (G := G) (X := X) (Pi.single x.1 1) := by
  have hoff : ∀ x ∈ T, ∀ y ∈ T, x ≠ y →
      ((Finset.univ.filter fun g : G => g⁻¹ • y = x).card : R) = 0 := by
    intro x hx y hy hxy
    suffices h : (Finset.univ.filter fun g : G => g⁻¹ • y = x).card = 0 by rw [h, Nat.cast_zero]
    rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
    intro g _ hg
    exact hxy (hT x hx y hy g (by rw [← hg, smul_inv_smul]))
  rw [linearIndependent_iff']
  intro s a hs y hy
  have h := congrFun hs y.1
  simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, symm_single_apply,
    Pi.zero_apply] at h
  rw [Finset.sum_eq_single y (fun x _ hxy => by
    rw [hoff x.1 x.2 y.1 y.2 (fun h => hxy (Subtype.ext h)), mul_zero])
    (fun h => absurd hy h)] at h
  exact (mem_nonZeroDivisors_iff.mp (hstab y.1 y.2)).2 _ h

/-- **Rank at least the number of orbits.** -/
theorem card_le_finrank_range_symm [Nontrivial R] (T : Finset X)
    (hT : ∀ x ∈ T, ∀ y ∈ T, ∀ g : G, g • x = y → x = y)
    (hstab : ∀ x ∈ T, ((Finset.univ.filter fun g : G => g⁻¹ • x = x).card : R) ∈ nonZeroDivisors R) :
    T.card ≤ Module.finrank R (LinearMap.range (symm (R := R) (G := G) (X := X))) := by
  let v : T → LinearMap.range (symm (R := R) (G := G) (X := X)) := fun x =>
    ⟨symm (Pi.single x.1 1), LinearMap.mem_range_self _ _⟩
  have hli : LinearIndependent R v :=
    LinearIndependent.of_comp (LinearMap.range _).subtype (linearIndependent_symm_single T hT hstab)
  simpa using hli.fintype_card_le_finrank

/-- `#Stab(x)` divides `|G|`. -/
theorem card_stab_dvd (x : X) :
    (Finset.univ.filter fun g : G => g⁻¹ • x = x).card ∣ Fintype.card G := by
  have h : (Finset.univ.filter fun g : G => g⁻¹ • x = x) =
      Finset.univ.filter fun g : G => g • x = x := by
    ext g; simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    exact ⟨fun h => (inv_smul_eq_iff.mp h).symm, fun h => inv_smul_eq_iff.mpr h.symm⟩
  rw [h, ← Fintype.card_subtype, ← Nat.card_eq_fintype_card, ← Nat.card_eq_fintype_card,
    Nat.card_congr (Equiv.subtypeEquivRight fun g => (MulAction.mem_stabilizer_iff (a := x)).symm)]
  exact Subgroup.card_subgroup_dvd_card (MulAction.stabilizer G x)

/-- **Independent when `|G|` is a non-zero-divisor.** -/
theorem linearIndependent_symm_single_of_card (T : Finset X)
    (hT : ∀ x ∈ T, ∀ y ∈ T, ∀ g : G, g • x = y → x = y)
    (hG : ((Fintype.card G : ℕ) : R) ∈ nonZeroDivisors R) :
    LinearIndependent R fun x : T => symm (R := R) (G := G) (X := X) (Pi.single x.1 1) := by
  refine linearIndependent_symm_single T hT fun x _ => ?_
  obtain ⟨c, hc⟩ := card_stab_dvd (G := G) x
  rw [hc, Nat.cast_mul] at hG
  exact (mul_mem_nonZeroDivisors.mp hG).1

end MathlibExt.PermSymm
