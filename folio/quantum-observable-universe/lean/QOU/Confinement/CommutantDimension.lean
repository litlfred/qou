import Mathlib.Algebra.Module.PID
import Mathlib.Algebra.Polynomial.Module.AEval
import Mathlib.LinearAlgebra.Charpoly.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.RingTheory.Polynomial.Basic

/-!
# The commutant of an endomorphism has dimension at least `dim V`

For an endomorphism `f` of a finite-dimensional vector space `V` over a field `K`, the
endomorphisms commuting with `f` form a subspace of dimension `≥ dim V`
(`finrank_le_finrank_commutant`).

Proof. Make `V` a `K[X]`-module through `f`; it is torsion by Cayley–Hamilton. By the
structure theorem over the PID `K[X]` (`Module.equiv_directSum_of_isTorsion`),
`V ≅ A := ∏ᵢ K[X]/(pᵢ^eᵢ)` as `K[X]`-modules. `A` is a commutative ring, so multiplication by
any `a ∈ A` is `K[X]`-linear and transports to an endomorphism of `V` commuting with `f`.
The map `a ↦ (a · −)` is injective (evaluate at `1`), so `dim V = dim A ≤ dim (commutant f)`.

This is the input for the lower bound `rank 𝔰𝔩ₙ ≥ n − 1` (`LieRankSl`) and, through the
adjoint anti-involution, `rank 𝔰𝔭₂ₗ ≥ l` (`LieRankSp`).

Field-bound: dimensions (`finrank`) and the PID `K[X]` need a field.

-- Ref: [leitner2026] T4 (rank G = rank Lie G), atomicity chain (`AtomicityLieChain`).
-- Ref: classical (Frobenius); e.g. Jacobson, *Basic Algebra I*, §3.10 (PID structure theorem).
Tier: proved.
-/

set_option synthInstance.maxHeartbeats 400000

namespace QOU.Atomicity.Commutant

open Polynomial Module

universe u

variable {K : Type u} {V : Type u} [Field K] [AddCommGroup V] [Module K V] [FiniteDimensional K V]

/-- `V`, seen as a `K[X]`-module through `f`, is torsion (Cayley–Hamilton). -/
theorem isTorsion_aeval (f : Module.End K V) : Module.IsTorsion K[X] (Module.AEval' f) := by
  intro m
  refine ⟨⟨f.charpoly, mem_nonZeroDivisors_of_ne_zero (LinearMap.charpoly_monic f).ne_zero⟩, ?_⟩
  obtain ⟨v, rfl⟩ := (Module.AEval'.of f).surjective m
  show f.charpoly • Module.AEval'.of f v = 0
  rw [← Module.AEval.of_aeval_smul, LinearMap.aeval_self_charpoly]
  simp

/-- The commutant of `f` as a `K`-submodule of `End V`. -/
def commutant (f : Module.End K V) : Submodule K (Module.End K V) :=
  (Subalgebra.centralizer K {f}).toSubmodule

theorem mem_commutant {f g : Module.End K V} : g ∈ commutant f ↔ f * g = g * f := by
  simp [commutant, Subalgebra.mem_centralizer_iff]

/-- **Commutant bound.** The commutant of any endomorphism `f` of a finite-dimensional vector
space `V` has dimension at least `dim V`.

Proof: by the structure theorem over the PID `K[X]`, `V` (as a `K[X]`-module through `f`) is
isomorphic to the commutative ring `A = ∏ᵢ K[X]/(pᵢ^eᵢ)`. Multiplication by `a ∈ A` is
`K[X]`-linear, so transports to an endomorphism of `V` commuting with `f`; `a ↦ (·) * a` is
injective (evaluate at `1`). Hence `dim A = dim V ≤ dim (commutant f)`. -/
theorem finrank_le_finrank_commutant (f : Module.End K V) :
    finrank K V ≤ finrank K (commutant f) := by
  obtain ⟨ι, _, p, _, e, ⟨E⟩⟩ := Module.equiv_directSum_of_isTorsion (isTorsion_aeval f)
  let A := ∀ i : ι, K[X] ⧸ Ideal.span {p i ^ e i}
  let E' : Module.AEval' f ≃ₗ[K[X]] A := E.trans (DFinsupp.linearEquivFunOnFintype (R := K[X]))
  let of := Module.AEval'.of f
  let mul : A → (A →ₗ[K[X]] A) := fun a =>
    LinearMap.pi (fun i => LinearMap.mulLeft K[X] (a i) ∘ₗ LinearMap.proj i)
  have hmul : ∀ a b, mul a b = fun i => a i * b i := fun a b => rfl
  have hmulK : ∀ (c : K) (a b : A), mul (c • a) b = (C c : K[X]) • mul a b := by
    intro c a b; funext i
    show (c • a i) * b i = (C c : K[X]) • (a i * b i)
    rw [smul_mul_assoc, ← algebraMap_smul K[X] c (a i * b i), Polynomial.algebraMap_eq]
  let χ : A →ₗ[K] Module.End K V :=
    { toFun := fun a => of.symm.toLinearMap ∘ₗ
          ((E'.symm.toLinearMap ∘ₗ mul a ∘ₗ E'.toLinearMap).restrictScalars K) ∘ₗ of.toLinearMap
      map_add' := by
        intro a b; ext v
        simp only [LinearMap.add_apply, LinearMap.comp_apply, LinearMap.restrictScalars_apply,
          LinearEquiv.coe_coe, ← map_add]
        congr 2; funext i; exact add_mul (a i) (b i) _
      map_smul' := by
        intro c a; ext v
        simp only [LinearMap.smul_apply, LinearMap.comp_apply, LinearMap.restrictScalars_apply,
          LinearEquiv.coe_coe, RingHom.id_apply, hmulK, LinearEquiv.map_smul]
        rw [Module.AEval.C_smul, LinearEquiv.map_smul] }
  have hχ : ∀ a v, χ a v = of.symm (E'.symm (mul a (E' (of v)))) := fun a v => rfl
  have hcomm : ∀ a, χ a ∈ commutant f := by
    intro a
    rw [mem_commutant]
    ext v
    simp only [Module.End.mul_apply, hχ]
    rw [← Module.AEval'.of_symm_X_smul, ← LinearEquiv.map_smul, ← LinearMap.map_smul,
      ← LinearEquiv.map_smul, Module.AEval'.X_smul_of]
  have hinj : Function.Injective χ := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro a ha
    have := congrArg (fun g : Module.End K V => g (of.symm (E'.symm 1))) ha
    simp only [hχ, LinearEquiv.apply_symm_apply, LinearMap.zero_apply] at this
    have h1 : mul a 1 = a := by funext i; exact mul_one (a i)
    rw [h1] at this
    simpa using this
  let χ' : A →ₗ[K] commutant f := LinearMap.codRestrict _ χ hcomm
  have hinj' : Function.Injective χ' := fun a b h => hinj (congrArg Subtype.val h)
  have hA : finrank K A = finrank K V :=
    ((E'.restrictScalars K).symm.trans of.symm).finrank_eq
  rw [← hA]
  haveI : FiniteDimensional K A := LinearEquiv.finiteDimensional ((E'.restrictScalars K).symm.trans of.symm).symm
  exact LinearMap.finrank_le_finrank_of_injective hinj'

end QOU.Atomicity.Commutant
