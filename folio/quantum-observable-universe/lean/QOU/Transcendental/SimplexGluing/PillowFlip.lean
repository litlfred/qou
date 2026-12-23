import QOU.Transcendental.SimplexGluing.ChartIsotopy
import QOU.Transcendental.SimplexGluing.DrawnTriangle
import QOU.Transcendental.SimplexGluing.TrapezoidFlip

/-!
# SimplexGluing: the flip in the trapezoid moves the pillowcase by an isotopy

* `exists_pillow_flip`: the homeomorphism of `exists_trapezoid_homeo` acts on the pillowcase without its corners. It
  is isotopic to the identity, and it does not move the points over the part `x ≥ 1` of the triangle `x, y ≥ 0`,
  `x + y ≤ 2`.

Archimedean step: T3 `exists_pillow_flip`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

/-- **The flip in the trapezoid, on the pillowcase.** -/
theorem exists_pillow_flip : ∃ W : OpenPillow ≃ OpenPillow, Continuous W ∧ Continuous W.symm ∧
    IsotopicMaps (id : OpenPillow → OpenPillow) W ∧
    (∀ (x : ℝ × ℝ) (z : OpenPillow), x.1 ≤ 1 → -x.1 ≤ x.2 → x.2 ≤ 2 - x.1 → x.2 ≤ 2 + x.1 →
      z.1 = Pillowcase.mk (trapMap x) →
        (W z).1 = Pillowcase.mk ((trapMap (x.1, 2 - x.2 - 2 * max x.1 0)).1,
          2 - (trapMap (x.1, 2 - x.2 - 2 * max x.1 0)).1 - (trapMap (x.1, 2 - x.2 - 2 * max x.1 0)).2)) ∧
    ∀ (x : ℝ × ℝ) (z : OpenPillow), 1 ≤ x.1 → 0 ≤ x.2 → x.1 + x.2 ≤ 2 → z.1 = Pillowcase.mk x → W z = z := by
  obtain ⟨h, ch, ch', hid, hh⟩ := exists_trapezoid_homeo
  obtain ⟨cm, om, t2, -⟩ := pillow_topology
  -- Put the centre of the trapezoid at the origin.
  let c : ℝ × ℝ := (1 / 2, 1 / 2)
  let K : Set (ℝ × ℝ) := {x | (0 ≤ (x + c).1 ∧ (x + c).1 ≤ 1) ∧ 0 ≤ (x + c).2 ∧ (x + c).1 + (x + c).2 ≤ 2}
  let V : Set (ℝ × ℝ) := {x | (Pillowcase.mk (x + c)).IsCorner}
  let U : Set (ℝ × ℝ) := {x | x + c ∈ trapInt}
  let j : {x : ℝ × ℝ // x ∈ K ∧ x ∉ V} → OpenPillow := fun x => ⟨Pillowcase.mk (x.1 + c), x.2.2⟩
  let h' : ℝ × ℝ ≃ ℝ × ℝ := ⟨fun x => h (x + c) - c, fun x => h.symm (x + c) - c,
    fun x => by
      change h.symm (h (x + c) - c + c) - c = x
      rw [sub_add_cancel, h.symm_apply_apply, add_sub_cancel_right],
    fun x => by
      change h (h.symm (x + c) - c + c) - c = x
      rw [sub_add_cancel, h.apply_symm_apply, add_sub_cancel_right]⟩
  have cc : Continuous fun x : ℝ × ℝ => x + c := continuous_id.add continuous_const
  have cK : IsCompact K := by
    refine Metric.isCompact_of_isClosed_isBounded ?_ ?_
    · have a1 := continuous_fst.comp cc
      have a2 := continuous_snd.comp cc
      exact ((isClosed_le continuous_const a1).inter (isClosed_le a1 continuous_const)).inter
        ((isClosed_le continuous_const a2).inter (isClosed_le (a1.add a2) continuous_const))
    · refine (Metric.isBounded_Icc ((-1 : ℝ), (-1 : ℝ)) (2, 2)).subset ?_
      rintro ⟨x, y⟩ ⟨⟨a, b⟩, d, e⟩
      change 0 ≤ x + 1 / 2 at a
      change x + 1 / 2 ≤ 1 at b
      change 0 ≤ y + 1 / 2 at d
      change x + 1 / 2 + (y + 1 / 2) ≤ 2 at e
      exact ⟨⟨by dsimp only; linarith, by dsimp only; linarith⟩, by dsimp only; linarith, by dsimp only; linarith⟩
  have hUK : ∀ x ∈ U, x ∈ K ∧ x ∉ V := by
    rintro x ⟨⟨a, b⟩, d, e⟩
    refine ⟨⟨⟨a.le, b.le⟩, d.le, e.le⟩, fun hx => ?_⟩
    obtain ⟨m, n, hmn⟩ := Pillowcase.isCorner_mk.1 hx
    rw [hmn] at a b
    change (0 : ℝ) < m at a
    change (m : ℝ) < 1 at b
    have a' : 0 < m := by exact_mod_cast a
    have b' : m < 1 := by exact_mod_cast b
    omega
  have hb : Bornology.IsBounded U := cK.isBounded.subset fun x hx => (hUK x hx).1
  have hU : ∀ x ∈ U, ∀ t : ℝ, 0 ≤ t → t ≤ 1 → t • x ∈ U := by
    rintro ⟨x, y⟩ ⟨⟨a, b⟩, d, e⟩ t t0 t1
    change 0 < x + 1 / 2 at a
    change x + 1 / 2 < 1 at b
    change 0 < y + 1 / 2 at d
    change x + 1 / 2 + (y + 1 / 2) < 2 at e
    change (0 < t * x + 1 / 2 ∧ t * x + 1 / 2 < 1) ∧ 0 < t * y + 1 / 2 ∧ t * x + 1 / 2 + (t * y + 1 / 2) < 2
    exact ⟨⟨by nlinarith, by nlinarith⟩, by nlinarith, by nlinarith⟩
  have hj : IsProperMap j := by
    have cj : Continuous j := (cm.comp (cc.comp continuous_subtype_val)).subtype_mk _
    refine isProperMap_iff_ultrafilter.2 ⟨cj, fun 𝒰 y hy => ?_⟩
    have hc : (𝒰.map Subtype.val : Filter (ℝ × ℝ)) ≤ Filter.principal K := by
      rw [Filter.le_principal_iff]
      exact Filter.mem_map.2 (Filter.univ_mem' fun a => a.2.1)
    obtain ⟨b, bK, hb⟩ := cK.ultrafilter_le_nhds (𝒰.map Subtype.val) hc
    have hb' : Filter.Tendsto (Subtype.val : {x : ℝ × ℝ // x ∈ K ∧ x ∉ V} → ℝ × ℝ) 𝒰 (𝓝 b) := hb
    have e : Pillowcase.mk (b + c) = y.1 := tendsto_nhds_unique (((cm.comp cc).tendsto b).comp hb')
      ((continuous_subtype_val.tendsto y).comp hy)
    have bV : b ∉ V := fun hV => y.2 (e ▸ hV)
    refine ⟨⟨b, bK, bV⟩, Subtype.ext e, ?_⟩
    rw [IsInducing.subtypeVal.nhds_eq_comap]
    exact Filter.map_le_iff_le_comap.1 hb
  have oU : IsOpen U := by
    have a1 := continuous_fst.comp cc
    have a2 := continuous_snd.comp cc
    exact ((isOpen_lt continuous_const a1).inter (isOpen_lt a1 continuous_const)).inter
      ((isOpen_lt continuous_const a2).inter (isOpen_lt (a1.add a2) continuous_const))
  have hjU : IsOpen (j '' {x | x.1 ∈ U}) := by
    have : j '' {x | x.1 ∈ U} = Subtype.val ⁻¹' (Pillowcase.mk '' (trapInt : Set (ℝ × ℝ))) := by
      ext z
      constructor
      · rintro ⟨x, hx, rfl⟩; exact ⟨_, hx, rfl⟩
      · rintro ⟨x, hx, e⟩
        have hx' : x - c ∈ U := by change x - c + c ∈ trapInt; rwa [sub_add_cancel]
        exact ⟨⟨x - c, hUK _ hx'⟩, hx', Subtype.ext (by
          change Pillowcase.mk (x - c + c) = z.1; rw [sub_add_cancel]; exact e)⟩
    rw [this]
    refine (om _ ?_).preimage continuous_subtype_val
    exact ((isOpen_lt continuous_const continuous_fst).inter (isOpen_lt continuous_fst continuous_const)).inter
      ((isOpen_lt continuous_const continuous_snd).inter
        (isOpen_lt (continuous_fst.add continuous_snd) continuous_const))
  -- A point over the open trapezoid is over no other point of the triangle.
  have uni : ∀ x ∈ trapInt, ∀ y : ℝ × ℝ, 0 ≤ y.1 → 0 ≤ y.2 → y.1 + y.2 ≤ 2 → Pillowcase.mk x = Pillowcase.mk y →
      x = y := by
    rintro x ⟨⟨a, b⟩, d, e⟩ y y1 y2 y3 hxy
    rcases (Pillowcase.mk_eq_iff.1 hxy).eq_or_fold a.le d.le e.le y1 y2 y3 with h | h | h | h
    · exact h
    · exact absurd h.1 d.ne'
    · exact absurd h.1 a.ne'
    · exact absurd h.1 e.ne
  have inj : ∀ x x' : {x : ℝ × ℝ // x ∈ K ∧ x ∉ V}, x.1 ∈ U → j x = j x' → x = x' := by
    rintro x ⟨x', ⟨⟨a, b⟩, d, e⟩, hx'⟩ hx hxx
    exact Subtype.ext (add_right_cancel (uni _ hx _ a d e (congrArg Subtype.val hxx)))
  have hid' : ∀ x, x ∉ U → h' x = x := fun x hx => by
    change h (x + c) - c = x
    rw [hid _ hx, add_sub_cancel_right]
  have hK : ∀ x, x ∈ K ∧ x ∉ V → h' x ∈ K ∧ h' x ∉ V := fun x hx => by
    by_cases hu : h' x ∈ U
    · exact hUK _ hu
    · rw [h'.injective (hid' _ hu)]; exact hx
  -- The map.
  have ex : ∀ z : OpenPillow, ∃ z', (z ∉ j '' {x | x.1 ∈ U} → z' = z) ∧ ∀ x hx, z = j x → z' = j ⟨h' x.1, hx⟩ := by
    intro z
    by_cases hz : z ∈ j '' {x | x.1 ∈ U}
    · obtain ⟨x, hx, rfl⟩ := hz
      exact ⟨j ⟨h' x.1, hK _ x.2⟩, fun h => absurd ⟨x, hx, rfl⟩ h, fun x' hx' e => by
        have := inj x x' hx e
        subst this; rfl⟩
    · refine ⟨z, fun _ => rfl, fun x hx e => ?_⟩
      have : x.1 ∉ U := fun h => hz ⟨x, h, e.symm⟩
      rw [e]
      exact congrArg j (Subtype.ext (hid' _ this).symm)
  choose g g1 g2 using ex
  have iso := exists_chart_isotopy (f := (id : OpenPillow → OpenPillow)) (g := g) hb hU hUK hj hjU inj h'
    ((ch.comp cc).sub continuous_const) ((ch'.comp cc).sub continuous_const) hid' g1 g2
  obtain ⟨Φ, cΦ, cΦ', Φ0, Φ1⟩ := iso
  have cs : Continuous fun z : OpenPillow => ((1 : ℝ), z) := continuous_const.prodMk continuous_id
  refine ⟨Φ 1, cΦ.comp cs, cΦ'.comp cs, ⟨Φ, cΦ, cΦ', Φ0, fun z => rfl⟩, fun x z x1 x2 x3 x4 e => ?_,
    fun x z x1 x2 x3 e => ?_⟩
  · obtain ⟨⟨⟨a, b⟩, d, f⟩, hx⟩ := hh x x1 x2 x3 x4
    have hK' : trapMap x - c ∈ K ∧ trapMap x - c ∉ V := by
      refine ⟨?_, fun hV => z.2 ?_⟩
      · change (0 ≤ (trapMap x - c + c).1 ∧ (trapMap x - c + c).1 ≤ 1) ∧ 0 ≤ (trapMap x - c + c).2 ∧
          (trapMap x - c + c).1 + (trapMap x - c + c).2 ≤ 2
        rw [sub_add_cancel]; exact ⟨⟨a, b⟩, d, f⟩
      · change (Pillowcase.mk (trapMap x - c + c)).IsCorner at hV
        rw [sub_add_cancel] at hV
        rwa [e]
    have e1 : z = j ⟨trapMap x - c, hK'⟩ := Subtype.ext (by
      change z.1 = Pillowcase.mk (trapMap x - c + c); rw [sub_add_cancel]; exact e)
    have e2 : (Φ 1 z).1 = Pillowcase.mk (h (trapMap x - c + c) - c + c) :=
      congrArg Subtype.val ((Φ1 z).trans (g2 z _ (hK _ hK') e1))
    rw [e2, sub_add_cancel, sub_add_cancel, hx]
  · refine (Φ1 z).trans (g1 z ?_)
    rintro ⟨y, hy, hyz⟩
    have := uni _ hy x (by linarith) x2 x3 ((congrArg Subtype.val hyz).trans e)
    have hy1 : (y.1 + c).1 < 1 := hy.1.2
    rw [this] at hy1
    linarith

end QOU.Core.SimplexGluing
