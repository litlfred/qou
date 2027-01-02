import QOU.Transcendental.BraidKnotOctonion.RivinConcavity.DerivDerivLob
import QOU.Transcendental.MassTheory.LobBarrier.CotLtInv

/-
  The Lobachevsky volume behaves like an entropic barrier at a face of the
  angle polytope.

  `Λ′(t) = −log(2 sin t)` blows up to `+∞` as `t → 0⁺`, and the curvature
  `−Λ″(t) = cot t` is squeezed against `1/t`: it is below `1/t` on `(0, π/2)`
  and `t · cot t → 1`.  `1/t` is the second derivative of the entropy
  `t log t`, so near a face `−Σ Λ(θᵢ)` has the Hessian of the entropic
  barrier `Σ θᵢ log θᵢ`.  This makes Rivin's volume ascent an entropy-regularised
  interior-point path on the angle LP — an analogy at the level of Hessians,
  not an identity with any particular central path.

  Archimedean (ℝ): real analysis of the real Lobachevsky function.

  -- Ref: [rivin1994] Euclidean structures on simplicial surfaces and hyperbolic volume

The earlier steps of this file are a chain of modules under `LobBarrier/`, one
archimedean step each (issue #12834).

Archimedean step: T3 neg_deriv2_Lob_mem
-/
open Filter Topology Real

namespace QOU.Archimedean.LobBarrier
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **The Hessian comparison.**  On `(0, π/2)` the curvature `−Λ″(t) = cot t`
is positive and strictly below `1/t`, the curvature of the entropy `t log t`. -/
theorem neg_deriv2_Lob_mem {t : ℝ} (h0 : 0 < t) (h1 : t < π / 2) :
    0 < -deriv (deriv BlochWignerLobachevsky.Lob) t
      ∧ -deriv (deriv BlochWignerLobachevsky.Lob) t < 1 / t := by
  have hπ : t < π := by linarith [Real.pi_pos]
  rw [QOU.Knot.Rivin.deriv_deriv_Lob h0 hπ, neg_neg]
  refine ⟨?_, cot_lt_inv h0 h1⟩
  rw [Real.cot_eq_cos_div_sin]
  exact div_pos (Real.cos_pos_of_mem_Ioo ⟨by linarith, h1⟩)
    (Real.sin_pos_of_pos_of_lt_pi h0 hπ)

end QOU.Archimedean.LobBarrier
