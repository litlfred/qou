import QOU.Transcendental.MathlibExt.KhesinClosed.Boundary.ChartCover
import QOU.Transcendental.MathlibExt.KhesinClosed.Boundary.InwardDeformation

/-!
# The interior of a simply connected half-space manifold is simply connected

Item 2 of bean `qou-uw6b` without the deformation hypothesis `D` of `InwardDeformation`. Assume
every chart is a half-space chart, `range I = {x | 0 ≤ x₂}`.

* `homotopic_of_push`: a homotopy in `M` between two paths in a subset `U`, followed by a
  continuous map that sends the homotopy into `U` and fixes both paths, is a homotopy in `U`.
* `simplyConnectedSpace_interiorOpens_of_halfSpace`: if `M` is simply connected, so is its
  interior. A path in `M` between interior points, or a homotopy in `M` between two paths in the
  interior, has compact image; `exists_pushOn_of_isCompact` pushes that image into the interior
  while fixing the endpoints, or the two paths.
-/

set_option autoImplicit false
open Set Topology
open scoped Manifold
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {M : Type*} [TopologicalSpace M]

/-- A homotopy in `M` between two paths in `U`, followed by a continuous map that sends it into
`U` and fixes both paths, is a homotopy in `U`. -/
lemma homotopic_of_push {U : Set M} {x y : U} (p₁ p₂ : Path x y) (φ : M → M) (hc : Continuous φ)
    (F : Path.Homotopy (p₁.map continuous_subtype_val) (p₂.map continuous_subtype_val))
    (hin : ∀ st, φ (F st) ∈ U)
    (h₁ : ∀ s, φ (p₁ s) = p₁ s) (h₂ : ∀ s, φ (p₂ s) = p₂ s) : p₁.Homotopic p₂ := by
  have hx : φ x = x := by simpa using h₁ 0
  have hy : φ y = y := by simpa using h₁ 1
  refine ⟨{ toFun := fun st => ⟨φ (F st), hin st⟩
            continuous_toFun := (hc.comp F.continuous).subtype_mk _
            map_zero_left := fun s => Subtype.ext ?_
            map_one_left := fun s => Subtype.ext ?_
            prop' := fun t s hs => Subtype.ext ?_ }⟩
  · simpa using h₁ s
  · simpa using h₂ s
  · rcases hs with rfl | hs
    · simpa [F.source] using hx
    · rw [Set.mem_singleton_iff] at hs; subst hs; simpa [F.target] using hy

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  [ChartedSpace H M] [IsManifold I 1 M] [T2Space M]

/-- **Item 2 for half-space models**: the interior of a simply connected manifold whose charts
are half-space charts is simply connected. -/
theorem simplyConnectedSpace_interiorOpens_of_halfSpace (hrange : range I = {x : E3 | 0 ≤ x 2})
    [SimplyConnectedSpace M] : SimplyConnectedSpace (interiorOpens I M) := by
  rw [simply_connected_iff_paths_homotopic']
  refine ⟨⟨?_, fun x y => ?_⟩, fun {x y} p₁ p₂ => ?_⟩
  · obtain ⟨m⟩ := (inferInstance : Nonempty M)
    obtain ⟨φ, hφ⟩ := exists_pushOn_of_isCompact hrange (S := {m}) (K := ∅) isCompact_singleton
      isCompact_empty (empty_subset _)
    exact ⟨⟨φ m, hφ.into m rfl⟩⟩
  · obtain ⟨γ⟩ := PathConnectedSpace.joined (x : M) (y : M)
    obtain ⟨φ, hφ⟩ := exists_pushOn_of_isCompact hrange (S := range γ) (K := {(x : M), (y : M)})
      (isCompact_range γ.continuous) (Set.toFinite _).isCompact
      (by rintro _ (rfl | rfl); exacts [x.2, y.2])
    have hx : φ x = x := (hφ.fix _ (Or.inl rfl)).eq_of_nhds
    have hy : φ y = y := (hφ.fix _ (Or.inr rfl)).eq_of_nhds
    exact ⟨{ toFun := fun t => ⟨φ (γ t), hφ.into _ ⟨t, rfl⟩⟩
             continuous_toFun := (hφ.smooth.continuous.comp γ.continuous).subtype_mk _
             source' := Subtype.ext (by simpa using hx)
             target' := Subtype.ext (by simpa using hy) }⟩
  · obtain ⟨F⟩ := SimplyConnectedSpace.paths_homotopic (p₁.map continuous_subtype_val)
      (p₂.map continuous_subtype_val)
    obtain ⟨φ, hφ⟩ := exists_pushOn_of_isCompact hrange (S := range F)
      (K := range (fun s => (p₁ s : M)) ∪ range (fun s => (p₂ s : M)))
      (isCompact_range F.continuous)
      ((isCompact_range (by fun_prop)).union (isCompact_range (by fun_prop)))
      (by rintro _ (⟨s, rfl⟩ | ⟨s, rfl⟩); exacts [(p₁ s).2, (p₂ s).2])
    exact homotopic_of_push p₁ p₂ φ hφ.smooth.continuous F (fun st => hφ.into _ ⟨st, rfl⟩)
      (fun s => (hφ.fix _ (Or.inl ⟨s, rfl⟩)).eq_of_nhds)
      (fun s => (hφ.fix _ (Or.inr ⟨s, rfl⟩)).eq_of_nhds)

end MathlibExt.KhesinClosed
