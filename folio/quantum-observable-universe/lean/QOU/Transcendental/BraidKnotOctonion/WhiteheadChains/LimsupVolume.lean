import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.Lemma1Even
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.VolumeOneBelt
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.VolumeManyBelts
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.ChainVolNonneg

/-!
# Whitehead chains: `limsup_volume`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 limsup_volume
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

/-- **The `lim sup` form of the volume conjecture for every Whitehead chain** (Conjecture 2 of the
source, for the chains): for `b ≥ 1` and `c + d ≥ 1`,
`lim sup (2π/N) log|J_N(W_{a,b,c,d})(e^{2πi/N})| = 8(c+d) Λ(π/4)`. Where the invariant is zero,
Lean's logarithm is `0`, which does not exceed the volume, so these `N` do not affect the value. -/
theorem limsup_volume (a : ℤ) {b : ℕ} (hb : 1 ≤ b) {c d : ℕ} (hcd : 1 ≤ c + d) :
    limsup (fun N : ℕ => 2 * π / N * Real.log ‖chainJones (rootPoint N) N a b c d‖) atTop
      = chainVol c d := by
  set f : ℕ → ℝ := fun N => 2 * π / N * Real.log ‖chainJones (rootPoint N) N a b c d‖ with hf
  rcases (by omega : b = 1 ∨ 2 ≤ b) with rfl | hb2
  · exact (volume_one_belt a hcd).limsup_eq
  have hodd := volume_many_belts a hb2 c d
  have hup : ∀ ε > 0, ∀ᶠ N : ℕ in atTop, f N ≤ chainVol c d + ε := by
    intro ε hε
    obtain ⟨M₀, hM⟩ := eventually_atTop.mp (hodd.eventually (Iic_mem_nhds (by linarith :
      chainVol c d < chainVol c d + ε)))
    filter_upwards [eventually_ge_atTop (2 * M₀ + 1)] with N hN
    rcases Nat.even_or_odd N with he | ⟨M, rfl⟩
    · have : f N = 0 := by
        simp only [hf]
        rw [lemma_1_even (by omega) he a hb2]; simp
      rw [this]
      linarith [chainVol_nonneg c d]
    · exact hM M (by omega)
  have hlow : ∀ ε > 0, ∃ᶠ N : ℕ in atTop, chainVol c d - ε ≤ f N := by
    intro ε hε
    rw [frequently_atTop]
    intro N₀
    obtain ⟨M₀, hM⟩ := eventually_atTop.mp (hodd.eventually (Ici_mem_nhds (by linarith :
      chainVol c d - ε < chainVol c d)))
    exact ⟨2 * max M₀ N₀ + 1, by omega, hM _ (le_max_left _ _)⟩
  have hbd : IsBoundedUnder (· ≤ ·) atTop f := ⟨chainVol c d + 1, eventually_map.mpr (hup 1 one_pos)⟩
  have hcb : IsCoboundedUnder (· ≤ ·) atTop f := IsCoboundedUnder.of_frequently_ge (hlow 1 one_pos)
  refine le_antisymm ?_ ?_
  · exact le_of_forall_pos_le_add fun ε hε => limsup_le_of_le hcb (hup ε hε)
  · refine le_of_forall_pos_le_add fun ε hε => ?_
    linarith [le_limsup_of_frequently_le (hlow ε hε) hbd]

end QOU.Knot.WhiteheadChain
