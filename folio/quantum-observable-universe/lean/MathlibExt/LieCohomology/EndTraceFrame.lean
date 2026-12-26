import Mathlib.LinearAlgebra.Trace
import MathlibExt.LieCohomology.MatrixUnitFrame

/-!
# The trace frame of an endomorphism algebra

Let `S` be a commutative `R`-algebra with an involution and a real part `re : S → R`, and let `s` be
a family in `S` with `∑ re(z s*) s = z`, that contains `1`. Let `V` be a free `S`-module with a finite
basis, and `star` an involution of `End_S(V)` that is the conjugate transpose in this basis. Then the
products of the matrix units with the `s t` are a trace frame of `End_S(V)` for the form `re tr`:
`isTraceFrame_end`.
-/

set_option autoImplicit false

namespace LieCohomology

open Finset

variable {R S V : Type*} [CommRing R] [CommRing S] [StarRing S] [Algebra R S] [AddCommGroup V]
variable [Module S V] [Module R V] [IsScalarTower R S V] [StarRing (Module.End S V)]
variable {κ σ : Type*} [Fintype κ] [DecidableEq κ] [Fintype σ] [DecidableEq σ]

variable (V) in
/-- The real part of the trace. -/
noncomputable def reTrace (re : S →ₗ[R] R) : Module.End S V →ₗ[R] R :=
  re ∘ₗ (LinearMap.trace S V).restrictScalars R

/-- The matrix unit `b j ↦ b i`. -/
noncomputable def basisUnit (b : Module.Basis κ S V) (i j : κ) : Module.End S V :=
  (b.coord j).smulRight (b i)

omit [StarRing S] [Module R V] [IsScalarTower R S V] [StarRing (Module.End S V)] [Fintype κ]
  [DecidableEq κ] [Algebra R S] in
theorem mul_basisUnit (b : Module.Basis κ S V) (i j : κ) (X : Module.End S V) :
    X * basisUnit b i j = (b.coord j).smulRight (X (b i)) :=
  LinearMap.ext fun _ => X.map_smul _ _

