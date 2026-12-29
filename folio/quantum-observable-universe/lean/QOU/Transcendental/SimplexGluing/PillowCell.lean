import QOU.Transcendental.SimplexGluing.ChartIsotopy
import QOU.Transcendental.SimplexGluing.DrawnTriangle
import Mathlib.Analysis.Convex.Topology

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# SimplexGluing: a homeomorphism of a cell of the pillowcase

* `exists_pillow_cell`: let `T` be a convex open set inside the open triangle `x, y > 0`, `x + y < 2`, and let `h` be a
  homeomorphism of the plane that is the identity off `T`. On the pillowcase without its corners it gives a
  homeomorphism, which is isotopic to the identity.

Archimedean step: T3 `exists_pillow_cell`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

/-- **A homeomorphism of a cell of the pillowcase is isotopic to the identity.** -/
theorem exists_pillow_cell {T : Set (ℝ × ℝ)} {c : ℝ × ℝ} (hc : c ∈ T) (oT : IsOpen T) (vT : Convex ℝ T)
    (hT : ∀ x ∈ T, 0 < x.1 ∧ 0 < x.2 ∧ x.1 + x.2 < 2) (h : ℝ × ℝ ≃ ℝ × ℝ) (ch : Continuous h)
    (ch' : Continuous h.symm) (hid : ∀ x, x ∉ T → h x = x) :
    ∃ W : OpenPillow ≃ OpenPillow, Continuous W ∧ Continuous W.symm ∧
      IsotopicMaps (id : OpenPillow → OpenPillow) W ∧ ∀ (x : ℝ × ℝ) (z : OpenPillow), 0 ≤ x.1 → 0 ≤ x.2 →
        x.1 + x.2 ≤ 2 → z.1 = Pillowcase.mk x → (W z).1 = Pillowcase.mk (h x) := by
  obtain ⟨cm, om, t2, -⟩ := pillow_topology
  -- Put the point `c` at the origin.
  let K : Set (ℝ × ℝ) := {x | 0 ≤ (x + c).1 ∧ 0 ≤ (x + c).2 ∧ (x + c).1 + (x + c).2 ≤ 2}
  let V : Set (ℝ × ℝ) := {x | (Pillowcase.mk (x + c)).IsCorner}
  let U : Set (ℝ × ℝ) := {x | x + c ∈ T}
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
      exact (isClosed_le continuous_const a1).inter
        ((isClosed_le continuous_const a2).inter (isClosed_le (a1.add a2) continuous_const))
    · refine (Metric.isBounded_Icc (-c.1, -c.2) (2 - c.1, 2 - c.2)).subset ?_
      rintro ⟨x, y⟩ ⟨a, d, e⟩
      change 0 ≤ x + c.1 at a
      change 0 ≤ y + c.2 at d
      change x + c.1 + (y + c.2) ≤ 2 at e
      exact ⟨⟨by dsimp only; linarith, by dsimp only; linarith⟩, by dsimp only; linarith, by dsimp only; linarith⟩
  have hUK : ∀ x ∈ U, x ∈ K ∧ x ∉ V := by
    intro x hx
    obtain ⟨a, d, e⟩ := hT _ hx
    refine ⟨⟨a.le, d.le, e.le⟩, fun hx => ?_⟩
    obtain ⟨m, n, hmn⟩ := Pillowcase.isCorner_mk.1 hx
    rw [hmn] at a d e
    change (0 : ℝ) < m at a
    change (0 : ℝ) < n at d
    change (m : ℝ) + n < 2 at e
    have a' : 0 < m := by exact_mod_cast a
    have b' : 0 < n := by exact_mod_cast d
    have c' : m + n < 2 := by exact_mod_cast e
    omega
  have hb : Bornology.IsBounded U := cK.isBounded.subset fun x hx => (hUK x hx).1
  have hU : ∀ x ∈ U, ∀ t : ℝ, 0 ≤ t → t ≤ 1 → t • x ∈ U := fun x hx t t0 t1 => by
    have := vT hc hx (sub_nonneg.2 t1) t0 (sub_add_cancel 1 t)
    change t • x + c ∈ T
    convert this using 1
    rw [smul_add, ← add_assoc, add_right_comm, ← add_smul, sub_add_cancel, one_smul, add_comm]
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
  have oU : IsOpen U := oT.preimage cc
  have hjU : IsOpen (j '' {x | x.1 ∈ U}) := by
    have : j '' {x | x.1 ∈ U} = Subtype.val ⁻¹' (Pillowcase.mk '' T) := by
      ext z
      constructor
      · rintro ⟨x, hx, rfl⟩; exact ⟨_, hx, rfl⟩
      · rintro ⟨x, hx, e⟩
        have hx' : x - c ∈ U := by change x - c + c ∈ T; rwa [sub_add_cancel]
        exact ⟨⟨x - c, hUK _ hx'⟩, hx', Subtype.ext (by
          change Pillowcase.mk (x - c + c) = z.1; rw [sub_add_cancel]; exact e)⟩
    rw [this]
    exact (om _ oT).preimage continuous_subtype_val
  -- A point over the cell is over no other point of the triangle.
  have uni : ∀ x ∈ T, ∀ y : ℝ × ℝ, 0 ≤ y.1 → 0 ≤ y.2 → y.1 + y.2 ≤ 2 → Pillowcase.mk x = Pillowcase.mk y →
      x = y := by
    intro x hx y y1 y2 y3 hxy
    obtain ⟨a, d, e⟩ := hT x hx
    rcases (Pillowcase.mk_eq_iff.1 hxy).eq_or_fold a.le d.le e.le y1 y2 y3 with h | h | h | h
    · exact h
    · exact absurd h.1 d.ne'
    · exact absurd h.1 a.ne'
    · exact absurd h.1 e.ne
  have inj : ∀ x x' : {x : ℝ × ℝ // x ∈ K ∧ x ∉ V}, x.1 ∈ U → j x = j x' → x = x' := by
    rintro x ⟨x', ⟨a, d, e⟩, hx'⟩ hx hxx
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
  refine ⟨Φ 1, cΦ.comp cs, cΦ'.comp cs, ⟨Φ, cΦ, cΦ', Φ0, fun z => rfl⟩, fun x z x1 x2 x3 e => ?_⟩
  have hK' : x - c ∈ K ∧ x - c ∉ V := by
    refine ⟨?_, fun hV => z.2 ?_⟩
    · change 0 ≤ (x - c + c).1 ∧ 0 ≤ (x - c + c).2 ∧ (x - c + c).1 + (x - c + c).2 ≤ 2
      rw [sub_add_cancel]; exact ⟨x1, x2, x3⟩
    · change (Pillowcase.mk (x - c + c)).IsCorner at hV
      rw [sub_add_cancel] at hV
      rwa [e]
  have e1 : z = j ⟨x - c, hK'⟩ := Subtype.ext (by
    change z.1 = Pillowcase.mk (x - c + c); rw [sub_add_cancel]; exact e)
  have e2 : (Φ 1 z).1 = Pillowcase.mk (h (x - c + c) - c + c) :=
    congrArg Subtype.val ((Φ1 z).trans (g2 z _ (hK _ hK') e1))
  rw [e2, sub_add_cancel, sub_add_cancel]

end QOU.Core.SimplexGluing
