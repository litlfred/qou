import QOU.Transcendental.BraidKnotOctonion.CatalanValueBounds.Cl2PiDivTwoPos
import QOU.Transcendental.BraidKnotOctonion.Clausen.Cl2PiDivThreePos
import QOU.Transcendental.BraidKnotOctonion.ConnectedSumVolume.GrowthRate
import QOU.Transcendental.BraidKnotOctonion.ConnectedSumVolume.VolumeSums

/-!
# The volume conjecture for connected sums

1. The coloured Jones polynomials multiply under connected sum, for every colour and over every commutative ring.
2. Any two links have a connected sum.
3. Let `L` be any connected sum of figure-eight knots, knots `5₂`, Borromean rings, torus knots and unknots, and `v` the sum of the volumes of the
   summands. Then `J_N(L; e^{2πi/N}) ≠ 0` for all large `N`, and `(2π/N) log |J_N(L; e^{2πi/N})|` tends to `v`.

So the limit in the volume conjecture is not `0` for a sum of two or more figure-eight knots, although such a knot is composite and its
complement is not hyperbolic. That last fact is not used and not proved here.

Archimedean step: T3 `volume_conjecture_connectedSums`

-- Ref: [murakami-murakami2001] §5, the product formula and Remark 5.2
-/

set_option autoImplicit false

namespace QOU.LinkCarrier.KashaevJones

universe u

open QOU.MathlibExt.PL QOU.MathlibExt.PL.GeomBraid PolygonalLink Filter QOU.Knot.FigureEightVolume
  QOU.Mass.QuantumSl2.Alg QOU.Mass.QuantumSl2.FigureEightClosure MathlibExt.TorusJones QOU.MassTheory.CrewPartialTheta

/-- **The coloured Jones polynomials multiply under connected sum, and the limit in the volume conjecture is the sum of the volumes**
for every connected sum of figure-eight knots, knots `5₂`, Borromean rings and torus knots. -/
theorem volume_conjecture_connectedSums :
    (∀ {R : Type u} [CommRing R] (N : ℕ) [NeZero N] (r : Rˣ) {L L₁ L₂ : PolygonalLink ℝ (Fin 3 → ℝ)}, IsConnectedSum L L₁ L₂ →
      ∀ (h0 : 0 < L.k) (h1 : 0 < L₁.k) (h2 : 0 < L₂.k),
        colouredJonesR3 N r ⟨⟦L⟧, h0⟩ = colouredJonesR3 N r ⟨⟦L₁⟧, h1⟩ * colouredJonesR3 N r ⟨⟦L₂⟧, h2⟩) ∧
    (∀ {L₁ L₂ : PolygonalLink ℝ (Fin 3 → ℝ)}, 0 < L₁.k → 0 < L₂.k →
      ∃ L : PolygonalLink ℝ (Fin 3 → ℝ), 0 < L.k ∧ IsConnectedSum L L₁ L₂) ∧
    ∀ {L : linkTypes.carrier} {v : ℝ}, VolumeSum L v →
      (∀ᶠ N : ℕ in atTop, colouredJonesR3 (N + 1) (quarterRoot (N + 1)) L ≠ 0) ∧
      Tendsto (fun N : ℕ => (2 * Real.pi / ((N + 1 : ℕ) : ℝ)) * Real.log ‖colouredJonesR3 (N + 1) (quarterRoot (N + 1)) L‖)
        atTop (nhds v) := by
  refine ⟨fun N _ r _ _ _ h h0 h1 h2 => colouredJonesR3_connectedSum N r h h0 h1 h2, exists_connectedSum, fun {L v} hL => ?_⟩
  have val : ∀ (n : ℕ) (b : QOU.MathlibExt.Braid.BraidGroup n) (N : ℕ),
      colouredJonesR3 (N + 1) (quarterRoot (N + 1)) (linkTypes.close ⟨n, (libraryEquiv n).symm b⟩) =
        MathlibExt.KashaevJones.colouredJones (N + 1) (quarterRoot (N + 1)) ⟨n, b⟩ := fun n b N => by
    rw [colouredJonesR3_close, lib, MulEquiv.apply_symm_apply]
  have nz : ∀ {f : ℕ → ℂ} {v : ℝ}, 0 < v → Tendsto (fun N : ℕ => (2 * Real.pi / ((N + 1 : ℕ) : ℝ)) * Real.log ‖f N‖) atTop (nhds v) →
      ∀ᶠ N : ℕ in atTop, f N ≠ 0 := fun {f v} hv h => by
    filter_upwards [h.eventually (lt_mem_nhds hv)] with N hN h0
    rw [h0, norm_zero, Real.log_zero, mul_zero] at hN
    exact lt_irrefl _ hN
  induction hL with
  | unknot =>
    have h : ∀ N : ℕ, colouredJonesR3 (N + 1) (quarterRoot (N + 1)) (linkTypes.close ⟨0, 1⟩) = 1 := fun N =>
      colouredJonesR3_close_one (N + 1) (quarterRoot (N + 1))
    simp only [h, norm_one, Real.log_one, mul_zero]
    exact ⟨Eventually.of_forall fun _ => one_ne_zero, tendsto_const_nhds⟩
  | figureEight =>
    simp only [val]
    exact ⟨nz (mul_pos two_pos QOU.Knot.Cl_2_pi_div_three_pos) volume_conjecture_figureEightBraid, volume_conjecture_figureEightBraid⟩
  | fiveTwo =>
    simp only [val]
    obtain ⟨⟨C, hC, h⟩, h2⟩ := volume_conjecture_fiveTwoBraid
    refine ⟨?_, h2⟩
    filter_upwards [h.eventually_ne hC.ne'] with N hN h0
    exact hN (by rw [h0, norm_zero, zero_div])
  | borromean =>
    simp only [val]
    exact ⟨nz (mul_pos (by norm_num) QOU.Knot.Cl_2_pi_div_two_pos) volume_conjecture_borromeanBraid, volume_conjecture_borromeanBraid⟩
  | @torus s t n m h hs =>
    simp only [val]
    have hr : ∀ d : ℕ, ((quarterRoot (d + 1) : ℂˣ) : ℂ) = Complex.exp (Real.pi * Complex.I / (2 * (d + 1 : ℕ))) := fun d => by
      rw [quarterRoot, Units.val_mk0]; congr 1; push_cast; ring
    obtain ⟨-, -, ⟨C, hC⟩, h4⟩ := BraidsAndKnots.torus_knot_kashaev h hs hr (fun _ => rfl)
    refine ⟨?_, h4⟩
    filter_upwards [hC] with d hd h0
    rw [h0, norm_zero] at hd
    linarith [hd.1]
  | sum h0 h1 h2 h _ _ i1 i2 =>
    refine ⟨?_, growthRate_connectedSum h h0 h1 h2 quarterRoot i1.1 i2.1 i1.2 i2.2⟩
    filter_upwards [i1.1, i2.1] with N a b
    rw [colouredJonesR3_connectedSum (N + 1) (quarterRoot (N + 1)) h h0 h1 h2]
    exact mul_ne_zero a b

end QOU.LinkCarrier.KashaevJones
