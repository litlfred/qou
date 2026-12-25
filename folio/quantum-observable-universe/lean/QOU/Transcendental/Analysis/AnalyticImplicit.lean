import Mathlib.Analysis.Analytic.Inverse
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv

/-!
# The analytic implicit function theorem, one parameter

If `F (q, e)` is analytic at `(q₀, e₀)`, vanishes there, and its partial derivative in `e` is
invertible, then `F (q, φ q) = 0` for an analytic `φ` with `φ q₀ = e₀`. The proof applies the
analytic inverse function theorem to `(q, e) ↦ (q, F (q, e))`, whose derivative is the shear
`(s, e) ↦ (s, A s + L e)`. The field is any complete nontrivially normed field.
-/

open Filter Topology

namespace QOU.Transcendental.Analysis

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜] [CompleteSpace 𝕜] {E G : Type*}
  [NormedAddCommGroup E] [NormedSpace 𝕜 E] [CompleteSpace E]
  [NormedAddCommGroup G] [NormedSpace 𝕜 G]

/-- The shear `(s, e) ↦ (s, A s + L e)` for an invertible `L`. -/
def shearEquiv (A : 𝕜 →L[𝕜] G) (L : E ≃L[𝕜] G) : (𝕜 × E) ≃L[𝕜] (𝕜 × G) :=
  ContinuousLinearEquiv.equivOfInverse
    ((ContinuousLinearMap.fst 𝕜 𝕜 E).prod
      (A.comp (ContinuousLinearMap.fst 𝕜 𝕜 E) + (L : E →L[𝕜] G).comp (ContinuousLinearMap.snd 𝕜 𝕜 E)))
    ((ContinuousLinearMap.fst 𝕜 𝕜 G).prod
      ((L.symm : G →L[𝕜] E).comp (ContinuousLinearMap.snd 𝕜 𝕜 G -
        A.comp (ContinuousLinearMap.fst 𝕜 𝕜 G))))
    (fun p => by ext <;> simp) (fun p => by ext <;> simp)

/-- **Analytic implicit function theorem**, for one parameter. -/
theorem exists_analyticAt_implicit {F : 𝕜 × E → G} {q₀ : 𝕜} {e₀ : E}
    (hF : AnalyticAt 𝕜 F (q₀, e₀)) (h₀ : F (q₀, e₀) = 0) (L : E ≃L[𝕜] G)
    (hL : ∀ e, fderiv 𝕜 F (q₀, e₀) (0, e) = L e) :
    ∃ φ : 𝕜 → E, φ q₀ = e₀ ∧ AnalyticAt 𝕜 φ q₀ ∧ ∀ᶠ q in 𝓝 q₀, F (q, φ q) = 0 := by
  let Φ : 𝕜 × E → 𝕜 × G := fun p => (p.1, F p)
  let A : 𝕜 →L[𝕜] G := (fderiv 𝕜 F (q₀, e₀)).comp (ContinuousLinearMap.inl 𝕜 𝕜 E)
  let i := shearEquiv A L
  have hΦa : AnalyticAt 𝕜 Φ (q₀, e₀) := analyticAt_fst.prod hF
  have hd : HasStrictFDerivAt Φ (i : (𝕜 × E) →L[𝕜] (𝕜 × G)) (q₀, e₀) := by
    have h := (hasStrictFDerivAt_fst (𝕜 := 𝕜) (E := 𝕜) (F := E) (p := (q₀, e₀))).prodMk
      hF.hasStrictFDerivAt
    convert h using 1
    refine ContinuousLinearMap.ext fun p => Prod.ext rfl ?_
    change A p.1 + L p.2 = fderiv 𝕜 F (q₀, e₀) p
    rw [← hL, ← show fderiv 𝕜 F (q₀, e₀) (p.1, 0) = A p.1 from rfl, ← map_add]
    simp
  let e := hd.toOpenPartialHomeomorph Φ
  have hsrc : (q₀, e₀) ∈ e.source := hd.mem_toOpenPartialHomeomorph_source
  have hinv : AnalyticAt 𝕜 e.symm (Φ (q₀, e₀)) :=
    e.analyticAt_symm' (i := i) hsrc hΦa hd.hasFDerivAt.fderiv
  have hΦ₀ : Φ (q₀, e₀) = (q₀, 0) := Prod.ext rfl h₀
  rw [hΦ₀] at hinv
  refine ⟨fun q => (e.symm (q, 0)).2, ?_, ?_, ?_⟩
  · have : e.symm (Φ (q₀, e₀)) = (q₀, e₀) := e.left_inv hsrc
    simp only
    rw [← hΦ₀, this]
  · exact analyticAt_snd.comp (hinv.comp (f := fun q : 𝕜 => (q, (0 : G)))
      (analyticAt_id.prod analyticAt_const))
  · have ht : ∀ᶠ q in 𝓝 q₀, ((q, 0) : 𝕜 × G) ∈ e.target := by
      have hc : ContinuousAt (fun q : 𝕜 => ((q, 0) : 𝕜 × G)) q₀ := by fun_prop
      refine hc (e.open_target.mem_nhds ?_)
      have := e.map_source hsrc
      rwa [show e (q₀, e₀) = (q₀, 0) from hΦ₀] at this
    filter_upwards [ht] with q hq
    have h1 : Φ (e.symm (q, 0)) = (q, 0) := e.right_inv hq
    have h2 : (e.symm (q, 0)).1 = q := congrArg Prod.fst h1
    have h3 : F (e.symm (q, 0)) = 0 := congrArg Prod.snd h1
    rw [show ((q, (e.symm (q, 0)).2) : 𝕜 × E) = e.symm (q, 0) from Prod.ext h2.symm rfl]
    exact h3

end QOU.Transcendental.Analysis
