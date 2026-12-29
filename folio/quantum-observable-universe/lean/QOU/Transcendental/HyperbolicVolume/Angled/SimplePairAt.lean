import QOU.Core.CuspLinkClass
import QOU.Core.CuspLinkClosedLine
import QOU.Core.CuspLinkCusp
import QOU.Transcendental.HyperbolicVolume.Angled.GenericLine
import QOU.Transcendental.HyperbolicVolume.Angled.LabelTiling
import QOU.Transcendental.HyperbolicVolume.Angled.LineUnbounded
import QOU.Transcendental.HyperbolicVolume.Angled.LatticeBasis
import QOU.Transcendental.HyperbolicVolume.Angled.SimpleLift
import QOU.Transcendental.HyperbolicVolume.Angled.TileOpen

/-!
# Two simple closed curves at a cusp

Let ideal tetrahedra be placed as in Poincaré's theorem, so the metric is complete. Each component of the vertex links has two
simple closed normal curves with holonomy zero, whose classes generate the classes of the closed walks at the cusp.

## Why

The shifts of a cusp have a basis of two primitive shifts (`exists_lattice_basis`). For each of them a straight line in its
direction that misses the corners gives a simple closed curve. Its lift is not closed, so its holonomy is zero
(`holonomy_eq_zero_of_lift`). The class of a closed walk depends only on its shift (`label_eq`), so it is an integer combination
of the classes of the two curves.

Archimedean step: T3 exists_simple_pair

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Definition 2.4.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.PlacedTetSides QOU.Core.CuspWalk QOU.Core.AngledGluing
open QOU.Core.QuaternionPoincare QOU.Core.EdgeCycleDevelop QOU.Core.CuspLinkTiles QOU.Core.CuspLinkCoord
open QOU.Core QOU.Core.CuspLinkPoint QOU.Core.CuspLinkCuspGroup QOU.Core.CuspLinkLabel QOU.Core.CuspLinkCurve QOU.Core.CuspLinkCusp
open QOU.Core.CuspLinkLine QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing
open QOU.Archimedean.IdealPoincareGlobalStep

