import QOU.Transcendental.MathlibExt.KhesinClosed.Wind
import QOU.Transcendental.MathlibExt.KhesinClosed.ManifoldFlow

/-!
# A closed orbit as a sum of loops

Let `C(x)` be a path from `x` to a fixed point `m`, for every `x`. The orbit of `y` for the time
`T`, closed by a path `c`, is a sum of loops through `m`: one for each unit of time, one for the
rest of the time, and one that contains the path `c`. The linking number with a loop `a` adds up
over these loops (`split_link`).

Archimedean step: T1 the angle along a curve
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

section defs

variable {M : Type*}

/-- The orbit of `x` for the time `p`, in unit time. -/
def orb (g : ℝ → M → M) (p : ℝ) (x : M) (t : ℝ) : M := g (p * t) x

/-- The orbit of `x` for the time `p`, closed through the point `m`. -/
def legLoop (g : ℝ → M → M) (C : M → ℝ → M) (p : ℝ) (x : M) : ℝ → M :=
  jn (orb g p x) (jn (C (g p x)) (rev 1 (C x)))

/-- The path `c` from `x'` to `x`, closed through the point `m`. -/
def errLoop (c : M → M → ℝ → M) (C : M → ℝ → M) (x' x : M) : ℝ → M :=
  jn (c x' x) (jn (C x) (rev 1 (C x')))

/-- The closed orbit in unit time. -/
def unitOrbit (g : ℝ → M → M) (c : M → M → ℝ → M) (T : ℝ) (x : M) (s : ℝ) : M :=
  closedOrbit g c T x ((T + 1) * s)

end defs

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

omit [MetricSpace M] [ChartedSpace H M] in
lemma legLoop_closed {g : ℝ → M → M} (h0 : ∀ x, g 0 x = x) {C : M → ℝ → M} (hC0 : ∀ x, C x 0 = x)
    (p : ℝ) (x : M) : legLoop g C p x 1 = legLoop g C p x 0 := by
  simp only [legLoop, jn, rev, orb]
  norm_num [hC0, h0]

