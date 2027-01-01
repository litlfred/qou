import Mathlib.LinearAlgebra.Trace
import Mathlib.CategoryTheory.Linear.Basic

/-!
# The trace on a multiplicity space, and the closed trace as a sum over the axis colours

Let `C` be a category that is linear over a commutative ring `R`. For objects `Y`, `P` and `f : P ⟶ P`
the **multiplicity trace** `multTrace R Y f` is the trace of `f` acting by composition on `Hom(Y, P)`.
For a braid `β` on `P = X ⊗ ⋯ ⊗ X` this is the coloured trace `τ_β(X; Y)`, with `X` on the strands and `Y`
on the axis.

* `multTrace_add`, `multTrace_smul`, `multTrace_comp_comm`: it is linear in `f` and does not change when a
  product is turned round.
* `multTrace_eq_sum_of_split`: it is additive in the strand slot, when `P` is a direct sum.
* `multTrace_source_sum`: it is additive in the axis slot, when `Y` is a direct sum.
* `trace_eq_sum_multTrace`: if `P` is a direct sum of objects `Y c` with only scalar maps between equal
  colours and no maps between different ones, then every trace function `t` has
  `t f = ∑_y t(1_{Y y}) · τ(f; Y y)`.

*Why the last holds.* Cut the identity of `P` into the projections to its summands. By turning each
product round, `t f` becomes the sum of `t` of the diagonal entries of `f`. Each entry is a scalar times
the identity of its summand, and the scalars with the same colour add up to the trace on `Hom(Y, P)`.
-/

open CategoryTheory

namespace CategoryTheory.Linear

universe w v u

variable (R : Type w) [CommRing R] {C : Type u} [Category.{v} C] [Preadditive C] [Linear R C]

/-- The trace of `f` acting by composition on `Hom(Y, P)`. -/
noncomputable def multTrace (Y : C) {P : C} (f : P ⟶ P) : R :=
  LinearMap.trace R (Y ⟶ P) (rightComp R Y f)

variable {R}

theorem multTrace_add (Y : C) {P : C} (f g : P ⟶ P) :
    multTrace R Y (f + g) = multTrace R Y f + multTrace R Y g := by
  rw [multTrace, multTrace, multTrace, ← map_add]; congr 1; ext; simp

theorem multTrace_smul (Y : C) {P : C} (a : R) (f : P ⟶ P) :
    multTrace R Y (a • f) = a * multTrace R Y f := by
  rw [multTrace, multTrace, ← smul_eq_mul, ← map_smul]; congr 1; ext; simp

