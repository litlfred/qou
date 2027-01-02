import MathlibExt.OneLoopTorsion.Reduction
import MathlibExt.OneLoopTorsion.Hessian
import Mathlib.RingTheory.FiniteType
import Mathlib.LinearAlgebra.Determinant
import Mathlib.Logic.Relation

/-!
# The reduced incidence map of a tree has determinant `± 1`

Let `V` be a finite set of vertices with a root `r`, and `E` a finite set of oriented edges
`src i → tgt i`, with as many edges as vertices other than `r`. If the graph is connected (so it
is a tree), the incidence map `v ↦ (∑_{tgt j = a} v_j - ∑_{src j = a} v_j)_{a ≠ r}` is invertible
over any commutative ring (`bijective_incidence`), and over `ℤ` its determinant is `± 1`
(`exists_det_incidence`).

The use for the 1-loop invariant: if units `G_a` are the quotients `∏_{tgt j = a} E_j /
∏_{src j = a} E_j` up to constants, the logarithmic Jacobians of the systems `(G_a)_{a ≠ r}` and
`(E_i)` have the same determinant up to sign (`exists_det_logJac_incidence`). In the proof of
Garoufalidis–Yoon (arXiv 2411.03801), Lemma 4.8, the `G_a` are the O/U-equations of the triangulation
and the `E_i` are the critical point equations of the Yokota potential.
-/

set_option autoImplicit false

namespace OneLoopTorsion

open Finset

variable {V E : Type*} [DecidableEq V] [Fintype E]

/-- The incidence number of the vertex `a` and the edge `j`. -/
def inc (src tgt : E → V) (a : V) (j : E) : ℤ :=
  (if tgt j = a then 1 else 0) - (if src j = a then 1 else 0)

/-- **The reduced incidence map**; `e` numbers the vertices other than the root by the edges. -/
def incidence (R : Type*) [CommRing R] (src tgt : E → V) {r : V} (e : E ≃ {a // a ≠ r}) :
    (E → R) →ₗ[R] E → R :=
  LinearMap.pi fun i => ∑ j, (inc src tgt (e i).1 j : R) • LinearMap.proj j

variable {R : Type*} [CommRing R] (src tgt : E → V) {r : V} (e : E ≃ {a // a ≠ r})

theorem incidence_apply (v : E → R) (i : E) :
    incidence R src tgt e v i = ∑ j, (inc src tgt (e i).1 j : R) * v j := by
  simp [incidence]

theorem incidence_single [DecidableEq E] (i j : E) :
    incidence R src tgt e (Pi.single j 1) i = (inc src tgt (e i).1 j : R) := by
  rw [incidence_apply, sum_eq_single j]
  · rw [Pi.single_eq_same, mul_one]
  · intro l _ hl; rw [Pi.single_eq_of_ne hl, mul_zero]
  · intro h; exact absurd (mem_univ j) h

/-- **The reduced incidence map of a tree is invertible.** -/
theorem bijective_incidence [DecidableEq E]
    (hconn : ∀ a, Relation.EqvGen (fun a b => ∃ j, src j = a ∧ tgt j = b) r a) :
    Function.Bijective (incidence R src tgt e) := by
  refine OrzechProperty.bijective_of_surjective_endomorphism _ ?_
  -- the indicator of each vertex, as a function on the vertices other than the root
  let δ : V → E → R := fun a i => if (e i).1 = a then 1 else 0
  have hstep : ∀ a b, Relation.EqvGen (fun a b => ∃ j, src j = a ∧ tgt j = b) a b →
      δ b - δ a ∈ LinearMap.range (incidence R src tgt e) := by
    intro a b hab
    induction hab with
    | rel a b h =>
      obtain ⟨j, rfl, rfl⟩ := h
      refine ⟨Pi.single j 1, funext fun i => ?_⟩
      rw [incidence_single]
      simp only [inc, δ, Pi.sub_apply, eq_comm]
      push_cast
      rfl
    | refl a => rw [sub_self]; exact Submodule.zero_mem _
    | symm a b _ ih => rw [← neg_sub]; exact Submodule.neg_mem _ ih
    | trans a b c _ _ ih1 ih2 =>
      rw [← sub_add_sub_cancel (δ c) (δ b) (δ a)]; exact Submodule.add_mem _ ih2 ih1
  have hr : δ r = 0 := funext fun i => if_neg (e i).2
  intro v
  have hv : v = ∑ i, v i • (δ (e i).1 - δ r) := by
    funext l
    rw [hr, Finset.sum_apply, sum_eq_single l]
    · simp [δ]
    · intro i _ hi
      have : (e l).1 ≠ (e i).1 := fun h => hi (e.injective (Subtype.ext h)).symm
      simp [δ, this]
    · intro h; exact absurd (mem_univ l) h
  rw [← LinearMap.mem_range, hv]
  exact Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ (hstep r _ (hconn _))

/-- **The determinant is a sign.** -/
theorem exists_det_incidence [DecidableEq E]
    (hconn : ∀ a, Relation.EqvGen (fun a b => ∃ j, src j = a ∧ tgt j = b) r a) :
    ∃ ε : ℤˣ, LinearMap.det (incidence R src tgt e) = ((ε : ℤ) : R) := by
  have hu : IsUnit (LinearMap.det (incidence ℤ src tgt e)) :=
    LinearEquiv.isUnit_det' (LinearEquiv.ofBijective (incidence ℤ src tgt e)
      (bijective_incidence src tgt e hconn))
  refine ⟨hu.unit, ?_⟩
  rw [IsUnit.unit_spec]
  exact (map_det_eq_of_single (Int.castRingHom R) _ _ fun i j => by
    rw [incidence_single, incidence_single]; simp).symm

variable {k A : Type*} [CommRing k] [CommRing A] [Algebra k A]

/-- **Quotient systems along a tree.** If `G_a` is `∏_j E_j ^ inc a j` up to a unit killed by the
derivations, then the logarithmic Jacobians of `(G_a)_{a ≠ r}` and `(E_i)` have the same determinant
up to sign. -/
theorem exists_det_logJac_incidence [DecidableEq E]
    (hconn : ∀ a, Relation.EqvGen (fun a b => ∃ j, src j = a ∧ tgt j = b) r a)
    (d : E → Derivation k A A) (F : E → Aˣ) (G C : V → Aˣ) (hC : ∀ i a, d i (C a) = 0)
    (hG : ∀ a, G a = C a * ∏ j, F j ^ inc src tgt a j) :
    ∃ ε : ℤˣ, LinearMap.det (logJac d fun i => G (e i).1) =
      ((ε : ℤ) : A) * LinearMap.det (logJac d F) := by
  obtain ⟨ε, hε⟩ := exists_det_incidence (R := A) src tgt e hconn
  refine ⟨ε, ?_⟩
  rw [← hε, ← LinearMap.det_comp]
  congr 1
  refine LinearMap.ext fun v => funext fun i => ?_
  rw [LinearMap.comp_apply, incidence_apply, logJac_apply]
  simp only [logJac_apply, mul_sum]
  rw [sum_comm]
  refine sum_congr rfl fun l _ => ?_
  rw [hG, logD_mul, logD_prod, logD, hC, zero_mul, zero_add, sum_mul]
  exact sum_congr rfl fun j _ => by rw [logD_zpow, mul_assoc]

end OneLoopTorsion
