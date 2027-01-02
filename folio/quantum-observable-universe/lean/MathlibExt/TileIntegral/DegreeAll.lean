import MathlibExt.TileIntegral.DegreeWhole
import MathlibExt.TileIntegral.DegreeFrames

/-!
# Every solution of the equations of degree `k` comes from a representation of the link group

* `Plane.vertex_closed`: elements of any group on the arcs, whose product round each crossing is one, are quotients of elements at the regions.
* `Local.maps`: the maps of the four regions of a chain, with their strands.
* `solutions_from_representations`: **a good point that solves all equations which keep the colours is given by the leading minors of one linear map for
  each region, and across each strand the map changes by a map `1 + v x` that the strand keeps when it goes over.**
-/

set_option autoImplicit false

open Finset MathlibExt.Elimination

namespace MathlibExt.TileIntegral.Degree

/-! ## Elements of a group on the arcs -/

namespace Plane

variable {κ χ : Type*} [Fintype χ] [Fintype κ] [DecidableEq χ] [DecidableEq κ] {c : χ → Crossing κ} (P : Plane c) {G : Type*} [Group G]

/-- **Elements of a group on the arcs whose product round each crossing is one** are quotients of elements at the regions. -/
theorem vertex_closed (o : χ × Bool → G)
    (ho : ∀ x, o (x, false) * o (x, true) = o (P.next.symm (x, true)) * o (P.next.symm (x, false))) :
    ∃ z : κ → G, ∀ p, o p = (z (outt c p).1)⁻¹ * z (outt c p).2 := by
  rcases isEmpty_or_nonempty χ with h | h
  · exact ⟨fun _ => 1, fun p => h.elim p.1⟩
  have : Nonempty κ := Nonempty.map (fun x : χ => (c x).lft) inferInstance
  obtain ⟨z, hz⟩ := P.graph.trivial_of_ends o (by
    intro z e u he hu
    by_contra hcon
    push Not at hcon
    obtain ⟨loop, other⟩ := hcon
    let o' := P.graph.move o z
    have cl : o' (u, false) * o' (u, true) = o' (P.next.symm (u, true)) * o' (P.next.symm (u, false)) := by
      have h1 := ho u
      have hs : ∀ q, outt c (P.next.symm q) = inn c q := fun q => by rw [P.side, Equiv.apply_symm_apply]
      simp only [o', SphereGraph.move, graph, hs]
      simp only [outt, inn, ite_true, Bool.false_eq_true, ite_false]
      calc _ = z (c u).lft * (o (u, false) * o (u, true)) * (z (c u).rgt)⁻¹ := by group
        _ = _ := by rw [h1]; group
    have triv : ∀ q : χ × Bool, (q.1 = u ∨ (P.next q).1 = u) → q ≠ e → o' q = 1 := fun q hq hne => by
      by_contra h; exact hq.elim (other q hne h).1 (other q hne h).2
    have p1 : ∀ b, (P.next (P.next.symm (u, b))).1 = u := fun b => by rw [Equiv.apply_symm_apply]
    have nl : ∀ b b', (u, b) = e → P.next.symm (u, b') ≠ e := fun b b' h h' => loop (by
      change e.1 = (P.next e).1
      rw [← h', Equiv.apply_symm_apply, h', ← h])
    have ne : P.next.symm (u, true) ≠ P.next.symm (u, false) := fun h => by simpa using P.next.symm.injective h
    refine he (show o' e = 1 from ?_)
    rcases hu with hu | hu
    · obtain ⟨x, b⟩ := e
      obtain rfl : x = u := hu
      rw [triv _ (.inr (p1 true)) (nl b true rfl), triv _ (.inr (p1 false)) (nl b false rfl)] at cl
      cases b
      · simpa [triv (x, true) (.inl rfl) (by simp)] using cl
      · simpa [triv (x, false) (.inl rfl) (by simp)] using cl
    · obtain ⟨b, rfl⟩ : ∃ b, e = P.next.symm (u, b) := ⟨(P.next e).2, by rw [Equiv.eq_symm_apply]; exact Prod.ext hu rfl⟩
      rw [triv (u, true) (.inl rfl) fun h => nl _ _ h rfl, triv (u, false) (.inl rfl) fun h => nl _ _ h rfl] at cl
      cases b
      · rw [triv _ (.inr (p1 true)) ne] at cl; simpa using cl.symm
      · rw [triv _ (.inr (p1 false)) ne.symm] at cl; simpa using cl.symm)
  refine ⟨z, fun p => ?_⟩
  have h1 : z (outt c p).1 * o p * (z (outt c p).2)⁻¹ = 1 := hz p
  rw [mul_inv_eq_one] at h1
  rw [← h1, inv_mul_cancel_left]

end Plane

/-! ## The maps at one crossing -/

variable {R : Type*} [CommRing R] {k : ℕ}

theorem ofEnd_blk (f : ℕ → ℕ → R) {i j : ℕ} (hi : i < k) (hj : j < k) : ofEnd (blk f k) i j = f i j := by
  simp [ofEnd, hi, hj, blk_apply, Pi.single_apply]

theorem lead_blk (f : ℕ → ℕ → R) {a : ℕ} (ha : a ≤ k) : lead (ofEnd (blk f k)) a = lead f a := by
  rw [lead_eq_det, lead_eq_det, blk_congr fun i hi j hj => ofEnd_blk f (by omega) (by omega)]

theorem ofDual_dot (x : ℕ → R) {j : ℕ} (hj : j < k) : ofDual (dot k x) j = x j := by
  simp [ofDual, ofVec, hj, dot_apply, Pi.single_apply]

theorem rowc_blk (f : ℕ → ℕ → R) (x : ℕ → R) {a : ℕ} (ha : a < k) : rowc (ofEnd (blk f k)) (ofDual (dot k x)) a = rowc f x a := by
  rw [rowc, rowc, lead_eq_det, lead_eq_det]
  refine congrArg _ (blk_congr fun i hi j hj => ?_)
  rw [ofDual_dot x (by omega), ofEnd_blk f (by omega) (by omega)]

/-- The vector of a strand. -/
noncomputable def svec (k : ℕ) (f : ℕ → ℕ → R) (y : ℕ → R) : Fin k → R := Ring.inverse (blk f k) (cut k y)

theorem blk_strand {f : ℕ → ℕ → R} (hf : IsUnit (lead f k)) (x y : ℕ → R) : blk (plus f x y) k = blk f k * transv (svec k f y) (dot k x) := by
  refine LinearMap.ext fun s => ?_
  rw [blk_plus, transv_apply, svec, solve hf]

theorem strand_blk {f : ℕ → ℕ → R} (hf : ∀ a ≤ k, IsUnit (lead f a)) (x y : ℕ → R) {X : ℕ → R} (hX : ∀ a < k, lead f a * cov f x a = X a) :
    Strand (blk f k) (blk (plus f x y) k) X :=
  ⟨_, _, blk_strand (hf k le_rfl) x y, fun a ha => by rw [rowc_blk f x ha, ← hX a ha, rowc, lead_mul_cov x (hf a ha.le)]⟩

/-- **The maps of the four regions at a crossing**, with their strands. -/
structure Corners (k : ℕ) (R : Type*) [CommRing R] where
  /-- The map of the region on the left. -/
  gl : Module.End R (Fin k → R)
  /-- The map of the region below. -/
  gb : Module.End R (Fin k → R)
  /-- The map of the region on the right. -/
  gr : Module.End R (Fin k → R)
  /-- The map of the region above. -/
  gt : Module.End R (Fin k → R)

/-- The maps of a chain. -/
def Local.maps (L : Local R k) (h0 : L.μ 0 * L.κ 0 = 0) : Corners k R :=
  ⟨blk (L.toMatrices h0).g k, blk (L.toMatrices h0).gb k, blk (L.toMatrices h0).gr k, blk (L.toMatrices h0).gt k⟩

/-- The Wirtinger relation at a crossing: the strand that goes over acts by the same map `1 + v x` on both sides. -/
def Wirt (s : ℤˣ) (gl gb gr gt : Module.End R (Fin k → R)) : Prop :=
  ∃ (v u : Fin k → R) (x y : Module.Dual R (Fin k → R)), gb = gl * transv v x ∧ gt = gl * transv u y ∧
    (s = 1 → gr = gt * transv v x) ∧ (s = -1 → gr = gb * transv u y)

section Maps

variable (L : Local R k) (h0 : L.μ 0 * L.κ 0 = 0) (n : L.Normal)
include n

theorem Local.maps_strands : Strand (L.maps h0).gl (L.maps h0).gb (fun a => L.lb a) ∧ Strand (L.maps h0).gl (L.maps h0).gt (fun a => L.lt a) ∧
    Strand (L.maps h0).gb (L.maps h0).gr (fun a => L.br a) ∧ Strand (L.maps h0).gt (L.maps h0).gr (fun a => L.tr a) := by
  have ub : ∀ a ≤ k, IsUnit (lead (L.toMatrices h0).gb a) := fun a ha => by rw [L.lead_gb h0 n ha]; exact Units.isUnit _
  have ut : ∀ a ≤ k, IsUnit (lead (L.toMatrices h0).gt a) := fun a ha => by rw [L.lead_gt h0 n ha]; exact Units.isUnit _
  refine ⟨strand_blk (fun a _ => L.isUnit_g h0 n a) _ _ fun a _ => (L.cov_left h0 n a).1, strand_blk (fun a _ => L.isUnit_g h0 n a) _ _ fun a _ => (L.cov_left h0 n a).2,
    strand_blk ub _ _ fun a ha => L.cov_br h0 n ha, ?_⟩
  have e : (L.toMatrices h0).gr = plus (L.toMatrices h0).gt ((L.toMatrices h0).ξ + (L.toMatrices h0).c • (L.toMatrices h0).η)
      ((L.toMatrices h0).p + (L.toMatrices h0).d • (L.toMatrices h0).m) := by
    ext i j
    simp only [Matrices.gr, Matrices.gb, Matrices.gt, plus, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    linear_combination ((L.toMatrices h0).p i * (L.toMatrices h0).ξ j - (L.toMatrices h0).m i * (L.toMatrices h0).η j) * (L.toMatrices h0).cd
  have := strand_blk ut ((L.toMatrices h0).ξ + (L.toMatrices h0).c • (L.toMatrices h0).η)
    ((L.toMatrices h0).p + (L.toMatrices h0).d • (L.toMatrices h0).m) fun a ha => L.cov_tr h0 n ha
  rwa [← e] at this

theorem Local.maps_wirt (s : ℤˣ) (hp : s = 1 → L.μ 0 = 0 ∧ L.κ k = 0) (hn : s = -1 → L.μ k = 0 ∧ L.κ 0 = 0) :
    Wirt s (L.maps h0).gl (L.maps h0).gb (L.maps h0).gr (L.maps h0).gt := by
  have hu := L.isUnit_g h0 n k
  refine ⟨_, _, _, _, blk_strand hu _ _, blk_strand hu _ _, fun hs => ?_, fun hs => ?_⟩
  · obtain ⟨h1, h2⟩ := hp hs
    have hc : (L.toMatrices h0).c = 0 := by simp [Local.toMatrices, h1]
    have hd : (L.toMatrices h0).d = dot k (L.toMatrices h0).η (svec k (L.toMatrices h0).g (L.toMatrices h0).p) := by
      have := L.κ_eq h0 n le_rfl
      rw [Matrices.κ, L.lead_g h0 n, h2] at this
      exact sub_eq_zero.1 (ucancel (L.l k) (this.trans (mul_zero _).symm))
    refine LinearMap.ext fun w => ?_
    rw [transv_apply]
    change blk (plus (plus _ _ _) _ _) k w = blk (plus _ _ _) k w + _ • blk (plus _ _ _) k _
    simp only [blk_plus, hc]
    rw [svec, solve hu, ← svec, ← hd]
    ext i
    simp only [dot_apply, cut, Pi.add_apply, Pi.smul_apply, smul_eq_mul, zero_mul, add_zero, add_mul, sum_add_distrib, mul_assoc, ← mul_sum]; ring
  · obtain ⟨h1, h2⟩ := hn hs
    have hd : (L.toMatrices h0).d = 0 := by simp [Local.toMatrices, h2]
    have hc : (L.toMatrices h0).c = dot k (L.toMatrices h0).ξ (svec k (L.toMatrices h0).g (L.toMatrices h0).m) := by
      have := L.μ_eq h0 n le_rfl
      rw [Matrices.μ, L.lead_g h0 n, h1] at this
      exact (sub_eq_zero.1 (ucancel (L.l k) (this.trans (mul_zero _).symm))).symm
    refine LinearMap.ext fun w => ?_
    rw [transv_apply]
    change blk (plus (plus _ _ _) _ _) k w = blk (plus _ _ _) k w + _ • blk (plus _ _ _) k _
    simp only [blk_plus, hd]
    rw [svec, solve hu, ← svec, ← hc]
    ext i
    simp only [dot_apply, cut, Pi.add_apply, Pi.smul_apply, smul_eq_mul, zero_mul, add_zero]

end Maps

theorem Wirt.act {s : ℤˣ} {gl gb gr gt : Module.End R (Fin k → R)} (w : Wirt s gl gb gr gt) (h : frames R k) :
    Wirt s (act h gl) (act h gb) (act h gr) (act h gt) := by
  obtain ⟨v, u, x, y, rfl, rfl, h1, h2⟩ := w
  exact ⟨_, _, _, _, act_transv h gl v x, act_transv h gl u y, fun hs => by rw [h1 hs, act_transv], fun hs => by rw [h2 hs, act_transv]⟩

/-! ## All solutions -/

section All

variable {κ χ : Type*} {c : χ → Crossing κ} {z : States k c (Additive Rˣ)}

/-- The coordinates of a strand are known up to a unit. -/
theorem Strand.unscale {g g' : Module.End R (Fin k → R)} {X Y : ℕ → R} (s : Strand g g' X)
    (hg : ∀ a ≤ k, IsUnit (lead (ofEnd g) a)) (ζ : Rˣ) (h : ∀ a < k, X a = ζ * Y a) : Strand g g' Y := by
  obtain ⟨v, x, rfl, hx⟩ := s
  refine ⟨(ζ : R) • v, ((ζ⁻¹ : Rˣ) : R) • x, LinearMap.ext fun w => ?_, fun a ha => ?_⟩
  · rw [transv_apply, transv_apply, map_smul, LinearMap.smul_apply, smul_smul, smul_eq_mul, mul_right_comm, Units.inv_mul, one_mul]
  · have h1 := hx a ha
    rw [rowc, ← lead_mul_cov _ (hg a ha.le), h a ha] at h1
    rw [rowc, ← lead_mul_cov _ (hg a ha.le), ofDual_smul, cov_smul_left, mul_left_comm, h1, ← mul_assoc, Units.inv_mul, one_mul]

/-- **The data at each crossing of a solution.** -/
theorem corners_of_cell {x : χ} {e : Cell R k} (he : Fits z x e) : ∃ C : Corners k R,
    ((∀ a ≤ k, lead (ofEnd C.gl) a = units (z.1.1 (c x).lft) a) ∧ (∀ a ≤ k, lead (ofEnd C.gb) a = units (z.1.1 (c x).bot) a) ∧
      (∀ a ≤ k, lead (ofEnd C.gr) a = units (z.1.1 (c x).rgt) a) ∧ (∀ a ≤ k, lead (ofEnd C.gt) a = units (z.1.1 (c x).top) a)) ∧
    (Strand C.gl C.gb (fun a => e.lb (lab k (c x) a)) ∧ Strand C.gl C.gt (fun a => e.lt (lab k (c x) a)) ∧
      Strand C.gb C.gr (fun a => e.br (lab k (c x) a)) ∧ Strand C.gt C.gr (fun a => e.tr (lab k (c x) a))) ∧
    Wirt (c x).s C.gl C.gb C.gr C.gt := by
  let L := e.toLocal
  have fin : ∀ (L : Local R k) (h0 : L.μ 0 * L.κ 0 = 0), L.Normal → (∀ a ≤ k, lead (ofEnd (L.maps h0).gl) a = L.l a) ∧
      (∀ a ≤ k, lead (ofEnd (L.maps h0).gb) a = L.b a) ∧ (∀ a ≤ k, lead (ofEnd (L.maps h0).gr) a = L.r a) ∧
      (∀ a ≤ k, lead (ofEnd (L.maps h0).gt) a = L.t a) := fun L h0 n =>
    ⟨fun a ha => (lead_blk _ ha).trans (L.lead_g h0 n), fun a ha => (lead_blk _ ha).trans (L.lead_gb h0 n ha),
      fun a ha => (lead_blk _ ha).trans (L.lead_gr h0 n ha), fun a ha => (lead_blk _ ha).trans (L.lead_gt h0 n ha)⟩
  rcases Int.units_eq_one_or (c x).s with hs | hs
  · have hf : ∀ a, flip k (c x) a = a := fun a => by simp [flip, hs]
    have hl : ∀ a, lab k (c x) a = a := fun a => by simp [lab, hs]
    have h0 : L.μ 0 * L.κ 0 = 0 := by rw [show L.μ 0 = 0 from e.mu_zero, zero_mul]
    have n : L.Normal := ⟨(congrFun he.l 0).trans (by rw [hf, units_zero]), (congrFun he.b 0).trans (by rw [hf, units_zero]),
      (congrFun he.t 0).trans (by rw [hf, units_zero])⟩
    obtain ⟨f1, f2, f3, f4⟩ := fin L h0 n
    obtain ⟨s1, s2, s3, s4⟩ := L.maps_strands h0 n
    simp only [hl]
    refine ⟨L.maps h0, ⟨fun a ha => (f1 a ha).trans ?_, fun a ha => (f2 a ha).trans ?_, fun a ha => (f3 a ha).trans ?_, fun a ha => (f4 a ha).trans ?_⟩,
      ⟨s1, s2, s3.unscale (fun a ha => by rw [f2 a ha]; exact Units.isUnit _) _ fun _ _ => Units.val_mul _ _, s4.unscale (fun a ha => by rw [f4 a ha]; exact Units.isUnit _) _ fun _ _ => Units.val_mul _ _⟩, L.maps_wirt h0 n _ (fun _ => ⟨e.mu_zero, e.ka_end⟩) fun h => absurd (hs.symm.trans h) (by decide)⟩
    · change (e.l a : R) = _; rw [he.l]; simp only [hf]
    · change (e.b a : R) = _; rw [he.b]; simp only [hf]
    · change (e.r a : R) = _; rw [he.r]; simp only [hf]
    · change (e.t a : R) = _; rw [he.t]; simp only [hf]
  · have h3 : ¬ ((-1 : ℤˣ) = 1) := by decide
    have hf : ∀ a ≤ k, flip k (c x) (k - a) = a := fun a ha => by simp only [flip, hs, h3, ite_false]; omega
    have hl : ∀ a, lab k (c x) a = k - 1 - a := fun a => by simp [lab, hs, h3]
    have h0 : L.reverse.μ 0 * L.reverse.κ 0 = 0 := by
      rw [show L.reverse.κ 0 = 0 from e.ka_end, mul_zero]
    have h4 : flip k (c x) k = 0 := by simp [flip, hs, h3]
    have n : L.reverse.Normal := ⟨(congrFun he.l (k - 0)).trans (by rw [Nat.sub_zero, h4, units_zero]),
      (congrFun he.b (k - 0)).trans (by rw [Nat.sub_zero, h4, units_zero]), (congrFun he.t (k - 0)).trans (by rw [Nat.sub_zero, h4, units_zero])⟩
    obtain ⟨f1, f2, f3, f4⟩ := fin L.reverse h0 n
    obtain ⟨s1, s2, s3, s4⟩ := L.reverse.maps_strands h0 n
    simp only [hl]
    refine ⟨L.reverse.maps h0, ⟨fun a ha => (f1 a ha).trans ?_, fun a ha => (f2 a ha).trans ?_, fun a ha => (f3 a ha).trans ?_, fun a ha => (f4 a ha).trans ?_⟩,
      ⟨s1, s2, s3.unscale (fun a ha => by rw [f2 a ha]; exact Units.isUnit _) _ fun _ _ => Units.val_mul _ _, s4.unscale (fun a ha => by rw [f4 a ha]; exact Units.isUnit _) _ fun _ _ => Units.val_mul _ _⟩, L.reverse.maps_wirt h0 n _ (fun h => absurd (hs.symm.trans h) (by decide)) fun _ => ⟨?_, e.ka_end⟩⟩
    · change (e.l (k - a) : R) = _; rw [he.l]; simp only [hf a ha]
    · change (e.b (k - a) : R) = _; rw [he.b]; simp only [hf a ha]
    · change (e.r (k - a) : R) = _; rw [he.r]; simp only [hf a ha]
    · change (e.t (k - a) : R) = _; rw [he.t]; simp only [hf a ha]
    · change e.mu (k - k) = 0; rw [Nat.sub_self]; exact e.mu_zero

/-- Two strands with the same leading minors and proportional coordinates have the same change between the frames of their two regions. -/
theorem frame_step {D D' : ℕ → Rˣ} (h0 : D 0 = 1) {g g' f f' : Module.End R (Fin k → R)} {X Y : ℕ → Rˣ} {ζ : Rˣ}
    (hX : ∀ a < k, X a = ζ * Y a) (s : Strand g g' fun a => X a) (t : Strand f f' fun a => Y a) {p p' q q' : frames R k}
    (e1 : act p g = dg D) (e2 : act p' g' = dg D') (e3 : act q f = dg D) (e4 : act q' f' = dg D')
    (l1 : ∀ a ≤ k, lead (ofEnd g') a = D' a) (l2 : ∀ a ≤ k, lead (ofEnd f') a = D' a) : p * p'⁻¹ = q * q'⁻¹ := by
  have s1 := s.act p
  have t1 := t.act q
  rw [e1] at s1
  rw [e3] at t1
  have s2 : Strand (dg D) (act p g') fun a => ζ * Y a := by
    obtain ⟨v, x, h, hx⟩ := s1
    exact ⟨v, x, h, fun a ha => (hx a ha).trans (by simp only [hX a ha, Units.val_mul])⟩
  have key : act q f' = act p g' := strand_unique t1 s2 h0 fun a ha => by rw [lead_act _ _ ha, lead_act _ _ ha, l1 a ha, l2 a ha]
  have h1 : act (p' * p⁻¹) (act p g') = dg D' := by rw [← act_mul, inv_mul_cancel_right, e2]
  have h2 : act (q' * q⁻¹) (act p g') = dg D' := by rw [← key, ← act_mul, inv_mul_cancel_right, e4]
  have := congrArg (·⁻¹) (frame_unique h1 h2)
  simpa using this

/-- **Every solution comes from a representation of the link group by pseudo-reflections.** Take a connected diagram with two more regions than
crossings, over any commutative ring, and a good point that solves the equations of all shifts that keep the colours. Then there is a linear map for
each region whose leading minors are the units of the region, and whose determinant is the product of its states. At each crossing the map below is the map on
the left times a map `1 + v x`, the map above is the map on the left times another one, and the strand that goes over acts by the same map before and after the
crossing. -/
theorem solutions_from_representations [Fintype χ] [Fintype κ] [DecidableEq χ] [DecidableEq κ] (P : Plane c) (h : GoodPoint z)
    (hp : ∀ m, KeepsColours m → DegreePeak h m) :
    ∃ g : κ → Module.End R (Fin k → R), (∀ u, LinearMap.det (g u) = (∏ a ∈ range k, (z.1.1 u a).toMul : Rˣ) ∧ ∀ a ≤ k, lead (ofEnd (g u)) a = units (z.1.1 u) a) ∧
      ∀ x, Wirt (c x).s (g (c x).lft) (g (c x).bot) (g (c x).rgt) (g (c x).top) := by
  obtain ⟨e, he, arc'⟩ := (all_solutions P h).1 hp
  choose C lead' strand wirt using fun x => corners_of_cell (he x)
  choose hl el using fun x => exists_frame (lead' x).1
  choose hb eb using fun x => exists_frame (lead' x).2.1
  choose hr er using fun x => exists_frame (lead' x).2.2.1
  choose ht et using fun x => exists_frame (lead' x).2.2.2
  have u0 : ∀ u, units (z.1.1 u) 0 = 1 := fun u => by simp [units]
  let o : χ × Bool → frames R k := fun p => if p.2 then ht p.1 * (hr p.1)⁻¹ else hl p.1 * (ht p.1)⁻¹
  let o' : χ × Bool → frames R k := fun p => if p.2 then hl p.1 * (hb p.1)⁻¹ else hb p.1 * (hr p.1)⁻¹
  have oo : ∀ p, o p = o' (P.next p) := fun p => by
    obtain ⟨ζ, hζ⟩ := arc' p
    have hside := P.side p
    generalize P.next p = q at hζ hside
    obtain ⟨x, s⟩ := p
    obtain ⟨y, t⟩ := q
    cases s <;> cases t <;> simp only [outt, inn, ite_true, Bool.false_eq_true, ite_false, Prod.mk.injEq] at hside <;> obtain ⟨a1, a2⟩ := hside <;>
      simp only [o, o', ite_true, Bool.false_eq_true, ite_false]
    · exact frame_step (u0 (c x).lft) hζ (strand x).2.1 (strand y).2.2.1 (el x) (et x) (a1 ▸ eb y) (a2 ▸ er y) (lead' x).2.2.2 (a2 ▸ (lead' y).2.2.1)
    · exact frame_step (u0 (c x).lft) hζ (strand x).2.1 (strand y).1 (el x) (et x) (a1 ▸ el y) (a2 ▸ eb y) (lead' x).2.2.2 (a2 ▸ (lead' y).2.1)
    · exact frame_step (u0 (c x).top) hζ (strand x).2.2.2 (strand y).2.2.1 (et x) (er x) (a1 ▸ eb y) (a2 ▸ er y) (lead' x).2.2.1 (a2 ▸ (lead' y).2.2.1)
    · exact frame_step (u0 (c x).top) hζ (strand x).2.2.2 (strand y).1 (et x) (er x) (a1 ▸ el y) (a2 ▸ eb y) (lead' x).2.2.1 (a2 ▸ (lead' y).2.1)
  obtain ⟨w, hw⟩ := P.vertex_closed o fun x => by
    rw [oo (P.next.symm _), oo (P.next.symm _), Equiv.apply_symm_apply, Equiv.apply_symm_apply]
    simp [o, o', mul_assoc]
  have all : ∀ x, w (c x).top * ht x = w (c x).rgt * hr x ∧ w (c x).lft * hl x = w (c x).top * ht x ∧ w (c x).lft * hl x = w (c x).bot * hb x := fun x => by
    have sw : ∀ a b p q : frames R k, p * q⁻¹ = a⁻¹ * b → a * p = b * q := fun a b p q h => by
      rw [mul_inv_eq_iff_eq_mul] at h; rw [h]; group
    have h1 := hw (x, true)
    have h2 := hw (x, false)
    have h3 := hw (P.next.symm (x, true))
    rw [oo, P.side, Equiv.apply_symm_apply] at h3
    simp only [o, o', outt, inn, ite_true, Bool.false_eq_true, ite_false] at h1 h2 h3
    exact ⟨sw _ _ _ _ h1, sw _ _ _ _ h2, sw _ _ _ _ h3⟩
  refine ⟨fun u => act (w u) (dg (units (z.1.1 u))), fun u => ?_, fun x => ?_⟩
  · have hm : ∀ a ≤ k, lead (ofEnd (act (w u) (dg (units (z.1.1 u))))) a = units (z.1.1 u) a := fun a ha => by rw [lead_act _ _ ha, lead_dg (u0 u) ha]
    exact ⟨by rw [← lead_ofEnd, hm k le_rfl]; rfl, hm⟩
  · obtain ⟨a1, a2, a3⟩ := all x
    have := (wirt x).act (w (c x).lft * hl x)
    have b1 : act (w (c x).lft * hl x) (C x).gl = act (w (c x).lft) (dg (units (z.1.1 (c x).lft))) := by rw [act_mul, el]
    have b2 : act (w (c x).lft * hl x) (C x).gb = act (w (c x).bot) (dg (units (z.1.1 (c x).bot))) := by rw [a3, act_mul, eb]
    have b3 : act (w (c x).lft * hl x) (C x).gr = act (w (c x).rgt) (dg (units (z.1.1 (c x).rgt))) := by rw [a2, a1, act_mul, er]
    have b4 : act (w (c x).lft * hl x) (C x).gt = act (w (c x).top) (dg (units (z.1.1 (c x).top))) := by rw [a2, act_mul, et]
    rwa [b1, b2, b3, b4] at this

end All

end MathlibExt.TileIntegral.Degree
