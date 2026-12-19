/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.TetHolonomy
import QOU.Core.PoincareDistanceInvariant
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.TilingThickThin
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.HypNbhd
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedCuspSection
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedThickPart
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Topology.Connected.LocPathConnected

/-!
# The developed tetrahedra tile `ℍ³`

Let `D` be a placed ideal gluing satisfying the hypotheses of Poincaré's theorem. Develop its
tetrahedra from tetrahedron `0` along face crossings, and glue the developed tetrahedra along
the face crossings through each point. Then the developing map from the glued space to `ℍ³`
is a homeomorphism: the developed tetrahedra cover `ℍ³`, and two of them that meet at a point
are glued there. This is the global step of Poincaré's polyhedron theorem for the gluing
(milestone P4).

The proof feeds `devMap_bijective_of_thick_thin`:

* the local stars are `placed_tet_star`, read in the subspace `ℍ³`;
* the closed walks at tetrahedron `0` form a group (`QOU.Core.TetHolonomy`) that moves the
  developed tetrahedra and their gluings (`mem_tetTile_smul`, `tetRel_smul`,
  `mem_tetTile_poincareExt`, `tetRel_poincareExt`), by isometries of `ℍ³`;
* the neighbourhoods are the hyperbolic balls `hypNbhd c`, which `SL(2, ℂ)` preserves
  (`nsq_sub_poincareExt`), which are convex, and which shrink as `c → 0`;
* every tetrahedron is moved by a closed walk onto one of finitely many representatives. On a
  representative, a point either lies in the thick part, the tetrahedron with its four cusps
  cut off (compact by `placed_thick_compact`), or lies high in one of its cusps. There the
  section `placed_cusp_section` covers a hyperbolic ball of size `1` about the point, because
  the height changes by at most a factor `3` across such a ball;
* the glued space is connected (`placed_tet_connected`) and `ℍ³` is convex, hence simply
  connected.

Archimedean step: T3 placed_tet_tiling

