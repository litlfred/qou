import QOU.Confinement.SemidefiniteKKT
import Mathlib.Analysis.Analytic.Constructions
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Algebra.Star.Module
import Mathlib.Data.Real.Star
import Mathlib.Topology.Algebra.Module.FiniteDimension
import QOU.Transcendental.Analysis.AnalyticImplicit
import QOU.Transcendental.Confinement.KKTMap

/-!
# The optimal value of an analytic family of semidefinite programs

The stability index is the optimal value of a semidefinite program whose data `A i q`, `m i q`, `C q`
depend analytically on `q`. The program lives in a finite-dimensional real star algebra `E` with a
positive trace: a direct sum of matrix blocks is an example. If the optimal pair at `q₀` is strictly
complementary, and primal and dual non-degenerate, then the optimal value is analytic near `q₀`.
Uniqueness and continuity of the optimal pair are not hypotheses.

The proof solves the optimality system for the roots `(a, y, b)` by the analytic implicit function
theorem. `IsOptimalPair.linearised_eq_zero` makes the derivative invertible. The solution satisfies
`a b + b a = 0`, so `a b` anticommutes with `a + b`. At `q₀` only `0` does that, and this is an open
condition, so `a b = 0` near `q₀`. Positivity of `X = a²` and `Z = b²` is automatic.

Archimedean step: T3 `exists_analyticAt_isSDPValue`
-/

open Filter Topology

namespace QOU.Confinement

variable {E ι : Type*} [NormedRing E] [NormedAlgebra ℝ E] [FiniteDimensional ℝ E] [StarRing E]
  [StarModule ℝ E] [Fintype ι]