omit [MetricSpace M] [ChartedSpace H M] in
lemma errLoop_closed {c : M → M → ℝ → M} (hc : ∀ x y, c x y 0 = x) {C : M → ℝ → M}
    (hC0 : ∀ x, C x 0 = x) (x' x : M) : errLoop c C x' x 1 = errLoop c C x' x 0 := by
  simp only [errLoop, jn, rev]
  norm_num [hC0, hc]

/-- **A closed orbit as a sum of loops through a point.** -/
theorem split_link [CompactSpace M] [IsManifold I ∞ M] [SimplyConnectedSpace M]
    (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) {μ : ThreeForm I M} (hμ : IsVolumeForm μ)
    {g : ℝ → M → M} (h0 : ∀ x, g 0 x = x) (hadd : ∀ s t x, g (s + t) x = g s (g t x))
    (hgs : ∀ p x, PiecewiseC1 I (orb g p x) 1) {c : M → M → ℝ → M}
        (hc : ∀ x y, IsPath I (c x y) x y)
    {m : M} {C : M → ℝ → M} (hC : ∀ x, IsPath I (C x) x m) {T : ℝ} (hT : 0 < T) {N : ℕ}
    (hN : (N : ℝ) < T) {a : ℝ → M} (ha : IsLoop I a) {y : M} (hB : IsLoop I (unitOrbit g c T y))
    (hao : Apart a (orb g T y)) (haC : ∀ j ≤ N, Apart a (C (g j y))) (haT : Apart a (C (g T y)))
    (hac : Apart a (c (g T y) y)) {n r e : ℤ} {l : Fin N → ℤ}
    (hn : Link μ a (unitOrbit g c T y) n) (hl : ∀ j : Fin N, Link μ a (legLoop g C 1 (g j y)) (l j))
    (hr : Link μ a (legLoop g C (T - N) (g N y)) r) (he : Link μ a (errLoop c C (g T y) y) e) :
    n = ∑ j, l j + r + e := by
  let d : Unit ⊕ Fin (N + 1) ⊕ Bool → ℝ → M := Sum.elim (fun _ => orb g T y)
    (Sum.elim (fun j => C (g j y)) fun i => cond i (C (g T y)) (c (g T y) y))
  obtain ⟨F, hF⟩ := exists_wind (c := d) hI hμ ha
    (by
      rintro (_ | j | _ | _)
      exacts [hgs _ _, (hC _).2.2, (hc _ _).2.2, (hC _).2.2])
    (by
      rintro (_ | j | _ | _)
      exacts [hao, haC _ (Nat.lt_succ_iff.1 j.2), hac, haT])
  set S := ⋃ j, d j '' Icc 0 1
  have hS : ∀ i, ∀ s ∈ Icc (0 : ℝ) 1, d i s ∈ S := fun i s hs => mem_iUnion.2 ⟨i, s, hs, rfl⟩
  have cont : ∀ {b : ℝ → M}, PiecewiseC1 I b 1 → ContinuousOn b (Icc 0 1) :=
    fun h => continuousOn_of_piecewise h
  have So : InS S (orb g T y) := ⟨cont (hgs _ _), hS (Sum.inl ())⟩
  have SC : ∀ j ≤ N, InS S (C (g j y)) := fun j hj =>
    ⟨cont (hC _).2.2, hS (Sum.inr (Sum.inl ⟨j, Nat.lt_succ_iff.2 hj⟩))⟩
  have ST : InS S (C (g T y)) := ⟨cont (hC _).2.2, hS (Sum.inr (Sum.inr true))⟩
  have Sc : InS S (c (g T y) y) := ⟨cont (hc _ _).2.2, hS (Sum.inr (Sum.inr false))⟩
  have Sub : ∀ (j p : ℝ), 0 ≤ j → 0 ≤ p → j + p ≤ T → InS S (orb g p (g j y)) := fun j p hj hp h =>
    ⟨cont (hgs _ _), fun s hs => by
      have h1 : orb g p (g j y) s = orb g T y ((p * s + j) / T) := by
        simp only [orb]; rw [← hadd, mul_div_cancel₀ _ hT.ne']
      rw [h1]
      refine So.2 _ ⟨div_nonneg (add_nonneg (mul_nonneg hp hs.1) hj) hT.le, (div_le_one hT).2 ?_⟩
      have := mul_le_of_le_one_right hp hs.2
      linarith⟩
  -- the loops through `m`
  have leg : ∀ (p : ℝ) (w : M), InS S (orb g p w) → InS S (C (g p w)) → InS S (C w) →
      ∀ i, Link μ a (legLoop g C p w) i → (i : ℝ) = F (orb g p w) + F (C (g p w)) - F (C w) := by
    intro p w h1 h2 h3 i hi
    have j1 : C (g p w) 1 = rev 1 (C w) 0 := by simp [rev, (hC _).2.1]
    have j2 : orb g p w 1 = jn (C (g p w)) (rev 1 (C w)) 0 := by
      rw [jn_left _ _ (by norm_num), mul_zero, (hC _).1, orb, mul_one]
    have h4 : IsLoop I (legLoop g C p w) := ⟨piecewiseC1_jn (hgs _ _)
      (piecewiseC1_jn (hC _).2.2 (piecewiseC1_rev (hC _).2.2) j1) j2,
        legLoop_closed h0 (fun x => (hC x).1) p w⟩
    have h5 := h2.jn h3.rev j1
    rw [← hF.link _ h4 (h1.jn h5 j2) i hi, legLoop, hF.jn _ _ h1 h5 j2, hF.jn _ _ h2 h3.rev j1,
      hF.rev _ h3]
    ring
  have err : (e : ℝ) = F (c (g T y) y) + F (C y) - F (C (g T y)) := by
    have h3 := SC 0 (Nat.zero_le _)
    rw [Nat.cast_zero, h0] at h3
    have j1 : C y 1 = rev 1 (C (g T y)) 0 := by simp [rev, (hC _).2.1]
    have j2 : c (g T y) y 1 = jn (C y) (rev 1 (C (g T y))) 0 := by
      rw [jn_left _ _ (by norm_num), mul_zero, (hC _).1, (hc _ _).2.1]
    have h4 : IsLoop I (errLoop c C (g T y) y) := ⟨piecewiseC1_jn (hc _ _).2.2
      (piecewiseC1_jn (hC _).2.2 (piecewiseC1_rev (hC _).2.2) j1) j2,
        errLoop_closed (fun x y => (hc x y).1) (fun x => (hC x).1) _ _⟩
    have h5 := h3.jn ST.rev j1
    rw [← hF.link _ h4 (Sc.jn h5 j2) e he, errLoop, hF.jn _ _ Sc h5 j2, hF.jn _ _ h3 ST.rev j1,
      hF.rev _ ST]
    ring
  -- the closed orbit
  have hT1 : 0 < T + 1 := by linarith
  have eB1 : ∀ s ∈ Icc (0 : ℝ) 1, piece (unitOrbit g c T y) 0 (T / (T + 1)) s = orb g T y s :=
    fun s hs => by
      have h1 : (T + 1) * (0 + s * (T / (T + 1) - 0)) = T * s := by field_simp; ring
      simp only [piece, unitOrbit, closedOrbit, orb, h1]
      rw [if_pos (mul_le_of_le_one_right hT.le hs.2)]
  have eB2 : ∀ s ∈ Icc (0 : ℝ) 1, piece (unitOrbit g c T y) (T / (T + 1)) 1 s = c (g T y) y s :=
    fun s hs => by
      have h1 : (T + 1) * (T / (T + 1) + s * (1 - T / (T + 1))) = T + s := by field_simp; ring
      simp only [piece, unitOrbit, closedOrbit, h1]
      rcases eq_or_lt_of_le hs.1 with h2 | h2
      · rw [if_pos (by linarith), ← h2, add_zero, (hc _ _).1]
      · rw [if_neg (by linarith), add_sub_cancel_left]
  have τ0 : 0 < T / (T + 1) := by positivity
  have τ1 : T / (T + 1) < 1 := (div_lt_one hT1).2 (by linarith)
  have SB : InS S (unitOrbit g c T y) := by
    refine ⟨cont hB.piecewise, fun s hs => ?_⟩
    rcases le_or_gt s (T / (T + 1)) with h | h
    · have h2 : s / (T / (T + 1)) ∈ Icc (0 : ℝ) 1 := ⟨div_nonneg hs.1 τ0.le, (div_le_one τ0).2 h⟩
      have h1 := eB1 _ h2
      rw [piece, sub_zero, zero_add, div_mul_cancel₀ _ τ0.ne'] at h1
      rw [h1]; exact So.2 _ h2
    · have h3 : 0 < 1 - T / (T + 1) := by linarith
      have h2 : (s - T / (T + 1)) / (1 - T / (T + 1)) ∈ Icc (0 : ℝ) 1 :=
        ⟨div_nonneg (by linarith) h3.le, (div_le_one h3).2 (by linarith [hs.2])⟩
      have h1 := eB2 _ h2
      rw [piece, div_mul_cancel₀ _ h3.ne', add_sub_cancel] at h1
      rw [h1]; exact Sc.2 _ h2
  have hBsum : (n : ℝ) = F (orb g T y) + F (c (g T y) y) := by
    rw [← hF.link _ hB SB n hn, hF.pieces _ SB 2 (fun i => if i = 0 then 0 else if i = 1 then
      T / (T + 1) else 1) (by simp) (by simp) (fun j => by
        beta_reduce; split_ifs
        exacts [⟨le_rfl, zero_le_one⟩, ⟨τ0.le, τ1.le⟩, ⟨zero_le_one, le_rfl⟩]) (fun j hj => by
          interval_cases j <;> simp [τ0, τ1]), Finset.sum_range_succ, Finset.sum_range_one]
    simp only [if_true, zero_add, one_ne_zero, if_false, OfNat.ofNat_ne_zero, Nat.reduceAdd,
      OfNat.ofNat_ne_one]
    rw [← hF.congr _ _ So eB1, ← hF.congr _ _ Sc eB2]
  have hOsum : F (orb g T y) = ∑ j ∈ Finset.range N, F (orb g 1 (g j y)) +
      F (orb g (T - N) (g N y)) := by
    let t : ℕ → ℝ := fun j => if j ≤ N then j / T else 1
    have ht : ∀ j ≤ N, t j = j / T := fun j hj => if_pos hj
    have hlt : ∀ j ≤ N, (j : ℝ) / T < 1 := fun j hj =>
      (div_lt_one hT).2 ((Nat.cast_le.2 hj).trans_lt hN)
    have ht1 : t (N + 1) = 1 := if_neg (by omega)
    rw [hF.pieces _ So (N + 1) t (by rw [ht 0 (Nat.zero_le _)]; simp) ht1 (fun j => by
      by_cases h : j ≤ N
      · rw [ht j h]; exact ⟨by positivity, (hlt j h).le⟩
      · rw [show t j = 1 from if_neg h]; exact ⟨zero_le_one, le_rfl⟩) (fun j hj => by
        rcases Nat.lt_succ_iff_lt_or_eq.1 hj with h | rfl
        · rw [ht j h.le, ht (j + 1) h, Nat.cast_succ]
          exact div_lt_div_of_pos_right (by linarith) hT
        · rw [ht j le_rfl, ht1]; exact hlt j le_rfl), Finset.sum_range_succ]
    congr 1
    · refine Finset.sum_congr rfl fun j hj => ?_
      have hj' := Finset.mem_range.1 hj
      refine hF.congr _ _ (Sub j 1 (Nat.cast_nonneg _) zero_le_one ?_) fun s _ => ?_
      · have : ((j + 1 : ℕ) : ℝ) ≤ N := Nat.cast_le.2 hj'
        push_cast at this; linarith
      · simp only [piece, orb]
        rw [ht j hj'.le, ht (j + 1) hj', ← hadd]
        congr 1
        push_cast; field_simp; ring
    · refine hF.congr _ _ (Sub N (T - N) (Nat.cast_nonneg _) (by linarith) (by linarith))
        fun s _ => ?_
      simp only [piece, orb]
      rw [ht N le_rfl, ht1, ← hadd]
      congr 1
      field_simp; ring
  have hl' : ∀ j : Fin N, (l j : ℝ) = F (orb g 1 (g j y)) + (F (C (g ((j : ℕ) + 1 : ℕ) y)) -
      F (C (g (j : ℕ) y))) := fun j => by
    have e1 : g 1 (g j y) = g ((j : ℕ) + 1 : ℕ) y := by
      rw [← hadd]; congr 1; push_cast; ring
    have h1 : ((j + 1 : ℕ) : ℝ) ≤ N := Nat.cast_le.2 j.2
    push_cast at h1
    have h2 := leg 1 (g j y) (Sub j 1 (Nat.cast_nonneg _) zero_le_one (by linarith))
      (by rw [e1]; exact SC _ j.2) (SC _ j.2.le) _ (hl j)
    rw [h2, e1]; ring
  have hr' : (r : ℝ) = F (orb g (T - N) (g N y)) + F (C (g T y)) - F (C (g N y)) := by
    have e1 : g (T - N) (g N y) = g T y := by rw [← hadd, sub_add_cancel]
    have h2 := leg (T - N) (g N y) (Sub N (T - N) (Nat.cast_nonneg _) (by linarith) (by linarith))
      (by rw [e1]; exact ST) (SC _ le_rfl) _ hr
    rw [h2, e1]
  have h2 : (n : ℝ) = ∑ j, (l j : ℝ) + r + e := by
    rw [hBsum, hOsum, Finset.sum_congr rfl fun j _ => hl' j, Finset.sum_add_distrib,
      Fin.sum_univ_eq_sum_range (fun j => F (orb g 1 (g j y))),
      Fin.sum_univ_eq_sum_range (fun j => F (C (g ((j + 1 : ℕ) : ℝ) y)) - F (C (g (j : ℝ) y))),
      Finset.sum_range_sub (fun j : ℕ => F (C (g (j : ℝ) y))), hr', err, Nat.cast_zero, h0]
    ring
  exact_mod_cast h2

end

end MathlibExt.KhesinClosed
