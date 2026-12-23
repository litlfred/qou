/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ConnectedSum.SumUnique

set_option autoImplicit false

/-!
# Edges followed along a straight motion

The vertices of an edge system move along straight lines and it stays an edge system. Then every edge
at the start carries the same arcs as the edge with the same index at the end
(`EdgeSystem.hostEquiv_of_straight`).

An arc on the edge `i` moves with it by the maps `x ↦ x + θ λ(x - a) w + θ v`, where `v` is the
velocity of the start `a` of the edge, `w` that of its direction `d`, and `λ d = 1`. They are
injective if `λ w > -1`, and `exists_dual` gives such a `λ` because the edge never shrinks to a point.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set AffineMap Metric PolygonalLink Module

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

/-- A linear form with value `1` on `d` and value above `-1` on `w`, if `d + θ w` is never `0`. -/
lemma exists_dual {d w : E} (h : ∀ θ ∈ Icc (0 : ℝ) 1, d + θ • w ≠ 0) :
    ∃ lam : E →ₗ[ℝ] ℝ, lam d = 1 ∧ -1 < lam w := by
  have hd : d ≠ 0 := by simpa using h 0 ⟨le_rfl, zero_le_one⟩
  by_cases hw : ∃ c : ℝ, w = c • d
  · obtain ⟨c, rfl⟩ := hw
    obtain ⟨f, hf⟩ := SeparatingDual.exists_eq_one (R := ℝ) hd
    refine ⟨f.toLinearMap, hf, ?_⟩
    rw [map_smul, show f.toLinearMap d = 1 from hf, smul_eq_mul, mul_one]
    by_contra hc
    have hc : 1 ≤ -c := by linarith
    refine h (-c)⁻¹ ⟨inv_nonneg.2 (by linarith), inv_le_one_of_one_le₀ hc⟩ ?_
    have : (-c)⁻¹ * c = -1 := by
      rw [inv_neg, neg_mul, inv_mul_cancel₀ (by rintro rfl; norm_num at hc)]
    rw [smul_smul, this]; module
  · push_neg at hw
    obtain ⟨f, h1, h2⟩ := exists_lam (a := (0 : E)) (b := d) (c := d + w) hd.symm fun τ e => by
      refine hw (τ - 1) ?_
      rw [lineMap_apply_module', sub_zero, add_zero] at e
      rw [sub_smul, one_smul, ← e]; abel
    rw [sub_zero] at h1 h2
    exact ⟨f, h1, by rw [map_add, h1] at h2; linarith⟩

/-- Points of a moving segment stay away from a moving point that never lies on it. -/
lemma exists_uniform_ball {z s t : unitInterval → E} (hz : Continuous z) (hs : Continuous s)
    (ht : Continuous t) (h : ∀ θ, z θ ∉ segment ℝ (s θ) (t θ)) :
    ∃ δ > 0, ∀ θ, Disjoint (ball (z θ) δ) (segment ℝ (s θ) (t θ)) := by
  let f : unitInterval × unitInterval → ℝ := fun x =>
    dist ((1 - x.2.1) • s x.1 + x.2.1 • t x.1) (z x.1)
  have hf : Continuous f := by fun_prop
  obtain ⟨x, -, hx⟩ := isCompact_univ.exists_isMinOn univ_nonempty hf.continuousOn
  have mem : ∀ (θ u : unitInterval), (1 - u.1) • s θ + u.1 • t θ ∈ segment ℝ (s θ) (t θ) :=
    fun θ u => ⟨1 - u.1, u.1, by linarith [u.2.2], u.2.1, by ring, rfl⟩
  refine ⟨f x, dist_pos.2 fun e => h x.1 (e ▸ mem x.1 x.2), fun θ => ?_⟩
  rw [Set.disjoint_left]
  rintro y hy ⟨u, v, hu, hv, huv, rfl⟩
  obtain rfl : u = 1 - v := by linarith
  have h1 : f x ≤ f (θ, (⟨v, hv, by linarith⟩ : unitInterval)) := hx (mem_univ _)
  exact h1.not_gt (mem_ball.1 hy)

lemma Straight.continuous {f : unitInterval → E} (hf : Straight f) : Continuous f := by
  obtain ⟨a, v, e⟩ := hf; rw [funext e]; fun_prop

/-- **Every edge is followed along a straight motion.** -/
theorem EdgeSystem.hostEquiv_of_straight {I : Type*} [Finite I] (s t : unitInterval → I → E)
    (hs : ∀ i, Straight fun x => s x i) (ht : ∀ i, Straight fun x => t x i)
    (h : ∀ x, EdgeSystem ℝ (s x) (t x)) {L L' : PolygonalLink ℝ E}
    (hL : L.dedges = edgeSet (s 0) (t 0)) (hL' : L'.dedges = edgeSet (s 1) (t 1)) (i : I) :
    HostEquiv L (s 0 i) (t 0 i) L' (s 1 i) (t 1 i) := by
  have key : ∀ (s t : unitInterval → I → E) (_ : ∀ i, Straight fun x => s x i)
      (_ : ∀ i, Straight fun x => t x i) (_ : ∀ x, EdgeSystem ℝ (s x) (t x))
      {L L' : PolygonalLink ℝ E} (_ : L.dedges = edgeSet (s 0) (t 0))
      (_ : L'.dedges = edgeSet (s 1) (t 1)) (M : PolygonalLink ℝ E) (P : ArcClass E),
      Carries M P L.dedges (s 0 i) (t 0 i) (lineMap (s 0 i) (t 0 i) (1 / 2 : ℝ)) →
      Carries M P L'.dedges (s 1 i) (t 1 i) (lineMap (s 1 i) (t 1 i) (1 / 2 : ℝ)) := by
    intro s t hs ht h L L' hL hL' M P H
    obtain ⟨a, v, ha⟩ := id (hs i)
    obtain ⟨b, v', hb⟩ := id (ht i)
    replace ha : ∀ θ, s θ i = a + θ.1 • v := ha
    replace hb : ∀ θ, t θ i = b + θ.1 • v' := hb
    have hd : ∀ θ ∈ Icc (0 : ℝ) 1, (b - a) + θ • (v' - v) ≠ 0 := fun θ hθ e => by
      refine (h ⟨θ, hθ⟩).ne i (sub_eq_zero.1 ?_).symm
      rw [ha, hb, ← e]; module
    obtain ⟨lam, l1, l2⟩ := exists_dual hd
    let G : unitInterval → E →ₗ[ℝ] E := fun θ => LinearMap.id + θ.1 • lam.smulRight (v' - v)
    have hG : ∀ θ x, G θ x = x + (θ.1 * lam x) • (v' - v) := fun θ x => by
      simp [G, mul_smul]
    let g : unitInterval → E →ᵃ[ℝ] E := fun θ =>
      (G θ).toAffineMap + AffineMap.const ℝ E (a + θ.1 • v - G θ a)
    have hg : ∀ θ x, g θ x = x + θ.1 • (v + lam (x - a) • (v' - v)) := fun θ x => by
      show G θ x + (a + θ.1 • v - G θ a) = _
      rw [hG, hG, map_sub]; module
    have a0 : s 0 i = a := by simp [ha]
    have b0 : t 0 i = b := by simp [hb]
    have ga : ∀ θ, g θ (s 0 i) = s θ i := fun θ => by rw [a0, hg, ha]; simp
    have gb : ∀ θ, g θ (t 0 i) = t θ i := fun θ => by rw [b0, hg, hb, l1]; module
    have gi : ∀ θ, Function.Injective (g θ) := fun θ x y e => by
      rw [hg, hg] at e
      have e1 : (x - y) + (θ.1 * lam (x - y)) • (v' - v) = 0 := by
        rw [← sub_eq_zero] at e
        rw [← e, map_sub, map_sub, map_sub]; module
      have e2 : lam (x - y) * (1 + θ.1 * lam (v' - v)) = 0 := by
        have := congrArg lam e1
        rw [map_add, map_smul, map_zero, smul_eq_mul] at this
        linarith
      have e3 : 0 < 1 + θ.1 * lam (v' - v) := by
        rcases θ.2.1.eq_or_lt with h0 | h0
        · rw [← h0]; norm_num
        · have := mul_pos h0 (show 0 < 1 + lam (v' - v) by linarith)
          linarith [θ.2.2]
      have e4 := (mul_eq_zero.1 e2).resolve_right e3.ne'
      rw [e4, mul_zero, zero_smul, add_zero] at e1
      exact sub_eq_zero.1 e1
    let zz : unitInterval → E := fun θ => lineMap (s θ i) (t θ i) (1 / 2 : ℝ)
    have gz : ∀ θ, g θ (zz 0) = zz θ := fun θ => by
      show g θ (lineMap _ _ _) = _
      rw [AffineMap.apply_lineMap, ga, gb]
    let J := {j // j ≠ i}
    -- the rest of the link
    have rest : ∀ θ, edgeSet (s θ) (t θ) \ {(s θ i, t θ i)} =
        edgeSet (fun j : J => s θ j) (fun j : J => t θ j) := fun θ => by
      ext e
      constructor
      · rintro ⟨⟨j, rfl⟩, hj⟩
        exact ⟨⟨j, fun e => hj (by subst e; rfl)⟩, rfl⟩
      · rintro ⟨j, rfl⟩
        exact ⟨⟨j, rfl⟩, fun e => j.2 ((h θ).start_injective (congrArg Prod.fst e))⟩
    have sys : ∀ θ, EdgeSystem ℝ (fun o : Option J => o.elim (s θ i) fun j => s θ j)
        (fun o => o.elim (t θ i) fun j => t θ j) := fun θ => by
      classical
      have := (h θ).comp_equiv (Equiv.optionSubtypeNe i)
      convert this using 1 <;> funext o <;> cases o <;> simp
    -- the moving point stays away from the other edges
    have cz : Continuous zz := by
      have h1 := (hs i).continuous
      have h2 := (ht i).continuous
      simp only [zz, lineMap_apply_module']; fun_prop
    have far : ∀ j : J, ∃ δ > 0, ∀ θ, Disjoint (ball (zz θ) δ) (segment ℝ (s θ j) (t θ j)) :=
      fun j => exists_uniform_ball cz (hs j).continuous (ht j).continuous fun θ hθ => by
        have hm : zz θ ∈ openSegment ℝ (s θ i) (t θ i) := HostEquiv.mid _ _
        obtain ⟨n1, n2, -⟩ := openSegment_facts ((h θ).ne i) hm
        rcases (h θ).meet (fun e => j.2 e.symm) (openSegment_subset_segment ℝ _ _ hm) hθ with g | g
        · exact n2 g.1
        · exact n1 g.1
    choose δ hδ hdis using far
    obtain ⟨δ₀, hδ₀, hle⟩ : ∃ δ₀ > 0, ∀ j, δ₀ ≤ δ j := by
      cases isEmpty_or_nonempty J
      · exact ⟨1, one_pos, fun j => isEmptyElim j⟩
      · obtain ⟨j, hj⟩ := Finite.exists_min δ
        exact ⟨δ j, hδ j, hj⟩
    have cl := lam.continuous_of_finiteDimensional
    let lam' : E →L[ℝ] ℝ := lam.toContinuousLinearMap
    set C := 1 + ‖lam'‖ * ‖v' - v‖ with hC
    have hH : Carries M P L.dedges (s 0 i) (t 0 i) (zz 0) := H
    refine Carries.transport (a := fun θ => s θ i) (b := fun θ => t θ i) (zz := zz)
      (sh := fun θ (j : J) => s θ j) (th := fun θ (j : J) => t θ j) hH
      (by rw [hL]; exact rest 0) (by rw [hL']; exact rest 1) (hs i) (ht i) (fun j => hs j)
      (fun j => ht j) sys g (fun x => by rw [hg]; simp)
      (fun x => ⟨x, v + lam (x - a) • (v' - v), fun θ => hg θ x⟩) gi
      (fun θ => plane_of_injective (gi θ)) (ε₀ := 1) (C := C) one_pos (by positivity) hδ₀
      (fun θ p q _ _ hP => by have := hP.map (g θ); rwa [ga, gb] at this) ?_
      (fun θ j => (hdis j θ).mono_left (ball_subset_ball (hle j)))
    intro θ ε x hx
    rw [← gz, mem_ball, dist_eq_norm]
    rw [mem_ball, dist_eq_norm] at hx
    have e2 : g θ x - g θ (zz 0) = (x - zz 0) + (θ.1 * lam (x - zz 0)) • (v' - v) := by
      rw [hg, hg, map_sub, map_sub, map_sub]; module
    rw [e2]
    have h3 : |lam (x - zz 0)| ≤ ‖lam'‖ * ‖x - zz 0‖ := by
      simpa [lam', Real.norm_eq_abs] using lam'.le_opNorm (x - zz 0)
    calc ‖(x - zz 0) + (θ.1 * lam (x - zz 0)) • (v' - v)‖
        ≤ ‖x - zz 0‖ + ‖(θ.1 * lam (x - zz 0)) • (v' - v)‖ := norm_add_le _ _
      _ = ‖x - zz 0‖ + θ.1 * |lam (x - zz 0)| * ‖v' - v‖ := by
          rw [norm_smul, Real.norm_eq_abs, abs_mul, abs_of_nonneg θ.2.1]
      _ ≤ ‖x - zz 0‖ + 1 * (‖lam'‖ * ‖x - zz 0‖) * ‖v' - v‖ := by
          gcongr
          exact θ.2.2
      _ = C * ‖x - zz 0‖ := by rw [hC]; ring
      _ < C * ε := mul_lt_mul_of_pos_left hx (by positivity)
  have m0 : (s 0 i, t 0 i) ∈ L.dedges := by rw [hL]; exact ⟨i, rfl⟩
  have m1 : (s 1 i, t 1 i) ∈ L'.dedges := by rw [hL']; exact ⟨i, rfl⟩
  have rev : ∀ {f : unitInterval → E}, Straight f → Straight fun θ => f (unitInterval.symm θ) := by
    rintro f ⟨a, v, e⟩
    exact ⟨a + v, -v, fun θ => by
      show f (unitInterval.symm θ) = _
      rw [e, unitInterval.coe_symm_eq]; module⟩
  intro M P z hz z' hz'
  constructor
  · intro H
    exact (key s t hs ht h hL hL' M P (H.slide m0 hz (HostEquiv.mid _ _))).slide m1
      (HostEquiv.mid _ _) hz'
  · intro H
    have := key (fun θ => s (unitInterval.symm θ)) (fun θ => t (unitInterval.symm θ))
      (fun j => rev (hs j)) (fun j => rev (ht j)) (fun θ => h _) (L := L') (L' := L)
      (by simpa using hL') (by simpa using hL) M P
      (by simpa using H.slide m1 hz' (HostEquiv.mid _ _))
    simp only [unitInterval.symm_one] at this
    exact this.slide m0 (HostEquiv.mid _ _) hz

end QOU.MathlibExt.PL