/-- **The optimal value is analytic at a non-degenerate optimum.** -/
theorem exists_analyticAt_isSDPValue {τ : E → ℝ} (H : IsPositiveTrace ℝ τ)
    {A : ι → ℝ → E} {m : ι → ℝ → ℝ} {C : ℝ → E} {q₀ : ℝ}
    (hAs : ∀ i q, star (A i q) = A i q) (hCs : ∀ q, star (C q) = C q)
    (hA : ∀ i, AnalyticAt ℝ (A i) q₀) (hm : ∀ i, AnalyticAt ℝ (m i) q₀) (hC : AnalyticAt ℝ C q₀)
    {a b : E} {y : ι → ℝ} (ho : IsOptimalPair τ (A · q₀) (m · q₀) (C q₀) a y b)
    (hn : IsNondegenerate τ (A · q₀) a b) :
    ∃ v : ℝ → ℝ, AnalyticAt ℝ v q₀ ∧ ∀ᶠ q in 𝓝 q₀, IsSDPValue τ (A · q) (m · q) (C q) (v q) := by
  haveI : CompleteSpace E := FiniteDimensional.complete ℝ E
  let 𝒮 := selfAdjoint.submodule ℝ E
  haveI : CompleteSpace 𝒮 := FiniteDimensional.complete ℝ 𝒮
  let τ' : E →L[ℝ] ℝ := LinearMap.toContinuousLinearMap
    { toFun := τ, map_add' := H.add, map_smul' := H.smul }
  let P : E →L[ℝ] 𝒮 := LinearMap.toContinuousLinearMap (selfAdjointPart ℝ : E →ₗ[ℝ] selfAdjoint E)
  have hP0 : ∀ x : E, star x = x → P x = 0 → x = 0 := fun x hx h => by
    have h1 : (P x : E) = x := (show IsSelfAdjoint x from hx).coe_selfAdjointPart_apply ℝ
    rw [← h1, h]; rfl
  have hst : ∀ x : 𝒮, star (x : E) = x := fun x => x.2
  let e₀ : 𝒮 × (ι → ℝ) × 𝒮 := (⟨a, ho.star_a⟩, y, ⟨b, ho.star_b⟩)
  have hba : b * a = 0 := by
    have := congrArg star ho.compl
    rwa [star_mul, ho.star_a, ho.star_b, star_zero] at this
  -- the optimality system is analytic
  have hF : AnalyticAt ℝ (kktMap τ' A m C P) (q₀, e₀) := by
    have hq : AnalyticAt ℝ (fun p : ℝ × (𝒮 × (ι → ℝ) × 𝒮) => p.1) (q₀, e₀) := analyticAt_fst
    have ha : AnalyticAt ℝ (fun p : ℝ × (𝒮 × (ι → ℝ) × 𝒮) => (p.2.1 : E)) (q₀, e₀) :=
      (𝒮.subtypeL.comp ((ContinuousLinearMap.fst ℝ 𝒮 _).comp
        (ContinuousLinearMap.snd ℝ ℝ (𝒮 × (ι → ℝ) × 𝒮)))).analyticAt _
    have hb : AnalyticAt ℝ (fun p : ℝ × (𝒮 × (ι → ℝ) × 𝒮) => (p.2.2.2 : E)) (q₀, e₀) :=
      (𝒮.subtypeL.comp ((ContinuousLinearMap.snd ℝ (ι → ℝ) 𝒮).comp ((ContinuousLinearMap.snd ℝ 𝒮 _).comp
        (ContinuousLinearMap.snd ℝ ℝ (𝒮 × (ι → ℝ) × 𝒮))))).analyticAt _
    have hy : ∀ k, AnalyticAt ℝ (fun p : ℝ × (𝒮 × (ι → ℝ) × 𝒮) => p.2.2.1 k) (q₀, e₀) := fun k =>
      ((ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : ι => ℝ) k).comp
        ((ContinuousLinearMap.fst ℝ (ι → ℝ) 𝒮).comp ((ContinuousLinearMap.snd ℝ 𝒮 _).comp
          (ContinuousLinearMap.snd ℝ ℝ (𝒮 × (ι → ℝ) × 𝒮))))).analyticAt _
    refine AnalyticAt.prod ?_ (AnalyticAt.prod ?_ ?_)
    · exact (P.analyticAt _).comp ((ha.mul hb).add (hb.mul ha))
    · exact analyticAt_pi_iff.2 fun k => ((τ'.analyticAt _).comp
        (((hA k).comp_of_eq hq rfl).mul (ha.mul ha))).sub ((hm k).comp_of_eq hq rfl)
    · exact (P.analyticAt _).comp (((Finset.univ.analyticAt_fun_sum fun k _ =>
        (hy k).smul ((hA k).comp_of_eq hq rfl)).add (hb.mul hb)).sub (hC.comp_of_eq hq rfl))
  have hF0 : kktMap τ' A m C P (q₀, e₀) = 0 := by
    refine Prod.ext ?_ (Prod.ext ?_ ?_)
    · simp [kktMap, e₀, ho.compl, hba]
    · funext i; exact sub_eq_zero.2 (ho.primal i)
    · simp only [kktMap, e₀, ho.dual, sub_self, map_zero]; rfl
  -- it is injective
  have hinj : Function.Injective (kktLin τ' (A · q₀) P a b) := by
    rw [injective_iff_map_eq_zero]
    rintro ⟨α, η, β⟩ h
    have h1 : a * β.1 + α.1 * b + β.1 * a + b * α.1 = 0 :=
      hP0 _ (by simp only [star_add, star_mul, ho.star_a, ho.star_b, hst]; abel) (congrArg Prod.fst h)
    have h2 : ∀ i, τ (A i q₀ * (a * α.1 + α.1 * a)) = 0 := fun i =>
      congrFun (congrArg (fun e => e.2.1) h) i
    have h3 : ∑ i, η i • A i q₀ + (b * β.1 + β.1 * b) = 0 :=
      hP0 _ (by simp only [star_add, star_mul, star_sum, star_smul, star_trivial, hAs, ho.star_b, hst]
                abel) (congrArg (fun e => e.2.2) h)
    obtain ⟨k1, k2, k3⟩ := ho.linearised_eq_zero H hn (hst α) (hst β) h1 h2 h3
    exact Prod.ext (Subtype.ext k1) (Prod.ext k2 (Subtype.ext k3))
  obtain ⟨φ, hφ0, hφ, hev⟩ := QOU.Transcendental.Analysis.exists_analyticAt_implicit hF hF0
    (LinearEquiv.ofInjectiveEndo _ hinj).toContinuousLinearEquiv
    (fun e => fderiv_kktMap _ _ _ _ P q₀ e₀ e hF.differentiableAt)
  -- near `q₀` the anticommuting roots have product zero
  let anti : E →L[ℝ] (E →L[ℝ] E) := ContinuousLinearMap.mul ℝ E + (ContinuousLinearMap.mul ℝ E).flip
  have hanti : ∀ᶠ q in 𝓝 q₀, Function.Injective (anti ((φ q).1.1 + (φ q).2.2.1)) := by
    have hi : Function.Injective ((anti (a + b)) : E →ₗ[ℝ] E) := by
      rw [injective_iff_map_eq_zero]
      intro x hx
      obtain ⟨c, hc, hu, hs⟩ := hn.strict
      exact H.eq_zero_of_anticomm hc hu (hs ▸ hx)
    let L := (LinearEquiv.ofInjectiveEndo _ hi).toContinuousLinearEquiv
    have hL : (L : E →L[ℝ] E) = anti (a + b) := by ext x; rfl
    have hc : ContinuousAt (fun q => anti ((φ q).1.1 + (φ q).2.2.1)) q₀ := by
      refine anti.continuous.continuousAt.comp ?_
      exact (continuous_subtype_val.continuousAt.comp (continuousAt_fst.comp hφ.continuousAt)).add
        (continuous_subtype_val.continuousAt.comp
          (continuousAt_snd.comp (continuousAt_snd.comp hφ.continuousAt)))
    have hm := hc.eventually_mem (s := Set.range ((↑) : (E ≃L[ℝ] E) → E →L[ℝ] E))
      (by rw [show anti ((φ q₀).1.1 + (φ q₀).2.2.1) = (L : E →L[ℝ] E) by rw [hφ0, hL]]
          exact ContinuousLinearEquiv.nhds L)
    filter_upwards [hm] with q hq
    obtain ⟨L', hL'⟩ := hq
    rw [← hL']; exact L'.injective
  refine ⟨fun q => ∑ k, (φ q).2.1 k * m k q, Finset.univ.analyticAt_fun_sum fun k _ =>
    ((((ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : ι => ℝ) k).comp
      ((ContinuousLinearMap.fst ℝ (ι → ℝ) 𝒮).comp (ContinuousLinearMap.snd ℝ 𝒮 _))).analyticAt
        _).comp hφ).mul (hm k), ?_⟩
  filter_upwards [hev, hanti] with q hq hi
  have h1 : (φ q).1.1 * (φ q).2.2.1 + (φ q).2.2.1 * (φ q).1.1 = 0 :=
    hP0 _ (by simp only [star_add, star_mul, hst]; abel) (congrArg Prod.fst hq)
  refine IsOptimalPair.isSDPValue H
    { star_a := hst _, star_b := hst _
      primal := fun i => sub_eq_zero.1 (congrFun (congrArg (fun e => e.2.1) hq) i)
      dual := sub_eq_zero.1 (hP0 _ (by
        simp only [star_add, star_sub, star_mul, star_sum, star_smul, star_trivial, hAs, hCs, hst])
        (congrArg (fun e => e.2.2) hq))
      compl := hi ?_ }
  have h2 : (φ q).2.2.1 * (φ q).1.1 = -((φ q).1.1 * (φ q).2.2.1) := eq_neg_of_add_eq_zero_right h1
  rw [map_zero]
  change ((φ q).1.1 + (φ q).2.2.1) * ((φ q).1.1 * (φ q).2.2.1) +
    (φ q).1.1 * (φ q).2.2.1 * ((φ q).1.1 + (φ q).2.2.1) = 0
  rw [add_mul, mul_add, ← mul_assoc (φ q).2.2.1, h2,
    show (φ q).1.1 * (φ q).2.2.1 * (φ q).1.1 = (φ q).1.1 * ((φ q).2.2.1 * (φ q).1.1) from mul_assoc _ _ _,
    h2]
  noncomm_ring

end QOU.Confinement
