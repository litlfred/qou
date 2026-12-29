import QOU.Transcendental.MathlibExt.MfderivEqFderiv
import QOU.Transcendental.MathlibExt.KhesinClosed.EdgePieces.DenseOffDiscs
import MathlibExt.CurvePieces.Joined
import MathlibExt.CurvePieces.Times

/-!
# Pieces of a curve and their crossings: `mdiff_piece`

One step towards `exists_edges`; see `EdgePieces.lean`.

Archimedean step: T2 mdiff_piece
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

section pieces

variable {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma mdiff_piece {b : ℝ → M} {u v s : ℝ}
    (h : MDifferentiableAt 𝓘(ℝ, ℝ) I b (u + s * (v - u))) :
    MDifferentiableAt 𝓘(ℝ, ℝ) I (piece b u v) s ∧
      vel (I := I) (piece b u v) s = (v - u) • (vel (I := I) b (u + s * (v - u))) := by
  have h1 : HasDerivAt (fun s => u + s * (v - u)) (v - u) s := by
    simpa using ((hasDerivAt_id s).mul_const (v - u)).const_add u
  have h2 : MDifferentiableAt 𝓘(ℝ, ℝ) 𝓘(ℝ, ℝ) (fun s => u + s * (v - u)) s :=
    mdifferentiableAt_iff_differentiableAt.2 h1.differentiableAt
  refine ⟨h.comp s h2, ?_⟩
  have h3 := mfderiv_comp s h h2
  have h4 := congrArg (fun T => T (1 : ℝ)) h3
  have h5 : mfderiv 𝓘(ℝ, ℝ) 𝓘(ℝ, ℝ) (fun s => u + s * (v - u)) s (1 : ℝ) = v - u := by
    rw [mfderiv_eq_fderiv_model]; exact h1.deriv
  refine h4.trans ?_
  change mfderiv 𝓘(ℝ, ℝ) I b (u + s * (v - u))
    (mfderiv 𝓘(ℝ, ℝ) 𝓘(ℝ, ℝ) (fun s => u + s * (v - u)) s (1 : ℝ)) = _
  rw [h5]
  have h6 := map_smul (mfderiv 𝓘(ℝ, ℝ) I b (u + s * (v - u))) (v - u) (1 : ℝ)
  have h7 : (v - u) • (1 : ℝ) = v - u := by simp
  rw [h7] at h6
  exact h6

end pieces

end MathlibExt.KhesinClosed
