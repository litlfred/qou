import Mathlib.Analysis.Real.Hyperreal

/-!
# A real sequence converges exactly when its values at all infinite indices agree

An infinite hypernatural index is the class, along the hyperfilter, of a map `g : ℕ → ℕ`
that tends to infinity along the hyperfilter. The value of a real sequence `a` at that index
is the hyperreal `ofSeq (a ∘ g)`. The index `ω` is the class of the identity map.

* `Hyperreal.tendsto_iff_forall_isSt`: `a` tends to `L` if and only if the value of `a` at
  every infinite index has standard part `L`.
* `Hyperreal.exists_isSt_not_tendsto`: the value at the single index `ω` does not suffice.

Archimedean step: T3 `Hyperreal.tendsto_iff_forall_isSt`
-/

open Filter Topology

namespace Hyperreal

/-- A sequence tends to `L` iff its value at every infinite index has standard part `L`. -/
theorem tendsto_iff_forall_isSt {a : ℕ → ℝ} {L : ℝ} :
    Tendsto a atTop (𝓝 L) ↔
      ∀ g : ℕ → ℕ, Tendsto g (hyperfilter ℕ) atTop → IsSt (ofSeq (a ∘ g)) L := by
  refine ⟨fun h g hg => isSt_ofSeq_iff_tendsto.2 (h.comp hg), fun h => ?_⟩
  by_contra hn
  obtain ⟨s, hs, hfr⟩ := not_tendsto_iff_exists_frequently_notMem.1 hn
  obtain ⟨g, hg, hgs⟩ := extraction_of_frequently_atTop hfr
  have ht := isSt_ofSeq_iff_tendsto.1
    (h g (hg.tendsto_atTop.mono_left Nat.hyperfilter_le_atTop))
  obtain ⟨n, hn⟩ := (ht.eventually hs).exists
  exact hgs n hn

/-- The value at the single index `ω` does not decide convergence: some sequence with values
in `{0, 1}` has standard part `0` at `ω` and does not converge. -/
theorem exists_isSt_not_tendsto :
    ∃ a : ℕ → ℝ, (∀ n, 0 ≤ a n) ∧ IsSt (ofSeq a) 0 ∧ ∀ L : ℝ, ¬ Tendsto a atTop (𝓝 L) := by
  classical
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
