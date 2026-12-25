/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Algebra.Subalgebra.Basic
import Mathlib.Algebra.Star.StarAlgHom
import Mathlib.Algebra.Star.Module
import Mathlib.GroupTheory.GroupAction.Basic
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.LinearAlgebra.BilinearMap
import Mathlib.Tactic.Ring

/-!
# The Hecke algebra of a transitive action, with a weighted involution

Let a group `G` act transitively on `X`, with `Γ` the stabiliser of a point, so `X = G/Γ`. The Hecke
algebra of the pair `(G, Γ)` over a commutative ring `k` is the algebra of the `G`-equivariant kernels
`K(x, y)` on `X` with finite rows and columns, with the product `∑_z K(x, z) L(z, y)`: a kernel is
determined by its column at the base point, which is a `Γ`-invariant function on `G/Γ`, that is, a
function on the double cosets. Here a kernel is the operator it defines on the finitely supported
functions `X →₀ k`, and the rows are finite exactly when the operator has an adjoint.

* `heckeAlgebra G X w`: the equivariant operators on `X →₀ k` with an adjoint for the form
  `⟨u, v⟩ = ∑ w(x) u(x) v(x)`. The weight `w` takes unit values.
* If `w (g • x) = χ g * w x`, the adjoint of an equivariant operator is equivariant, and taking
  adjoints is an involution (`starRing`).

For `w = 1` the involution is `K(x, y) ↦ K(y, x)`. A weight with `χ ≠ 1` twists it by the character
`χ`, as for the convolution algebra of a group that is not unimodular.
-/

namespace BostConnes

open Finsupp

variable {k : Type*} [CommRing k] {X : Type*}

/-- Lean v4.35 port: instance search no longer finds this inside `Module.End.instRing`. -/
noncomputable instance : AddCommGroup (X →₀ k) := Finsupp.instAddCommGroup

/-- The form `⟨u, v⟩ = ∑ w(x) u(x) v(x)`. -/
noncomputable def form (w : X → k) : (X →₀ k) →ₗ[k] (X →₀ k) →ₗ[k] k :=
  Finsupp.lift _ k X fun x => w x • Finsupp.lapply x

@[simp] theorem form_single (w : X → k) (x : X) (a : k) (v : X →₀ k) :
    form w (single x a) v = a * (w x * v x) := by
  simp [form]

theorem form_comm (w : X → k) (u v : X →₀ k) : form w u v = form w v u := by
  have : form w = (form w).flip := by
    refine Finsupp.lhom_ext fun x a => Finsupp.lhom_ext fun y b => ?_
    rw [LinearMap.flip_apply, form_single, form_single]
    by_cases h : x = y
    · subst h; simp; ring
    · simp [h, Ne.symm h]
  exact LinearMap.congr_fun₂ this u v

