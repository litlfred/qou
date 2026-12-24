import QOU.Core.FoldedProduct
import QOU.Transcendental.SimplexGluing.StraightFold

/-!
# SimplexGluing: a folded end, up to isotopy

* `exists_end_straight`: let the four triangles of a surface `Z` be drawn on the pillowcase without its corners as a
  linear image `T` of `flipDraw₁`, and let them be folded onto each other as in `straight_fold_iff`. Up to an isotopy,
  the folding of `Z` is the folding of the strips of `isFan_pillow`, moved by `T`.

Archimedean step: T3 `exists_end_straight`
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

open Point

/-- **A folded end is the folding of the strips, up to isotopy.** -/
theorem exists_end_straight {Z : Type} [TopologicalSpace Z] {ν : Fin 4 → Point (Fin 3) ℝ 2 → Z} {φ : Fin 4 → Fin 4}
    {τ : Fin 4 → Equiv.Perm (Fin 3)} (T : Pillowcase ℝ ≃ Pillowcase ℝ) (cT : Continuous T) (cT' : Continuous T.symm)
    (hT : ∀ z, (T z).IsCorner ↔ z.IsCorner) (σ : Fin 4 ≃ Fin 4) (π : Fin 4 → Equiv.Perm (Fin 3))
    (hσ : ∀ s, σ (φ s) = foldφ₁ false (σ s)) (hπ : ∀ s, π (φ s) * τ s = foldτ₁ false (σ s) * π s)
    {h : Z ≃ OpenPillow} (ch : Continuous h) (ch' : Continuous h.symm)
    (hν : ∀ s (a : Point (Fin 3) ℝ 2), (h (ν s a)).1 = T (Pillowcase.mk (flipDraw₁ (σ s) (a.map (π s)).coord))) :
    ∃ h₂ : Z ≃ OpenPillow, Continuous h₂ ∧ Continuous h₂.symm ∧ IsotopicMaps h h₂ ∧ ∀ z z',
      Relation.EqvGen (foldOf ν φ fun s a => a.map (τ s)) z z' ↔
        (isFan_pillow.1.transport T hT).fold (h₂ z).1 (h₂ z').1 := by
  obtain ⟨W, cW, cW', iW, hW⟩ := exists_straightening
  -- The action without the corners.
  let U : OpenPillow ≃ OpenPillow := ⟨fun z => ⟨T z.1, fun hc => z.2 ((hT _).1 hc)⟩,
    fun z => ⟨T.symm z.1, fun hc => z.2 (by rw [← hT, T.apply_symm_apply] at hc; exact hc)⟩,
    fun z => Subtype.ext (T.symm_apply_apply _), fun z => Subtype.ext (T.apply_symm_apply _)⟩
  have cU : Continuous U := (cT.comp continuous_subtype_val).subtype_mk _
  have cU' : Continuous U.symm := (cT'.comp continuous_subtype_val).subtype_mk _
  let k : Z ≃ OpenPillow := (h.trans U.symm).trans W
  have hk : ∀ s (a : Point (Fin 3) ℝ 2), (k (ν s a)).1 = Pillowcase.mk (straightDraw (σ s) (a.map (π s)).coord) :=
    fun s a => hW _ _ _ (by change T.symm (h (ν s a)).1 = _; rw [hν, T.symm_apply_apply])
  refine ⟨k.trans U, cU.comp (cW.comp (cU'.comp ch)), ch'.comp (cU.comp (cW'.comp cU')), ?_, fun z z' => ?_⟩
  · obtain ⟨Φ, c, c', h0, h1⟩ := (isotopicMaps_rules (k := W)).2.2 U cU cU' iW
    refine ⟨Φ, c, c', h0, fun z => ?_⟩
    have := h1 (U.symm (h z))
    change Φ 1 (U (U.symm (h z))) = _ at this
    rwa [U.apply_symm_apply] at this
  · refine Iff.trans ?_ ((straight_fold_iff.2 (k z) (k z')).trans (isFan_pillow.1.transport_iff T hT _ _).1.symm)
    have push : ∀ {X X' : Type} {r : X → X → Prop} {r' : X' → X' → Prop} (g : X → X'),
        (∀ x y, r x y → r' (g x) (g y)) → ∀ x y, Relation.EqvGen r x y → Relation.EqvGen r' (g x) (g y) := by
      intro X X' r r' g hg x y e
      induction e with
      | rel _ _ h => exact .rel _ _ (hg _ _ h)
      | refl => exact .refl _
      | symm _ _ _ ih => exact ih.symm
      | trans _ _ _ _ _ ih ih' => exact ih.trans _ _ _ ih'
    have mm : ∀ (a : Point (Fin 3) ℝ 2) s, (a.map (τ s)).map (π (φ s)) = (a.map (π s)).map (foldτ₁ false (σ s)) :=
      fun a s => Point.ext (funext fun i => congrArg a.coord (by
        change (π (φ s) * τ s)⁻¹ i = (foldτ₁ false (σ s) * π s)⁻¹ i
        rw [hπ]))
    constructor
    · refine push k ?_ z z'
      rintro _ _ ⟨s, a, rfl, rfl⟩
      exact ⟨σ s, a.map (π s), hk s a, by rw [hk, hσ, mm]⟩
    · intro e
      have := push k.symm (r' := foldOf ν φ fun s (a : Point (Fin 3) ℝ 2) => a.map (τ s)) ?_ _ _ e
      · rwa [k.symm_apply_apply, k.symm_apply_apply] at this
      · rintro x y ⟨s, a, e, e'⟩
        obtain ⟨s, rfl⟩ := σ.surjective s
        have ea : (a.map (π s)⁻¹).map (π s) = a :=
          Point.ext (funext fun i => congrArg a.coord ((π s).apply_symm_apply i))
        refine ⟨s, a.map (π s)⁻¹, k.symm_apply_eq.2 (Subtype.ext ?_), k.symm_apply_eq.2 (Subtype.ext ?_)⟩
        · rw [e, hk, ea]
        · rw [e', hk, mm, ea, hσ]

end QOU.Core.SimplexGluing
