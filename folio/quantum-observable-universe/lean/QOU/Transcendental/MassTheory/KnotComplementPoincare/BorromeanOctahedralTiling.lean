import QOU.Transcendental.MassTheory.KnotComplementPoincare.BorromeanFaithful
import QOU.Transcendental.MassTheory.KnotComplementPoincare.BorromeanVolume
import QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen.CatalanGEqClausenPiDivTwo

/-!
# The Borromean rings: two ideal octahedra over `ℤ[i]` and volume `8 G`

Content sibling of `prop:borromean-octahedral-tiling`: the representation of the Borromean
group and its injectivity, the tiling by the two octahedra with their ideal vertices, and the volume as eight times
Catalan's series.

Archimedean step: T3 borromean_octahedral_tiling
Ref: [thurston1978] Ch. 6
-/

namespace QOU.Archimedean.KnotComplementPoincare

open QOU.Core.BorromeanGluing
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Archimedean.ThurstonVolumeAdditivity
open QOU.Archimedean.IdealPoincare
open _root_.BlochWignerLobachevsky

attribute [local instance] mobiusAction

/-- **`prop:borromean-octahedral-tiling`.** The representation is injective, the tiling by eight tetrahedra
`(∞, c, p, c + i (p − c))` over the sides of the two squares, and the volume `8 D(i) = 8 G`. -/
theorem borromean_octahedral_tiling :
    (∀ j, borromeanHolonomy (PresentedGroup.of j) = ![bA, bB, bC] j) ∧
    Function.Injective (borromeanHolonomyOver GaussianInt.toComplex) ∧
    (∃ T : IdealTiling borromeanGroup (Fin 8), (∀ i, T.shape i = Complex.I) ∧
      ∀ i m, ∃ κ : ℂ, κ ≠ 0 ∧
        ![![1, 0], ![borCentre i, 1], ![borCorner i, 1],
          ![borCentre i + Complex.I * (borCorner i - borCentre i), 1]] m =
        κ • stdVertexOf (T.place i) (T.base i) (Real.pi / 2) (Real.pi / 4) m) ∧
    quotientVolume borromeanGroup = ENNReal.ofReal (8 * BlochWigner_lob Complex.I) ∧
    BlochWigner_lob Complex.I = ∑' n : ℕ, (-1 : ℝ) ^ n / (2 * n + 1) ^ 2 := by
  refine ⟨fun j => PresentedGroup.toGroup.of _, borromeanHolonomyOver_injective_free.1, ⟨borromeanTiling, fun _ => rfl, fun i m => ?_⟩,
    ?_, ?_⟩
  · have h := exists_affine_placement (z := Complex.I) (by simp) (borCentre i)
      (borCorner i) (by bor_corner_ne i) m
    rw [tetAngles_I.1, tetAngles_I.2.2] at h
    exact h
  · rw [quotientVolume_eq_sum_D _ borromeanTiling]
    simp [borromeanTiling, IdealTiling.ofGluing]
  · have h := QOU.Knot.Kummer.blochWigner_lob_exp (θ := Real.pi / 2) (by positivity)
      (by linarith [Real.pi_pos])
    rw [show Complex.exp (((Real.pi / 2 : ℝ) : ℂ) * Complex.I) = Complex.I by
      push_cast; exact Complex.exp_pi_div_two_mul_I] at h
    rw [h, ← QOU.Knot.clausen_eq_series ⟨by positivity, by linarith [Real.pi_pos]⟩]
    exact QOU.Knot.WhiteheadSaddle.catalanG_eq_clausen_pi_div_two.symm

end QOU.Archimedean.KnotComplementPoincare
