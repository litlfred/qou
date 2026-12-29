import Leitner2005.RingTheory.GroebnerShirshov.UEAUnits
import Mathlib.Algebra.Lie.DirectSum
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.RingTheory.TensorProduct.Maps

/-!
# The units of `U(L)^{⊗3}` are scalars

`U(L)^{⊗3}` is a retract of the enveloping algebra of `L ⊕ L ⊕ L`: the three inclusions of `L` give an algebra map
`toSum : U(L)^{⊗3} → U(L ⊕ L ⊕ L)`, and `fromSum` is a left inverse. So a unit of `U(L)^{⊗3}` is a scalar when `L` is a
Lie algebra with a basis over a domain (`tensor_exists_algebraMap_eq`).
-/

namespace GroebnerShirshov.PBW

open scoped TensorProduct DirectSum

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

universe u v w

variable {k : Type v} [CommRing k] {L : Type w} [LieRing L] [LieAlgebra k L]

local notation "ιU" => UniversalEnvelopingAlgebra.ι k
local notation "U" => UniversalEnvelopingAlgebra k L

variable (k L) in
/-- `L ⊕ L ⊕ L`. -/
abbrev Sum3 : Type w := ⨁ _ : Fin 3, L

/-- An element that commutes with the values of `φ` on `L` commutes with all its values. -/
theorem commute_of_ι_left {M B : Type*} [LieRing M] [LieAlgebra k M] [Ring B] [Algebra k B]
    (φ : UniversalEnvelopingAlgebra k M →ₐ[k] B) (z : B) (hz : ∀ x, Commute (φ (ιU x)) z)
    (a : UniversalEnvelopingAlgebra k M) : Commute (φ a) z := by
  let S : Subalgebra k B := Subalgebra.centralizer k {z}
  let ψ : UniversalEnvelopingAlgebra k M →ₐ[k] S := UniversalEnvelopingAlgebra.lift k
    { toFun := fun x => ⟨φ (ιU x), fun y hy => by rw [Set.mem_singleton_iff.1 hy]; exact (hz x).symm⟩
      map_add' := fun x y => Subtype.ext (by simp)
      map_smul' := fun r x => Subtype.ext (by simp)
      map_lie' := fun {x y} => Subtype.ext (by simp [LieRing.of_associative_ring_bracket]) }
  have e : S.val.comp ψ = φ := UniversalEnvelopingAlgebra.hom_ext k (LieHom.ext fun x => by simp [ψ])
  rw [← e]
  exact ((ψ a).2 z rfl).symm

/-- Two maps out of enveloping algebras whose values on the Lie algebras commute have commuting values. -/
theorem commute_of_ι {M M' B : Type*} [LieRing M] [LieAlgebra k M] [LieRing M'] [LieAlgebra k M'] [Ring B]
    [Algebra k B] (f : UniversalEnvelopingAlgebra k M →ₐ[k] B) (g : UniversalEnvelopingAlgebra k M' →ₐ[k] B)
    (h : ∀ x y, Commute (f (ιU x)) (g (ιU y))) (a : UniversalEnvelopingAlgebra k M)
    (b : UniversalEnvelopingAlgebra k M') : Commute (f a) (g b) :=
  commute_of_ι_left f _ (fun x => (commute_of_ι_left g _ (fun y => (h x y).symm) b).symm) a

/-- The `i`-th inclusion `U(L) → U(L ⊕ L ⊕ L)`. -/
noncomputable def incl (i : Fin 3) : U →ₐ[k] UniversalEnvelopingAlgebra k (Sum3 L) :=
  UniversalEnvelopingAlgebra.lift k ((ιU).comp (DirectSum.lieAlgebraOf k (Fin 3) (fun _ => L) i))

theorem incl_ι (i : Fin 3) (x : L) :
    incl i (ιU x : U) = ιU (DirectSum.lieAlgebraOf k (Fin 3) (fun _ => L) i x) :=
  UniversalEnvelopingAlgebra.lift_ι_apply k _ x

theorem incl_commute {i j : Fin 3} (h : i ≠ j) (a b : U) : Commute (incl i a) (incl j b) := by
  refine commute_of_ι _ _ (fun x y => ?_) a b
  rw [incl_ι, incl_ι, commute_iff_lie_eq, ← LieHom.map_lie]
  refine (congrArg _ ?_).trans (map_zero _)
  exact DirectSum.lie_of_of_ne (fun _ => L) h x y

/-- `U(L)^{⊗3} → U(L ⊕ L ⊕ L)`. -/
noncomputable def toSum : (U ⊗[k] U) ⊗[k] U →ₐ[k] UniversalEnvelopingAlgebra k (Sum3 L) :=
  Algebra.TensorProduct.lift
    (Algebra.TensorProduct.lift (incl 0) (incl 1) fun a b => incl_commute (by decide) a b) (incl 2) fun p c => by
      induction p using TensorProduct.induction_on with
      | zero => rw [map_zero]; exact Commute.zero_left _
      | tmul a b =>
        rw [Algebra.TensorProduct.lift_tmul]
        exact (incl_commute (by decide) a c).mul_left (incl_commute (by decide) b c)
      | add p q hp hq => rw [map_add]; exact hp.add_left hq

/-- The three inclusions `U(L) → U(L)^{⊗3}`. -/
noncomputable def leg : Fin 3 → (U →ₐ[k] (U ⊗[k] U) ⊗[k] U)
  | 0 => Algebra.TensorProduct.includeLeft.comp Algebra.TensorProduct.includeLeft
  | 1 => Algebra.TensorProduct.includeLeft.comp Algebra.TensorProduct.includeRight
  | 2 => Algebra.TensorProduct.includeRight

theorem leg_commute : Pairwise fun i j : Fin 3 => ∀ a b : U, Commute (leg i a) (leg j b) := by
  intro i j h a b
  fin_cases i <;> fin_cases j <;> first | exact absurd rfl h | simp [leg, Commute, SemiconjBy]

/-- The three inclusions `L → U(L)^{⊗3}`. -/
noncomputable def legLie (i : Fin 3) : L →ₗ⁅k⁆ (U ⊗[k] U) ⊗[k] U :=
  (leg (k := k) (L := L) i : U →ₗ⁅k⁆ (U ⊗[k] U) ⊗[k] U).comp (ιU)

theorem legLie_apply (i : Fin 3) (x : L) : legLie (k := k) i x = leg i (ιU x) := rfl

/-- `U(L ⊕ L ⊕ L) → U(L)^{⊗3}`. -/
noncomputable def fromSum : UniversalEnvelopingAlgebra k (Sum3 L) →ₐ[k] (U ⊗[k] U) ⊗[k] U :=
  UniversalEnvelopingAlgebra.lift k (DirectSum.toLieAlgebra _ (fun i : Fin 3 => legLie (k := k) (L := L) i)
    fun _ _ h x y => commute_iff_lie_eq.1 (leg_commute h (ιU x : U) (ιU y)))

theorem fromSum_incl (i : Fin 3) (a : U) : fromSum (k := k) (L := L) (incl i a) = leg i a := by
  have : ((fromSum (k := k) (L := L)).comp (incl (k := k) (L := L) i) : U →ₐ[k] (U ⊗[k] U) ⊗[k] U) = leg i := by
    refine UniversalEnvelopingAlgebra.hom_ext (A := (U ⊗[k] U) ⊗[k] U) k ?_
    refine LieHom.ext fun x => ?_
    change fromSum (k := k) (L := L) (incl i (ιU x)) = leg i (ιU x)
    rw [incl_ι, fromSum, UniversalEnvelopingAlgebra.lift_ι_apply]
    exact DirectSum.toModule_lof (M := fun _ : Fin 3 => L) k
      (φ := fun i => (legLie (k := k) (L := L) i : L →ₗ[k] (U ⊗[k] U) ⊗[k] U)) i x
  exact DFunLike.congr_fun this a

theorem fromSum_toSum (T : (U ⊗[k] U) ⊗[k] U) : fromSum (toSum T) = T := by
  have : (fromSum (k := k) (L := L)).comp (toSum (k := k) (L := L)) = AlgHom.id k _ := by
    ext a
    all_goals simp [toSum, fromSum_incl, leg]
  exact DFunLike.congr_fun this T

/-- **The units of `U(L)^{⊗3}` are scalars**, for a Lie algebra with a basis over a domain. -/
theorem tensor_exists_algebraMap_eq [IsDomain k] {A : Type u} [LinearOrder A] (B : Module.Basis A k L)
    {x y : (U ⊗[k] U) ⊗[k] U} (h : x * y = 1) : ∃ c : k, x = algebraMap k _ c := by
  let B' : Module.Basis (Fin 3 ×ₗ A) k (Sum3 L) :=
    (DFinsupp.basis fun _ : Fin 3 => B).reindex ((Equiv.sigmaEquivProd _ _).trans toLex)
  obtain ⟨c, hc⟩ := exists_algebraMap_eq_of_mul_eq_one B' (x := toSum x) (y := toSum y)
    ((map_mul (toSum (k := k) (L := L)) x y).symm.trans ((congrArg (toSum (k := k) (L := L)) h).trans (toSum (k := k) (L := L)).toRingHom.map_one))
  exact ⟨c, by rw [← fromSum_toSum x, hc, AlgHom.commutes]⟩

end GroebnerShirshov.PBW
