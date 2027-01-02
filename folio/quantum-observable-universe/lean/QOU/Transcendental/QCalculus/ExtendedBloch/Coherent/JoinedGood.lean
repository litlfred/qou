import QOU.Transcendental.QCalculus.ExtendedBloch.NeumannProposition25
import Mathlib.Analysis.Normed.Module.Connected

/-!
# The configurations of the five-term relation are connected by paths

Archimedean step: T3 joinedIn_good
-/

set_option autoImplicit false

namespace ExtendedBloch

open Complex Set

/-- **Any two configurations are joined by a path of configurations.** -/
theorem joinedIn_good {e e' : ℂ × ℂ} (h : Good e.1 e.2) (h' : Good e'.1 e'.2) : JoinedIn {e : ℂ × ℂ | Good e.1 e.2} e e' := by
  -- the points of the complex line through `e` and `e'` that are not configurations
  let B : Set ℂ := {s | e.1 - e.2 + s * ((e'.1 - e'.2) - (e.1 - e.2)) = 0} ∪ {s | e.1 + s * (e'.1 - e.1) = 0} ∪
    {s | e.1 - 1 + s * ((e'.1 - 1) - (e.1 - 1)) = 0} ∪ {s | e.2 + s * (e'.2 - e.2) = 0} ∪ {s | e.2 - 1 + s * ((e'.2 - 1) - (e.2 - 1)) = 0}
  have hfin : ∀ a b : ℂ, a ≠ 0 → {s : ℂ | a + s * b = 0}.Countable := fun a b ha => by
    refine Set.Subsingleton.countable fun s hs t ht => ?_
    have hs' : a + s * b = 0 := hs
    have ht' : a + t * b = 0 := ht
    have hb : b ≠ 0 := by rintro rfl; exact ha (by simpa using hs')
    exact mul_right_cancel₀ hb (by linear_combination hs' - ht')
  obtain ⟨g1, g2, g3, g4, g5⟩ := h
  obtain ⟨k1, k2, k3, k4, k5⟩ := h'
  have hB : B.Countable := ((((hfin _ _ (sub_ne_zero.2 g1)).union (hfin _ _ g2)).union (hfin _ _ (sub_ne_zero.2 g3))).union
    (hfin _ _ g4)).union (hfin _ _ (sub_ne_zero.2 g5))
  have hc := hB.isPathConnected_compl_of_one_lt_rank (by rw [Complex.rank_real_complex]; norm_num)
  have h0 : (0 : ℂ) ∈ Bᶜ := by simp [B, sub_eq_zero, g1, g2, g3, g4, g5]
  have h1 : (1 : ℂ) ∈ Bᶜ := by simp [B, sub_eq_zero, k1, k2, k3, k4, k5]
  have hj := (hc.joinedIn 0 h0 1 h1).map (f := fun s : ℂ => (e.1 + s * (e'.1 - e.1), e.2 + s * (e'.2 - e.2))) (by fun_prop)
  simp only [zero_mul, add_zero, one_mul, add_sub_cancel] at hj
  refine hj.mono ?_
  rintro _ ⟨s, hs, rfl⟩
  simp only [B, mem_compl_iff, mem_union, mem_setOf_eq, not_or] at hs
  obtain ⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩ := hs
  exact ⟨fun h => h1 (by linear_combination h), h2, fun h => h3 (by linear_combination h), h4, fun h => h5 (by linear_combination h)⟩

end ExtendedBloch
