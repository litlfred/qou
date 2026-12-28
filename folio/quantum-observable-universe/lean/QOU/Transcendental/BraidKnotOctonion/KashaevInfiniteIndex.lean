import QOU.Transcendental.MathlibExt.HyperrealInfiniteIndex
import QOU.Transcendental.MathlibExt.HyperrealSingleIndex
import QOU.Transcendental.MathlibExt.SuperpolynomialOfLogRate
import QOU.Transcendental.BraidKnotOctonion.VolumeConjectureFigureEightBorromean
import QOU.Transcendental.BraidKnotOctonion.KashaevLogRemainderLimit

/-!
# The volume conjecture as an identity at the infinite indices

LaTeX: `\label{prop:kashaev-standard-part}`

`J N` stands for `|J_K(ζ_N, N)|`, the absolute value of the Kashaev invariant of a knot at
level `N`. An infinite index is a map `g : ℕ → ℕ` that tends to infinity along the
hyperfilter, and the value of a sequence there is a hyperreal.

Archimedean step: T3 `kashaev_infinite_index`
-/

namespace QOU.Knot.FigureEightVolume

open Real Filter Topology Hyperreal

/-- **The volume conjecture at the infinite indices.**
1. `(2π/N) log J_N → V` iff at every infinite index the value has standard part `V`.
2. The single index `ω` does not suffice, even for `J ≥ 1`.
3. If the limit is `V > 0`, then `J_N` eventually exceeds every polynomial in `N`.
4. For the figure-eight knot the identity holds at every infinite index `H`, with
   `V = 2 Cl₂(π/3)`, and `H` times the difference is infinite. The difference is
   `3π log N / N - π log 3 / (2N) + r_N` with `N² r_N → 11√3π²/54`.
5. For the Borromean rings it holds at every infinite index, with `V = 8 Cl₂(π/2)`. -/
theorem kashaev_infinite_index :
    (∀ (J : ℕ → ℝ) (V : ℝ), Tendsto (fun N : ℕ => 2 * π / N * log (J N)) atTop (𝓝 V) ↔
      ∀ g : ℕ → ℕ, Tendsto g (hyperfilter ℕ) atTop →
        IsSt (ofSeq fun n => 2 * π / g n * log (J (g n))) V) ∧
    (∃ J : ℕ → ℝ, (∀ N, 1 ≤ J N) ∧ IsSt (ofSeq fun N => 2 * π / N * log (J N)) 0 ∧
      ∀ V : ℝ, ¬ Tendsto (fun N : ℕ => 2 * π / N * log (J N)) atTop (𝓝 V)) ∧
    (∀ (J : ℕ → ℝ) (V : ℝ), (∀ᶠ N in atTop, 0 ≤ J N) → 0 < V →
      Tendsto (fun N : ℕ => 2 * π / N * log (J N)) atTop (𝓝 V) →
        ∀ (C : ℝ) (d : ℕ), ∀ᶠ N : ℕ in atTop, C * (N : ℝ) ^ d < J N) ∧
    (∀ g : ℕ → ℕ, Tendsto g (hyperfilter ℕ) atTop →
      IsSt (ofSeq fun n => 2 * π / g n * log (kashaev (g n)))
        (2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3)) ∧
      InfinitePos (ofSeq fun n => g n * (2 * π / g n * log (kashaev (g n))
        - 2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3)))) ∧
    Tendsto (fun N : ℕ => (N : ℝ) ^ 2 * (2 * π / N * log (kashaev N)
        - 2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3)
        - 3 * π * log N / N + π * log 3 / (2 * N))) atTop (𝓝 (11 * √3 * π ^ 2 / 54)) ∧
    (∀ g : ℕ → ℕ, Tendsto g (hyperfilter ℕ) atTop →
      IsSt (ofSeq fun n => 2 * π / g n * log (borromeanKashaev (g n)))
        (8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2))) := by
  obtain ⟨-, h4, hB, hband, -⟩ := volume_conjecture_figureEight_borromean
  have hπ := Real.pi_pos
  refine ⟨fun J V => tendsto_iff_forall_isSt, ?_, fun J V hJ hV h C d =>
    eventually_mul_pow_lt_of_tendsto_log (by positivity) hV hJ h C d,
    fun g hg => ⟨tendsto_iff_forall_isSt.1 h4 g hg, fun r => ?_⟩,
    tendsto_kashaev_log_remainder, fun g hg => tendsto_iff_forall_isSt.1 hB g hg⟩
  · obtain ⟨a, ha0, ha, hn⟩ := exists_isSt_not_tendsto
    have hev : (fun N : ℕ => 2 * π / N * log (exp (N * a N / (2 * π)))) =ᶠ[atTop] a := by
      filter_upwards [eventually_gt_atTop 0] with N hN
      have : (0 : ℝ) < N := by exact_mod_cast hN
      rw [log_exp]
      field_simp
    refine ⟨fun N => exp (N * a N / (2 * π)), fun N => one_le_exp ?_,
      isSt_ofSeq_iff_tendsto.2 ?_, fun V hV => hn V (hV.congr' hev)⟩
    · have := ha0 N
      positivity
    · exact (isSt_ofSeq_iff_tendsto.1 ha).congr' (Nat.hyperfilter_le_atTop hev.symm)
  · refine ofSeq_lt_ofSeq.2 (hg.eventually (p := fun N : ℕ => r < N * (2 * π / N * log (kashaev N)
      - 2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3))) ?_)
    have hlog : Tendsto (fun N : ℕ => 2 * π * (3 / 2 * log N - 3)) atTop atTop :=
      ((tendsto_atTop_add_const_right _ (-3) ((tendsto_log_atTop.comp
        tendsto_natCast_atTop_atTop).const_mul_atTop (by norm_num : (0 : ℝ) < 3 / 2)))).const_mul_atTop
          (by positivity)
    filter_upwards [hlog.eventually_gt_atTop r, eventually_ge_atTop 36] with N hN h36
    have hb := (hband N h36).1
    have hN0 : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
    refine hN.trans_le ?_
    have e : (N : ℝ) * (2 * π / N * log (kashaev N) - 2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3))
        = 2 * π * (log (kashaev N)
          - N * (2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3)) / (2 * π)) := by
      field_simp
    rw [e]
    exact mul_le_mul_of_nonneg_left (by linarith) (by positivity)

end QOU.Knot.FigureEightVolume