/-- **The trace frame of `End(V)`.** -/
theorem isTraceFrame_end [Invertible (2 : R)] {re : S →ₗ[R] R} {s : σ → S} {i₀ : σ} {ε : R}
    (b : Module.Basis κ S V)
    (hstar : ∀ (X : Module.End S V) i j, b.repr (star X (b j)) i = star (b.repr (X (b i)) j))
    (hre : ∀ z, re (star z) = re z) (hR : ∀ r : R, star (algebraMap R S r) = algebraMap R S r)
    (hf : ∀ z, ∑ t, re (z * star (s t)) • s t = z) (h1 : s i₀ = 1) (hu : ∀ t, s t * star (s t) = 1)
    (hsk : ∀ t t', t ≠ t' → star (s t * star (s t')) = -(s t * star (s t')))
    (hsq : ∀ t, (∑ t', s t' * s t') * s t = ε • star (s t)) :
    IsTraceFrame (reTrace V re) 1
      (fun k : σ × κ × κ => algebraMap S (Module.End S V) (s k.1) * basisUnit b k.2.1 k.2.2)
      (fun t => algebraMap S (Module.End S V) (s t)) i₀ ε := by
  haveI := Module.Free.of_basis b
  haveI := Module.Finite.of_basis b
  have hext : ∀ X Y : Module.End S V, (∀ i j, b.repr (X (b j)) i = b.repr (Y (b j)) i) → X = Y :=
    fun X Y h => b.ext fun j => b.repr.injective (Finsupp.ext fun i => h i j)
  have hu1 : ∀ i j k, b.repr (basisUnit b i j (b k)) = if k = j then Finsupp.single i 1 else 0 :=
    fun i j k => by
      rw [basisUnit, LinearMap.smulRight_apply, map_smul, b.repr_self, Module.Basis.coord_apply,
        b.repr_self, Finsupp.single_apply]
      split_ifs
      · rw [one_smul]
      · rw [zero_smul]
  have hu2 : ∀ i j k, basisUnit b i j (b k) = if j = k then b i else 0 := fun i j k => by
    rw [basisUnit, LinearMap.smulRight_apply, Module.Basis.coord_apply, b.repr_self,
      Finsupp.single_apply, ite_smul, one_smul, zero_smul]
    exact if_congr eq_comm rfl rfl
  have hst : ∀ z : S, star (algebraMap S (Module.End S V) z) = algebraMap S _ (star z) := fun z => by
    refine hext _ _ fun i j => ?_
    rw [hstar, Module.algebraMap_end_apply, Module.algebraMap_end_apply, map_smul, map_smul,
      Finsupp.smul_apply, Finsupp.smul_apply, smul_eq_mul, smul_eq_mul, star_mul', b.repr_self,
      b.repr_self, Finsupp.single_apply, Finsupp.single_apply]
    rcases eq_or_ne i j with rfl | h
    · rw [if_pos rfl, star_one]
    · rw [if_neg h, if_neg h.symm, star_zero]
  have hEs : ∀ i j, star (basisUnit b i j) = basisUnit b j i := fun i j => by
    refine hext _ _ fun k l => ?_
    rw [hstar, hu1, hu1]
    split_ifs with h1 h2 h2
    · rw [Finsupp.single_apply, Finsupp.single_apply, if_pos h2.symm, if_pos h1.symm, star_one]
    · rw [Finsupp.single_apply, if_neg (Ne.symm h2), star_zero, Finsupp.zero_apply]
    · rw [Finsupp.zero_apply, star_zero, Finsupp.single_apply, if_neg (Ne.symm h1)]
    · rw [Finsupp.zero_apply, star_zero, Finsupp.zero_apply]
  have ht : ∀ X : Module.End S V, LinearMap.trace S V X = ∑ i, b.repr (X (b i)) i := fun X => by
    rw [LinearMap.trace_eq_matrix_trace S b]
    exact sum_congr rfl fun i _ => LinearMap.toMatrix_apply ..
  have htr : ∀ X : Module.End S V, LinearMap.trace S V (star X) = star (LinearMap.trace S V X) :=
    fun X => by
      rw [ht, ht, star_sum]
      exact sum_congr rfl fun i _ => hstar X i i
  have hsm : ∀ (r : R) (X : Module.End S V), r • X = algebraMap S (Module.End S V) (algebraMap R S r) * X :=
    fun r X => LinearMap.ext fun x => (algebraMap_smul S r (X x)).symm
  have hE1 : ∑ i, basisUnit b i i = 1 := LinearMap.ext fun x => by
    rw [LinearMap.sum_apply]
    exact b.sum_repr x
  refine isTraceFrame_of_matrixUnits (τ := reTrace V re) (E := basisUnit b) (fun r X => ?_)
    (fun X Y => congrArg re (LinearMap.trace_mul_comm S X Y))
    (fun X => (congrArg re (htr X)).trans (hre _)) (fun i j k l => ?_) hE1 hEs
    (fun t X => Algebra.commutes _ _) (by rw [h1, map_one]) (fun t => ?_) (fun t t' h => ?_)
    (fun t => ?_) (fun X => ?_)
  · rw [hsm, hsm, star_mul, hst, hR, Algebra.commutes]
  · rw [mul_basisUnit, hu2]
    split_ifs
    · rfl
    · exact LinearMap.ext fun x => smul_zero _
  · rw [hst, ← map_mul, hu, map_one]
  · rw [hst, ← map_mul, hst, hsk t t' h, map_neg]
  · rw [hst]
    simp only [← map_mul, ← map_sum]
    rw [hsq, Algebra.smul_def, map_mul, hsm]
  · have h2 : ∀ t i j, reTrace V re (X * star (algebraMap S (Module.End S V) (s t) * basisUnit b i j)) =
        re (b.repr (X (b j)) i * star (s t)) := fun t i j => by
      rw [star_mul, hEs, hst, ← mul_assoc, mul_basisUnit, ← Algebra.commutes, ← Algebra.smul_def]
      change re (LinearMap.trace S V _) = _
      rw [map_smul, LinearMap.trace_smulRight, smul_eq_mul, mul_comm]
      rfl
    have h3 : ∀ i j, ∑ t, re (b.repr (X (b j)) i * star (s t)) •
        (algebraMap S (Module.End S V) (s t) * basisUnit b i j) =
          b.repr (X (b j)) i • basisUnit b i j := fun i j => by
      conv_rhs => rw [← hf (b.repr (X (b j)) i), sum_smul]
      refine sum_congr rfl fun t _ => ?_
      rw [← Algebra.smul_def, smul_assoc]
    simp only [h2, Fintype.sum_prod_type]
    rw [sum_comm, sum_congr rfl fun i _ => sum_comm]
    simp only [h3]
    refine b.ext fun k => ?_
    simp only [LinearMap.sum_apply, LinearMap.smul_apply, hu2, smul_ite, smul_zero, sum_ite_eq',
      mem_univ, if_true]
    exact b.sum_repr (X (b k))

end LieCohomology
