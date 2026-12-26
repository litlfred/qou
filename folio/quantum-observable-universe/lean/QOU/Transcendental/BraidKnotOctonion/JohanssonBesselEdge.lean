import QOU.Transcendental.MathlibExt.BesselAiryReal
import QOU.Transcendental.MathlibExt.BesselAiryReal.AiryAiZero
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Topology.UniformSpace.UniformConvergence

/-!
# QOU.BraidsAndKnots.JohanssonBesselEdge — Johansson's Lemma 3.9, the Airy-scale Bessel edge bound

-- Ref: [johansson2001] Lemma 3.9, eqs. (3.41)–(3.42), p. 283 (journal pagination).

**Scope.** Johansson states, with `x = 2√α + ξ α^{1/6}` and `J_x` the Bessel function of the
first kind of order `x`: for every `M₀ > 0` there is `C = C(M₀)` with

* (3.41) `|J_x(2√α)| ≤ C α^{−1/6} exp(−¼ · min(¼ α^{1/6}, |ξ|^{1/2}) · |ξ|)` for `ξ ∈ [−M₀, ∞)`;
* (3.42) `α^{1/6} J_x(2√α) → Ai(ξ)` as `α → ∞`, uniformly for `ξ ∈ [−M₀, M₀]`.

The paper gives no proof: it says the lemma "can be deduced from classical asymptotic results
[Wa]" (Watson's treatise) or by steepest descent on its integral (3.28) as in [Jo3, §5]. This file
states it as `JohanssonLemma39`; it is **proved** in `JohanssonLemma39/JohanssonLemma39.lean`
(`johanssonLemma39`), by steepest descent on Schläfli's integral
(`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`).

**Reading of the quantifier on `α`.** The source leaves the range of `α` implicit. We state
(3.41) for all `α ≥ α₀` with `α₀` existentially quantified alongside `C`. That is the *weakest*
reading (it is implied by "for all `α > 0`"), so a consumer that assumes it assumes no more than the
source asserts.

**What the corpus may and may not draw from it** (triage of PR #10238, item 35). The bound decays
like `exp(−|ξ|^{3/2}/4)` and then `exp(−α^{1/6}|ξ|/16)`: it is exponential / stretched-exponential
in `ξ`, **not super-exponential**. It is an edge estimate for one Bessel function, and on its own it
does not give the bulk variance-ratio limit `sigRatio_tendsto` of
`M1DescentDPPConvergence.DescentDPPMarginConvergence`.

The Bessel and Airy functions are those of `MathlibExt.BesselAiry` (power-series definitions with
proved summability).
-/

namespace QOU.BraidsAndKnots.JohanssonBesselEdge

open Real Filter Topology MathlibExt.BesselAiry

/-- The Airy-scale order `x(α, ξ) = 2√α + ξ α^{1/6}`. -/
noncomputable def edgeOrder (α ξ : ℝ) : ℝ := 2 * Real.sqrt α + ξ * α ^ (1 / 6 : ℝ)

/-- The rescaled Bessel value `α^{1/6} J_{x(α,ξ)}(2√α)`. -/
noncomputable def edgeBessel (α ξ : ℝ) : ℝ :=
  α ^ (1 / 6 : ℝ) * besselJ (edgeOrder α ξ) (2 * Real.sqrt α)

/-- **(3.41)**, the Airy-scale tail bound, for one `M₀`. -/
def JohanssonTailBound (M₀ : ℝ) : Prop :=
  ∃ C α₀ : ℝ, ∀ α ≥ α₀, ∀ ξ ≥ -M₀,
    |besselJ (edgeOrder α ξ) (2 * Real.sqrt α)| ≤
      C * α ^ (-(1 / 6 : ℝ)) *
        Real.exp (-(1 / 4) * min ((1 / 4) * α ^ (1 / 6 : ℝ)) (|ξ| ^ (1 / 2 : ℝ)) * |ξ|)

/-- **(3.42)**, the uniform Airy limit on `[−M₀, M₀]`. -/
def JohanssonAiryLimit (M₀ : ℝ) : Prop :=
  TendstoUniformlyOn (fun α ξ => edgeBessel α ξ) airyAi atTop (Set.Icc (-M₀) M₀)

/-- **Johansson, Lemma 3.9** (proved as `johanssonLemma39`; the source refers to [Wa] for it).

Cited result: arxiv-math-9906120v3#lemma:3.9 -/
def JohanssonLemma39 : Prop := ∀ M₀ > 0, JohanssonTailBound M₀ ∧ JohanssonAiryLimit M₀

/-- From the uniform limit, the rescaled Bessel value at a fixed `ξ` converges to `Ai(ξ)`. A
pointwise consequence, recorded so that a consumer need not unfold `TendstoUniformlyOn`. -/
theorem edgeBessel_tendsto_airyAi (h : JohanssonLemma39) (ξ : ℝ) :
    Tendsto (fun α => edgeBessel α ξ) atTop (𝓝 (airyAi ξ)) := by
  have hM : (0 : ℝ) < |ξ| + 1 := by positivity
  have hmem : ξ ∈ Set.Icc (-(|ξ| + 1)) (|ξ| + 1) :=
    ⟨by linarith [neg_abs_le ξ], by linarith [le_abs_self ξ]⟩
  exact ((h _ hM).2).tendsto_at hmem

end QOU.BraidsAndKnots.JohanssonBesselEdge
