import QOU.Transcendental.BraidsAndKnots.BraidVolume.Step
import QOU.Transcendental.BraidKnotOctonion.Clausen.Cl2PiDivThreePos
import QOU.Transcendental.MassTheory.CatalanConstantPos
import QOU.Transcendental.MathlibExt.LinkVolume.BorromeanExact

/-!
# The simplicial volume as an invariant of closed braids

The Markov moves keep the simplicial volume, so it is a function `volume` on closed braids up to these
moves, that is, on oriented links (`GeomBraid.markovTheorem_linkTypes`). It is zero on unlinks and
positive on the Borromean rings, the closure of `(σ₀ σ₁⁻¹)³`.

Archimedean step: T3 volume_values
-/

set_option autoImplicit false

noncomputable section

namespace QOU.LinkCarrier

open MathlibExt.CrossingChains MathlibExt.LinkVolumeClass MathlibExt.LinkVolume QOU.HyperbolicVolume

/-- The simplicial volume of a closed braid. -/
def volume : BraidClosure → ℝ := Quot.lift braidVol braidVol_markov.2

/-- **Values.** The volume of a closed braid is that of any word; it is zero on the unlinks, and on the
Borromean rings it is `8 G / v₃`, which is positive. -/
theorem volume_values :
    (∀ (m : ℕ) (w : Word) (hw : Valid m w), volume (close ⟨m, spell m w⟩) = linkVol ⟨m, w, hw⟩) ∧
    (∀ m, volume (close ⟨m, 1⟩) = 0) ∧
    volume (close ⟨2, (σ 0 * (σ 1)⁻¹) ^ 3⟩) =
      8 * ClausenFunctionMathlibFiller.Catalan_constant /
        ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3) ∧
    0 < volume (close ⟨2, (σ 0 * (σ 1)⁻¹) ^ 3⟩) := by
  have h1 := braidVol_markov.1
  have h3 : volume (close ⟨2, (σ 0 * (σ 1)⁻¹) ^ 3⟩) =
      8 * ClausenFunctionMathlibFiller.Catalan_constant /
        ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3) := by
    rw [← borromean_linkVol]
    refine Eq.trans ?_ (h1 2 borWord borWord_valid)
    refine congrArg (fun b : Braid 2 => braidVol ⟨2, b⟩) ?_
    simp only [pow_succ, pow_zero, one_mul]
    simp only [spell, borWord, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one,
      mul_assoc]
    rfl
  refine ⟨h1, fun m => ?_, h3, ?_⟩
  · refine (h1 m [] fun _ h => absurd h List.not_mem_nil).trans (le_antisymm ?_ ?_)
    · refine (ciInf_le ⟨0, by rintro _ ⟨x, rfl⟩; exact GromovNorm.l1_nonneg _⟩
        ⟨0, isRep_zero_nil m⟩).trans (by simp [GromovNorm.l1])
    · exact Real.iInf_nonneg fun c => GromovNorm.l1_nonneg _
  · rw [h3]
    have := QOU.HyperbolicVolume.catalan_constant_pos
    have := QOU.Knot.Cl_2_pi_div_three_pos
    positivity

end QOU.LinkCarrier
