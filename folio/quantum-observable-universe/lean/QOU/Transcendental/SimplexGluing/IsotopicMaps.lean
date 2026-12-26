import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Homeomorph.Defs

/-!
# SimplexGluing: isotopic maps

* `IsotopicMaps f g`: there are homeomorphisms `Φ t` of `Y`, continuous in `(t, y)` together with their inverses, with
  `Φ 0 = id` and `Φ 1 ∘ f = g`.
* `isotopicMaps_rules`: this is symmetric and transitive, and it is kept by a homeomorphism of `Y`.

Archimedean step: T3 `isotopicMaps_rules`
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

/-- An isotopy of `Y` takes the map `f` to the map `g`. -/
def IsotopicMaps {Z Y : Type*} [TopologicalSpace Y] (f g : Z → Y) : Prop :=
  ∃ Φ : ℝ → Y ≃ Y, Continuous (fun p : ℝ × Y => Φ p.1 p.2) ∧ Continuous (fun p : ℝ × Y => (Φ p.1).symm p.2) ∧
    (∀ y, Φ 0 y = y) ∧ ∀ z, Φ 1 (f z) = g z

/-- **The rules for isotopic maps.** -/
theorem isotopicMaps_rules {Z Y Y' : Type*} [TopologicalSpace Y] [TopologicalSpace Y'] {f g k : Z → Y} :
    (IsotopicMaps f g → IsotopicMaps g f) ∧ (IsotopicMaps f g → IsotopicMaps g k → IsotopicMaps f k) ∧
      ∀ W : Y ≃ Y', Continuous W → Continuous W.symm → IsotopicMaps f g →
        IsotopicMaps (fun z => W (f z)) fun z => W (g z) := by
  refine ⟨?_, ?_, ?_⟩
  · rintro ⟨Φ, c, c', h0, h1⟩
    exact ⟨fun t => (Φ t).symm, c', c, fun y => (Φ 0).symm_apply_eq.2 (h0 y).symm,
      fun z => (Φ 1).symm_apply_eq.2 (h1 z).symm⟩
  · rintro ⟨Φ, c, c', h0, h1⟩ ⟨Ψ, d, d', k0, k1⟩
    refine ⟨fun t => (Φ t).trans (Ψ t), d.comp (continuous_fst.prodMk c), c'.comp (continuous_fst.prodMk d'),
      fun y => ?_, fun z => ?_⟩
    · change Ψ 0 (Φ 0 y) = y
      rw [h0, k0]
    · change Ψ 1 (Φ 1 (f z)) = k z
      rw [h1, k1]
  · rintro W cW cW' ⟨Φ, c, c', h0, h1⟩
    have e : Continuous fun p : ℝ × Y' => (p.1, W.symm p.2) := continuous_fst.prodMk (cW'.comp continuous_snd)
    refine ⟨fun t => (W.symm.trans (Φ t)).trans W, cW.comp (c.comp e), cW.comp (c'.comp e), fun y => ?_, fun z => ?_⟩
    · change W (Φ 0 (W.symm y)) = y
      rw [h0, W.apply_symm_apply]
    · change W (Φ 1 (W.symm (W (f z)))) = W (g z)
      rw [W.symm_apply_apply, h1]

end QOU.Core.SimplexGluing