/-- **Two simple closed curves at a cusp**, with holonomy zero, whose classes generate the classes of the closed walks. -/
theorem exists_simple_pair {n : ℕ} [NeZero n] {D : PlacedIdealGluing n} (hC : D.Conditions)
    (hp : IsAngled D.toGluing Real.pi D.angleOf) (c₀ : Fin n × Fin 4) :
    ∃ σ : Fin 2 → (ℕ → Seg n) × ℕ,
      (∀ b, IsClosedCurve D.toGluing (σ b).1 (σ b).2 ∧
        cuspOf D.toGluing (((σ b).1 0).tet, ((σ b).1 0).v) = cuspOf D.toGluing c₀ ∧
        (∃ e w, IsSimpleCurve D.toGluing (σ b).1 (σ b).2 e w) ∧
        holonomy (fun x => Complex.log (shape D.angleOf x)) (σ b).1 (σ b).2 = 0) ∧
      ∀ t x, LabelReach D.toGluing D.pair (sideClass D.toGluing) c₀ c₀ t x → ∃ m : Fin 2 → ℤ,
        x = m 0 • QuotientAddGroup.mk (crossings (σ 0).1 (σ 0).2) + m 1 • QuotientAddGroup.mk (crossings (σ 1).1 (σ 1).2) := by
  have hwf := hC.wellFormed
  have hpp := hC.pair_partner
  let a := sideClass D.toGluing
  obtain ⟨g₀, μ₀, hμ₀, hg₀⟩ : ∃ g : SL2C, ∃ μ : ℂ, μ ≠ 0 ∧ linSL g (D.vtx c₀) = (μ, 0) :=
    CuspFrame.exists_linSL_inf (vtx_ne_zero D hC.toEdgeConditions _)
  obtain ⟨T, hloc⟩ := placed_isTiledLink hC hμ₀ hg₀
  have hlab := fun {c h b b'} => label_eq (c := c) (h := h) (b := b) (b' := b') hC (a := a)
    (fun d hd => sideClass_cross hd) (sum_sideClass_turn hwf) hμ₀ hg₀ T.oriented
  -- two primitive shifts generate the shifts of the cusp
  let j₀ : LinkIdx D.toGluing D.pair c₀ := ⟨(c₀, 1), .base⟩
  obtain ⟨w, hw, hwp⟩ := exists_weight_pos j₀.1.1.2
  have hcw : coord D.vtx g₀ j₀ (linkPoint D.vtx g₀ j₀ w) = w := coord_linkPoint (T.oriented j₀) hw.apex hw.sum
  obtain ⟨τ, hτ, hτ0, hτp, hτs⟩ := exists_lattice_basis T.shiftLattice
    (isOpen_coord_pos D.vtx g₀ j₀ (linkPoint D.vtx g₀ j₀ w)) (by
      rintro _ ⟨t, ht, rfl⟩
      refine ⟨T.shift_eq_zero ht (by rw [hcw]; exact hw.nonneg), fun h k hk => ?_⟩
      rw [h, add_zero, hcw]
      exact hwp k hk) fun _ _ hf => T.linear_eq_zero (fun z => by
        obtain ⟨-, -, -, -, -, j, -, hj⟩ := hloc z
        exact ⟨j, hj⟩) fun t ht => hf _ ⟨t, ht, rfl⟩
  choose t ht hs using hτ
  have hne : ∀ b, cuspShift g₀ (t b) ≠ 0 := fun b => by rw [hs]; exact hτ0 b
  have hx := fun b => exists_labelReach a (ht b)
  choose x hx using hx
  have hσ : ∀ b, ∃ c : (ℕ → Seg n) × ℕ, (IsClosedCurve D.toGluing c.1 c.2 ∧
      cuspOf D.toGluing ((c.1 0).tet, (c.1 0).v) = cuspOf D.toGluing c₀ ∧
      (∃ e w, IsSimpleCurve D.toGluing c.1 c.2 e w) ∧
      holonomy (fun x => Complex.log (shape D.angleOf x)) c.1 c.2 = 0) ∧
      QuotientAddGroup.mk (crossings c.1 c.2) = x b := fun b => by
    -- a line in the direction of the shift
    obtain ⟨z₀, hz₀, hg⟩ := exists_generic (hne b) T j₀
    obtain ⟨k, hk, r, -, hr1, hr2, hr3⟩ := exists_leave T (hne b) hg (j := j₀) (s := 0) fun k hk => .inl (by
      rw [lw_eq, zero_mul, add_zero]; exact hz₀ k hk)
    obtain ⟨L, -, -⟩ := exists_lineWalk T (hne b) hg (Entry.cross T hk hr1 hr2 hr3)
    obtain ⟨N, hN0, hN, hcur, hsimple⟩ := L.exists_isSimpleCurve T (ht b) rfl
      (L.exists_lt T (fun z => by
        obtain ⟨U, hU, hz, St, hSt, -⟩ := hloc z
        exact ⟨U, hU, hz, St, hSt⟩) _) fun t' ht' r hr => hτp b _ ⟨t', ht', rfl⟩ r (by rw [← hs]; exact hr)
    have hlt : ∀ i < N, L.seg (i % N) = L.seg i := fun i hi => by rw [Nat.mod_eq_of_lt hi]
    refine ⟨(fun i => L.seg (i % N), N), ⟨hcur, ?_, hsimple, ?_⟩, ?_⟩
    · change cuspOf D.toGluing ((L.seg (0 % N)).tet, (L.seg (0 % N)).v) = _
      rw [Nat.zero_mod]
      exact cuspOf_eq_of_reach (L.J 0).2
    · -- the lift is not closed
      obtain ⟨e, w, hew⟩ := hsimple
      refine holonomy_eq_zero_of_lift hC hp hcur hew fun h1 => hne b ?_
      rw [segHol_congr hlt] at h1
      have h2 := tiles_segHol (s := L.seg) (J := L.J) (fun i => rfl) L.hJ N
      rw [h1, mul_one, hN] at h2
      change t b * (L.J 0).1.2 = (L.J 0).1.2 at h2
      rw [mul_eq_right.1 h2, T.shift_one]
    · -- its class
      obtain ⟨y, hy⟩ := exists_labelReach a (L.J 0).2
      have h4 := labelReach_tiles (a := a) (s := L.seg) (J := L.J) (fun i => rfl) L.hJ hy N
      rw [sum_sideClass, hN] at h4
      have h6 : crossings (fun i => L.seg (i % N)) N = crossings L.seg N :=
        Finset.sum_congr rfl fun i hi => by simp only [hlt i (Finset.mem_range.1 hi)]
      rw [h6]
      exact add_left_cancel ((hlab h4 ((hx b).trans hy)).trans (add_comm _ _))
  choose σ hσ hcl using hσ
  refine ⟨σ, hσ, fun t' y hy => ?_⟩
  obtain ⟨m, hm⟩ := hτs _ ⟨t', hy.toCuspReach, rfl⟩
  refine ⟨m, ?_⟩
  have hz : ∀ b (m : ℤ), LabelReach D.toGluing D.pair a c₀ c₀ (t b ^ m) (m • x b) := fun b m =>
    (labelGroup a c₀ hwf hpp fun d hd => sideClass_cross hd).zpow_mem (x := (t b, .ofAdd (x b))) (hx b) m
  rw [hcl, hcl]
  rw [T.eq_of_shift hy.toCuspReach ((hz 0 (m 0)).trans (hz 1 (m 1))).toCuspReach (by
    rw [T.shift_mul (hz 0 _).toCuspReach (hz 1 _).toCuspReach, T.shift_zpow (ht 0), T.shift_zpow (ht 1), hs, hs, hm])] at hy
  exact hlab hy ((hz 0 _).trans (hz 1 _))

end QOU.HyperbolicVolume.Angled
