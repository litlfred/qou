import Mathlib.Analysis.Complex.Basic
import Mathlib.RingTheory.AlgebraicIndependent.TranscendenceBasis
import Mathlib.Tactic
import MathlibExt.CechColimit
import QOU.Core.CutLimit

/-!
# Compiled drafts behind the first proof-pullback verdicts (2026-12-23)

Not part of the library: evidence for the entries of this folder marked `"checked": "lean"`.
Compiled with Lean v4.24.0; standard axioms only.
-/

universe w' w v u

namespace ProofPullbackChecks

theorem tet (z : ℂ) (hz : 0 < z.im) : 0 < (1 / (1 - z)).im ∧ 0 < (1 - 1 / z).im := by
  have h0 : z ≠ 0 := by rintro rfl; simp at hz
  have h1 : 1 - z ≠ 0 := fun h => by simp [← sub_eq_zero.mp h] at hz
  simpa [Complex.inv_im, neg_div] using
    ⟨div_pos hz (Complex.normSq_pos.2 h1), div_pos hz (Complex.normSq_pos.2 h0)⟩
/-- The same two signs over any ordered field, with `z = a + b i`. -/
theorem tetK {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] (a b : K) (hb : 0 < b) :
    0 < b / ((1 - a) ^ 2 + b ^ 2) ∧ 0 < b / (a ^ 2 + b ^ 2) := ⟨by positivity, by positivity⟩
theorem bch {R : Type*} [Ring R] (A B : R) :
    (1 + A) * (1 + B) - (1 + B) * (1 + A) = A * B - B * A := by noncomm_ring

/-- The Core theorem has the statement proved again in `InvSquareSeriesLocatedCut`. -/
example {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] [Archimedean K] {a : ℕ → K} {L C : K}
    (h : ∀ n : ℕ, |a n - L| ≤ C / ((n : K) + 1)) : QOU.Core.CutLimit.ConvergesTo a L := QOU.Core.CutLimit.convergesTo_of_rate h

section
open Polynomial
/-- If `K` is algebraic over `F[u]`, its transcendence degree over `F` is at most 1. -/
theorem trdeg_le_one {F K : Type*} [Field F] [CommRing K] [IsDomain K] [Algebra F K] (u : K)
    [Algebra.IsAlgebraic (Algebra.adjoin F ({u} : Set K)) K] : Algebra.trdeg F K ≤ 1 := by
  simpa using Algebra.IsAlgebraic.trdeg_le_cardinalMk F ({u} : Set K)
/-- Two or more rational expressions in one element `u` are algebraically dependent. -/
theorem rat_dep {F K ι : Type*} [Field F] [Field K] [Algebra F K] [Nontrivial ι]
    (u : K) (v : ι → K) (A B : ι → F[X]) (hB : ∀ r, aeval u (B r) ≠ 0)
    (h : ∀ r, aeval u (B r) * v r = aeval u (A r)) : ¬ AlgebraicIndependent F v := by
  intro hv
  let E := IntermediateField.adjoin F ({u} : Set K)
  have hu : u ∈ E := IntermediateField.mem_adjoin_simple_self F u
  have mem (p : F[X]) : aeval u p ∈ E := by
    exact (Algebra.adjoin_le (S := E.toSubalgebra) (by simpa using hu)) (aeval_mem_adjoin_singleton F u)
  have hE (r : ι) : v r ∈ E := by
    rw [eq_div_of_mul_eq (hB r) ((mul_comm _ _).trans (h r))]
    exact E.div_mem (mem _) (mem _)
  have hv' : AlgebraicIndependent F (fun r => (⟨v r, hE r⟩ : E)) :=
    AlgebraicIndependent.of_comp E.val (by simpa [Function.comp_def] using hv)
  have halg : Algebra.IsAlgebraic (Algebra.adjoin F ({⟨u, hu⟩} : Set E)) E := by
    refine ⟨fun x => ?_⟩
    obtain ⟨a, b, e⟩ := (IntermediateField.mem_adjoin_simple_iff F (x : K)).1 x.2
    have hc (p : F[X]) : ((aeval (⟨u, hu⟩ : E) p : E) : K) = aeval u p :=
      (aeval_algHom_apply E.val (⟨u, hu⟩ : E) p).symm
    by_cases hb : aeval u b = 0
    · have : x = 0 := Subtype.ext (by simp [e, hb])
      exact this ▸ isAlgebraic_zero
    · refine ⟨C ⟨_, aeval_mem_adjoin_singleton F (p := b) _⟩ * X -
        C ⟨_, aeval_mem_adjoin_singleton F (p := a) _⟩, fun h0 => hb ?_, ?_⟩
      · have h1 := congrArg (fun p => (((p.coeff 1 : Algebra.adjoin F ({⟨u, hu⟩} : Set E)) : E) : K)) h0
        simpa [hc] using h1
      · apply Subtype.ext
        simp [Algebra.algebraMap_eq_smul_one, Subalgebra.smul_def, hc, e, mul_div_cancel₀ _ hb]
  have := trdeg_le_one (F := F) (K := E) ⟨u, hu⟩
  have h2 := hv'.lift_cardinalMk_le_trdeg
  have h3 : Cardinal.mk ι ≤ 1 := by simpa using h2.trans (Cardinal.lift_le.2 this)
  exact not_subsingleton ι (Cardinal.le_one_iff_subsingleton.mp h3)
end

end ProofPullbackChecks

open CategoryTheory Opposite 
namespace CentralExtension.CechGerbe
/-- Pulling a Čech `H²` class back twice is pulling back along the composite, for a presheaf of
groups on any category. -/
theorem H2.pull_pull {C : Type u} [Category.{v} C] {I J L : Type w'} {U : I → C} {V : J → C} {W : L → C}
    (r : J → I) (f : ∀ j, V j ⟶ U (r j)) (r' : L → J) (f' : ∀ m, W m ⟶ V (r' m))
    {𝒜 : Cᵒᵖ ⥤ GrpCat.{w}} (z : H2 U 𝒜) :
    H2.pull r' f' (H2.pull r f z) = H2.pull (r ∘ r') (fun m => f' m ≫ f (r' m)) z := by
  induction z using Quot.ind with
  | mk c =>
    refine congrArg (Quot.mk _) ?_
    rcases c with ⟨⟨ev, nat⟩, hc⟩
    simp only [TwoCocycle.pull, pullTwoCochain, Category.assoc, Function.comp_apply]
end CentralExtension.CechGerbe
