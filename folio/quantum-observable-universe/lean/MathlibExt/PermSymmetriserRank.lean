import Mathlib.LinearAlgebra.Dimension.Finite
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
import Mathlib.GroupTheory.GroupAction.Defs
import Mathlib.Algebra.CharZero.Defs
import Mathlib.Data.Fintype.Card
import Mathlib.RingTheory.Noetherian.Basic
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition

/-!
# The symmetriser of a permutation representation has rank at least the number of orbits

A finite group `G` acts on a finite set `X`, and so on functions `X → R` by `(g f)(x) = f(g⁻¹ x)`.
The symmetriser `Σ_g g` sends the indicator of `x` to `y ↦ #{g : g⁻¹ y = x}`, which vanishes off the
orbit of `x` and is `#Stab(x) ≠ 0` at `x`. So for points `T` in distinct orbits these images are
linearly independent (`R` a domain of characteristic zero): **`card_le_finrank_range_symm`**.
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
  simp only [symm, LinearMap.coeFn_sum, Finset.sum_apply, act, LinearMap.coe_mk, AddHom.coe_mk]
  rw [Finset.card_eq_sum_ones, Nat.cast_sum, Finset.sum_filter]
  refine Finset.sum_congr rfl fun g _ => ?_
  by_cases h : g⁻¹ • y = x
  · simp [h, Pi.single_apply]
  · simp [h, Pi.single_apply]

/-- **The symmetrised points of distinct orbits are independent.** -/
theorem linearIndependent_symm_single [IsDomain R] [CharZero R] (T : Finset X)
    (hT : ∀ x ∈ T, ∀ y ∈ T, ∀ g : G, g • x = y → x = y) :
    LinearIndependent R fun x : T => symm (R := R) (G := G) (X := X) (Pi.single x.1 1) := by
  have hdiag : ∀ x : X,
      ((Finset.univ.filter fun g : G => g⁻¹ • x = x).card : R) ≠ 0 := by
    intro x
    rw [Nat.cast_ne_zero, ← Nat.pos_iff_ne_zero, Finset.card_pos]
    exact ⟨1, by simp⟩
  have hoff : ∀ x ∈ T, ∀ y ∈ T, x ≠ y →
      ((Finset.univ.filter fun g : G => g⁻¹ • y = x).card : R) = 0 := by
    intro x hx y hy hxy
    rw [Nat.cast_eq_zero, Finset.card_eq_zero, Finset.filter_eq_empty_iff]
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
  exact (mul_eq_zero.mp h).resolve_right (hdiag y.1)

/-- **Rank at least the number of orbits.** -/
theorem card_le_finrank_range_symm [IsDomain R] [CharZero R] (T : Finset X)
    (hT : ∀ x ∈ T, ∀ y ∈ T, ∀ g : G, g • x = y → x = y) :
    T.card ≤ Module.finrank R (LinearMap.range (symm (R := R) (G := G) (X := X))) := by
  let v : T → LinearMap.range (symm (R := R) (G := G) (X := X)) := fun x =>
    ⟨symm (Pi.single x.1 1), LinearMap.mem_range_self _ _⟩
  have hli : LinearIndependent R v :=
    LinearIndependent.of_comp (LinearMap.range _).subtype (linearIndependent_symm_single T hT)
  simpa using hli.fintype_card_le_finrank

end MathlibExt.PermSymm
