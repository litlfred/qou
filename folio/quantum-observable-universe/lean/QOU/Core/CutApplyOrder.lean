import QOU.Core.CutApply

/-!
# QOU.Core.CutApplyOrder — strict order of monotone images of a real cut

Strangler shard S2 (2026-12-05), next to `QOU.Core.CutApply`. A real inequality
`f x < g x` at a *real* argument `x` is stated on cuts: `x` is a located cut `Z` inside
`[lo, hi]`, and `f`, `g` act on it through `Cut.applyMono`.

* `CutBelow c d`: an accepted upper probe of `c` lies strictly below an accepted lower
  probe of `d`. It is the same relation as `VolumeConjectureCuts.CutLt` (PR 11578).
* `applyMono_below` (**uniform gap passes to real arguments**): if at every rational
  `x ∈ [lo, hi]` an upper probe of `f x` lies at least `γ > 0` below a lower probe of
  `g x`, and `f` has a uniform modulus, then
  `CutBelow (applyMono f lo hi hf Z) (applyMono g lo hi hg Z)` for every located `Z` in
  `[lo, hi]`. Only the modulus of `f` is used: take `δ` for `γ/2`, clamp a `δ`-window
  `[A, B]` of `Z` into `[lo, hi]`, and compare the upper probe of `f B` with the lower
  probe of `g A`.

Over `ℚ`; no limit, no axiom. The real reading is `realise_lt_of_cutLt` with
`realise_applyMono` (`Transcendental/Realisation`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.CutApplyOrder

open QOU.Core.LawvereCut QOU.Core.CutApply

/-- **Strict order on cuts.** An accepted upper probe of `c` lies strictly below an
accepted lower probe of `d`. -/
def CutBelow (c d : Cut ℚ) : Prop := ∃ q r : ℚ, c.upper q ∧ d.lower r ∧ q < r

/-- **A uniform gap passes to real arguments.** -/
theorem applyMono_below (f g : ℚ → Cut ℚ) {lo hi : ℚ} (hf : Cut.MonoOn f lo hi)
    (hg : Cut.MonoOn g lo hi) (hu : Cut.UniformOn f lo hi) {γ : ℚ} (hγ : 0 < γ)
    (hgap : ∀ x, lo ≤ x → x ≤ hi → ∃ u v, (f x).upper u ∧ (g x).lower v ∧ u + γ ≤ v)
    {Z : Cut ℚ} (hZ : Cut.InInterval Z lo hi) (hloc : Z.Located) :
    CutBelow (Cut.applyMono f lo hi hf Z) (Cut.applyMono g lo hi hg Z) := by
  obtain ⟨δ, hδ, hmod⟩ := hu (γ / 2) (half_pos hγ)
  obtain ⟨a', b', ha', hb', hab⟩ := hloc δ hδ
  have hA : Z.lower (max a' lo) := by
    rcases le_total a' lo with h | h
    · rw [max_eq_right h]; exact hZ.1
    · rw [max_eq_left h]; exact ha'
  have hB : Z.upper (min b' hi) := by
    rcases le_total b' hi with h | h
    · rw [min_eq_left h]; exact hb'
    · rw [min_eq_right h]; exact hZ.2
  have hle : max a' lo ≤ min b' hi := Z.ev _ _ hA hB
  have hdist : min b' hi - max a' lo ≤ δ := by
    have := min_le_left b' hi; have := le_max_left a' lo; linarith
  have hAhi : max a' lo ≤ hi := hle.trans (min_le_right _ _)
  obtain ⟨a, b, ha, hb, hba⟩ :=
    hmod (max a' lo) (min b' hi) (le_max_right _ _) hle (min_le_right _ _) hdist
  obtain ⟨u, v, hu', hv, huv⟩ := hgap (max a' lo) (le_max_right _ _) hAhi
  have hau : a ≤ u := (f (max a' lo)).ev a u ha hu'
  refine ⟨b, v, ⟨min b' hi, hB, min_le_right _ _, b, hb, le_rfl⟩,
    ⟨max a' lo, hA, le_max_right _ _, v, hv, le_rfl⟩, ?_⟩
  linarith

end QOU.Core.CutApplyOrder
