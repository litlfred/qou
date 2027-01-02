import QOU.Transcendental.MathlibExt.HyperrealInfiniteIndex

/-!
# The value at the single infinite index `ω` does not decide convergence

Some sequence with values in `{0, 1}` has standard part `0` at `ω` and does not converge.

Archimedean step: T3 `Hyperreal.exists_isSt_not_tendsto`
-/

open Filter Topology

namespace Hyperreal

/-- The value at the single index `ω` does not decide convergence: some sequence with values
in `{0, 1}` has standard part `0` at `ω` and does not converge. -/
theorem exists_isSt_not_tendsto :
    ∃ a : ℕ → ℝ, (∀ n, 0 ≤ a n) ∧ IsSt (ofSeq a) 0 ∧ ∀ L : ℝ, ¬ Tendsto a atTop (𝓝 L) := by
  have key : ∀ r : ℕ, r < 2 → (∀ᶠ n in (hyperfilter ℕ : Filter ℕ), n % 2 = r) →
      ∃ a : ℕ → ℝ, (∀ n, 0 ≤ a n) ∧ IsSt (ofSeq a) 0 ∧ ∀ L : ℝ, ¬ Tendsto a atTop (𝓝 L) := by
    intro r hr h
    refine ⟨fun n => if n % 2 = r then 0 else 1, fun n => by positivity, isSt_ofSeq_iff_tendsto.2 ?_, fun L hL => ?_⟩
    · exact tendsto_const_nhds.congr' (h.mono fun n hn => by simp [hn])
    · have h0 : Tendsto (fun n : ℕ => 2 * n + r) atTop atTop :=
        tendsto_atTop_mono (fun n => by simp only [id]; omega) tendsto_id
      have h1 : Tendsto (fun n : ℕ => 2 * n + (r + 1)) atTop atTop :=
        tendsto_atTop_mono (fun n => by simp only [id]; omega) tendsto_id
      have e0 : L = 0 := tendsto_nhds_unique (hL.comp h0) (tendsto_const_nhds.congr fun n => by
        simp [show (2 * n + r) % 2 = r by omega])
      have e1 : L = 1 := tendsto_nhds_unique (hL.comp h1) (tendsto_const_nhds.congr fun n =>
        (if_neg (show ¬ (2 * n + (r + 1)) % 2 = r by omega)).symm)
      exact zero_ne_one (e0.symm.trans e1)
  rcases (Ultrafilter.eventually_or (f := hyperfilter ℕ) (p := fun n => n % 2 = 0)
    (q := fun n => n % 2 = 1)).1 (Eventually.of_forall fun n => by omega) with h | h
  · exact key 0 (by norm_num) h
  · exact key 1 (by norm_num) h

end Hyperreal
