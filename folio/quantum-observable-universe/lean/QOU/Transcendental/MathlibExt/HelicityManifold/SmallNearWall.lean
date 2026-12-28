import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.SpecialFunctions.SmoothTransition

/-!
# A cutoff near the wall of a half space

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.
A continuous function on a compact set that is zero on the zero set of a second function is small
where the second function is small.

Archimedean step: T3 `exists_small_near_wall`
-/

set_option autoImplicit false
open Set

namespace MathlibExt.HelicityManifold

/-- A continuous function `W` on a compact set that is zero where `p` is zero is small where `p` is
small. -/
theorem exists_small_near_wall {X : Type*} [TopologicalSpace X] {K : Set X} (hK : IsCompact K)
    {p W : X → ℝ} (hp : ContinuousOn p K) (hW : ContinuousOn W K) (h0 : ∀ x ∈ K, 0 ≤ p x)
    (hz : ∀ x ∈ K, p x = 0 → W x = 0) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ x ∈ K, p x ≤ δ → |W x| ≤ ε := by
  -- on the closed set where `ε < |W|`, the function `p` would have the infimum zero
  let C : Set K := {x | ε ≤ |W x|}
  haveI : CompactSpace K := isCompact_iff_compactSpace.1 hK
  have hW' : Continuous fun x : K => W x := continuousOn_iff_continuous_restrict.1 hW
  have hp' : Continuous fun x : K => p x := continuousOn_iff_continuous_restrict.1 hp
  have hC : IsCompact C := (isClosed_le continuous_const hW'.abs).isCompact
  rcases C.eq_empty_or_nonempty with he | hne
  · refine ⟨1, one_pos, fun x hx _ => ?_⟩
    have h : (⟨x, hx⟩ : K) ∉ C := by simp [he]
    exact (not_le.1 h).le
  · obtain ⟨y, hy, hmin⟩ := hC.exists_isMinOn hne hp'.continuousOn
    have hpy : 0 < p y := lt_of_le_of_ne (h0 y y.2) fun h => by
      have h1 : ε ≤ |W y| := hy
      rw [hz y y.2 h.symm, abs_zero] at h1
      exact absurd hε (not_lt.2 h1)
    refine ⟨p y / 2, by positivity, fun x hx hxp => ?_⟩
    by_contra h
    have h2 : p y ≤ p x := hmin (a := ⟨x, hx⟩) (not_le.1 h).le
    linarith

end MathlibExt.HelicityManifold
