import QOU.Transcendental.LayeredGluing.WordClosedBraid
import QOU.Transcendental.MathlibExt.CircleComplement.NormEqOne
import QOU.Transcendental.SimplexGluing.PillowPlane

/-!
# LayeredGluing: the layered triangulation of a cyclic word triangulates the complement of a closed 3-braid with its axis

The pillowcase without the corner `(0, 0)` is a plane (`exists_pillow_plane`), and the product of a plane and the circle is the 3-sphere without a great
circle, the axis (`complHomeo`).

* `closedBraid e F`: the closed curves in the 3-sphere on which the isotopy `F` of the pillowcase moves the other three corners once around the axis. Here `e`
  identifies the pillowcase without the corner `(0, 0)` with the plane.
* `word_braid_axis`: for a cyclic word with both letters, the glued space is the complement of the axis and of the closed braid that is given by the half twists
  of the letters.

Archimedean step: T3 `word_braid_axis`

-- Ref: [gueritaud2006] F. Guéritaud, On canonical triangulations of once-punctured torus bundles and two-bridge link complements,
--   Geom. Topol. 10 (2006) 1239-1284, the appendix by D. Futer (closed 3-braids with their axis).
-/

set_option autoImplicit false

open Set

namespace QOU.Core.LayeredGluing

open SimplexGluing MathlibExt.CircleComplement

