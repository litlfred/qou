import QOU.Transcendental.MathlibExt.KhesinClosed.Traces

/-!
# The linking number of a loop with a closed orbit

The orbit of `y`, closed by a path through a middle point, is a loop (`isLoop_unitOrbit`). Its
linking number with a loop `a` that does not meet the curves of `y` is the sum of the linking
numbers with the unit loops, with the loop of the remaining time and with a quadrilateral
(`split_one`).

Archimedean step: T1 the angle along a curve
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

/-- A curve that is piecewise `C¹` on both sides of a time. -/
lemma piecewiseC1_glue {b : ℝ → M} {τ : ℝ} (h0 : 0 < τ) (h1 : τ < 1)
    (hb : PiecewiseC1 I (piece b 0 τ) 1) (hb' : PiecewiseC1 I (piece b τ 1) 1) :
    PiecewiseC1 I b 1 := by
  obtain ⟨S, hS⟩ := hb
  obtain ⟨S', hS'⟩ := hb'
  have h2 : 0 < 1 - τ := by linarith
  refine ⟨insert τ ((S.image fun r => r * τ) ∪ S'.image fun r => τ + r * (1 - τ)),
    fun s t hs hst ht hd => ?_⟩
  have hτ : τ ∉ Ioo s t := fun h => disjoint_left.1 hd h (Finset.mem_coe.2
    (Finset.mem_insert_self _ _))
  have m1 : ∀ r ∈ S, r * τ ∉ Ioo s t := fun r hr h => disjoint_left.1 hd h (Finset.mem_coe.2
    (Finset.mem_insert_of_mem (Finset.mem_union_left _ (Finset.mem_image.2 ⟨r, hr, rfl⟩))))
  have m2 : ∀ r ∈ S', τ + r * (1 - τ) ∉ Ioo s t := fun r hr h => disjoint_left.1 hd h
    (Finset.mem_coe.2 (Finset.mem_insert_of_mem (Finset.mem_union_right _
      (Finset.mem_image.2 ⟨r, hr, rfl⟩))))
  rcases le_or_gt t τ with h | h
  · have hc : ContDiff ℝ 1 fun r : ℝ => r / τ := by fun_prop
    have h3 := (hS (s / τ) (t / τ) (by positivity) (div_lt_div_of_pos_right hst h0)
      ((div_le_one h0).2 h) (disjoint_left.2 fun r hr hrS => m1 r hrS
        ⟨(div_lt_iff₀ h0).1 hr.1, (lt_div_iff₀ h0).1 hr.2⟩)).comp (s := Icc s t)
          hc.contMDiff.contMDiffOn fun r hr =>
            ⟨div_le_div_of_nonneg_right hr.1 h0.le, div_le_div_of_nonneg_right hr.2 h0.le⟩
    refine h3.congr fun r _ => ?_
    simp only [Function.comp_apply, piece]
    congr 1; field_simp; ring
  · have h4 : τ ≤ s := by
      by_contra h5
      exact hτ ⟨not_le.1 h5, h⟩
    have hc : ContDiff ℝ 1 fun r : ℝ => (r - τ) / (1 - τ) := by fun_prop
    have h3 := (hS' ((s - τ) / (1 - τ)) ((t - τ) / (1 - τ)) (div_nonneg (by linarith) h2.le)
      (div_lt_div_of_pos_right (by linarith) h2) ((div_le_one h2).2 (by linarith))
        (disjoint_left.2 fun r hr hrS => m2 r hrS (by
          have a1 := (div_lt_iff₀ h2).1 hr.1
          have a2 := (lt_div_iff₀ h2).1 hr.2
          exact ⟨by linarith, by linarith⟩))).comp (s := Icc s t)
          hc.contMDiff.contMDiffOn fun r hr =>
            ⟨div_le_div_of_nonneg_right (by linarith [hr.1]) h2.le,
              div_le_div_of_nonneg_right (by linarith [hr.2]) h2.le⟩
    refine h3.congr fun r _ => ?_
    simp only [Function.comp_apply, piece]
    congr 1; field_simp; ring

section unit

omit [MetricSpace M] [ChartedSpace H M]

variable {g : ℝ → M → M} {c : M → M → ℝ → M} {T : ℝ}

lemma unitOrbit_left (hT : 0 < T) (y : M) : ∀ s ∈ Icc (0 : ℝ) 1,
    piece (unitOrbit g c T y) 0 (T / (T + 1)) s = orb g T y s := fun s hs => by
  have hT1 : 0 < T + 1 := by linarith
  have h1 : (T + 1) * (0 + s * (T / (T + 1) - 0)) = T * s := by field_simp; ring
  simp only [piece, unitOrbit, closedOrbit, orb, h1]
  rw [if_pos (mul_le_of_le_one_right hT.le hs.2)]

lemma unitOrbit_right (hT : 0 < T) (hc : ∀ x y, c x y 0 = x) (y : M) : ∀ s ∈ Icc (0 : ℝ) 1,
    piece (unitOrbit g c T y) (T / (T + 1)) 1 s = c (g T y) y s := fun s hs => by
  have hT1 : 0 < T + 1 := by linarith
  have h1 : (T + 1) * (T / (T + 1) + s * (1 - T / (T + 1))) = T + s := by field_simp; ring
  simp only [piece, unitOrbit, closedOrbit, h1]
  rcases eq_or_lt_of_le hs.1 with h2 | h2
  · rw [if_pos (by linarith), ← h2, add_zero, hc]
  · rw [if_neg (by linarith), add_sub_cancel_left]

lemma unitOrbit_mem (hT : 0 < T) (hc : ∀ x y, c x y 0 = x) {y : M} {S : Set M}
    (h1 : ∀ s ∈ Icc (0 : ℝ) 1, orb g T y s ∈ S) (h2 : ∀ s ∈ Icc (0 : ℝ) 1, c (g T y) y s ∈ S) :
    ∀ s ∈ Icc (0 : ℝ) 1, unitOrbit g c T y s ∈ S := fun s hs => by
  have τ0 : 0 < T / (T + 1) := by positivity
  have τ1 : T / (T + 1) < 1 := (div_lt_one (by linarith)).2 (by linarith)
  rcases le_or_gt s (T / (T + 1)) with h | h
  · have h3 : s / (T / (T + 1)) ∈ Icc (0 : ℝ) 1 := ⟨div_nonneg hs.1 τ0.le, (div_le_one τ0).2 h⟩
    have h4 := unitOrbit_left (g := g) (c := c) hT y _ h3
    rw [piece, sub_zero, zero_add, div_mul_cancel₀ _ τ0.ne'] at h4
    rw [h4]; exact h1 _ h3
  · have h5 : 0 < 1 - T / (T + 1) := by linarith
    have h3 : (s - T / (T + 1)) / (1 - T / (T + 1)) ∈ Icc (0 : ℝ) 1 :=
      ⟨div_nonneg (by linarith) h5.le, (div_le_one h5).2 (by linarith [hs.2])⟩
    have h4 := unitOrbit_right (g := g) hT hc y _ h3
    rw [piece, div_mul_cancel₀ _ h5.ne', add_sub_cancel] at h4
    rw [h4]; exact h2 _ h3

end unit

/-- The orbit, closed by a path, is a loop. -/
theorem isLoop_unitOrbit {g : ℝ → M → M} (h0 : ∀ x, g 0 x = x) {c : M → M → ℝ → M}
    (hc : ∀ x y, IsPath I (c x y) x y) {T : ℝ} (hT : 0 < T) {y : M}
    (ho : PiecewiseC1 I (orb g T y) 1) : IsLoop I (unitOrbit g c T y) := by
  have hc0 := fun x y => (hc x y).1
  refine ⟨piecewiseC1_glue (τ := T / (T + 1)) (by positivity)
    ((div_lt_one (by linarith)).2 (by linarith)) ?_ ?_, ?_⟩
  · exact PiecewiseC1_congr ho (unitOrbit_left hT y)
  · exact PiecewiseC1_congr (hc _ _).2.2 (unitOrbit_right hT hc0 y)
  · have h1 := unitOrbit_right (g := g) hT hc0 y 1 ⟨zero_le_one, le_rfl⟩
    rw [piece_one, (hc _ _).2.1] at h1
    rw [h1, unitOrbit, mul_zero, closedOrbit, if_pos hT.le, h0]

/-- The points of the curves of the closed orbit of `y`. -/
def trc (g : ℝ → M → M) (k : OpenPartialHomeomorph M R3) (ρ : M → ℝ → M) (A B z : R3) (T : ℝ)
    (N : ℕ) (y : M) : Set M := ⋃ i, crv g k ρ A B z T N i y '' Icc 0 1

omit [ChartedSpace H M] in
lemma mem_trc {g : ℝ → M → M} {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M} {A B z : R3} {T : ℝ}
    {N : ℕ} (i : Fin (N + 1) ⊕ Fin 3) (y : M) : ∀ s ∈ Icc (0 : ℝ) 1,
      crv g k ρ A B z T N i y s ∈ trc g k ρ A B z T N y := fun s hs =>
  mem_iUnion.2 ⟨i, s, hs, rfl⟩

/-- The time of the unit loop `j`: one, and for the last loop the remaining time. -/
def tm (T : ℝ) (N j : ℕ) : ℝ := if j < N then 1 else T - N

lemma tm_mem {T : ℝ} {N : ℕ} (h1 : (N : ℝ) < T) (h2 : T ≤ N + 1) (j : ℕ) :
    tm T N j ∈ Icc (0 : ℝ) 1 := by
  unfold tm; split_ifs
  exacts [⟨zero_le_one, le_rfl⟩, ⟨by linarith, by linarith⟩]

/-- The quadrilateral as a loop. -/
def qloop (k : OpenPartialHomeomorph M R3) (ρ : M → ℝ → M) (A B z : R3) (x' x : M) : ℝ → M :=
  bdry (quad k ρ A B z x' x 0) (quad k ρ A B z x' x 1) (quad k ρ A B z x' x 2)
    (quad k ρ A B z x' x 3)

variable [MeasurableSpace M] {ν : Measure M} {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M}
  {μ : ThreeForm I M} (hk : SmoothChart I k) (hρ : Legs I ν k ρ)

omit [MeasurableSpace M] in
lemma isLoop_qloop (hk : SmoothChart I k) (A B z : R3) (x' x : M) :
    IsLoop I (qloop k ρ A B z x' x) :=
  isLoop_bdry (quad_ends A B z x' x) (quad_smooth hk A B z x' x 0) (quad_smooth hk A B z x' x 1)
    (quad_smooth hk A B z x' x 2) (quad_smooth hk A B z x' x 3)

omit [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M] in
/-- The parts of joined curves. -/
lemma jn_parts {e e' : ℝ → M} {S : Set M} (he : e 1 = e' 0)
    (h : ∀ s ∈ Icc (0 : ℝ) 1, jn e e' s ∈ S) :
    (∀ s ∈ Icc (0 : ℝ) 1, e s ∈ S) ∧ ∀ s ∈ Icc (0 : ℝ) 1, e' s ∈ S := by
  constructor
  · intro t ht
    have := h (t / 2) ⟨by linarith [ht.1], by linarith [ht.2]⟩
    rwa [jn_left _ _ (by linarith [ht.2]), mul_div_cancel₀ _ (two_ne_zero)] at this
  · intro t ht
    have := h ((t + 1) / 2) ⟨by linarith [ht.1], by linarith [ht.2]⟩
    rwa [jn_right he (by linarith [ht.1]), mul_div_cancel₀ _ (two_ne_zero), add_sub_cancel_right]
      at this

include hρ in
/-- The quadrilateral lies on the curves. -/
lemma qloop_mem {g : ℝ → M → M} (h0 : ∀ x, g 0 x = x) (A B z : R3) (T : ℝ) (N : ℕ) (y : M) :
    ∀ s ∈ Icc (0 : ℝ) 1, qloop k ρ A B z (g T y) y s ∈ trc g k ρ A B z T N y := by
  have c1 : ∀ x, ρ x 1 = cseg k (tip k ρ x) z 0 := fun x => by rw [cseg_zero, hρ.symm_tip]
  have j1 : brk k ρ A B (g T y) y 1 = rev 1 (ρ y) 0 := by
    rw [brk_one, hρ.symm_tip, rev, sub_zero]
  have j2 : ρ (g T y) 1 = jn (brk k ρ A B (g T y) y) (rev 1 (ρ y)) 0 := by
    rw [jn_zero, brk_zero, hρ.symm_tip]
  have a1 := mem_trc (g := g) (k := k) (ρ := ρ) (A := A) (B := B) (z := z) (T := T) (N := N)
    (Sum.inr 2) y
  have a2 := (jn_parts j1 (jn_parts j2 a1).2).1
  have a3 := jn_parts (by rw [cseg_one, cseg_zero]) a2
  have a4 := mem_trc (g := g) (k := k) (ρ := ρ) (A := A) (B := B) (z := z) (T := T) (N := N)
    (Sum.inr 1) y
  have a5 := mem_trc (g := g) (k := k) (ρ := ρ) (A := A) (B := B) (z := z) (T := T) (N := N)
    (Sum.inl 0) y
  have e5 : crv g k ρ A B z T N (Sum.inl 0) y = cone k ρ z y := by
    simp [crv, h0]
  rw [e5] at a5
  refine bdry_mem a3.1 a3.2 ?_ (jn_parts (c1 _) a4).2
  have h1 := rev_mem (jn_parts (c1 _) a5).2
  rw [rev_cseg] at h1
  exact h1

omit [MeasurableSpace M] in
/-- The unit loops lie on the curves. -/
lemma legLoop_mem {g : ℝ → M → M} (hadd : ∀ s t x, g (s + t) x = g s (g t x)) (A B z : R3) {T : ℝ}
    (hT : 0 < T) {N : ℕ} (hN : (N : ℝ) < T) (y : M) {j : ℕ} (hj : j ≤ N) : ∀ s ∈ Icc (0 : ℝ) 1,
      legLoop g (cone k ρ z) (tm T N j) (g j y) s ∈ trc g k ρ A B z T N y := by
  have a0 := mem_trc (g := g) (k := k) (ρ := ρ) (A := A) (B := B) (z := z) (T := T) (N := N)
    (Sum.inr 0) y
  have a1 := mem_trc (g := g) (k := k) (ρ := ρ) (A := A) (B := B) (z := z) (T := T) (N := N)
    (Sum.inr 1) y
  have a2 : ∀ i ≤ N, ∀ s ∈ Icc (0 : ℝ) 1, cone k ρ z (g i y) s ∈ trc g k ρ A B z T N y :=
    fun i hi => mem_trc (g := g) (k := k) (ρ := ρ) (A := A) (B := B) (z := z) (T := T) (N := N)
      (Sum.inl ⟨i, Nat.lt_succ_iff.2 hi⟩) y
  have hjr : (j : ℝ) ≤ N := Nat.cast_le.2 hj
  have h3 : 0 ≤ tm T N j ∧ tm T N j + j ≤ T := by
    unfold tm; split_ifs with h
    · have : ((j + 1 : ℕ) : ℝ) ≤ N := Nat.cast_le.2 h
      push_cast at this
      exact ⟨zero_le_one, by linarith⟩
    · exact ⟨by linarith, by linarith⟩
  refine jn_mem (fun s hs => ?_) (jn_mem ?_ (rev_mem (a2 j hj)))
  · have h1 : orb g (tm T N j) (g j y) s = orb g T y ((tm T N j * s + j) / T) := by
      simp only [orb]; rw [← hadd, mul_div_cancel₀ _ hT.ne']
    rw [h1]
    refine a0 _ ⟨div_nonneg (add_nonneg (mul_nonneg h3.1 hs.1) (Nat.cast_nonneg _)) hT.le,
      (div_le_one hT).2 ?_⟩
    have := mul_le_of_le_one_right h3.1 hs.2
    linarith [h3.2]
  · rw [← hadd]
    unfold tm; split_ifs with h
    · have e : (1 : ℝ) + j = (j + 1 : ℕ) := by push_cast; ring
      rw [e]; exact a2 _ h
    · have e : T - N + j = T := by
        rw [le_antisymm hj (not_lt.1 h)]; ring
      rw [e]; exact a1

include hk hρ in
/-- **The linking number of a loop with a closed orbit.** -/
theorem split_one [CompactSpace M] [IsManifold I ∞ M] [SimplyConnectedSpace M]
    (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) (hμ : IsVolumeForm μ)
    {g : ℝ → M → M} (h0 : ∀ x, g 0 x = x) (hadd : ∀ s t x, g (s + t) x = g s (g t x))
    (hgs : ∀ p x, PiecewiseC1 I (orb g p x) 1) (A B z : R3) {T : ℝ} (hT : 0 < T) {N : ℕ}
    (hN : (N : ℝ) < T) {a : ℝ → M} (ha : IsLoop I a) {y : M}
    (hay : ∀ s ∈ Icc (0 : ℝ) 1, a s ∉ trc g k ρ A B z T N y) {n : ℤ}
    (hn : Link μ a (unitOrbit g (midPath k ρ A B) T y) n) :
    ∃ (m : Fin (N + 1) → ℤ) (e : ℤ),
      (∀ j : Fin (N + 1), Link μ a (legLoop g (cone k ρ z) (tm T N j) (g (j : ℕ) y)) (m j)) ∧
        Link μ a (qloop k ρ A B z (g T y) y) e ∧ n = ∑ j, m j + e := by
  have hC := isPath_cone hk hρ z
  have hc := isPath_midPath hk hρ A B
  have ap : ∀ {c : ℝ → M}, (∀ s ∈ Icc (0 : ℝ) 1, c s ∈ trc g k ρ A B z T N y) → Apart a c :=
    fun h s hs t ht e => hay s hs (e ▸ h t ht)
  have lm := fun j => legLoop_mem (k := k) (ρ := ρ) hadd A B z hT hN y (j := j)
  have loops : ∀ p w, IsLoop I (legLoop g (cone k ρ z) p w) := fun p w =>
    ⟨piecewiseC1_jn (hgs _ _) (piecewiseC1_jn (hC _).2.2 (piecewiseC1_rev (hC _).2.2) (by
      rw [(hC _).2.1, rev, sub_zero, (hC _).2.1])) (by rw [jn_zero, (hC _).1, orb, mul_one]),
        legLoop_closed h0 (fun x => (hC x).1) _ _⟩
  choose m hm using fun j : Fin (N + 1) => exists_link hI hμ ha (loops (tm T N j) (g (j : ℕ) y))
    (ap (lm j (Nat.lt_succ_iff.1 j.2)))
  obtain ⟨e, he⟩ := exists_link hI hμ ha (isLoop_qloop hk A B z (g T y) y)
    (ap (qloop_mem hρ h0 A B z T N y))
  have ac : ∀ i, Apart a (crv g k ρ A B z T N i y) := fun i => ap (mem_trc i y)
  have aC : ∀ j ≤ N, Apart a (cone k ρ z (g j y)) := fun j hj =>
    ac (Sum.inl ⟨j, Nat.lt_succ_iff.2 hj⟩)
  have aC0 : Apart a (cone k ρ z y) := by
    have := aC 0 (Nat.zero_le _); rwa [Nat.cast_zero, h0] at this
  have hel : IsLoop I (errLoop (midPath k ρ A B) (cone k ρ z) (g T y) y) :=
    ⟨piecewiseC1_jn (hc _ _).2.2 (piecewiseC1_jn (hC _).2.2 (piecewiseC1_rev (hC _).2.2) (by
      rw [(hC _).2.1, rev, sub_zero, (hC _).2.1])) (by rw [jn_zero, (hC _).1, (hc _ _).2.1]),
        errLoop_closed (fun x y => (hc x y).1) (fun x => (hC x).1) _ _⟩
  obtain ⟨e', he'⟩ := exists_link hI hμ ha hel (fun s hs => jn_mem (A := {x | a s ≠ x})
    (fun t ht => ac (Sum.inr 2) s hs t ht) (jn_mem (fun t ht => aC0 s hs t ht)
      (rev_mem fun t ht => ac (Sum.inr 1) s hs t ht)))
  have hee : e' = e := link_err hk hρ hI hμ ha (ac (Sum.inr 2)) aC0 (ac (Sum.inr 1)) he' he
  refine ⟨m, e, hm, he, ?_⟩
  have t1 : ∀ j : Fin N, tm T N j = 1 := fun j => if_pos j.2
  have t2 : tm T N N = T - N := if_neg (lt_irrefl _)
  have h1 := split_link hI hμ h0 hadd hgs hc hC hT hN ha
    (isLoop_unitOrbit h0 hc hT (hgs T y)) (ac (Sum.inr 0)) aC (ac (Sum.inr 1)) (ac (Sum.inr 2)) hn
      (l := fun j => m j.castSucc) (r := m (Fin.last N)) (fun j => by
        have := hm j.castSucc
        rwa [show ((j.castSucc : Fin (N + 1)) : ℕ) = j from rfl, t1] at this) (by
          have := hm (Fin.last N)
          rw [Fin.val_last, t2] at this; exact this) he'
  rw [h1, Fin.sum_univ_castSucc, hee]

end

end MathlibExt.KhesinClosed
