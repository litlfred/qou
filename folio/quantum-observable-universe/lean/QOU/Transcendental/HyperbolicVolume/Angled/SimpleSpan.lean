import QOU.Core.CuspFrame
import QOU.Core.CuspLinkClass
import QOU.Core.CuspLinkClosedLine
import QOU.Transcendental.HyperbolicVolume.Angled.GenericLine
import QOU.Transcendental.HyperbolicVolume.Angled.LabelTiling
import QOU.Transcendental.HyperbolicVolume.Angled.LineUnbounded
import QOU.Transcendental.HyperbolicVolume.Angled.PlacedTiledLink

/-!
# Simple closed curves span the homology of the cusp links

Let ideal tetrahedra be placed as in Poincaré's theorem. The simple closed normal curves that are not zero in the homology of
the links span the homology.

## Why

Let a closed curve be not zero in the homology. Its lift to the developed link, a plane, is not closed, so it ends in a tile
moved by a shift `σ ≠ 0`. This `σ` is a multiple `m τ` of a primitive shift `τ`. A straight line in the direction `τ` that
misses the corners gives a simple closed curve with shift `τ`. The class of a curve depends only on its shift
(`label_eq`), so the class of the given curve is `m` times the class of the simple curve.

Archimedean step: T3 spans_simple

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Definition 2.4.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.PlacedTetSides QOU.Core.CuspWalk QOU.Core.AngledGluing
open QOU.Core.QuaternionPoincare QOU.Core.EdgeCycleDevelop QOU.Core.CuspLinkTiles QOU.Core.CuspLinkCoord
open QOU.Core QOU.Core.CuspLinkCuspGroup QOU.Core.CuspLinkTriangle QOU.Core.CuspLinkLabel QOU.Core.CuspLinkCurve
open QOU.Core.CuspLinkLine QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **Simple closed curves span the homology of the links.** -/
theorem spans_simple {n : ℕ} [NeZero n] {D : PlacedIdealGluing n} (hC : D.Conditions) :
    Spans D.toGluing {c | IsClosedCurve D.toGluing c.1 c.2 ∧ (∃ e w, IsSimpleCurve D.toGluing c.1 c.2 e w) ∧
      crossings c.1 c.2 ∉ boundaries D.toGluing} := by
  intro s N hs
  by_cases hne : crossings s N ∈ boundaries D.toGluing
  · exact AddSubgroup.mem_sup_right hne
  have hwf := hC.wellFormed
  have hpp := hC.pair_partner
  -- the developed link of the cusp
  obtain ⟨g₀, μ₀, hμ₀, hg₀⟩ : ∃ g : SL2C, ∃ μ : ℂ, μ ≠ 0 ∧ linSL g (D.vtx ((s 0).tet, (s 0).v)) = (μ, 0) :=
    CuspFrame.exists_linSL_inf fun h0 => by
      obtain ⟨k, hk⟩ : ∃ k : Fin 4, (s 0).v ≠ k := (exists_ne _).imp fun _ => Ne.symm
      apply (D.placed_link_data hC).2.2 (s 0).tet (s 0).v k hk
      rw [h0]
      simp [vdet]
  obtain ⟨T, hfin⟩ := placed_isTiledLink hC hμ₀ hg₀
  have hlab := fun {c h b b'} => label_eq (c := c) (h := h) (b := b) (b' := b') hC (a := sideClass D.toGluing)
    (fun d hd => sideClass_cross hd) (sum_sideClass_turn hwf) hμ₀ hg₀ T.oriented
  -- the lift of the given curve
  obtain ⟨J, hJ0, hJc, hJ⟩ := exists_tiles (pair := D.pair) hs.follows
  have h1 := labelReach_tiles (a := sideClass D.toGluing) hJc hJ (b := 0) (by rw [hJc, hJ0]; exact .base) N
  rw [zero_add, sum_sideClass, hJc, hs.closed] at h1
  -- its shift is a multiple of a primitive shift
  have hσ : cuspShift g₀ (J N).1.2 ≠ 0 := fun h0 => hne <| by
    have h2 := T.eq_of_shift h1.toCuspReach .base (h0.trans T.shift_one.symm)
    rw [h2] at h1
    exact (QuotientAddGroup.eq_zero_iff _).1 (hlab h1 .base)
  obtain ⟨t, ht, m, hτ, hm, hprim⟩ := T.exists_primitive h1.toCuspReach hσ
  obtain ⟨b, hb⟩ := exists_labelReach (sideClass D.toGluing) ht
  have h3 : LabelReach D.toGluing D.pair (sideClass D.toGluing) ((s 0).tet, (s 0).v) ((s 0).tet, (s 0).v) (t ^ m) (m • b) :=
    (labelGroup (sideClass D.toGluing) _ hwf hpp fun d hd => sideClass_cross hd).zpow_mem (x := (t, .ofAdd b)) hb m
  rw [T.eq_of_shift h1.toCuspReach h3.toCuspReach (hm.trans (T.shift_zpow ht m).symm)] at h1
  have hcl := hlab h1 h3
  -- a line in this direction
  let j₀ : LinkIdx D.toGluing D.pair ((s 0).tet, (s 0).v) := ⟨(_, 1), .base⟩
  obtain ⟨z₀, hz₀, hg⟩ := exists_generic hτ T j₀
  obtain ⟨k, hk, r, -, hr1, hr2, hr3⟩ := exists_leave T hτ hg (j := j₀) (s := 0) fun k hk => .inl (by
    rw [lw_eq, zero_mul, add_zero]; exact hz₀ k hk)
  obtain ⟨L, -, -⟩ := exists_lineWalk T hτ hg (Entry.cross T hk hr1 hr2 hr3)
  obtain ⟨N', -, hN', hcur, hsimple⟩ := L.exists_isSimpleCurve T ht rfl (L.exists_lt T hfin _) hprim
  -- its class
  obtain ⟨b₀, hb₀⟩ := exists_labelReach (sideClass D.toGluing) (L.J 0).2
  have h4 := labelReach_tiles (a := sideClass D.toGluing) (s := L.seg) (J := L.J) (fun i => rfl) L.hJ hb₀ N'
  rw [sum_sideClass, hN'] at h4
  have h5 := hlab h4 (hb.trans hb₀)
  have h6 : crossings (fun i => L.seg (i % N')) N' = crossings L.seg N' :=
    Finset.sum_congr rfl fun i hi => by simp only [Nat.mod_eq_of_lt (Finset.mem_range.1 hi)]
  have h7 : (QuotientAddGroup.mk (crossings (fun i => L.seg (i % N')) N') : _ ⧸ boundaries D.toGluing) = b := by
    rw [h6]
    exact add_left_cancel (h5.trans (add_comm _ _))
  have h8 : crossings (fun i => L.seg (i % N')) N' ∉ boundaries D.toGluing := fun h => hne <| by
    rw [← QuotientAddGroup.eq_zero_iff, h7] at h
    rw [h, smul_zero] at hcl
    exact (QuotientAddGroup.eq_zero_iff _).1 hcl
  have h9 : crossings s N - m • crossings (fun i => L.seg (i % N')) N' ∈ boundaries D.toGluing := by
    rw [← QuotientAddGroup.eq_zero_iff, QuotientAddGroup.mk_sub, QuotientAddGroup.mk_zsmul, h7, hcl, sub_self]
  have h10 := add_mem (AddSubgroup.mem_sup_right h9) (AddSubgroup.mem_sup_left (T := boundaries D.toGluing)
    (zsmul_mem (AddSubgroup.subset_closure (Set.mem_image_of_mem (fun c : (ℕ → Seg n) × ℕ => crossings c.1 c.2)
      (show ((fun i => L.seg (i % N')), N') ∈ {c : (ℕ → Seg n) × ℕ | IsClosedCurve D.toGluing c.1 c.2 ∧
        (∃ e w, IsSimpleCurve D.toGluing c.1 c.2 e w) ∧ crossings c.1 c.2 ∉ boundaries D.toGluing} from
          ⟨hcur, hsimple, h8⟩))) m))
  rwa [sub_add_cancel] at h10

end QOU.HyperbolicVolume.Angled
