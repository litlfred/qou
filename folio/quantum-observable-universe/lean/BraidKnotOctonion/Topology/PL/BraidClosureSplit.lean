import BraidKnotOctonion.Topology.PL.BraidClosureComponents

set_option autoImplicit false

/-!
# A braid word that misses a generator has a split closure

If no crossing of `w` uses the generator `σ_j`, the strands at the positions `≤ j` never meet the strands at the
positions `> j`. In the geometric closure the function `sideHeight` is negative on the first strands and positive on the
others (`sideHeight_neg_or_pos`): in the plane the two parts lie on the two sides of a rectangle, so a shear in the third
coordinate lifts them to different heights.
-/

namespace QOU.MathlibExt.PL.GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure Set

variable {n : ℕ} (w : BraidWord n) {j : Fin (n - 1)}

/-- A crossing other than `σ_j` keeps the side of the position `j`. -/
theorem crossingSwap_le_iff {c : BraidCrossing n} (h : c.gen ≠ j) (q : Fin n) :
    (crossingSwap c q).val ≤ j.val ↔ q.val ≤ j.val := by
  have h' : c.gen.val ≠ j.val := fun e => h (Fin.ext e)
  unfold crossingSwap
  by_cases h1 : q = loIdx c.gen
  · subst h1; rw [Equiv.swap_apply_left]; simp only [loIdx, hiIdx]; omega
  by_cases h2 : q = hiIdx c.gen
  · subst h2; rw [Equiv.swap_apply_right]; simp only [loIdx, hiIdx]; omega
  · rw [Equiv.swap_apply_of_ne_of_ne h1 h2]

theorem prefixPerm_le_iff (h : ∀ c ∈ w, c.gen ≠ j) (s : ℕ) (q : Fin n) :
    (prefixPerm w s q).val ≤ j.val ↔ q.val ≤ j.val := by
  induction s with
  | zero => rfl
  | succ s ih =>
    by_cases hs : s < w.length
    · rw [prefixPerm_succ w hs, crossingSwap_le_iff (h _ (List.get_mem _ _)), ih]
    · simp only [prefixPerm, dif_neg hs, ih]

