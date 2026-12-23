import QOU.Transcendental.MathlibExt.ReebFlow.ReturnMap.BaseMemWindow

/-!
# ReturnMap, step 7 of 7: `exists_reeb`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.ReturnMap.LiftMemWindow`.

Archimedean step: T3 exists_reeb
-/

set_option autoImplicit false

open Set Complex Topology MeasureTheory

open scoped ContDiff ComplexConjugate

noncomputable section

namespace MathlibExt.SliceFlow

open MathlibExt.BoxIsotopy MathlibExt.ReebSphere MathlibExt.ReebSphere.Perturbation MathlibExt.LipschitzFlow

/-- **A Reeb flow with a prescribed return map.** There are a scale `N` and a smooth contact form on the
3-sphere, with Reeb field `K.R`, such that every integral curve `φ` that starts over `p` follows the steps
`Path M L`: its first return to the disc is over `q` if one step leads from `p` to `q`; it reaches the window over `O` in finite positive time if a finite number of steps leads from `p`
into `O`, and it never does if an infinite sequence of steps starts at `p` and avoids `O`. -/
theorem exists_reeb (L : List (ℝ × ℝ → ℝ)) (hL : ∀ f ∈ L, Good f) (M : ℝ) :
    ∃ (N : ℕ) (K : Perturbation), 0 < N ∧ (∀ p, ‖p‖ ≤ M → base N p ∈ disc) ∧
      ∀ (p : ℝ × ℝ) (φ : ℝ → E), φ 0 = base N p → (∀ t, HasDerivAt φ (K.R (φ t)) t) →
      (∀ q, ‖p‖ ≤ M → Path M L p q → ∃ T, 0 < T ∧ φ T = base N q ∧ ∀ t ∈ Ioo 0 T, φ t ∉ disc) ∧
      ∀ (O : Set (ℝ × ℝ)) (P : ℕ → ℝ × ℝ), P 0 = p → (∀ k, ‖P k‖ ≤ M) →
        (∀ n, (∀ k < n, Path M L (P k) (P (k + 1))) → P n ∈ O → ∃ t, 0 ≤ t ∧ φ t ∈ window N O) ∧
        ((∀ k, Path M L (P k) (P (k + 1))) → (∀ k, P k ∉ O) → ∀ t, 0 ≤ t → φ t ∉ window N O) := by
  obtain ⟨N₀, hN₀, H⟩ := exists_curve L hL M
  obtain ⟨N₁, hN₁⟩ := exists_nat_ge (4 * M)
  set N := max N₀ N₁
  have hN : 0 < N := lt_max_of_lt_left hN₀
  have hNM : 4 * M ≤ N := hN₁.trans (by exact_mod_cast le_max_right _ _)
  obtain ⟨K, hK⟩ := H N (le_max_left _ _)
  refine ⟨N, K, hN, fun p hp => ?_, fun p φ h0 hφ => ⟨fun q hp hq => ?_, fun O P hP0 hP => ?_⟩⟩
  · rw [base, lift_mem_disc (norm_base hN hNM hp)]; simp
  · obtain ⟨z, h1, h2, h3⟩ := hK _ _ hp hq
    obtain ⟨T, hT, hT', h4, -⟩ := period hN h1 h2 h3 hφ h0
    exact ⟨T, by linarith, hT', h4⟩
  -- one step, from any time
  have step : ∀ k, Path M L (P k) (P (k + 1)) → ∀ s, φ s = base N (P k) → ∃ s', s + 1 ≤ s' ∧
      φ s' = base N (P (k + 1)) ∧ (P k ∉ O → P (k + 1) ∉ O → ∀ t ∈ Icc s s', φ t ∉ window N O) := by
    intro k hk s hs
    obtain ⟨z, h1, h2, h3⟩ := hK _ _ (hP k) hk
    obtain ⟨T, hT, hT', -, h4⟩ := period hN h1 h2 h3 (φ := fun t => φ (t + s))
      (fun t => (hφ (t + s)).comp_add_const t s) (by simpa using hs)
    refine ⟨T + s, by linarith, hT', fun h5 h6 t ht => ?_⟩
    simpa using h4 O h5 h6 (t - s) ⟨by linarith [ht.1], by linarith [ht.2]⟩
  refine ⟨fun n hn hO => ?_, fun hn hO => ?_⟩
  · have : ∀ k ≤ n, ∃ t, 0 ≤ t ∧ φ t = base N (P k) := fun k => by
      induction k with
      | zero => exact fun _ => ⟨0, le_rfl, by rw [h0, hP0]⟩
      | succ k ih =>
        intro hk
        obtain ⟨t, ht, h1⟩ := ih (by omega)
        obtain ⟨s', hs, h2, -⟩ := step k (hn k (by omega)) t h1
        exact ⟨s', by linarith, h2⟩
    obtain ⟨t, ht, h1⟩ := this n le_rfl
    exact ⟨t, ht, by rw [h1, base_mem_window hN hNM (hP n)]; exact hO⟩
  · have : ∀ k : ℕ, ∃ s : ℝ, (k : ℝ) ≤ s ∧ φ s = base N (P k) ∧ ∀ t ∈ Icc 0 s, φ t ∉ window N O := fun k => by
      induction k with
      | zero =>
        refine ⟨0, by simp, by rw [h0, hP0], fun t ht => ?_⟩
        rw [show t = 0 from le_antisymm ht.2 ht.1, h0, ← hP0, base_mem_window hN hNM (hP 0)]
        exact hO 0
      | succ k ih =>
        obtain ⟨s, hs, h1, h2⟩ := ih
        obtain ⟨s', hs', h3, h4⟩ := step k (hn k) s h1
        refine ⟨s', by push_cast; linarith, h3, fun t ht => ?_⟩
        rcases le_total t s with h | h
        · exact h2 t ⟨ht.1, h⟩
        · exact h4 (hO k) (hO _) t ⟨h, ht.2⟩
    intro t ht
    obtain ⟨k, hk⟩ := exists_nat_ge t
    obtain ⟨s, hs, -, h⟩ := this k
    exact h t ⟨ht, hk.trans hs⟩

end MathlibExt.SliceFlow

end
