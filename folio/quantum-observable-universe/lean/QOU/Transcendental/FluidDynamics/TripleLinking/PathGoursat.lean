import QOU.Transcendental.FluidDynamics.TripleLinking.PathHom
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Goursat's argument for additive functions of paths

Let `U` be an open subset of a real normed space `V`, such that the points `m` that see a given finite subset of `U` along segments in `U` are dense.
This holds for the complement of a curve in a space of dimension three or more. If an additive function of paths in `U` vanishes on all loops in
small balls of `V`, then it vanishes on all loops (`PathHom.eq_zero_of_local`). The proof halves a triangle, as in Goursat's proof of Cauchy's
theorem.

-- Ref: E. Goursat, *Sur la définition générale des fonctions analytiques, d'après Cauchy*, Trans. AMS 1 (1900), 14–16.
-/

set_option autoImplicit false

open Set Topology Filter

namespace QOU.TripleLinking

namespace PathHom

variable {V A : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [AddCommGroup A] {U : Set V} (F : PathHom U A)

/-- The path along a segment. -/
noncomputable def segP {a b : U} (h : segment ℝ (a : V) b ⊆ U) : Path a b where
  toFun t := ⟨AffineMap.lineMap (a : V) (b : V) (t : ℝ), h (by rw [segment_eq_image_lineMap]; exact ⟨t, t.2, rfl⟩)⟩
  continuous_toFun := (AffineMap.lineMap_continuous.comp continuous_subtype_val).subtype_mk _
  source' := Subtype.ext (by simp)
  target' := Subtype.ext (by simp)

lemma segP_mem {a b : U} (h : segment ℝ (a : V) b ⊆ U) (t : unitInterval) : (segP h t : V) ∈ segment ℝ (a : V) b := by
  rw [segment_eq_image_lineMap]; exact ⟨t, t.2, rfl⟩

/-- The value on a segment, and `0` if the segment does not lie in `U`. -/
noncomputable def sg (a b : U) : A := ∑ᶠ h : segment ℝ (a : V) b ⊆ U, F.val (segP h)

variable {F}

lemma sg_eq {a b : U} (h : segment ℝ (a : V) b ⊆ U) : F.sg a b = F.val (segP h) :=
  letI : Unique (segment ℝ (a : V) b ⊆ U) := ⟨⟨h⟩, fun _ => rfl⟩
  finsum_unique _

lemma sg_zero {a b : U} (h : ¬ segment ℝ (a : V) b ⊆ U) : F.sg a b = 0 :=
  haveI := isEmpty_Prop.2 h
  finsum_of_isEmpty _

lemma sg_symm (a b : U) : F.sg b a = -F.sg a b := by
  by_cases h : segment ℝ (a : V) b ⊆ U
  · have h' : segment ℝ (b : V) a ⊆ U := by rwa [segment_symm]
    rw [sg_eq h, sg_eq h', ← F.symm]
    refine F.congr fun t => Subtype.ext ?_
    show AffineMap.lineMap (b : V) (a : V) (t : ℝ) = AffineMap.lineMap (a : V) (b : V) (1 - (t : ℝ))
    rw [AffineMap.lineMap_apply_one_sub]
  · have h' : ¬ segment ℝ (b : V) a ⊆ U := by rwa [segment_symm]
    rw [sg_zero h, sg_zero h', neg_zero]

/-- A path in a convex subset of `U` has the value of the segment. -/
lemma val_eq_sg {C : Set V} (hC : Convex ℝ C) (hU : C ⊆ U) {a b : U} (γ : Path a b) (h : ∀ t, (γ t : V) ∈ C) : F.val γ = F.sg a b := by
  have ha : (a : V) ∈ C := by simpa using h 0
  have hb : (b : V) ∈ C := by simpa using h 1
  have hs := hC.segment_subset ha hb
  rw [sg_eq (hs.trans hU)]
  exact F.eq_of_convex hC hU _ _ h fun t => hs (segP_mem _ t)

/-- The boundary of a triangle. -/
noncomputable def tri (F : PathHom U A) (a b c : U) : A := F.sg a b + F.sg b c + F.sg c a

/-- The sides of a triangle lie in `U`. -/
def Sides (a b c : U) : Prop := segment ℝ (a : V) b ⊆ U ∧ segment ℝ (b : V) c ⊆ U ∧ segment ℝ (c : V) a ⊆ U

lemma tri_val {a b c : U} (h : Sides a b c) : F.tri a b c = F.val (((segP h.1).trans (segP h.2.1)).trans (segP h.2.2)) := by
  rw [F.trans, F.trans, tri, sg_eq h.1, sg_eq h.2.1, sg_eq h.2.2]

lemma triP_mem {a b c : U} (h : Sides a b c) {C : Set V} (hC : Convex ℝ C) (ha : (a : V) ∈ C) (hb : (b : V) ∈ C) (hc : (c : V) ∈ C) (t : unitInterval) :
    ((((segP h.1).trans (segP h.2.1)).trans (segP h.2.2)) t : V) ∈ C := by
  have : ∀ {x y : U} (hxy : segment ℝ (x : V) y ⊆ U), (x : V) ∈ C → (y : V) ∈ C → range (segP hxy) ⊆ Subtype.val ⁻¹' C := by
    rintro x y hxy hx hy _ ⟨t, rfl⟩; exact hC.segment_subset hx hy (segP_mem _ t)
  have key : range (((segP h.1).trans (segP h.2.1)).trans (segP h.2.2)) ⊆ Subtype.val ⁻¹' C := by
    rw [Path.trans_range, Path.trans_range]
    exact union_subset (union_subset (this _ ha hb) (this _ hb hc)) (this _ hc ha)
  exact key ⟨t, rfl⟩

lemma tri_convex {C : Set V} (hC : Convex ℝ C) (hU : C ⊆ U) {a b c : U} (ha : (a : V) ∈ C) (hb : (b : V) ∈ C) (hc : (c : V) ∈ C) : F.tri a b c = 0 := by
  have h : Sides a b c := ⟨(hC.segment_subset ha hb).trans hU, (hC.segment_subset hb hc).trans hU, (hC.segment_subset hc ha).trans hU⟩
  rw [tri_val h, F.eq_of_convex hC hU _ (Path.refl a) (triP_mem h hC ha hb hc) fun _ => ha, F.refl]

/-- The points that see the points of `s` along segments in `U`. -/
def Sees (U s : Set V) : Set V := {m | ∀ a ∈ s, segment ℝ a m ⊆ U}

/-- `U` is in general position: finite subsets are seen by a dense set of points. -/
def Generic (U : Set V) : Prop := ∀ s : Set V, s.Finite → s ⊆ U → Dense (Sees U s)

/-- Near the midpoint of a segment in `U` there is a point that sees a given finite set and splits the segment. -/
lemma exists_split (hU : IsOpen U) (gen : Generic U) {a b : U} (h : segment ℝ (a : V) b ⊆ U) {s : Set V} (fs : s.Finite) (hs : s ⊆ U) {η : ℝ} (hη : 0 < η) :
    ∃ m : U, (∀ x ∈ s, segment ℝ x (m : V) ⊆ U) ∧ segment ℝ (a : V) m ⊆ U ∧ segment ℝ (m : V) b ⊆ U ∧
      ‖(m : V) - (2 : ℝ)⁻¹ • ((a : V) + b)‖ ≤ η ∧ ∀ F : PathHom U A, F.sg a b = F.sg a m + F.sg m b := by
  have cs : IsCompact (segment ℝ (a : V) b) := by
    rw [segment_eq_image_lineMap]; exact isCompact_Icc.image AffineMap.lineMap_continuous
  obtain ⟨δ, hδ, hd⟩ := cs.exists_cthickening_subset_open hU h
  have cv : Convex ℝ (Metric.cthickening δ (segment ℝ (a : V) b)) := (convex_segment _ _).cthickening δ
  obtain ⟨m, hm, hb⟩ := (gen (insert (a : V) (insert (b : V) s)) ((fs.insert _).insert _) (by
    intro x hx
    simp only [mem_insert_iff] at hx
    rcases hx with rfl | rfl | hx
    exacts [a.2, b.2, hs hx])).exists_dist_lt ((2 : ℝ)⁻¹ • ((a : V) + b)) (lt_min hδ hη)
  have mids : (2 : ℝ)⁻¹ • ((a : V) + b) ∈ segment ℝ (a : V) b :=
    ⟨2⁻¹, 2⁻¹, by norm_num, by norm_num, by norm_num, by rw [smul_add]⟩
  have mC : m ∈ Metric.cthickening δ (segment ℝ (a : V) b) :=
    Metric.mem_cthickening_of_dist_le _ _ _ _ mids (by rw [dist_comm]; exact (hb.trans_le (min_le_left _ _)).le)
  have sC := Metric.self_subset_cthickening (δ := δ) (segment ℝ (a : V) b)
  have ha' := sC (left_mem_segment ℝ (a : V) b)
  have hb' := sC (right_mem_segment ℝ (a : V) b)
  refine ⟨⟨m, hd mC⟩, fun x hx => hm x (by simp [hx]), hm _ (by simp), by rw [segment_symm]; exact hm _ (by simp), ?_, fun F => ?_⟩
  · rw [← dist_eq_norm, dist_comm]; exact (hb.trans_le (min_le_right _ _)).le
  · have := tri_convex (F := F) cv hd (a := a) (b := ⟨m, hd mC⟩) (c := b) ha' mC hb'
    rw [tri, sg_symm a b] at this
    exact (sub_eq_zero.1 (by rw [sub_eq_add_neg]; exact this)).symm

/-- `d` bounds the sides. -/
def Small (d : ℝ) (a b c : U) : Prop := ‖(a : V) - b‖ ≤ d ∧ ‖(b : V) - c‖ ≤ d ∧ ‖(c : V) - a‖ ≤ d

/-- **One step of the subdivision.** -/
lemma tri_step (hU : IsOpen U) (gen : Generic U) {a b c : U} (h : Sides a b c) {d : ℝ} (hd : 0 < d) (hs : Small d a b c) (hF : F.tri a b c ≠ 0) :
    ∃ a' b' c' : U, Sides a' b' c' ∧ Small (3 / 4 * d) a' b' c' ∧ F.tri a' b' c' ≠ 0 ∧ ‖(a' : V) - a‖ ≤ d := by
  have hη : 0 < d / 8 := by positivity
  obtain ⟨p, p1, p2, p3, p4, p5⟩ := exists_split (A := A) hU gen h.1 (s := {(c : V)}) (toFinite _) (by simp) hη
  obtain ⟨q, q1, q2, q3, q4, q5⟩ := exists_split (A := A) hU gen h.2.1 (s := {(p : V)}) (toFinite _) (by simp) hη
  obtain ⟨r, r1, r2, r3, r4, r5⟩ := exists_split (A := A) hU gen h.2.2 (s := {(p : V), (q : V)}) (toFinite _) (by simp [insert_subset_iff]) hη
  have pq := q1 p (by simp)
  have pr := r1 p (by simp)
  have qr := r1 q (by simp)
  have e : F.tri a b c = F.tri a p r + F.tri p b q + F.tri r q c + F.tri p q r := by
    simp only [tri, p5 F, q5 F, r5 F, sg_symm p r, sg_symm q r, sg_symm p q]; abel
  obtain ⟨s1, s2, s3⟩ := hs
  have n1 : ∀ {u v w x y : V}, ‖v - (2 : ℝ)⁻¹ • (u + w)‖ ≤ d / 8 → ‖x - (2 : ℝ)⁻¹ • (w + y)‖ ≤ d / 8 → ‖y - u‖ ≤ d → ‖v - x‖ ≤ 3 / 4 * d :=
      fun {u v w x y} h1 h2 h3 => by
    have : v - x = (v - (2 : ℝ)⁻¹ • (u + w)) - (x - (2 : ℝ)⁻¹ • (w + y)) - (2 : ℝ)⁻¹ • (y - u) := by module
    rw [this]
    refine (norm_sub_le _ _).trans ?_
    have := norm_sub_le (v - (2 : ℝ)⁻¹ • (u + w)) (x - (2 : ℝ)⁻¹ • (w + y))
    rw [norm_smul, Real.norm_of_nonneg (by norm_num : (0 : ℝ) ≤ 2⁻¹)]
    linarith
  have n2 : ∀ {u v w : V}, ‖v - (2 : ℝ)⁻¹ • (u + w)‖ ≤ d / 8 → ‖u - w‖ ≤ d → ‖u - v‖ ≤ 3 / 4 * d ∧ ‖v - w‖ ≤ 3 / 4 * d := fun {u v w} h1 h2 => by
    have e1 : u - v = (2 : ℝ)⁻¹ • (u - w) - (v - (2 : ℝ)⁻¹ • (u + w)) := by module
    have e2 : v - w = (2 : ℝ)⁻¹ • (u - w) + (v - (2 : ℝ)⁻¹ • (u + w)) := by module
    have e3 : ‖(2 : ℝ)⁻¹ • (u - w)‖ ≤ d / 2 := by rw [norm_smul, Real.norm_of_nonneg (by norm_num : (0 : ℝ) ≤ 2⁻¹)]; linarith
    constructor
    · rw [e1]; exact (norm_sub_le _ _).trans (by linarith)
    · rw [e2]; exact (norm_add_le _ _).trans (by linarith)
  have pq' : ‖(p : V) - q‖ ≤ 3 / 4 * d := n1 p4 q4 s3
  have qr' : ‖(q : V) - r‖ ≤ 3 / 4 * d := n1 q4 r4 s1
  have rp' : ‖(r : V) - p‖ ≤ 3 / 4 * d := n1 r4 p4 s2
  have P := n2 p4 s1
  have Q := n2 q4 s2
  have R := n2 r4 s3
  have by4 : ¬(F.tri a p r = 0 ∧ F.tri p b q = 0 ∧ F.tri r q c = 0 ∧ F.tri p q r = 0) := fun ⟨h1, h2, h3, h4⟩ => hF (by rw [e, h1, h2, h3, h4]; simp)
  have sy : ∀ {x y : V}, segment ℝ x y ⊆ U → segment ℝ y x ⊆ U := fun h => by rwa [segment_symm]
  have ny : ∀ {x y : V} {k : ℝ}, ‖x - y‖ ≤ k → ‖y - x‖ ≤ k := fun h => by rwa [norm_sub_rev]
  by_cases h1 : F.tri a p r = 0
  · by_cases h2 : F.tri p b q = 0
    · by_cases h3 : F.tri r q c = 0
      · exact ⟨p, q, r, ⟨pq, qr, sy pr⟩, ⟨pq', qr', rp'⟩, fun h4 => by4 ⟨h1, h2, h3, h4⟩, (ny P.1).trans (by linarith)⟩
      · exact ⟨r, q, c, ⟨sy qr, q3, r2⟩, ⟨ny qr', Q.2, R.1⟩, h3, R.2.trans (by linarith)⟩
    · exact ⟨p, b, q, ⟨p3, q2, sy pq⟩, ⟨P.2, Q.1, ny pq'⟩, h2, (ny P.1).trans (by linarith)⟩
  · exact ⟨a, p, r, ⟨p2, pr, r3⟩, ⟨P.1, ny rp', R.2⟩, h1, by rw [sub_self, norm_zero]; exact hd.le⟩

/-- The function vanishes on the loops in small balls. -/
def LocallyZero (F : PathHom U A) : Prop := ∀ x : V, ∃ ε > 0, ∀ (a : U) (γ : Path a a), (∀ t, (γ t : V) ∈ Metric.ball x ε) → F.val γ = 0

/-- **Goursat's lemma.** -/
theorem tri_eq_zero [CompleteSpace V] (hU : IsOpen U) (gen : Generic U) (loc : LocallyZero F) {a b c : U} (h : Sides a b c) : F.tri a b c = 0 := by
  by_contra hF
  let S := {T : U × U × U × ℝ // Sides T.1 T.2.1 T.2.2.1 ∧ F.tri T.1 T.2.1 T.2.2.1 ≠ 0 ∧ 0 < T.2.2.2 ∧ Small T.2.2.2 T.1 T.2.1 T.2.2.1}
  have step : ∀ T : S, ∃ T' : S, T'.1.2.2.2 = 3 / 4 * T.1.2.2.2 ∧ ‖(T'.1.1 : V) - T.1.1‖ ≤ T.1.2.2.2 := fun ⟨⟨a, b, c, d⟩, h1, h2, h3, h4⟩ => by
    obtain ⟨a', b', c', i1, i2, i3, i4⟩ := tri_step hU gen h1 h3 h4 h2
    exact ⟨⟨(a', b', c', 3 / 4 * d), i1, i3, by have : 0 < d := h3; positivity, i2⟩, rfl, i4⟩
  choose f f1 f2 using step
  let D : ℝ := ‖(a : V) - b‖ + ‖(b : V) - c‖ + ‖(c : V) - a‖ + 1
  have n1 := norm_nonneg ((a : V) - b)
  have n2 := norm_nonneg ((b : V) - c)
  have n3 := norm_nonneg ((c : V) - a)
  let T0 : S := ⟨(a, b, c, D), h, hF, by positivity, by show _ ≤ D; linarith, by show _ ≤ D; linarith, by show _ ≤ D; linarith⟩
  let T : ℕ → S := fun n => f^[n] T0
  have Ts : ∀ n, T (n + 1) = f (T n) := fun n => Function.iterate_succ_apply' f n T0
  have Td : ∀ n, (T n).1.2.2.2 = D * (3 / 4) ^ n := fun n => by
    induction n with
    | zero => simp [T, T0]
    | succ n ih => rw [Ts, f1, ih, pow_succ]; ring
  have cu : CauchySeq fun n => ((T n).1.1 : V) := by
    refine cauchySeq_of_le_geometric (3 / 4) D (by norm_num) fun n => ?_
    rw [dist_comm, dist_eq_norm, Ts, ← Td]; exact f2 _
  obtain ⟨x, hx⟩ := cauchySeq_tendsto_of_complete cu
  obtain ⟨ε, hε, hl⟩ := loc x
  have t0 : Tendsto (fun n => (T n).1.2.2.2) atTop (𝓝 0) := by
    simp only [Td]
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 3 / 4) (by norm_num)).const_mul D
  obtain ⟨n, h1, h2⟩ := ((Metric.tendsto_nhds.1 hx (ε / 2) (half_pos hε)).and (t0.eventually (gt_mem_nhds (half_pos hε)))).exists
  obtain ⟨i1, i2, -, i4, -, i5⟩ := (T n).2
  refine i2 ?_
  rw [tri_val i1]
  refine hl _ _ (triP_mem i1 (convex_ball x ε) ?_ ?_ ?_)
  · exact h1.trans (half_lt_self hε)
  · have : dist ((T n).1.2.1 : V) (T n).1.1 < ε / 2 := by rw [dist_comm, dist_eq_norm]; exact i4.trans_lt h2
    exact (dist_triangle _ _ _).trans_lt (by linarith)
  · have : dist ((T n).1.2.2.1 : V) (T n).1.1 < ε / 2 := by rw [dist_eq_norm]; exact i5.trans_lt h2
    exact (dist_triangle _ _ _).trans_lt (by linarith)

/-- **A function that vanishes on small loops vanishes on all loops.** -/
theorem eq_zero_of_local [CompleteSpace V] (hU : IsOpen U) (gen : Generic U) (loc : LocallyZero F) (v : U) (γ : Path v v) : F.val γ = 0 := by
  have see : ∀ s : Set V, s.Finite → s ⊆ U → ∃ m : U, ∀ x ∈ s, segment ℝ x (m : V) ⊆ U := fun s fs hs => by
    obtain ⟨m, hm, -⟩ := (gen (insert (v : V) s) (fs.insert _) (by
      intro x hx
      simp only [mem_insert_iff] at hx
      rcases hx with rfl | hx
      exacts [v.2, hs hx])).exists_dist_lt (v : V) one_pos
    exact ⟨⟨m, hm v (by simp) (right_mem_segment ℝ _ _)⟩, fun x hx => hm x (by simp [hx])⟩
  have sy : ∀ {x y : V}, segment ℝ x y ⊆ U → segment ℝ y x ⊆ U := fun h => by rwa [segment_symm]
  have T := fun {a b c : U} (h : Sides a b c) => tri_eq_zero hU gen loc h
  have ex : ∀ x : U, ∃ m : U, segment ℝ (v : V) m ⊆ U ∧ segment ℝ (x : V) m ⊆ U := fun x => by
    obtain ⟨m, hm⟩ := see {(v : V), (x : V)} (toFinite _) (by simp [insert_subset_iff])
    exact ⟨m, hm _ (by simp), hm _ (by simp)⟩
  choose μ μ1 μ2 using ex
  let f : U → A := fun x => F.sg v (μ x) + F.sg (μ x) x
  have fi : ∀ {x m : U}, segment ℝ (v : V) m ⊆ U → segment ℝ (x : V) m ⊆ U → f x = F.sg v m + F.sg m x := fun {x m} h1 h2 => by
    obtain ⟨k, hk⟩ := see {(v : V), (x : V), (m : V), (μ x : V)} (toFinite _) (by simp [insert_subset_iff])
    have kv := hk v (by simp)
    have kx := hk x (by simp)
    have km := hk m (by simp)
    have kμ := hk (μ x) (by simp)
    have a1 := T ⟨μ1 x, kμ, sy kv⟩
    have a2 := T ⟨sy (μ2 x), kx, sy kμ⟩
    have a3 := T ⟨h1, km, sy kv⟩
    have a4 := T ⟨sy h2, kx, sy km⟩
    simp only [tri] at a1 a2 a3 a4
    rw [sg_symm k (μ x)] at a1
    rw [sg_symm k m] at a3
    show F.sg v (μ x) + F.sg (μ x) x = _
    linear_combination (norm := module) a1 + a2 - a3 - a4
  have fl : ∀ {x y : U}, segment ℝ (x : V) y ⊆ U → F.sg x y = f y - f x := fun {x y} h => by
    obtain ⟨m, hm⟩ := see {(v : V), (x : V), (y : V)} (toFinite _) (by simp [insert_subset_iff])
    have mv := hm v (by simp)
    have mx := hm x (by simp)
    have my := hm y (by simp)
    have a := T ⟨h, my, sy mx⟩
    rw [fi mv mx, fi mv my]
    simp only [tri] at a
    rw [sg_symm m y] at a
    linear_combination (norm := module) a
  obtain ⟨g, hg⟩ := (F.comap γ.continuous_extend).exists_potential
  let l : ∀ s t : ℝ, Path s t := fun s t => ⟨⟨fun u => AffineMap.lineMap s t (u : ℝ), AffineMap.lineMap_continuous.comp continuous_subtype_val⟩, by simp, by simp⟩
  have lm : ∀ s t (u : unitInterval), l s t u ∈ segment ℝ s t := fun s t u => by rw [segment_eq_image_lineMap]; exact ⟨u, u.2, rfl⟩
  have lc : IsLocallyConstant fun t => f (γ.extend t) - g t := by
    refine (IsLocallyConstant.iff_eventually_eq _).2 fun t => ?_
    obtain ⟨ε, hε, hb⟩ := Metric.isOpen_iff.1 hU _ (γ.extend t).2
    have c : Continuous fun t => (γ.extend t : V) := continuous_subtype_val.comp γ.continuous_extend
    obtain ⟨δ, hδ, hd⟩ := Metric.continuous_iff.1 c t ε hε
    filter_upwards [Metric.ball_mem_nhds t hδ] with s hs
    have e1 := hg (l t s)
    rw [comap_val, val_eq_sg (C := Metric.ball (γ.extend t : V) ε) (convex_ball _ ε) hb ((l t s).map γ.continuous_extend) fun u => hd _ ((convex_ball t δ).segment_subset (Metric.mem_ball_self hδ) hs (lm t s u)),
      fl (((convex_ball _ ε).segment_subset (Metric.mem_ball_self hε) (hd s hs)).trans hb)] at e1
    linear_combination (norm := module) e1
  have e0 := lc.apply_eq_of_isPreconnected isPreconnected_univ (mem_univ 0) (mem_univ 1)
  have e1 := hg (l 0 1)
  have e2 : (F.comap γ.continuous_extend).val (l 0 1) = F.val γ := F.congr fun u => by
    show γ.extend (AffineMap.lineMap (0 : ℝ) 1 (u : ℝ)) = γ u
    rw [AffineMap.lineMap_apply]; simp
  rw [e2] at e1
  simp only [Path.extend_zero, Path.extend_one] at e0
  linear_combination (norm := module) e1 + e0

end PathHom

end QOU.TripleLinking
