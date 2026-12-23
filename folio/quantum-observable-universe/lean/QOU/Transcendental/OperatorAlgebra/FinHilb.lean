import QOU.OperatorAlgebra.MatCat
import QOU.Transcendental.OperatorAlgebra.CStarCategory
import QOU.Transcendental.OperatorAlgebra.HaploidQSystemIff
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.InnerProductSpace.StarOrder
import Mathlib.Analysis.CStarAlgebra.ContinuousLinearMap

/-!
# Finite-dimensional Hilbert spaces form a C*-tensor category

`FinHilb` is `MatCat ℂ`: the finite index types `ι`, standing for the Hilbert spaces
`ℓ²(ι) = EuclideanSpace ℂ ι`, with complex matrices as morphisms. The category, the tensor
product and the dagger (conjugate transpose) are algebraic and come from
`QOU.OperatorAlgebra.MatCat`. This module adds the one archimedean ingredient, the operator
norm, and so gives the first instance of `CStarCategory`.

Archimedean step: T3 `matrix_operator_bridge` — a matrix acts on `ℓ²` as a bounded operator;
this is a bijection that turns matrix product into composition, the conjugate transpose into the
Hilbert-space adjoint, and preserves sums and scalar multiples. Every axiom of a C*-norm is then
the corresponding fact about the operator norm, and `f* f = g* g` holds with `g = (f* f)^{1/2}`.

## Base ring (§7c)

`ℂ`: a C*-category is over the complex numbers.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory

namespace QOU.OperatorAlgebra

open DaggerMonoidal

/-- Finite-dimensional Hilbert spaces `ℓ²(ι)`, with their linear maps as matrices. -/
abbrev FinHilb : Type 1 := MatCat ℂ

namespace FinHilb

noncomputable section

/-- The Hilbert space `ℓ²(ι)`. -/
abbrev H (X : FinHilb) : Type := EuclideanSpace ℂ X.ι

/-- The matrix `⟨e_j, T e_i⟩` of an operator. -/
def ent {X Y : FinHilb} (T : H X →L[ℂ] H Y) : X ⟶ Y :=
  fun j i => T (EuclideanSpace.single i 1) j

