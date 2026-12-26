import QOU.Core.AngledGluingSpan
import QOU.Core.CuspFrame
import QOU.Transcendental.HyperbolicVolume.Angled.EdgeOfComplete
import QOU.Transcendental.HyperbolicVolume.Angled.GluingEquations
import QOU.Transcendental.HyperbolicVolume.Angled.LabelTiling
import QOU.Transcendental.HyperbolicVolume.Angled.SimpleTurning

/-!
# Simple closed curves have holonomy zero

Let the shapes of an angle structure solve the completeness equations: the holonomy `H` of each closed normal curve is a
multiple of `2 π i`. For a simple closed curve that is not zero in the homology of the links the multiple is zero.

## Why

The metric is complete, so the developed link of a cusp is tiled by the triangles. The class of the curve is not zero, hence
its lift is not closed: the class of a walk depends only on the tile where it ends (`label_eq`). So the lift is a simple
periodic polygon, and the angles that it cuts off have signed sum zero (`sum_turn_angle_eq_zero`). This sum is
the imaginary part of `H`.

Archimedean step: T3 holonomy_eq_zero_of_simple

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Definitions 2.3, 2.4.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.PlacedTetSides QOU.Core.CuspWalk QOU.Core.AngledGluing
open QOU.Core.QuaternionPoincare QOU.Core.EdgeCycleDevelop QOU.Core.CuspLinkTiles QOU.Core.CuspLinkOrient
open QOU.Core QOU.Core.CuspLinkCuspGroup QOU.Core.CuspLinkTriangle QOU.Core.CuspLinkLabel QOU.Core.CuspLinkCurve
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing QOU.Archimedean.IdealPoincareGlobalStep

