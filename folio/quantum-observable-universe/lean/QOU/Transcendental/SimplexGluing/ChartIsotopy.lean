import Mathlib.Topology.Maps.Proper.Basic
import QOU.Transcendental.SimplexGluing.AlexanderIsotopy
import QOU.Transcendental.SimplexGluing.IsotopicMaps

/-!
# SimplexGluing: a change of the map in one cell does not change it up to isotopy

* `exists_chart_isotopy`: let `j` be a proper map from a bounded set `K`, without the points of a set `V`, to `Y`, that
  is an open embedding on an open set `U` inside `K`, star-shaped about `0`. Let `h` be a homeomorphism of the space
  that is the identity off `U`. If `g` is `f` followed by `h` in the cell `j U`, then `f` and `g` are isotopic.

The points of `V` are the corners of the cell; they are missing in `Y`.

Archimedean step: T3 `exists_chart_isotopy`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

/-- **A change of the map in one cell does not change it up to isotopy.** -/
theorem exists_chart_isotopy {E Y Z : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace Y]
    {K V U : Set E} (hb : Bornology.IsBounded U) (hU : ∀ x ∈ U, ∀ t : ℝ, 0 ≤ t → t ≤ 1 → t • x ∈ U)
    (hUK : ∀ x ∈ U, x ∈ K ∧ x ∉ V) {j : {x : E // x ∈ K ∧ x ∉ V} → Y} (hj : IsProperMap j)
    (hjU : IsOpen (j '' {x | x.1 ∈ U})) (inj : ∀ x x' : {x : E // x ∈ K ∧ x ∉ V}, x.1 ∈ U → j x = j x' → x = x')
    (h : E ≃ E) (ch : Continuous h) (ch' : Continuous h.symm) (hid : ∀ x, x ∉ U → h x = x) {f g : Z → Y}
    (h1 : ∀ z, f z ∉ j '' {x | x.1 ∈ U} → g z = f z)
    (h2 : ∀ z x hx, f z = j x → g z = j ⟨h x.1, hx⟩) : IsotopicMaps f g := by
  obtain ⟨H, cH, cH', H0, H1, HU⟩ := exists_alexander_isotopy hb hU h ch ch' hid
  let c : ℝ → ℝ := fun t => max 0 (min 1 t)
  have cc : Continuous c := continuous_const.max (continuous_const.min continuous_id)
  have c0 : ∀ t, 0 ≤ c t := fun t => le_max_left _ _
  have c1 : ∀ t, c t ≤ 1 := fun t => max_le zero_le_one (min_le_left _ _)
  have HU' : ∀ t, ∀ x, x ∉ U → (H (c t)).symm x = x := fun t x hx => by
    rw [Equiv.symm_apply_eq, HU _ (c0 t) (c1 t) x hx]
  -- One family of maps.
  have key : ∀ G : ℝ → E ≃ E, Continuous (fun p : ℝ × E => G p.1 p.2) → (∀ t x, x ∉ U → G t x = x) →
      ∃ Φ : ℝ → Y → Y, Continuous (fun p : ℝ × Y => Φ p.1 p.2) ∧ (∀ t y, y ∉ j '' {x | x.1 ∈ U} → Φ t y = y) ∧
        ∀ t x hx, Φ t (j x) = j ⟨G t x.1, hx⟩ := by
    intro G cG hG
    have m : ∀ t (x : {x : E // x ∈ K ∧ x ∉ V}), G t x.1 ∈ K ∧ G t x.1 ∉ V := fun t x => by
      by_cases hx : G t x.1 ∈ U
      · exact hUK _ hx
      · have : G t x.1 = x.1 := (G t).injective (hG t _ hx)
        rw [this]; exact x.2
    have ex : ∀ t y, ∃ y', (y ∉ j '' {x | x.1 ∈ U} → y' = y) ∧ ∀ x hx, j x = y → y' = j ⟨G t x.1, hx⟩ := fun t y => by
      by_cases hy : y ∈ j '' {x | x.1 ∈ U}
      · obtain ⟨x, hx, rfl⟩ := hy
        exact ⟨j ⟨G t x.1, m t x⟩, fun h => absurd ⟨x, hx, rfl⟩ h, fun x' _ e => by
          have := inj x x' hx e.symm
          subst this; rfl⟩
      · refine ⟨y, fun _ => rfl, fun x hx e => ?_⟩
        have : x.1 ∉ U := fun h => hy ⟨x, h, e⟩
        rw [← e]
        exact congrArg j (Subtype.ext (hG t _ this).symm)
    choose Φ Φ1 Φ2 using ex
    refine ⟨Φ, ?_, Φ1, fun t x hx => Φ2 t _ x hx rfl⟩
    have cl1 : IsClosed {p : ℝ × Y | p.2 ∈ range j} := hj.isClosedMap.isClosed_range.preimage continuous_snd
    have cl2 : IsClosed {p : ℝ × Y | p.2 ∉ j '' {x | x.1 ∈ U}} := hjU.isClosed_compl.preimage continuous_snd
    rw [← continuousOn_univ, show (univ : Set (ℝ × Y)) = {p | p.2 ∈ range j} ∪ {p | p.2 ∉ j '' {x | x.1 ∈ U}} from
      (eq_univ_of_forall fun p => by
        by_cases h : p.2 ∈ j '' {x | x.1 ∈ U}
        · exact .inl (image_subset_range _ _ h)
        · exact .inr h).symm]
    refine ContinuousOn.union_of_isClosed ?_ (continuousOn_snd.congr fun p hp => Φ1 _ _ hp) cl1 cl2
    -- On the cell, use that `id × j` is a closed map.
    have pr : IsProperMap (Prod.map (id : ℝ → ℝ) j) := (isProperMap_iff_isClosedMap_and_compact_fibers.2
      ⟨continuous_id, IsClosedMap.id, fun y => by rw [preimage_id]; exact isCompact_singleton⟩).prodMap hj
    have cM : Continuous fun p : ℝ × {x : E // x ∈ K ∧ x ∉ V} => j ⟨G p.1 p.2.1, m p.1 p.2⟩ :=
      hj.continuous.comp ((cG.comp (continuous_fst.prodMk (continuous_subtype_val.comp continuous_snd))).subtype_mk _)
    refine continuousOn_iff_isClosed.2 fun C hC => ⟨Prod.map id j '' ((fun p : ℝ × {x : E // x ∈ K ∧ x ∉ V} =>
      j ⟨G p.1 p.2.1, m p.1 p.2⟩) ⁻¹' C), pr.isClosedMap _ (hC.preimage cM), ?_⟩
    ext ⟨t, y⟩
    constructor
    · rintro ⟨h, x, rfl⟩
      refine ⟨⟨(t, x), ?_, rfl⟩, x, rfl⟩
      change j _ ∈ C
      rw [← Φ2 t (j x) x (m t x) rfl]
      exact h
    · rintro ⟨⟨⟨t', x⟩, h, e⟩, -⟩
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
      refine ⟨?_, x, rfl⟩
      change Φ t' (j x) ∈ C
      rw [Φ2 t' (j x) x (m t' x) rfl]
      exact h
  have cp : Continuous fun p : ℝ × E => (c p.1, p.2) := (cc.comp continuous_fst).prodMk continuous_snd
  obtain ⟨Φ, a, a1, a2⟩ := key (fun t => H (c t)) (cH.comp_continuous cp fun p => c0 p.1)
    fun t x hx => HU _ (c0 t) (c1 t) x hx
  obtain ⟨Ψ, b, b1, b2⟩ := key (fun t => (H (c t)).symm) (cH'.comp_continuous cp fun p => c0 p.1) HU'
  -- They are inverse to each other.
  have inv : ∀ (G G' : E ≃ E) (A B : Y → Y), (∀ x, x ∉ U → G x = x) → (∀ x, G' (G x) = x) →
      (∀ y, y ∉ j '' {x | x.1 ∈ U} → A y = y) → (∀ y, y ∉ j '' {x | x.1 ∈ U} → B y = y) →
      (∀ x hx, A (j x) = j ⟨G x.1, hx⟩) → (∀ x hx, B (j x) = j ⟨G' x.1, hx⟩) → ∀ y, B (A y) = y := by
    intro G G' A B hG hG' A1 B1 A2 B2 y
    by_cases hy : y ∈ j '' {x | x.1 ∈ U}
    · obtain ⟨x, hx, rfl⟩ := hy
      have hu : G x.1 ∈ U := by
        by_contra hn
        exact hn (by rwa [G.injective (hG _ hn)])
      rw [A2 x (hUK _ hu), B2 _ (by rw [hG']; exact x.2)]
      exact congrArg j (Subtype.ext (hG' _))
    · rw [A1 y hy, B1 y hy]
  refine ⟨fun t => ⟨Φ t, Ψ t, inv (H (c t)) (H (c t)).symm _ _ (fun x hx => HU _ (c0 t) (c1 t) x hx)
    (H (c t)).symm_apply_apply (a1 t) (b1 t) (a2 t) (b2 t),
    inv (H (c t)).symm (H (c t)) _ _ (HU' t) (H (c t)).apply_symm_apply (b1 t) (a1 t) (b2 t) (a2 t)⟩, a, b,
    fun y => ?_, fun z => ?_⟩
  · change Φ 0 y = y
    by_cases hy : y ∈ j '' {x | x.1 ∈ U}
    · obtain ⟨x, hx, rfl⟩ := hy
      have e : H (c 0) x.1 = x.1 := by
        rw [show c 0 = 0 from by change max 0 (min 1 0) = (0 : ℝ); norm_num]; exact H0 _
      rw [a2 0 x (by rw [e]; exact x.2)]
      exact congrArg j (Subtype.ext e)
    · exact a1 0 y hy
  · change Φ 1 (f z) = g z
    by_cases hy : f z ∈ j '' {x | x.1 ∈ U}
    · obtain ⟨x, hx, e⟩ := hy
      have hu : h x.1 ∈ U := by
        by_contra hn
        exact hn (by rwa [h.injective (hid _ hn)])
      have e1 : H (c 1) x.1 = h x.1 := by
        rw [show c 1 = 1 from by change max 0 (min 1 1) = (1 : ℝ); norm_num]; exact H1 _
      rw [h2 z x (hUK _ hu) e.symm, ← e, a2 1 x (by rw [e1]; exact hUK _ hu)]
      exact congrArg j (Subtype.ext e1)
    · rw [h1 z hy]; exact a1 1 _ hy

end QOU.Core.SimplexGluing
