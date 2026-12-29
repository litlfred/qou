import QOU.Transcendental.MathlibExt.KhesinClosed.EdgePieces.MdiffPiece

/-!
# Pieces of a curve and their crossings: `edgeSign_piece`

One step towards `exists_edges`; see `EdgePieces.lean`.

Archimedean step: T2 edgeSign_piece
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

section pieces

variable {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma edgeSign_piece {μ : ThreeForm I M} {G : ℂ → M} {b : ℝ → M} {u v s : ℝ} (huv : u < v)
    (h : MDifferentiableAt 𝓘(ℝ, ℝ) I b (u + s * (v - u))) (w : ℂ) :
    edgeSign μ G (piece b u v) w s = edgeSign μ G b w (u + s * (v - u)) := by
  have h1 : ∀ (x : M) (p q r : KhesinCorrected.E3) (c : ℝ),
      triple μ x p q (c • r) = c * triple μ x p q r := fun x p q r c => by
    have h2 := (μ x : KhesinCorrected.E3 [⋀^Fin 3]→L[ℝ] ℝ).map_update_smul ![p, q, r] 2 c r
    have h3 : ∀ z : KhesinCorrected.E3, Function.update ![p, q, r] 2 z = ![p, q, z] := fun z => by
      funext i; fin_cases i <;> rfl
    exact (congrArg (μ x) (h3 _)).symm.trans (h2.trans (congrArg (fun z => c * μ x z) (h3 _)))
  rw [edgeSign, (mdiff_piece h).2]
  refine (congrArg SignType.sign (h1 _ _ _ _ _)).trans ?_
  rw [sign_mul, sign_pos (sub_pos.2 huv), one_mul, edgeSign]

end pieces

end MathlibExt.KhesinClosed
