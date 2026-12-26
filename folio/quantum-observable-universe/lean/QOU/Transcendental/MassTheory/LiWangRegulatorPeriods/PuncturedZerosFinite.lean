import Mathlib.Topology.Compactness.Compact
import Mathlib.Analysis.Complex.Basic

/-!
# `LiWangRegulatorPeriods`, Proposition 3.2 on the surface: `zeros_finite_of_dichotomy`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 zeros_finite_of_dichotomy
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Set

/-- **Finitely many zeros**: on a compact connected space without isolated points, a function that
near every point is either identically zero or nowhere zero on a punctured neighbourhood, and is not
identically zero near some point, has finitely many zeros. -/
theorem zeros_finite_of_dichotomy {X : Type*} [TopologicalSpace X] [T1Space X] [ConnectedSpace X]
    [CompactSpace X] (hne : ∀ y : X, Filter.NeBot (𝓝[≠] y)) (f : X → ℂ)
    (hd : ∀ y, (∀ᶠ z in 𝓝[≠] y, f z = 0) ∨ (∀ᶠ z in 𝓝[≠] y, f z ≠ 0))
    (y0 : X) (h0 : ¬ ∀ᶠ z in 𝓝[≠] y0, f z = 0) : {z | f z = 0}.Finite := by
  set E := {y | ∀ᶠ z in 𝓝[≠] y, f z = 0}
  -- a property of a punctured neighbourhood of `y` holds near every point close to `y`
  have spread : ∀ (p : X → Prop) (y : X), (∀ᶠ z in 𝓝[≠] y, p z) → ∀ᶠ z in 𝓝 y, ∀ᶠ w in 𝓝[≠] z, p w := by
    intro p y h
    obtain ⟨U, hUo, hyU, hU⟩ := mem_nhdsWithin.1 h
    filter_upwards [hUo.mem_nhds hyU] with z hz
    rcases eq_or_ne z y with rfl | hzy
    · exact h
    · have : U ∩ {y}ᶜ ∈ 𝓝 z := (hUo.inter isOpen_compl_singleton).mem_nhds ⟨hz, hzy⟩
      filter_upwards [nhdsWithin_le_nhds this] with w hw using hU hw
  have hEo : IsOpen E := isOpen_iff_mem_nhds.2 fun y hy => spread _ y hy
  have hEc : IsOpen Eᶜ := isOpen_iff_mem_nhds.2 fun y hy => by
    have h1 : ∀ᶠ z in 𝓝[≠] y, f z ≠ 0 := (hd y).resolve_left hy
    filter_upwards [spread _ y h1] with z hz hzE
    change ∀ᶠ w in 𝓝[≠] z, f w = 0 at hzE
    exact (hne z).ne (empty_mem_iff_bot.1 (by filter_upwards [hzE, hz] with w h1 h2 using h2 h1))
  -- `E` is open and closed, and misses `y0`, so it is empty
  have hE : E = ∅ := by
    rcases isClopen_iff.1 ⟨⟨hEc⟩, hEo⟩ with h | h
    · exact h
    · exact absurd (h ▸ mem_univ y0 : y0 ∈ E) h0
  -- infinitely many zeros would accumulate at a point of `E`
  by_contra hinf
  obtain ⟨y, hy⟩ := Set.Infinite.exists_accPt_principal hinf
  have hfr : ∃ᶠ z in 𝓝[≠] y, f z = 0 := by
    rw [AccPt, ← frequently_iff_neBot] at hy; simpa using hy
  rcases hd y with h | h
  · exact (hE ▸ h : y ∈ (∅ : Set X))
  · exact hfr (h.mono fun z hz hz' => hz hz')

end QOU.MassTheory.LiWangRegulatorPeriods