-- Ref: [ratcliffe] §11.2 (Poincaré's polyhedron theorem: the developed polyhedra tile
-- hyperbolic space); [epstein-petronio1994]; [thurston1978] Ch. 4
-/

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Complex Topology QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles
open QOU.Core.PlacedTetSides QOU.Core.TetHolonomy
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.EdgeCycleDevelop QOU.Core.PlaneTriangle
open QOU.Core.CuspLinkTriangle QOU.Core.DevelopedTets QOU.Core.CuspFrame QOU.Core.UnitSphereInversion
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **The developed tetrahedra tile `ℍ³`**: the developing map of the glued developed
tetrahedra is a homeomorphism onto `ℍ³`. -/
theorem placed_tet_tiling {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.Conditions)
    [TopologicalSpace (TetIdx D.toGluing D.pair 0)] [DiscreteTopology (TetIdx D.toGluing D.pair 0)] :
    Function.Bijective (devMap D.devTile D.devRel) ∧ Continuous (devMap D.devTile D.devRel) ∧
      IsOpenMap (devMap D.devTile D.devRel) := by
  have hwf := hC.wellFormed
  have hpp := hC.pair_partner
  have hβ : ∀ i k, Horiz (D.stdForms i k).β := fun i k => horiz_tetForms_β _ _ _ k
  have hRsymm : ∀ (y : ↥(upperHalf : Set (Fin 3 → ℝ))) (k k' : TetIdx D.toGluing D.pair 0),
      D.devRel y k k' → D.devRel y k' k := fun y k k' h => Relation.EqvGen.symm _ _ h
  -- **the local stars**, in the subspace `ℍ³`
  have star : ∀ (j : TetIdx D.toGluing D.pair 0) (x : ↥(upperHalf : Set (Fin 3 → ℝ))),
      x ∈ D.devTile j → ∃ St : Finset (TetIdx D.toGluing D.pair 0),
      ∃ U : Set ↥(upperHalf : Set (Fin 3 → ℝ)), IsOpen U ∧ x ∈ U ∧
      (∀ k ∈ St, x ∈ D.devTile k) ∧ (U ⊆ ⋃ k ∈ St, D.devTile k) ∧
      (∀ k ∈ St, ∀ k' ∈ St, ∀ y ∈ U, y ∈ D.devTile k → y ∈ D.devTile k' → D.devRel y k k') ∧
      (∀ k ∈ St, ∀ y ∈ U, y ∈ D.devTile k → ∀ k', D.devRel y k k' → k' ∈ St) ∧
      (∀ k ∈ St, D.devRel x j k) := by
    intro j x hx
    obtain ⟨St, U, hUo, hxU, h1, h2, h3, h4, h5⟩ := placed_tet_star D hC j x.1 hx
    refine ⟨St, Subtype.val ⁻¹' U, hUo.preimage continuous_subtype_val, hxU, h1, fun y hy => ?_,
      fun k hk k' hk' y hy => h3 k hk k' hk' y.1 hy, fun k hk y hy => h4 k hk y.1 hy, h5⟩
    obtain ⟨k, hk, hyk⟩ := Set.mem_iUnion₂.mp (h2 hy)
    exact Set.mem_iUnion₂.mpr ⟨k, hk, hyk⟩
  obtain ⟨hloc, -⟩ := devMap_isLocalHomeomorph_isSeparatedMap D.devTile D.devRel hRsymm star
  refine ⟨?_, hloc.continuous, hloc.isOpenMap⟩
  -- **the closed walks act on the tiles and on `ℍ³`**
  let Γ := holGroup D.toGluing D.pair hwf hpp 0
  letI : MulAction Γ (TetIdx D.toGluing D.pair 0) :=
    { smul := fun g j => holSMul g.2 j
      one_smul := fun j => holSMul_one j
      mul_smul := fun g h j => holSMul_mul g.2 h.2 j }
  letI : MulAction Γ ↥(upperHalf : Set (Fin 3 → ℝ)) :=
    { smul := fun g y => ⟨poincareExt ((g : SL2C) : _) y.1, poincareExt_mapsTo (g : SL2C).2 y.2⟩
      one_smul := fun y => Subtype.ext (by
        show poincareExt (((1 : Γ) : SL2C) : _) y.1 = y.1
        rw [Subgroup.coe_one]
        exact poincareExt_one y.1)
      mul_smul := fun g h y => Subtype.ext (by
        show poincareExt (((g * h : Γ) : SL2C) : _) y.1 =
          poincareExt ((g : SL2C) : _) (poincareExt ((h : SL2C) : _) y.1)
        rw [Subgroup.coe_mul]
        exact poincareExt_mul_SL _ _ y.2) }
  have hsmulX : ∀ (g : Γ) (y : ↥(upperHalf : Set (Fin 3 → ℝ))),
      (g • y).1 = poincareExt ((g : SL2C) : _) y.1 := fun g y => rfl
  have hGX : ∀ g : Γ, Continuous fun y : ↥(upperHalf : Set (Fin 3 → ℝ)) => g • y := fun g =>
    Continuous.subtype_mk ((continuousOn_poincareExt (g : SL2C)).comp_continuous
      continuous_subtype_val fun y => y.2) _
  have hτ : ∀ (g : Γ) (j : TetIdx D.toGluing D.pair 0) (y : ↥(upperHalf : Set (Fin 3 → ℝ))),
      g • y ∈ D.devTile (g • j) ↔ y ∈ D.devTile j := by
    intro g j y
    show poincareExt ((g : SL2C) : _) y.1 ∈ tetTile D.stdForms D.g 1 (holSMul g.2 j) ↔
      y.1 ∈ tetTile D.stdForms D.g 1 j
    rw [mem_tetTile_smul, one_mul, mem_tetTile_poincareExt hβ (g : SL2C) 1 j y.2, mul_one]
  have hR : ∀ (g : Γ) (y : ↥(upperHalf : Set (Fin 3 → ℝ))) (j k : TetIdx D.toGluing D.pair 0),
      D.devRel (g • y) (g • j) (g • k) ↔ D.devRel y j k := by
    intro g y j k
    show tetRel D.stdForms D.g 1 (poincareExt ((g : SL2C) : _) y.1) (holSMul g.2 j)
      (holSMul g.2 k) ↔ tetRel D.stdForms D.g 1 y.1 j k
    rw [tetRel_smul hwf hpp g.2, one_mul, tetRel_poincareExt hβ (g : SL2C) 1 y.2, mul_one]
  -- **the hyperbolic balls**
  have hsumsq : ∀ x y : Fin 3 → ℝ, ∑ i, (x i - y i) ^ 2 = nsq (x - y) := fun x y => by
    simp [Fin.sum_univ_three, nsq]
  have hinvSL : ∀ (g : SL2C) (c : ℝ) {x y : Fin 3 → ℝ}, x ∈ upperHalf → y ∈ upperHalf →
      (poincareExt (g : SL2C) y ∈ hypNbhd c (poincareExt (g : SL2C) x) ↔ y ∈ hypNbhd c x) := by
    intro g c x y hx hy
    have e := cqEmb.nsq_sub_poincareExt real_pos_isUnit complex_eq_zero_or_isUnit g.2 hx hy
    have hP : 0 < x 2 * y 2 := mul_pos hx hy
    have hQ : 0 < poincareExt (g : SL2C) x 2 * poincareExt (g : SL2C) y 2 :=
      mul_pos (poincareExt_mapsTo g.2 hx) (poincareExt_mapsTo g.2 hy)
    simp only [hypNbhd, Set.mem_setOf_eq, hsumsq]
    change nsq (poincareExt (g : SL2C) x - poincareExt (g : SL2C) y) <
        c * poincareExt (g : SL2C) x 2 * poincareExt (g : SL2C) y 2 ↔ nsq (x - y) < c * x 2 * y 2
    constructor
    · intro h
      have h1 := mul_lt_mul_of_pos_right h hP
      rw [e] at h1
      have : nsq (x - y) * (poincareExt (g : SL2C) x 2 * poincareExt (g : SL2C) y 2) <
          (c * x 2 * y 2) * (poincareExt (g : SL2C) x 2 * poincareExt (g : SL2C) y 2) := by
        linarith
      exact lt_of_mul_lt_mul_right this hQ.le
    · intro h
      have h1 := mul_lt_mul_of_pos_right h hQ
      rw [← e] at h1
      have : nsq (poincareExt (g : SL2C) x - poincareExt (g : SL2C) y) * (x 2 * y 2) <
          (c * poincareExt (g : SL2C) x 2 * poincareExt (g : SL2C) y 2) * (x 2 * y 2) := by
        linarith
      exact lt_of_mul_lt_mul_right this hP.le
  -- across a ball of size `1` the height changes by less than a factor `3`
  have hratio : ∀ {x z : Fin 3 → ℝ}, 0 < x 2 → z ∈ hypNbhd 1 x → x 2 < 3 * z 2 := by
    intro x z hx hz
    simp only [hypNbhd, Set.mem_setOf_eq, Fin.sum_univ_three] at hz
    have hz2 : 0 < z 2 := by
      nlinarith [sq_nonneg (x 0 - z 0), sq_nonneg (x 1 - z 1), sq_nonneg (x 2 - z 2)]
    nlinarith [sq_nonneg (x 0 - z 0), sq_nonneg (x 1 - z 1)]
  let N : ℝ → ↥(upperHalf : Set (Fin 3 → ℝ)) → Set ↥(upperHalf : Set (Fin 3 → ℝ)) :=
    fun c x => {y | y.1 ∈ hypNbhd c x.1}
  have hmono : ∀ c c' x, 0 < c → c ≤ c' → N c x ⊆ N c' x := fun c c' x hc hcc' y hy =>
    (hypNbhd_props c x.1 hc x.2).2.2.2.2.2 c' hcc' hy
  have hNo : ∀ c, 0 < c → ∀ x, IsOpen (N c x) := fun c hc x =>
    (hypNbhd_props c x.1 hc x.2).1.preimage continuous_subtype_val
  have hNx : ∀ c, 0 < c → ∀ x, x ∈ N c x := fun c hc x => (hypNbhd_props c x.1 hc x.2).2.1
  have hNsymm : ∀ c, 0 < c → ∀ x y, y ∈ N c x → x ∈ N c y := fun c hc x y h =>
    ((hypNbhd_props c x.1 hc x.2).2.2.2.2.1 y.1).1 h
  have hNconn : ∀ c, 0 < c → ∀ x y, IsPreconnected (N c x ∩ N c y) := by
    intro c hc x y
    refine Topology.IsInducing.subtypeVal.isPreconnected_image.mp ?_
    have e : Subtype.val '' (N c x ∩ N c y) = hypNbhd c x.1 ∩ hypNbhd c y.1 := by
      ext z
      constructor
      · rintro ⟨w, hw, rfl⟩; exact hw
      · intro hz
        exact ⟨⟨z, (hypNbhd_props c x.1 hc x.2).2.2.2.1 z hz.1⟩, hz, rfl⟩
    rw [e]
    exact ((hypNbhd_props c x.1 hc x.2).2.2.1.inter (hypNbhd_props c y.1 hc y.2).2.2.1).isPreconnected
  have hNinv : ∀ c (g : Γ) x y, g • y ∈ N c (g • x) ↔ y ∈ N c x := fun c g x y =>
    hinvSL (g : SL2C) c x.2 y.2
  have hshrink : ∀ x, ∀ V ∈ 𝓝 x, ∃ c, 0 < c ∧ ∀ᶠ y in 𝓝 x, N c y ⊆ V := by
    intro x V hV
    rw [mem_nhds_subtype] at hV
    obtain ⟨u, hu, huV⟩ := hV
    obtain ⟨r, hr, hball⟩ := Metric.mem_nhds_iff.mp hu
    have hx2 : 0 < x.1 2 := x.2
    set ρ := min (r / 2) (x.1 2 / 2) with hρdef
    have hρ : 0 < ρ := lt_min (half_pos hr) (half_pos hx2)
    set c := min 1 (r ^ 2 / (48 * x.1 2 ^ 2)) with hcdef
    have hc : 0 < c := lt_min one_pos (by positivity)
    refine ⟨c, hc, ?_⟩
    have hev : ∀ᶠ y in 𝓝 x, dist y.1 x.1 < ρ :=
      (continuous_subtype_val.tendsto x).eventually (Metric.ball_mem_nhds _ hρ)
    filter_upwards [hev] with y hy z hz
    apply huV
    apply hball
    have hy2 : 0 < y.1 2 := y.2
    have hz2 : 0 < z.1 2 := z.2
    have hyi : ∀ i, |y.1 i - x.1 i| < ρ := fun i => by
      have := (dist_pi_lt_iff hρ).1 hy i
      rwa [Real.dist_eq] at this
    have hyx2 : y.1 2 < 3 / 2 * x.1 2 := by
      have := (abs_lt.mp (hyi 2)).2
      have : ρ ≤ x.1 2 / 2 := min_le_right _ _
      linarith
    have hz1 : z.1 ∈ hypNbhd 1 y.1 :=
      (hypNbhd_props c y.1 hc hy2).2.2.2.2.2 1 (min_le_left _ _) hz
    have hzy : z.1 2 < 3 * y.1 2 := hratio hz2 (((hypNbhd_props 1 y.1 one_pos hy2).2.2.2.2.1 z.1).1 hz1)
    have hsum : ∑ i, (y.1 i - z.1 i) ^ 2 < (r / 2) ^ 2 := by
      have h1 : ∑ i, (y.1 i - z.1 i) ^ 2 < c * y.1 2 * z.1 2 := hz
      have h2 : c * y.1 2 * z.1 2 ≤ c * (3 * (y.1 2) ^ 2) := by
        have : y.1 2 * z.1 2 ≤ 3 * (y.1 2) ^ 2 := by nlinarith
        nlinarith
      have h3 : c * (3 * (y.1 2) ^ 2) ≤ c * (27 / 4 * (x.1 2) ^ 2) := by
        apply mul_le_mul_of_nonneg_left _ hc.le
        nlinarith
      have h4 : c * (27 / 4 * (x.1 2) ^ 2) ≤ (r / 2) ^ 2 := by
        have hc2 : c ≤ r ^ 2 / (48 * x.1 2 ^ 2) := min_le_right _ _
        have hx2' : 0 < 48 * x.1 2 ^ 2 := by positivity
        have : c * (48 * x.1 2 ^ 2) ≤ r ^ 2 := by
          rw [le_div_iff₀ hx2'] at hc2; exact hc2
        nlinarith
      linarith
    have hzi : ∀ i, |z.1 i - y.1 i| < r / 2 := fun i => by
      have h1 : (y.1 i - z.1 i) ^ 2 ≤ ∑ j, (y.1 j - z.1 j) ^ 2 :=
        Finset.single_le_sum (f := fun j => (y.1 j - z.1 j) ^ 2) (fun j _ => sq_nonneg _)
          (Finset.mem_univ i)
      have h2 : (z.1 i - y.1 i) ^ 2 < (r / 2) ^ 2 := by
        have : (z.1 i - y.1 i) ^ 2 = (y.1 i - z.1 i) ^ 2 := by ring
        linarith
      exact abs_lt_of_sq_lt_sq h2 (by positivity)
    rw [Metric.mem_ball, dist_pi_lt_iff hr]
    intro i
    rw [Real.dist_eq]
    have h1 := hzi i
    have h2 := hyi i
    have h3 : ρ ≤ r / 2 := min_le_left _ _
    calc |z.1 i - x.1 i| = |(z.1 i - y.1 i) + (y.1 i - x.1 i)| := by ring_nf
      _ ≤ |z.1 i - y.1 i| + |y.1 i - x.1 i| := abs_add_le _ _
      _ < r := by linarith
  -- **one representative tile for each tetrahedron**
  have hrep : ∀ c : {i : Fin n // ∃ h, Reach D.toGluing D.pair 0 i h},
      ∃ h, Reach D.toGluing D.pair 0 c.1 h := fun c => c.2
  choose rep hrep using hrep
  let repT : {i : Fin n // ∃ h, Reach D.toGluing D.pair 0 i h} → TetIdx D.toGluing D.pair 0 :=
    fun c => ⟨(c.1, rep c), hrep c⟩
  have hfinA := Set.finite_range repT
  -- **a frame for each vertex of each tile, and a section high in each cusp**
  obtain ⟨-, -, hdet⟩ := D.placed_link_data hC
  have hlin0 : ∀ (H : SL2C) i m, linSL H (D.vtx (i, m)) ≠ 0 := by
    intro H i m h0
    obtain ⟨m', hm'⟩ : ∃ m', m' ≠ m := ⟨m + 1, by simp⟩
    apply hdet i m m' hm'.symm
    rw [← vdet_linSL H, h0]; simp [vdet]
  have hframe : ∀ (j : TetIdx D.toGluing D.pair 0) (v : Fin 4), ∃ G : SL2C, ∃ μ : ℂ, μ ≠ 0 ∧
      linSL (G * j.1.2) (D.vtx (j.1.1, v)) = (μ, 0) := by
    intro j v
    obtain ⟨G₁, μ, hμ, hG₁⟩ := exists_linSL_inf (hlin0 j.1.2 j.1.1 v)
    exact ⟨G₁, μ, hμ, by rw [linSL_mul, hG₁]⟩
  choose Gf μf hμf hGf using hframe
  have hcs := fun j v => placed_cusp_section D hC j v (Gf j v) (hμf j v) (hGf j v)
  choose Hc sc hsc_cont hsc using hcs
  let T : TetIdx D.toGluing D.pair 0 → Fin 4 → ℝ := fun j v => 3 * max (Hc j v) 1
  let K : TetIdx D.toGluing D.pair 0 → Set ↥(upperHalf : Set (Fin 3 → ℝ)) := fun j =>
    {y | y ∈ D.devTile j ∧ ∀ v, poincareExt (Gf j v : SL2C) y.1 2 ≤ T j v}
  have hK : ∀ a ∈ hfinA.toFinset, IsCompact (K a) := fun a _ =>
    placed_thick_compact D hC a (Gf a) (fun v => ⟨μf a v, hμf a v, hGf a v⟩) (T a)
  have hKτ : ∀ a ∈ hfinA.toFinset, K a ⊆ D.devTile a := fun a _ y hy => hy.1
  -- **every tile point is thick or high in a cusp, after a closed walk**
  have hthin : ∀ (j : TetIdx D.toGluing D.pair 0) (y : ↥(upperHalf : Set (Fin 3 → ℝ))),
      y ∈ D.devTile j → ∃ g : Γ, (g • j ∈ hfinA.toFinset ∧ g • y ∈ K (g • j)) ∨
      ∃ s : ↥(upperHalf : Set (Fin 3 → ℝ)) → Developed D.devTile D.devRel,
        ContinuousOn s (N 1 (g • y)) ∧
        (∃ hy : g • y ∈ D.devTile (g • j),
          s (g • y) = Quotient.mk (devSetoid D.devTile D.devRel) ⟨(g • j, g • y), hy⟩) ∧
        ∀ y' ∈ N 1 (g • y), devMap D.devTile D.devRel (s y') = y' := by
    intro j y hy
    let c : {i : Fin n // ∃ h, Reach D.toGluing D.pair 0 i h} := ⟨j.1.1, j.1.2, j.2⟩
    obtain ⟨hγ, hγj⟩ := exists_holSMul_eq hwf hpp j (repT c) rfl
    let g : Γ := ⟨_, hγ⟩
    have hgj : g • j = repT c := hγj
    have hy' : g • y ∈ D.devTile (repT c) := hgj ▸ (hτ g j y).2 hy
    refine ⟨g, ?_⟩
    rw [hgj]
    by_cases hth : ∀ v, poincareExt (Gf (repT c) v : SL2C) (g • y).1 2 ≤ T (repT c) v
    · exact Or.inl ⟨(Set.Finite.mem_toFinset _).2 ⟨c, rfl⟩, hy', hth⟩
    · right
      push_neg at hth
      obtain ⟨v, hv⟩ := hth
      have hv' : Hc (repT c) v < poincareExt (Gf (repT c) v : SL2C) (g • y).1 2 := by
        have : Hc (repT c) v ≤ T (repT c) v := by
          show Hc (repT c) v ≤ 3 * max (Hc (repT c) v) 1
          have := le_max_left (Hc (repT c) v) 1
          have := le_max_right (Hc (repT c) v) 1
          linarith
        linarith
      refine ⟨sc (repT c) v, (hsc_cont (repT c) v).continuousOn,
        ⟨hy', (hsc (repT c) v (g • y) hv').2 hy'⟩, fun y' hy'' => (hsc (repT c) v y' ?_).1⟩
      -- across a ball of size `1` the height in the frame drops by less than a factor `3`
      have hmem : poincareExt (Gf (repT c) v : SL2C) y'.1 ∈
          hypNbhd 1 (poincareExt (Gf (repT c) v : SL2C) (g • y).1) :=
        (hinvSL (Gf (repT c) v) 1 (g • y).2 y'.2).2 hy''
      have h3 := hratio (poincareExt_mapsTo (Gf (repT c) v).2 (g • y).2) hmem
      have : 3 * max (Hc (repT c) v) 1 < poincareExt (Gf (repT c) v : SL2C) (g • y).1 2 := hv
      have := le_max_left (Hc (repT c) v) 1
      have := le_max_right (Hc (repT c) v) 1
      linarith
  -- **the developed space is connected, and the covering step applies**
  obtain ⟨-, hpre, hne⟩ := placed_tet_connected D hC
  haveI := hpre
  haveI := hne
  have hUo : IsOpen (upperHalf : Set (Fin 3 → ℝ)) := isOpen_lt continuous_const (continuous_apply 2)
  haveI : LocallyPathConnectedSpace ↥(upperHalf : Set (Fin 3 → ℝ)) := hUo.locPathConnectedSpace
  have hconv : Convex ℝ (upperHalf : Set (Fin 3 → ℝ)) := by
    intro p hp q hq a b ha hb hab
    show 0 < (a • p + b • q) 2
    have hp2 : 0 < p 2 := hp
    have hq2 : 0 < q 2 := hq
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    rcases ha.lt_or_eq with ha' | ha'
    · nlinarith [mul_pos ha' hp2, mul_nonneg hb hq2.le]
    · subst ha'
      have hb1 : b = 1 := by linarith
      subst hb1
      simpa using hq2
  haveI : ContractibleSpace ↥(upperHalf : Set (Fin 3 → ℝ)) :=
    hconv.contractibleSpace ⟨![0, 0, 1], by
      show (0 : ℝ) < ![(0 : ℝ), 0, 1] 2
      simp⟩
  exact devMap_bijective_of_thick_thin D.devTile D.devRel hRsymm star hGX hτ hR N hmono hshrink
    hNinv hNo hNx hNsymm hNconn hfinA.toFinset K hK hKτ 1 one_pos hthin

end QOU.Archimedean.IdealPoincareGlobalStep