/-- The operator `ℓ²(ι) → ℓ²(κ)` of a matrix. -/
def toCLM {X Y : FinHilb} (a : X ⟶ Y) : H X →L[ℂ] H Y :=
  LinearMap.toContinuousLinearMap
    { toFun := fun v => WithLp.toLp 2 (fun j => ∑ i, a j i * v i)
      map_add' := fun v w => PiLp.ext fun j => by
        simp [mul_add, Finset.sum_add_distrib]
      map_smul' := fun c v => PiLp.ext fun j => by
        simp [Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => by ring }

/-- **The archimedean step.** Matrices are the bounded operators between the spaces `ℓ²(ι)`:
`toCLM` and `ent` are inverse bijections, and `toCLM` sends the matrix product to composition,
the conjugate transpose to the Hilbert-space adjoint, and sums and scalar multiples to sums and
scalar multiples. -/
theorem matrix_operator_bridge :
    (∀ {X Y : FinHilb} (a : X ⟶ Y), ent (toCLM a) = a) ∧
    (∀ {X Y : FinHilb} (T : H X →L[ℂ] H Y), toCLM (ent T) = T) ∧
    (∀ {X Y Z : FinHilb} (a : X ⟶ Y) (b : Y ⟶ Z), toCLM (a ≫ b) = (toCLM b).comp (toCLM a)) ∧
    (∀ {X Y : FinHilb} (a : X ⟶ Y), toCLM (dag a) = ContinuousLinearMap.adjoint (toCLM a)) ∧
    (∀ {X Y : FinHilb} (a b : X ⟶ Y), toCLM (a + b) = toCLM a + toCLM b) ∧
    (∀ {X Y : FinHilb} (r : ℂ) (a : X ⟶ Y), toCLM (r • a) = r • toCLM a) := by
  have toCLM_apply : ∀ {X Y : FinHilb} (a : X ⟶ Y) (v : H X) (j : Y.ι),
      toCLM a v j = ∑ i, a j i * v i := fun _ _ _ => rfl
  -- an operator is determined by its matrix
  have apply_eq : ∀ {X Y : FinHilb} (T : H X →L[ℂ] H Y) (v : H X) (j : Y.ι),
      T v j = ∑ i, ent T j i * v i := by
    intro X Y T v j
    conv_lhs => rw [← (EuclideanSpace.basisFun X.ι ℂ).sum_repr v]
    simp only [map_sum, map_smul, EuclideanSpace.basisFun_repr, EuclideanSpace.basisFun_apply]
    have h := map_sum (EuclideanSpace.proj (𝕜 := ℂ) j)
      (fun x => v x • T (EuclideanSpace.single x 1)) Finset.univ
    simp only [map_smul, smul_eq_mul] at h
    refine (h.trans ?_ : EuclideanSpace.proj (𝕜 := ℂ) j _ = _)
    exact Finset.sum_congr rfl fun i _ => mul_comm _ _
  have ent_toCLM : ∀ {X Y : FinHilb} (a : X ⟶ Y), ent (toCLM a) = a := by
    intro X Y a
    refine MatCat.hom_ext fun j i => ?_
    simp [ent, toCLM_apply, EuclideanSpace.single_apply]
  have ext : ∀ {X Y : FinHilb} {T S : H X →L[ℂ] H Y}, ent T = ent S → T = S := by
    intro X Y T S h
    exact ContinuousLinearMap.ext fun v => PiLp.ext fun j => by rw [apply_eq, apply_eq, h]
  have toCLM_ent : ∀ {X Y : FinHilb} (T : H X →L[ℂ] H Y), toCLM (ent T) = T :=
    fun T => ext (ent_toCLM _)
  refine ⟨ent_toCLM, toCLM_ent, ?_, ?_, ?_, ?_⟩
  · intro X Y Z a b
    refine ext ?_
    rw [ent_toCLM]
    refine MatCat.hom_ext fun l i => ?_
    show (a ≫ b) l i = ent ((toCLM b).comp (toCLM a)) l i
    rw [MatCat.comp_apply, ent, ContinuousLinearMap.comp_apply, toCLM_apply]
    refine Finset.sum_congr rfl fun j _ => ?_
    congr 1
    rw [toCLM_apply]; simp [EuclideanSpace.single_apply]
  · intro X Y a
    refine ext ?_
    rw [ent_toCLM]
    refine MatCat.hom_ext fun i j => ?_
    calc dag a i j = starRingEnd ℂ (a j i) := rfl
      _ = starRingEnd ℂ (inner ℂ (EuclideanSpace.single j (1 : ℂ))
            (toCLM a (EuclideanSpace.single i 1))) := by
          rw [EuclideanSpace.inner_single_left]; simp [toCLM_apply, EuclideanSpace.single_apply]
      _ = starRingEnd ℂ (inner ℂ (ContinuousLinearMap.adjoint (toCLM a)
            (EuclideanSpace.single j 1)) (EuclideanSpace.single i (1 : ℂ))) := by
          rw [ContinuousLinearMap.adjoint_inner_left]
      _ = inner ℂ (EuclideanSpace.single i (1 : ℂ))
            (ContinuousLinearMap.adjoint (toCLM a) (EuclideanSpace.single j 1)) :=
          inner_conj_symm _ _
      _ = ent (ContinuousLinearMap.adjoint (toCLM a)) i j := by
          rw [EuclideanSpace.inner_single_left]; simp [ent]
  · intro X Y a b
    exact ContinuousLinearMap.ext fun v => PiLp.ext fun j => by
      simp [toCLM_apply, MatCat.add_apply, add_mul, Finset.sum_add_distrib]
  · intro X Y r a
    exact ContinuousLinearMap.ext fun v => PiLp.ext fun j => by
      simp [toCLM_apply, MatCat.smul_apply, Finset.mul_sum, mul_assoc]

/-- The operator norm makes `FinHilb` a C*-category. -/
noncomputable instance : CStarCategory FinHilb where
  norm f := ‖toCLM f‖
  norm_add_le f g := by
    show ‖toCLM (f + g)‖ ≤ _
    rw [matrix_operator_bridge.2.2.2.2.1]; exact norm_add_le _ _
  norm_smul r f := by
    show ‖toCLM (r • f)‖ = _
    rw [matrix_operator_bridge.2.2.2.2.2]; exact norm_smul _ _
  eq_zero_of_norm f h := by
    have h0 : toCLM f = 0 := norm_eq_zero.1 h
    rw [← matrix_operator_bridge.1 f, h0]
    rfl
  norm_comp_le f g := by
    show ‖toCLM (f ≫ g)‖ ≤ _
    rw [matrix_operator_bridge.2.2.1, mul_comm]; exact ContinuousLinearMap.opNorm_comp_le _ _
  norm_comp_dag f := by
    show ‖toCLM (f ≫ dag f)‖ = _
    rw [matrix_operator_bridge.2.2.1, matrix_operator_bridge.2.2.2.1]
    exact ContinuousLinearMap.norm_adjoint_comp_self _
  exists_comp_dag {Y Z} f := by
    obtain ⟨hent, htoCLM, hcomp, hdag, -, -⟩ := matrix_operator_bridge
    set a : H Y →L[ℂ] H Y := (ContinuousLinearMap.adjoint (toCLM f)).comp (toCLM f)
    have ha : 0 ≤ a := (ContinuousLinearMap.nonneg_iff_isPositive a).2
      (ContinuousLinearMap.isPositive_adjoint_comp_self _)
    have hs := (CFC.sqrt_nonneg a).isSelfAdjoint
    refine ⟨ent (CFC.sqrt a), ?_⟩
    rw [← hent (f ≫ dag f), ← hent (ent (CFC.sqrt a) ≫ dag (ent (CFC.sqrt a))), hcomp, hcomp,
      hdag, hdag, htoCLM]
    congr 1
    rw [← ContinuousLinearMap.star_eq_adjoint, hs.star_eq]
    exact (CFC.sqrt_mul_sqrt_self a ha).symm

/-- **Haploid algebras in finite-dimensional Hilbert spaces.** On a haploid algebra in `FinHilb`, a
Frobenius form exists if and only if the algebra is isomorphic, by a positive automorphism, to a
Q-system: `haploid_isFrobenius_iff_isQSystem` in the C*-tensor category `FinHilb`, whose unit is
simple (`MatCat.end_unit_eq_smul`). -/
theorem haploid_isFrobenius_iff_isQSystem_finHilb {X : FinHilb} [MonObj X] (hX : IsHaploid ℂ X) :
    (∃ ε : X ⟶ 𝟙_ FinHilb, IsFrobeniusForm ε) ↔
      ∃ (e : X ≅ X) (γ : ℝ), 0 < γ ∧ 0 ≤ (CStarCategory.endModel X).equiv e.inv ∧
        @IsQSystem ℂ FinHilb _ _ _ _ _ _ _ X (MonObj.ofIso e) (γ : ℂ) :=
  haploid_isFrobenius_iff_isQSystem (fun f => ⟨_, MatCat.end_unit_eq_smul f⟩) hX

end

end FinHilb

end QOU.OperatorAlgebra
