import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains

/-!
# Whitehead chains: `norm_tsum_sub_window_le`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 norm_tsum_sub_window_le
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

/-- The part of the lattice outside `[0, N)` is exponentially small. -/
theorem norm_tsum_sub_window_le {N p : ℕ} (hN : 1 ≤ N) (hp : 1 ≤ p) (m : ℤ) (ξ : ℝ) :
    ‖(∑' n : ℤ, cgaussTerm (par p m N) ((N : ℝ) / 2) ξ n)
        - ∑ n ∈ Finset.range N, cgaussTerm (par p m N) ((N : ℝ) / 2) ξ (n : ℤ)‖
      ≤ Real.exp (-(π * N / 16))
        * (1 + 2 * Real.exp (-(π / 16)) / (1 - Real.exp (-(π / 16)))) := by
  have hNpos : (0:ℝ) < N := by exact_mod_cast hN
  have hp1 : (1 : ℝ) ≤ p := by exact_mod_cast hp
  have hpi := Real.pi_pos
  have hre : 0 < (par p m N).re := by rw [par_re]; positivity
  have hw : ∑ n ∈ Finset.range N, cgaussTerm (par p m N) ((N : ℝ) / 2) ξ (n : ℤ)
      = ∑ n ∈ whiteheadWindow N, cgaussTerm (par p m N) ((N : ℝ) / 2) ξ n := by
    unfold whiteheadWindow
    rw [Finset.sum_map]; rfl
  rw [hw]
  set r := Real.exp (-(π / 16)) with hr
  have hr0 : 0 ≤ r := (Real.exp_pos _).le
  have hr1 : r < 1 := by rw [hr, Real.exp_lt_one_iff]; linarith
  have hg := (hasSum_int_geometric hr0 hr1).mul_left (Real.exp (-(π * N / 16)))
  refine norm_tsum_sub_finset_sum_le (summable_cgaussTerm hre _ _) _ hg
    (fun n => by positivity) (fun n hn => ?_)
  have hout : n < 0 ∨ (N : ℤ) ≤ n := by
    by_contra hc
    push_neg at hc
    apply hn
    unfold whiteheadWindow
    rw [Finset.mem_map]
    refine ⟨n.toNat, Finset.mem_range.mpr (by omega), ?_⟩
    simp only [Nat.castEmbedding_apply]
    omega
  rw [norm_cgaussTerm, par_re, hr, ← Real.exp_nat_mul, ← Real.exp_add]
  apply Real.exp_le_exp.mpr
  have hcast : ((n.natAbs : ℕ) : ℝ) = |(n : ℝ)| := by
    rw [Nat.cast_natAbs]; push_cast; rfl
  rw [hcast]
  set d := (n : ℝ) - (N : ℝ) / 2 with hd
  have hkey : (N : ℝ) ^ 2 / 8 + (N : ℝ) * |(n : ℝ)| / 8 ≤ d ^ 2 := by
    rcases hout with h | h
    · have hn' : (n : ℝ) < 0 := by exact_mod_cast h
      rw [abs_of_neg hn']
      nlinarith
    · have hn' : (N : ℝ) ≤ (n : ℝ) := by exact_mod_cast h
      rw [abs_of_nonneg (by linarith)]
      nlinarith
  have h1 : π * (N : ℝ) / 16 + π * |(n : ℝ)| / 16 ≤ π * d ^ 2 / (2 * N) := by
    rw [le_div_iff₀ (by positivity)]
    nlinarith [mul_le_mul_of_nonneg_left hkey hpi.le]
  have h2 : π * d ^ 2 / (2 * N) ≤ π * (p / (2 * N)) * d ^ 2 := by
    rw [show π * ((p : ℝ) / (2 * N)) * d ^ 2 = p * (π * d ^ 2 / (2 * N)) by ring]
    exact le_mul_of_one_le_left (by positivity) hp1
  nlinarith

end QOU.Knot.WhiteheadChain