/-- **Simple closed curves have holonomy zero**, if they are not zero in the homology of the links and the completeness
equations hold. -/
theorem holonomy_eq_zero_of_simple {n : ℕ} [NeZero n] {G : Gluing n} (h : G.WellFormed)
    (hconn : ∀ i j : Fin n, Relation.ReflTransGen (fun a b => ∃ k, (G.partner a k).1 = b) i j)
    (hr : NoReversedEdge G) {p : Fin n × Fin 3 → ℝ} (hp : IsAngled G Real.pi p) (hH : CompletenessEquations G (shape p))
    {s : ℕ → Seg n} {N : ℕ} (hs : IsClosedCurve G s N) {e w : ℕ → Fin 4 → ℝ} (hsimple : IsSimpleCurve G s N e w)
    (hne : crossings s N ∉ boundaries G) : holonomy (fun x => Complex.log (shape p x)) s N = 0 := by
  have hN0 : 0 < N := Nat.pos_of_ne_zero fun h0 => hne (by rw [h0, crossings, Finset.sum_range_zero]; exact zero_mem _)
  -- it is enough to know the sum of the angles
  suffices hang : ∑ i ∈ Finset.range N, ((s i).turn : ℝ) * p (s i).corner = 0 by
    obtain ⟨m, hm⟩ := Complex.exp_eq_one_iff.1 (hH s N hs)
    have him : (holonomy (fun x => Complex.log (shape p x)) s N).im = 0 := by
      rw [holonomy, Complex.im_sum, ← hang]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [log_shape hp, zsmul_eq_mul]
      simp
    rw [hm] at him ⊢
    have : (m : ℝ) * (2 * Real.pi) = 0 := by simpa using him
    have hm0 : m = 0 := by
      have h2 : (m : ℝ) = 0 := (mul_eq_zero.1 this).resolve_right (by positivity)
      exact_mod_cast h2
    rw [hm0]
    simp
  -- a curve with period `N`
  wlog hN : ∀ i, s (i + N) = s i generalizing s
  · have hlt : ∀ i < N, s (i % N) = s i := fun i hi => by rw [Nat.mod_eq_of_lt hi]
    have h1 : IsClosedCurve G (fun i => s (i % N)) N := by
      refine ⟨fun i => ?_, by simp only [Nat.mod_self, Nat.zero_mod]⟩
      have h2 := hs.follows (i % N)
      obtain hi | hi := (Nat.succ_le_of_lt (Nat.mod_lt i hN0)).lt_or_eq
      · have h3 : (i + 1) % N = i % N + 1 := by rw [← Nat.mod_add_mod]; exact Nat.mod_eq_of_lt hi
        rwa [h3]
      · have h3 : (i + 1) % N = 0 := by rw [← Nat.mod_add_mod, ← Nat.succ_eq_add_one, hi, Nat.mod_self]
        rw [h3, ← hs.closed]
        rwa [← Nat.succ_eq_add_one, hi] at h2
    have h2 := this h1
      ⟨fun i hi => by simp only [hlt i hi]; exact hsimple.enter i hi,
        fun i hi => by simp only [hlt i hi]; exact hsimple.leave i hi,
        fun i hi => by simp only [hlt i hi]; exact hsimple.next i hi, hsimple.closed,
        fun i hi k hk => by simp only [hlt i hi, hlt k hk]; exact hsimple.disjoint i hi k hk⟩
      (by rwa [show crossings (fun i => s (i % N)) N = crossings s N from
        Finset.sum_congr rfl fun i hi => by simp only [hlt i (Finset.mem_range.1 hi)]])
      (fun i => by simp only [Nat.add_mod_right])
    rw [← h2]
    exact Finset.sum_congr rfl fun i hi => by simp only [hlt i (Finset.mem_range.1 hi)]
  -- the placed tetrahedra
  obtain ⟨D, rfl, rfl, hC⟩ := (gluingEquations n G h hconn hr p hp (edgeEquations_of_completenessEquations h hp hH)).2 hH
  have hpp := hC.pair_partner
  obtain ⟨⟨ψ, hψ0, hpvψ⟩, hform, hdet⟩ := D.placed_link_data hC
  have hpv : ∀ i k x, x ≠ k → ∃ d : ℂ, d ≠ 0 ∧ linSL (D.pair i k) (D.vtx (i, x)) =
      d • D.vtx ((D.partner i k).1, D.perm i k x) := fun i k x hx => by
    obtain ⟨d, hd, h1, -⟩ := hpvψ i k x hx; exact ⟨d, hd, h1⟩
  have hpv' : ∀ i k x, x ≠ k → ∃ d : ℂ, linSL (D.pair i k) (D.vtx (i, x)) =
      d • D.vtx ((D.partner i k).1, D.perm i k x) ∧
        d ^ 2 * ψ ((D.partner i k).1, D.perm i k x) = ψ (i, x) := fun i k x hx => by
    obtain ⟨d, -, h1, h2⟩ := hpvψ i k x hx; exact ⟨d, h1, h2⟩
  obtain ⟨g₀, μ₀, hμ₀, hg₀⟩ : ∃ g : SL2C, ∃ μ : ℂ, μ ≠ 0 ∧ linSL g (D.vtx ((s 0).tet, (s 0).v)) = (μ, 0) :=
    QOU.Core.CuspFrame.exists_linSL_inf fun h0 => by
      obtain ⟨k, hk⟩ : ∃ k : Fin 4, (s 0).v ≠ k :=
        (exists_ne _).imp fun _ => Ne.symm
      apply hdet (s 0).tet (s 0).v k hk
      rw [h0]
      simp [vdet]
  have ho : ∀ k : LinkIdx D.toGluing D.pair ((s 0).tet, (s 0).v), LinkOriented D.vtx g₀ k := by
    intro k
    obtain ⟨μ, hμ0, hμ⟩ := link_cusp_inf D.vtx g₀ hpv hμ₀ hg₀ k
    obtain ⟨κ, hκ, hvk⟩ := hform k.1.1.1
    unfold LinkOriented linkVertex
    simp only [hvk] at hμ ⊢
    exact placed_link_tile_oriented (D.g _) (g₀ * k.1.2) (D.t _) (D.α _) (D.β _) (D.γ _)
      (hC.α_pos _) (hC.β_pos _) (hC.γ_pos _) (hC.angle_sum _) κ hκ k.1.1.2 μ hμ0 hμ
  have hinj : ∀ (z : ℂ) (j j' : LinkIdx D.toGluing D.pair ((s 0).tet, (s 0).v)),
      z ∈ linkTile D.vtx g₀ j → z ∈ linkTile D.vtx g₀ j' → linkRel D.vtx g₀ z j j' := fun z j j' h1 h2 =>
    rel_of_devMap (R := linkRel D.vtx g₀) (fun y => Relation.EqvGen.is_equivalence _)
      (placed_link_tiling D hC g₀ hμ₀ hg₀).1.1 h1 h2
  obtain ⟨J, hJ0, hJc, hJ⟩ := exists_tiles (pair := D.pair) hs.follows
  -- the lift is not closed
  have hτ : cuspShift g₀ (J N).1.2 ≠ 0 := fun h0 => by
    obtain ⟨ht, hper⟩ := tiles_add_period hN hJ0 hJc hJ
    have e1 : J N = J 0 := by
      have e2 := hper 0
      rw [Nat.zero_add] at e2
      refine eq_of_linkVertex_eq D.vtx g₀ h hpp hpv ho hinj (by rw [hJc, hJc, hs.closed]) fun k hk => ?_
      rw [e2, linkVertex_smul_add D.vtx g₀ ψ hψ0 hpv' hμ₀ hg₀ hdet ht (J 0) k hk, h0, add_zero]
    let a : Side n → (Side n → ℤ) ⧸ boundaries D.toGluing := fun d => QuotientAddGroup.mk (Pi.single d 1)
    have hsum : ∀ (q : ℕ → Seg n) (M : ℕ), ∑ i ∈ Finset.range M, a (q i).out = QuotientAddGroup.mk (crossings q M) :=
      fun q M => (map_sum (QuotientAddGroup.mk' (boundaries D.toGluing)) _ _).symm
    have hl : ∀ i, LabelReach D.toGluing D.pair a ((s 0).tet, (s 0).v) (J i).1.1 (J i).1.2
        (∑ t ∈ Finset.range i, a (s t).out) := fun i => by
      induction i with
      | zero =>
        rw [hJc, hJ0, Finset.sum_range_zero]
        exact .base
      | succ i ih =>
        have hx : (s i).exit ≠ (J i).1.1.2 := by rw [hJc]; exact (s i).exit_ne
        have h1 := LabelReach.step (s i).exit hx ih
        have h2 : ((J i).1.1.1, (J i).1.1.2, (s i).exit) = (s i).out := by rw [hJc]; rfl
        rw [h2] at h1
        rw [hJ, Finset.sum_range_succ]
        exact h1
    have hN' := hl N
    rw [e1] at hN'
    have h3 := label_eq hC (a := a) (fun d hd => ?_) (fun d M hd hM => ?_) hμ₀ hg₀ ho hN' (hl 0)
    · rw [hsum, Finset.sum_range_zero, QuotientAddGroup.eq_zero_iff] at h3
      exact hne h3
    · rw [eq_neg_iff_add_eq_zero, add_comm]
      exact (QuotientAddGroup.eq_zero_iff _).2 (AddSubgroup.subset_closure (.inl ⟨d, hd, rfl⟩))
    · have h4 := hsum (loop h true hd) M
      rw [(QuotientAddGroup.eq_zero_iff _).2 (AddSubgroup.subset_closure
        (.inr ⟨_, M, loop_isClosedCurve h true hd hM, fun j => by rw [loop, loop, segOf_turn, segOf_turn], rfl⟩))] at h4
      rw [← h4]
      exact Finset.sum_congr rfl fun i _ => by rw [loop, segOf_out]
  obtain ⟨C, hCJ, hin, hout⟩ := exists_tileCurve hψ0 hpv' hdet hN0 hμ₀ hg₀ hs.follows hN hsimple
    (fun i => (h.2.2.1 _ _).symm) hJ0 hJc hJ hτ
  exact sum_turn_angle_eq_zero hC hp hμ₀ hg₀ C (sum_arg_side_eq_zero C h hpv ho hpp hinj) hpv ho hs.closed
    (fun i => by rw [hCJ, hJc]) hin hout

end QOU.HyperbolicVolume.Angled