theorem form_ext {w : X → k} (hw : ∀ x, IsUnit (w x)) {v v' : X →₀ k}
    (h : ∀ u, form w u v = form w u v') : v = v' := by
  ext x
  have := h (single x 1)
  rw [form_single, form_single, one_mul, one_mul] at this
  exact (hw x).mul_left_cancel this

theorem op_ext {w : X → k} (hw : ∀ x, IsUnit (w x)) {S S' : Module.End k (X →₀ k)}
    (h : ∀ u v, form w u (S v) = form w u (S' v)) : S = S' :=
  LinearMap.ext fun v => form_ext hw fun u => h u v

variable (G : Type*) [Group G] [MulAction G X]

/-- Translation of functions by a group element. -/
noncomputable def translate (g : G) : Module.End k (X →₀ k) := Finsupp.lmapDomain k k (g • ·)

@[simp] theorem translate_single (g : G) (x : X) (a : k) :
    translate G g (single x a) = single (g • x) a := by
  simp [translate]

/-- **The Hecke algebra** of the action of `G` on `X`, as operators on `X →₀ k`. -/
noncomputable def heckeAlgebra (w : X → k) : Subalgebra k (Module.End k (X →₀ k)) where
  carrier := {T | (∀ g, T * translate G g = translate G g * T) ∧
    ∃ T' : Module.End k (X →₀ k), ∀ u v, form w (T u) v = form w u (T' v)}
  mul_mem' := by
    rintro S T ⟨hS, S', hS'⟩ ⟨hT, T', hT'⟩
    refine ⟨fun g => ?_, T' * S', fun u v => ?_⟩
    · rw [mul_assoc, hT, ← mul_assoc, hS, mul_assoc]
    · rw [Module.End.mul_apply, hS', hT', Module.End.mul_apply]
  add_mem' := by
    rintro S T ⟨hS, S', hS'⟩ ⟨hT, T', hT'⟩
    refine ⟨fun g => by rw [add_mul, mul_add, hS, hT], S' + T', fun u v => ?_⟩
    simp only [LinearMap.add_apply, map_add, hS', hT']
  algebraMap_mem' := fun c => by
    refine ⟨fun g => (Algebra.commutes c _), algebraMap k _ c, fun u v => ?_⟩
    simp [Module.algebraMap_end_apply]

variable {G} {w : X → k}

/-- The adjoint of an element of the Hecke algebra. -/
noncomputable def adj (T : heckeAlgebra G w) : Module.End k (X →₀ k) := T.2.2.choose

theorem adj_spec (T : heckeAlgebra G w) (u v : X →₀ k) :
    form w (T.1 u) v = form w u (adj T v) := T.2.2.choose_spec u v

theorem form_translate {χ : G → k} (hχ : ∀ g x, w (g • x) = χ g * w x) (g : G) (u v : X →₀ k) :
    form w (translate G g u) (translate G g v) = χ g * form w u v := by
  have : (form w).compl₁₂ (translate G g) (translate G g) = χ g • form w := by
    refine Finsupp.lhom_ext fun x a => Finsupp.lhom_ext fun y b => ?_
    simp only [LinearMap.compl₁₂_apply, translate_single, form_single, LinearMap.smul_apply,
      smul_eq_mul, hχ]
    by_cases h : x = y
    · subst h; simp; ring
    · have h' : g • x ≠ g • y := fun e => h (MulAction.injective g e)
      simp [Ne.symm h, Ne.symm h']
  exact LinearMap.congr_fun₂ this u v

/-- A weight that `G` scales by a character: unit values, with `w (g • x) = χ g * w x`. -/
structure IsWeight (G : Type*) [Group G] [MulAction G X] (w : X → k) (χ : G → k) : Prop where
  isUnit : ∀ x, IsUnit (w x)
  smul : ∀ g x, w (g • x) = χ g * w x

theorem adj_mem {χ : G → k} (hw : IsWeight G w χ) (T : heckeAlgebra G w) :
    adj T ∈ heckeAlgebra G w := by
  refine ⟨fun g => ?_, T.1, fun u v => ?_⟩
  · refine op_ext hw.isUnit fun u v => ?_
    have hu : u = translate G g (translate G g⁻¹ u) := by
      have : translate G g * translate G g⁻¹ = (1 : Module.End k (X →₀ k)) :=
        Finsupp.lhom_ext fun x a => by simp
      exact (LinearMap.congr_fun this u).symm
    have hT := LinearMap.congr_fun (T.2.1 g) (translate G g⁻¹ u)
    rw [Module.End.mul_apply, Module.End.mul_apply] at hT
    rw [Module.End.mul_apply, Module.End.mul_apply, ← adj_spec, hu, hT, form_translate hw.smul,
      form_translate hw.smul, adj_spec]
  · rw [form_comm, ← adj_spec, form_comm]

/-- **The involution** of the Hecke algebra: the adjoint for the weighted form. -/
@[reducible] noncomputable def starRing {χ : G → k} (hw : IsWeight G w χ) :
    StarRing (heckeAlgebra G w) where
  star T := ⟨adj T, adj_mem hw T⟩
  star_involutive T := Subtype.ext <| op_ext hw.isUnit fun u v => by
    rw [← adj_spec, form_comm, ← adj_spec, form_comm]
  star_mul S T := Subtype.ext <| op_ext hw.isUnit fun u v => by
    rw [← adj_spec]
    change form w (S.1 (T.1 u)) v = form w u (adj T (adj S v))
    rw [adj_spec, adj_spec]
  star_add S T := Subtype.ext <| op_ext hw.isUnit fun u v => by
    rw [← adj_spec]
    change form w (S.1 u + T.1 u) v = form w u (adj S v + adj T v)
    rw [map_add, LinearMap.add_apply, adj_spec, adj_spec, map_add]

/-- The adjoint is the only operator with its defining property. -/
theorem adj_eq (hw : ∀ x, IsUnit (w x)) (T : heckeAlgebra G w) {S : Module.End k (X →₀ k)}
    (h : ∀ x y, form w (T.1 (single x 1)) (single y 1) = form w (single x 1) (S (single y 1))) :
    adj T = S := by
  refine op_ext hw fun u v => ?_
  rw [← adj_spec]
  have : (form w).comp T.1 = (form w).compl₂ S := by
    refine Finsupp.lhom_ext' fun x => LinearMap.ext_ring ?_
    refine Finsupp.lhom_ext' fun y => LinearMap.ext_ring ?_
    exact h x y
  exact LinearMap.congr_fun₂ this u v

/-- An operator with an adjoint on the point masses that commutes with translations is in the Hecke
algebra. -/
theorem mem_heckeAlgebra {T T' : Module.End k (X →₀ k)}
    (hT : ∀ (g : G) x, T (single (g • x) 1) = translate G g (T (single x 1)))
    (h : ∀ x y, form w (T (single x 1)) (single y 1) = form w (single x 1) (T' (single y 1))) :
    T ∈ heckeAlgebra G w := by
  refine ⟨fun g => ?_, T', fun u v => ?_⟩
  · refine Finsupp.lhom_ext' fun x => LinearMap.ext_ring ?_
    simpa using hT g x
  · have : (form w).comp T = (form w).compl₂ T' := by
      refine Finsupp.lhom_ext' fun x => LinearMap.ext_ring ?_
      refine Finsupp.lhom_ext' fun y => LinearMap.ext_ring ?_
      exact h x y
    exact LinearMap.congr_fun₂ this u v

end BostConnes
