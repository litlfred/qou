import QOU.Transcendental.MassTheory.ThurstonVolumeAdditivity.SumOverTiling
import QOU.Transcendental.MassTheory.ThurstonVolumeAdditivity.SignedTiling
import QOU.Transcendental.MassTheory.ThurstonVolumeAdditivity.FigureEightTiling
import QOU.Transcendental.BraidKnotOctonion.FlatTetrahedra.BlochWignerLobOfReal
import QOU.Transcendental.BraidKnotOctonion.KummerRadial.Kummer

/-!
# Thurston additivity of hyperbolic volume over ideal tetrahedra

Content sibling of `prop:thurston-volume-additivity`. For a discrete group
`Γ ≤ SL(2, ℂ)` with a fundamental domain made of finitely many ideal tetrahedra
(`IdealTiling`), the hyperbolic volume of `ℍ³/Γ` is `Σ D(zᵢ)`, and any two such tilings have
the same sum. More generally, for a signed ideal tiling (`SignedIdealTiling`: negatively
oriented tetrahedra counted with sign `-1`, flat ones with sign `0`, covering a fundamental
domain once almost everywhere) the volume is the signed sum `Σ D(zᵢ)` of the Bloch–Wigner
function. A gluing that satisfies the edge and cusp conditions gives such a tiling
(`IdealTiling.ofGluing`). Real shapes contribute zero, the regular shape `e^{iπ/3}` is the only maximum
of `D` on the upper half plane, and Riley's figure-eight group is tiled by two regular
tetrahedra, so its volume is `2 D(e^{iπ/3})`.

Not proved here: that every hyperbolic knot group has a geometric tiling (open in general),
that a solution of the gluing and completeness equations covers with degree one
([neumann-zagier1985], [francaviglia2003] §2), and the Cao–Meyerhoff minimum. The narrative cites them.

Archimedean step: T3 `thurston_volume_additivity`
Ref: [thurston1978] Ch. 4, 7; [milnor1982]; [francaviglia2003] §2
-/

namespace QOU.Archimedean.ThurstonVolumeAdditivity

open _root_.BlochWignerLobachevsky
open QOU.Core.MobiusDivisionRing
open QOU.Archimedean.HyperbolicManifoldVolume

/-- **`prop:thurston-volume-additivity`**, for `ℍ³/Γ` with a given ideal tiling. -/
theorem thurston_volume_additivity :
    (∀ (Γ : Subgroup SL2C) [Countable Γ] (ι : Type) [Fintype ι] (T : IdealTiling Γ ι),
        quotientVolume Γ = ENNReal.ofReal (∑ i, BlochWigner_lob (T.shape i))) ∧
    (∀ (Γ : Subgroup SL2C) [Countable Γ] (ι κ : Type) [Fintype ι] [Fintype κ]
        (T : IdealTiling Γ ι) (S : IdealTiling Γ κ),
        ∑ i, BlochWigner_lob (T.shape i) = ∑ k, BlochWigner_lob (S.shape k)) ∧
    (∀ z : ℂ, 0 < z.im → BlochWigner_lob z =
        (QOU.MathlibExt.cLiTwoExt z).im + Real.log ‖z‖ * Complex.arg (1 - z)) ∧
    (∀ x : ℝ, BlochWigner_lob (x : ℂ) = 0) ∧
    (∀ z : ℂ, 0 < z.im → z ≠ regularShape →
        BlochWigner_lob z < BlochWigner_lob regularShape) ∧
    (∃ T : IdealTiling QOU.Archimedean.KnotComplementVolume.rileyGroup₄₁ (Fin 2),
        ∀ i, T.shape i = regularShape) ∧
    quotientVolume QOU.Archimedean.KnotComplementVolume.rileyGroup₄₁ =
      ENNReal.ofReal (2 * BlochWigner_lob regularShape) ∧
    (∀ (Γ : Subgroup SL2C) [Countable Γ] (ι : Type) [Fintype ι] (T : SignedIdealTiling Γ ι),
        0 ≤ ∑ i, QOU.Archimedean.FiveTermProof.blochD (T.shape i) ∧
        quotientVolume Γ = ENNReal.ofReal (∑ i, QOU.Archimedean.FiveTermProof.blochD (T.shape i))) ∧
    (∀ (Γ : Subgroup SL2C) [Countable Γ] (ι κ : Type) [Fintype ι] [Fintype κ]
        (T : SignedIdealTiling Γ ι) (S : SignedIdealTiling Γ κ),
        ∑ i, QOU.Archimedean.FiveTermProof.blochD (T.shape i) =
          ∑ k, QOU.Archimedean.FiveTermProof.blochD (S.shape k)) ∧
    (∀ z : ℂ, 0 < z.im → QOU.Archimedean.FiveTermProof.blochD z = BlochWigner_lob z) ∧
    (∀ z : ℂ, QOU.Archimedean.FiveTermProof.blochD ((starRingEnd ℂ) z) =
        -QOU.Archimedean.FiveTermProof.blochD z) ∧
    (∀ x : ℝ, QOU.Archimedean.FiveTermProof.blochD (x : ℂ) = 0) := by
  refine ⟨fun Γ _ ι _ T => quotientVolume_eq_sum_D Γ T, ?_,
    fun z hz => QOU.Knot.KummerRadial.kummer hz, QOU.Knot.FlatTet.BlochWigner_lob_ofReal,
    fun z hz hne => blochWigner_lob_lt_regular hz hne,
    ⟨figureEightTiling, fun _ => rfl⟩, quotientVolume_figureEight_eq_two_D,
    fun Γ _ ι _ T => quotientVolume_eq_signed_sum_D Γ T, ?_,
    fun z hz => QOU.Archimedean.FiveTermProof.blochD_eq_lob hz,
    QOU.Archimedean.FiveTermProof.blochD_conj, QOU.Archimedean.FiveTermProof.blochD_ofReal⟩
  swap
  · intro Γ _ ι κ _ _ T S
    have hT := quotientVolume_eq_signed_sum_D Γ T
    have hS := quotientVolume_eq_signed_sum_D Γ S
    exact (ENNReal.ofReal_eq_ofReal_iff hT.1 hS.1).1 (hT.2.symm.trans hS.2)
  intro Γ _ ι κ _ _ T S
  have hnn : ∀ (α : Type) [Fintype α] (U : IdealTiling Γ α),
      0 ≤ ∑ i, BlochWigner_lob (U.shape i) := fun α _ U => Finset.sum_nonneg fun i _ =>
    QOU.Archimedean.BlochWignerNonneg.blochWigner_lob_nonneg (U.shape_im_pos i)
  exact (ENNReal.ofReal_eq_ofReal_iff (hnn ι T) (hnn κ S)).1
    ((quotientVolume_eq_sum_D Γ T).symm.trans (quotientVolume_eq_sum_D Γ S))

end QOU.Archimedean.ThurstonVolumeAdditivity