theorem multTrace_comp_comm (Y : C) {P Q : C} [Module.Free R (Y ⟶ P)] [Module.Finite R (Y ⟶ P)]
    [Module.Free R (Y ⟶ Q)] [Module.Finite R (Y ⟶ Q)] (f : P ⟶ Q) (g : Q ⟶ P) :
    multTrace R Y (f ≫ g) = multTrace R Y (g ≫ f) := by
  have h : ∀ {A B D : C} (a : A ⟶ B) (b : B ⟶ D),
      rightComp R Y (a ≫ b) = rightComp R Y b ∘ₗ rightComp R Y a := fun a b => by ext; simp
  rw [multTrace, multTrace, h, h, LinearMap.trace_comp_comm']

section Slots

variable {ι : Type*} [Fintype ι]

theorem multTrace_sum (Y : C) {P : C} (f : ι → (P ⟶ P)) :
    multTrace R Y (∑ i, f i) = ∑ i, multTrace R Y (f i) := by
  rw [multTrace, show rightComp R Y (∑ i, f i) = ∑ i, rightComp R Y (f i) by
    ext; simp [Preadditive.comp_sum], map_sum]; rfl

/-- **Additive in the strand slot.** If the identity of `P` is the sum of the maps `p i ≫ j i` through `Q i`,
the trace of `f` is the sum of the traces of its diagonal entries. -/
theorem multTrace_eq_sum_of_split (Y : C) {P : C} {Q : ι → C} [Module.Free R (Y ⟶ P)]
    [Module.Finite R (Y ⟶ P)] [∀ i, Module.Free R (Y ⟶ Q i)] [∀ i, Module.Finite R (Y ⟶ Q i)]
    (p : ∀ i, P ⟶ Q i) (j : ∀ i, Q i ⟶ P) (h : ∑ i, p i ≫ j i = 𝟙 P) (f : P ⟶ P) :
    multTrace R Y f = ∑ i, multTrace R Y (j i ≫ f ≫ p i) := by
  have hf : f = ∑ i, (f ≫ p i) ≫ j i := by
    simp only [Category.assoc, ← Preadditive.comp_sum, h, Category.comp_id]
  conv_lhs => rw [hf]
  rw [multTrace_sum]
  exact Finset.sum_congr rfl fun i _ => multTrace_comp_comm Y _ _

/-- **Additive in the axis slot.** If `Y` is the direct sum of the objects `Z i`, the trace on `Hom(Y, P)` is the
sum of the traces on `Hom(Z i, P)`. -/
theorem multTrace_source_sum {Y P : C} {Z : ι → C} [Module.Free R (Y ⟶ P)] [Module.Finite R (Y ⟶ P)]
    [∀ i, Module.Free R (Z i ⟶ P)] [∀ i, Module.Finite R (Z i ⟶ P)]
    (p : ∀ i, Y ⟶ Z i) (j : ∀ i, Z i ⟶ Y) (h : ∑ i, p i ≫ j i = 𝟙 Y) (hj : ∀ i, j i ≫ p i = 𝟙 (Z i))
    (f : P ⟶ P) : multTrace R Y f = ∑ i, multTrace R (Z i) f := by
  have hf : rightComp R Y f =
      ∑ i, leftComp R P (p i) ∘ₗ (rightComp R (Z i) f ∘ₗ leftComp R P (j i)) := by
    ext u
    simp only [LinearMap.sum_apply, LinearMap.comp_apply, rightComp_apply, leftComp_apply]
    calc u ≫ f = (∑ i, p i ≫ j i) ≫ u ≫ f := by rw [h, Category.id_comp]
      _ = _ := by rw [Preadditive.sum_comp]; simp only [Category.assoc]
  rw [multTrace, hf, map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [LinearMap.trace_comp_comm', multTrace]
  congr 1
  ext u
  simp [reassoc_of% (hj i)]

end Slots

section Closed

variable {κ ι : Type*} [Fintype κ] [Fintype ι] [DecidableEq κ]

/-- **The closed trace is the sum over the axis colours.** `P` is the direct sum of the objects `Y (c i)`, each `Y y`
has only scalar endomorphisms, and there are no maps between different colours. Then a trace function `t`
(additive, `R`-linear, unchanged when a product is turned round) is
`t f = ∑_y t(1_{Y y}) · multTrace R (Y y) f`. -/
theorem trace_eq_sum_multTrace {P : C} {Y : κ → C} (c : ι → κ)
    [∀ y, Module.Free R (Y y ⟶ P)] [∀ y, Module.Finite R (Y y ⟶ P)]
    (p : ∀ i, P ⟶ Y (c i)) (j : ∀ i, Y (c i) ⟶ P) (h : ∑ i, p i ≫ j i = 𝟙 P)
    (s : ∀ y, (Y y ⟶ Y y) →ₗ[R] R) (hs : ∀ y (u : Y y ⟶ Y y), u = s y u • 𝟙 (Y y))
    (hs1 : ∀ y, s y (𝟙 (Y y)) = 1) (h0 : ∀ y z, y ≠ z → ∀ u : Y y ⟶ Y z, u = 0)
    (t : ∀ Q : C, (Q ⟶ Q) →ₗ[R] R) (ht : ∀ {Q Q' : C} (a : Q ⟶ Q') (b : Q' ⟶ Q), t Q (a ≫ b) = t Q' (b ≫ a))
    (f : P ⟶ P) : t P f = ∑ y, t (Y y) (𝟙 (Y y)) * multTrace R (Y y) f := by
  have e1 : ∀ g : P ⟶ P, t P g = ∑ i, t (Y (c i)) (j i ≫ g ≫ p i) := fun g => by
    have hg : g = ∑ i, (g ≫ p i) ≫ j i := by
      simp only [Category.assoc, ← Preadditive.comp_sum, h, Category.comp_id]
    conv_lhs => rw [hg]
    rw [map_sum]
    exact Finset.sum_congr rfl fun i _ => ht _ _
  let e : ∀ y, (Y y ⟶ Y y) ≃ₗ[R] R := fun y =>
    { s y with
      invFun := fun a => a • 𝟙 (Y y)
      left_inv := fun u => (hs y u).symm
      right_inv := fun a => by
        change s y (a • 𝟙 (Y y)) = a
        rw [map_smul, hs1, smul_eq_mul, mul_one] }
  have hsub : ∀ y z, y ≠ z → Subsingleton (Y y ⟶ Y z) := fun y z hyz =>
    ⟨fun u v => (h0 y z hyz u).trans (h0 y z hyz v).symm⟩
  have hfree : ∀ y z, Module.Free R (Y y ⟶ Y z) := fun y z => by
    by_cases hyz : y = z
    · subst hyz; exact Module.Free.of_equiv (e y).symm
    · have := hsub y z hyz; exact Module.Free.of_subsingleton R _
  have hfin : ∀ y z, Module.Finite R (Y y ⟶ Y z) := fun y z => by
    by_cases hyz : y = z
    · subst hyz; exact Module.Finite.equiv (e y).symm
    · have := hsub y z hyz; exact Module.Finite.of_finite
  have hdiag : ∀ y (u : Y y ⟶ Y y), multTrace R (Y y) u = s y u := fun y u => by
    have h1 : rightComp R (Y y) u = s y u • LinearMap.id := by
      ext v
      rw [rightComp_apply, LinearMap.smul_apply, LinearMap.id_apply]
      conv_lhs => rw [hs y u, Linear.comp_smul, Category.comp_id]
    have h2 : LinearMap.trace R (Y y ⟶ Y y) LinearMap.id = 1 := by
      rw [← LinearMap.trace_conj' LinearMap.id (e y)]
      rcases subsingleton_or_nontrivial R with hR | hR
      · exact Subsingleton.elim _ _
      · simp [LinearEquiv.conj_id]
    rw [multTrace, h1, map_smul, h2, smul_eq_mul, mul_one]
  have hoff : ∀ y z, y ≠ z → ∀ u : Y z ⟶ Y z, multTrace R (Y y) u = 0 := fun y z hyz u => by
    have := hsub y z hyz
    rw [multTrace, Subsingleton.elim (rightComp R (Y y) u) 0, map_zero]
  have e2 : ∀ y, multTrace R (Y y) f = ∑ i, if y = c i then s (c i) (j i ≫ f ≫ p i) else 0 := by
    intro y
    have := fun i => hfree y (c i)
    have := fun i => hfin y (c i)
    rw [multTrace_eq_sum_of_split (Y y) p j h f]
    refine Finset.sum_congr rfl fun i _ => ?_
    split_ifs with hy
    · rw [hy]; exact hdiag _ _
    · exact hoff _ _ hy _
  simp only [e1, e2, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun i _ => ?_
  simp only [mul_ite, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, ite_true]
  conv_lhs => rw [hs (c i) (j i ≫ f ≫ p i)]
  rw [map_smul, smul_eq_mul, mul_comm]

end Closed

end CategoryTheory.Linear