/-- The curves in the 3-sphere on which the isotopy `F` moves the corners other than `(0, 0)` once around the axis. -/
def closedBraid (e : {z : Pillowcase ℝ // z ≠ Pillowcase.mk (0, 0)} ≃ₜ ℂ) (F : ℝ → Pillowcase ℝ ≃ Pillowcase ℝ) :
    Set (Metric.sphere (0 : WithLp 2 (ℂ × ℂ)) 1) :=
  {x | ∃ c : Pillowcase ℝ, c.IsCorner ∧ ∃ t ∈ Icc (0 : ℝ) 1, ∃ h : F t c ≠ Pillowcase.mk (0, 0),
    x = complHomeo (AddCircle.homeomorphCircle one_ne_zero (t : UnitAddCircle), e ⟨F t c, h⟩)}

/-- **The layered triangulation of a cyclic word with both letters triangulates the complement of a closed 3-braid with its axis.** -/
theorem word_braid_axis {Ψ : Bool → ℝ → Pillowcase ℝ ≃ Pillowcase ℝ} (hΨ : HalfTwists Ψ) {n : ℕ} {w : Fin (n + 1) → Bool}
    (hR : ∃ i, w i = true) (hL : ∃ i, w i = false) (e : {z : Pillowcase ℝ // z ≠ Pillowcase.mk (0, 0)} ≃ₜ ℂ) :
    Nonempty (Glue.Space (Glue.ofGluing (layered (finRotate (n + 1)) w)) ℝ 2 ≃ₜ {x : Metric.sphere (0 : WithLp 2 (ℂ × ℂ)) 1 //
      x ∉ greatCircle ∪ closedBraid e fun t => wordTwist Ψ (fun i => w (lay n (i - 1))) (n + 1) ((n + 1 : ℕ) * t)}) := by
  obtain ⟨⟨Φ⟩, fix⟩ := word_closed_braid hΨ hR hL
  let F : ℝ → Pillowcase ℝ ≃ Pillowcase ℝ := fun t => wordTwist Ψ (fun i => w (lay n (i - 1))) (n + 1) ((n + 1 : ℕ) * t)
  let κ : UnitAddCircle ≃ₜ Circle := AddCircle.homeomorphCircle one_ne_zero
  have zero : (Pillowcase.mk ((0 : ℝ), (0 : ℝ))).IsCorner := ⟨0, 0, by rw [Int.cast_zero]⟩
  -- A point off the tracks is not on the constant strand.
  have ne0 : ∀ p : OffTracks F Pillowcase.IsCorner, p.1.1 ≠ Pillowcase.mk (0, 0) := fun p h => by
    obtain ⟨t, ht, hc⟩ : ∃ t ∈ Icc (0 : ℝ) 1, (t : UnitAddCircle) = p.1.2 := by
      obtain ⟨t, ht⟩ := QuotientAddGroup.mk_surjective p.1.2
      refine ⟨Int.fract t, ⟨Int.fract_nonneg t, (Int.fract_lt_one t).le⟩, ?_⟩
      rw [← ht, ← sub_eq_zero]
      change ((Int.fract t : ℝ) : UnitAddCircle) - (t : UnitAddCircle) = 0
      rw [← AddCircle.coe_sub, AddCircle.coe_eq_zero_iff]
      exact ⟨-⌊t⌋, by rw [zsmul_eq_mul, mul_one, Int.cast_neg]; linarith [Int.fract_add_floor t]⟩
    exact p.2 _ zero t ht (Prod.ext (h.trans (fix _).symm) hc.symm)
  let f : OffTracks F Pillowcase.IsCorner → (greatCircleᶜ : Set (Metric.sphere (0 : WithLp 2 (ℂ × ℂ)) 1)) := fun p =>
    complHomeo (κ p.1.2, e ⟨p.1.1, ne0 p⟩)
  have cf : Continuous f := complHomeo.continuous.comp ((κ.continuous.comp (continuous_snd.comp continuous_subtype_val)).prodMk
    (e.continuous.comp ((continuous_fst.comp continuous_subtype_val).subtype_mk _)))
  have hf : ∀ p, (f p).1 ∉ closedBraid e F := by
    rintro p ⟨c, hc, t, ht, h, k⟩
    have k := complHomeo.injective (Subtype.ext k)
    exact p.2 c hc t ht (Prod.ext (congrArg Subtype.val (e.injective (Prod.mk.inj k).2)) (κ.injective (Prod.mk.inj k).1))
  let g₀ : {x // x ∉ greatCircle ∪ closedBraid e F} → Circle × ℂ := fun x => complHomeo.symm ⟨x.1, fun h => x.2 (.inl h)⟩
  have cg₀ : Continuous g₀ := complHomeo.symm.continuous.comp (continuous_subtype_val.subtype_mk _)
  let g : {x // x ∉ greatCircle ∪ closedBraid e F} → OffTracks F Pillowcase.IsCorner := fun x =>
    ⟨((e.symm (g₀ x).2).1, κ.symm (g₀ x).1), fun c hc t ht k => x.2 (.inr (by
      obtain ⟨k1, k2⟩ := Prod.mk.inj k
      have h : F t c ≠ Pillowcase.mk (0, 0) := k1 ▸ (e.symm (g₀ x).2).2
      refine ⟨c, hc, t, ht, h, ?_⟩
      have h1 : κ (t : UnitAddCircle) = (g₀ x).1 := by rw [← k2, κ.apply_symm_apply]
      have h2 : e ⟨F t c, h⟩ = (g₀ x).2 := by
        rw [show (⟨F t c, h⟩ : {z : Pillowcase ℝ // z ≠ Pillowcase.mk (0, 0)}) = e.symm (g₀ x).2 from Subtype.ext k1.symm, e.apply_symm_apply]
      change x.1 = complHomeo (κ (t : UnitAddCircle), e ⟨F t c, h⟩)
      rw [h1, h2, Prod.mk.eta, complHomeo.apply_symm_apply]))⟩
  have cg : Continuous g := ((continuous_subtype_val.comp (e.symm.continuous.comp (continuous_snd.comp cg₀))).prodMk
    (κ.symm.continuous.comp (continuous_fst.comp cg₀))).subtype_mk _
  refine ⟨Φ.trans ⟨⟨fun p => ⟨(f p).1, fun h => h.elim (f p).2 (hf p)⟩, g, fun p => Subtype.ext ?_, fun x => Subtype.ext ?_⟩,
    (continuous_subtype_val.comp cf).subtype_mk _, cg⟩⟩
  · have : complHomeo.symm (f p) = (κ p.1.2, e ⟨p.1.1, ne0 p⟩) := complHomeo.symm_apply_apply _
    change ((e.symm (complHomeo.symm (f p)).2).1, κ.symm (complHomeo.symm (f p)).1) = p.1
    rw [this]
    exact Prod.ext (congrArg Subtype.val (e.symm_apply_apply _)) (κ.symm_apply_apply _)
  · change (complHomeo (κ (κ.symm (g₀ x).1), e ⟨(e.symm (g₀ x).2).1, _⟩)).1 = x.1
    rw [κ.apply_symm_apply, Subtype.coe_eta, e.apply_symm_apply, Prod.mk.eta, complHomeo.apply_symm_apply]

end QOU.Core.LayeredGluing