theorem sameCycle_le_iff (h : ∀ c ∈ w, c.gen ≠ j) {p q : Fin n} (hpq : (endPerm w).SameCycle p q) :
    q.val ≤ j.val ↔ p.val ≤ j.val := by
  obtain ⟨k, rfl⟩ := hpq.exists_nat_pow_eq
  clear hpq
  induction k with
  | zero => rfl
  | succ k ih => rw [pow_succ', Equiv.Perm.mul_apply, endPerm, prefixPerm_le_iff w h, ← endPerm, ih]

/-- The height after the shear that separates the two sides of the position `j`. -/
noncomputable def sideHeight (m : ℕ) (j : ℕ) (x : Fin 3 → ℝ) : ℝ :=
  x 2 + 4 * (closureLevel m (x 0, x 1) - (j + 3 / 2))

/-- In the strip the level of a point is `-y`. -/
theorem closureLevel_strip {m x y : ℝ} (hx : 0 ≤ x) (hm : x ≤ m) (hy : y ≤ 0) : closureLevel m (x, y) = -y := by
  simp only [closureLevel, abs_of_nonpos hy]
  exact max_eq_right (max_le (by linarith) (by linarith))

theorem abs_zeta_le (s : ℕ) (q : Fin n) : |zeta w s q| ≤ 1 := by
  unfold zeta; split_ifs <;> simp

theorem lvl_side (q : Fin n) : (q.val ≤ j.val → lvl q ≤ j.val + 1) ∧ (¬ q.val ≤ j.val → (j.val : ℝ) + 2 ≤ lvl q) := by
  unfold lvl
  constructor
  · intro h; have : (q.val : ℝ) ≤ j.val := by exact_mod_cast h
    linarith
  · intro h; have : (j.val : ℝ) + 1 ≤ q.val := by exact_mod_cast (by omega : j.val + 1 ≤ q.val)
    linarith

/-- **The two sides lie at heights of opposite signs.** -/
theorem sideHeight_pt (h : ∀ c ∈ w, c.gen ≠ j) (p : Fin n) {k : ℕ} (hk : k < passLen w) {u : ℝ}
    (hu : u ∈ Ico (0 : ℝ) 1) :
    (p.val ≤ j.val → sideHeight w.length j (pt w p k u) < 0) ∧
      (¬ p.val ≤ j.val → 0 < sideHeight w.length j (pt w p k u)) := by
  obtain ⟨hu0, hu1⟩ := hu
  by_cases hA : k < 2 * w.length
  · have hs : k / 2 < w.length := by omega
    rw [pt_strip w hA]
    set q := prefixPerm w (k / 2) p with hq
    have hqs : q.val ≤ j.val ↔ p.val ≤ j.val := prefixPerm_le_iff w h _ p
    set q' := crossingSwap (w.get ⟨k / 2, hs⟩) q with hq'
    have hqs' : q'.val ≤ j.val ↔ p.val ≤ j.val := (crossingSwap_le_iff (h _ (List.get_mem _ _)) q).trans hqs
    have hz := abs_le.1 (abs_zeta_le w (k / 2) q)
    have hx0 : (0 : ℝ) ≤ ((k : ℝ) + u) / 2 := by positivity
    have hx1 : ((k : ℝ) + u) / 2 ≤ (w.length : ℕ) := by
      have : (k : ℝ) + 1 ≤ 2 * w.length := by exact_mod_cast (by omega : k + 1 ≤ 2 * w.length)
      linarith
    have hy := stripYZ_fst_le w (k / 2) q (k % 2) ⟨hu0, hu1⟩
    -- the coordinates in the strip
    have key : ∃ s z : ℝ, 0 ≤ s ∧ s ≤ 1 ∧ -1 ≤ z ∧ z ≤ 1 ∧
        stripYZ w (k / 2) q (k % 2) u = (-((1 - s) * lvl q + s * lvl q'), z) := by
      unfold stripYZ
      rw [dif_pos hs, ← hq']
      by_cases hb : k % 2 = 0
      · refine ⟨u / 2, u * zeta w (k / 2) q, by linarith, by linarith, by nlinarith, by nlinarith, ?_⟩
        simp only [hb, if_true]
        refine Prod.ext ?_ rfl
        simp only; ring
      · refine ⟨1 / 2 + u / 2, (1 - u) * zeta w (k / 2) q, by linarith, by linarith, by nlinarith, by nlinarith, ?_⟩
        simp only [hb, if_false]
        refine Prod.ext ?_ rfl
        simp only; ring
    obtain ⟨s, z, hs0, hs1, hz0, hz1, e⟩ := key
    rw [e] at hy ⊢
    have e2 : sideHeight w.length j ![((k : ℝ) + u) / 2, (-((1 - s) * lvl q + s * lvl q'), z).1,
        (-((1 - s) * lvl q + s * lvl q'), z).2] = z + 4 * (((1 - s) * lvl q + s * lvl q') - (j.val + 3 / 2)) := by
      show z + 4 * (closureLevel _ (((k : ℝ) + u) / 2, -((1 - s) * lvl q + s * lvl q')) - _) = _
      rw [closureLevel_strip hx0 hx1 (by linarith), neg_neg]
    rw [e2]
    constructor
    · intro hp
      have h1 := (lvl_side q).1 (hqs.2 hp)
      have h2 := (lvl_side q').1 (hqs'.2 hp)
      nlinarith
    · intro hp
      have h1 := (lvl_side q).2 (mt hqs.1 hp)
      have h2 := (lvl_side q').2 (mt hqs'.1 hp)
      nlinarith
  · rw [pt_arc w hA]
    have hj : k - 2 * w.length < 5 := by unfold passLen at hk; omega
    have hp1 := one_le_lvl (endPerm w p)
    have hl := closureLevel_rect (m := (w.length : ℝ)) (Nat.cast_nonneg _) (by linarith : 0 < lvl (endPerm w p)) hj
      ⟨hu0, hu1⟩
    have e2 : sideHeight w.length j ![(closureRect (w.length : ℝ) (lvl (endPerm w p)) (k - 2 * w.length) u).1,
        (closureRect (w.length : ℝ) (lvl (endPerm w p)) (k - 2 * w.length) u).2, 0] =
          4 * (lvl (endPerm w p) - (j.val + 3 / 2)) := by
      show 0 + 4 * (closureLevel _ (closureRect (w.length : ℝ) (lvl (endPerm w p)) (k - 2 * w.length) u) - _) = _
      rw [hl, zero_add]
    rw [e2]
    have hqs : (endPerm w p).val ≤ j.val ↔ p.val ≤ j.val := prefixPerm_le_iff w h _ p
    exact ⟨fun hp => by have := (lvl_side _).1 (hqs.2 hp); linarith,
      fun hp => by have := (lvl_side _).2 (mt hqs.1 hp); linarith⟩

/-- A point of a polygon lies on a half-open piece. -/
theorem _root_.QOU.MathlibExt.PL.Polygon.exists_seg_Ico (P : Polygon ℝ (Fin 3 → ℝ))
    {x : Fin 3 → ℝ} (hx : x ∈ P.carrier) : ∃ i, ∃ u ∈ Ico (0 : ℝ) 1, P.seg i u = x := by
  obtain ⟨i, hi⟩ := mem_iUnion.1 hx
  rw [Polygon.edge_eq_image_seg] at hi
  obtain ⟨u, ⟨h0, h1⟩, rfl⟩ := hi
  rcases h1.eq_or_lt with rfl | h1
  · exact ⟨P.next i, 0, ⟨le_rfl, one_pos⟩, by rw [Polygon.seg_zero, Polygon.seg_one]⟩
  · exact ⟨i, u, ⟨h0, h1⟩, rfl⟩

/-- **Every point of the closure is off the height `0`.** -/
theorem sideHeight_ne_zero (h : ∀ c ∈ w, c.gen ≠ j) {x : Fin 3 → ℝ} (hx : x ∈ (closureLink w).carrier) :
    sideHeight w.length j x ≠ 0 := by
  obtain ⟨a, ha⟩ := mem_iUnion.1 hx
  obtain ⟨i, u, hu, rfl⟩ := Polygon.exists_seg_Ico (closureComp w (repOf w a)) ha
  rw [closureComp_seg]
  have := sideHeight_pt w h ((endPerm w ^ (i.val / passLen w)) (repOf w a))
    (Nat.mod_lt i.val (by have := five_le_passLen w; omega)) hu
  by_cases hp : ((endPerm w ^ (i.val / passLen w)) (repOf w a)).val ≤ j.val
  · exact (this.1 hp).ne
  · exact (this.2 hp).ne'

/-- Every strand lies in the same cycle as a strand whose starting point is on the closure. -/
theorem exists_start_mem (p : Fin n) :
    ∃ q, (endPerm w).SameCycle p q ∧ pt w q 0 0 ∈ (closureLink w).carrier := by
  classical
  obtain ⟨q, hq, hmin⟩ := Finset.exists_min_image (Finset.univ.filter ((endPerm w).SameCycle p)) id
    ⟨p, by simpa using Equiv.Perm.SameCycle.refl _ _⟩
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, id] at hq hmin
  refine ⟨q, hq, ?_⟩
  have hr : q ∈ reps w := by
    simp only [reps, Finset.mem_filter, Finset.mem_univ, true_and]
    exact fun s hs => hmin s (hq.trans hs)
  obtain ⟨a, ha⟩ : q ∈ range ((reps w).orderEmbOfFin rfl) := by
    rw [Finset.range_orderEmbOfFin]; exact hr
  refine mem_iUnion.2 ⟨a, mem_iUnion.2 ⟨⟨0, Nat.succ_pos _⟩, ?_⟩⟩
  rw [Polygon.edge_eq_image_seg]
  refine ⟨0, ⟨le_rfl, zero_le_one⟩, (closureComp_seg w (repOf w a) _ 0).trans ?_⟩
  simp only [Nat.zero_div, Nat.zero_mod, pow_zero, Equiv.Perm.one_apply]
  exact congrArg (fun r => pt w r 0 0) ha

/-- **The closure has points at heights of both signs.** -/
theorem exists_sideHeight (h : ∀ c ∈ w, c.gen ≠ j) :
    (∃ x ∈ (closureLink w).carrier, 0 < sideHeight w.length j x) ∧
      ∃ x ∈ (closureLink w).carrier, sideHeight w.length j x < 0 := by
  have hk : 0 < passLen w := by have := five_le_passLen w; omega
  constructor
  · obtain ⟨q, hq, hm⟩ := exists_start_mem w (hiIdx j)
    refine ⟨_, hm, (sideHeight_pt w h q hk ⟨le_rfl, one_pos⟩).2 ?_⟩
    rw [sameCycle_le_iff w h hq]; simp [hiIdx]
  · obtain ⟨q, hq, hm⟩ := exists_start_mem w (loIdx j)
    refine ⟨_, hm, (sideHeight_pt w h q hk ⟨le_rfl, one_pos⟩).1 ?_⟩
    rw [sameCycle_le_iff w h hq]; simp [loIdx]

end QOU.MathlibExt.PL.GeomBraid
