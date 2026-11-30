import MathlibExt.CitedLatticeBonds

/-!
# Nearest-neighbour bonds in the cuboctahedron, for every radius

`cub R` is the set of FCC lattice points in the `R`-th dilate of the
cuboctahedron (`MathlibExt.CitedLattice.cub`). Its count is the Ehrhart
polynomial (`cub_count_all_unconditional`). `ordBonds` counts ordered
nearest-neighbour pairs inside a point set (F8's definition, in
`CitedLatticeBonds`).

Main result:

* `cub_bonds : ordBonds (cub R) = 2 * (20 R³ + 12 R² + 4 R)`, for every `R`,
  so the cuboctahedron has `E(R) = 20 R³ + 12 R² + 4 R` unordered bonds.

How the proof goes:
1. Split `isNN` by which coordinate is held fixed. The three bond families
   are one canonical sum `Kc`, so `ordBonds (cub R) = 3 * Kc R`
   (`ordBonds_cub_eq_Kc`).
2. Fold each coordinate with `a ↦ |a − R|`. Adjacent pairs fold to
   `(y, y+1)` and `(y+1, y)` (`adj_fold`), giving
   `Kc = 8 Σ_{y₁,y₂<R} J(y₁+y₂+1)` with
   `J(s) = 2R+1` for `s ≤ R` and `4R+1−2s` otherwise (`Kc_eq`).
3. Each row sums in closed form (`Jrow`), which leaves a sum of squares.

Checked numerically for `R ≤ 6` before the proof. Axioms: `propext`,
`Classical.choice`, `Quot.sound` only; no `sorry`.
-/

namespace MathlibExt.CitedLattice

open Finset

/-! ### Bridge: `ordBonds (cub R)` as a six-fold sum -/

theorem filter_sum {α : Type*} (L : List α) (P : α → Bool) (g : α → ℕ) :
    ((L.filter P).map g).sum = (L.map fun x => if P x then g x else 0).sum := by
  induction L with
  | nil => simp
  | cons x L ih => by_cases h : P x <;> simp [h, ih]

theorem cub_sum_eq (R : ℕ) (g : ℕ × ℕ × ℕ → ℕ) :
    ((cub R).map g).sum = ∑ a ∈ range (2 * R + 1), ∑ b ∈ range (2 * R + 1),
      ∑ c ∈ range (2 * R + 1), cubInd R a b c * g (a, b, c) := by
  rw [cub, filter_sum, sum_flatMap, list_sum_map_range]
  refine sum_congr rfl fun a _ => ?_
  rw [sum_flatMap, list_sum_map_range]
  refine sum_congr rfl fun b _ => ?_
  rw [List.map_map, list_sum_map_range]
  refine sum_congr rfl fun c _ => ?_
  simp only [Function.comp_apply, cubInd]
  by_cases h : (a + b + c + R) % 2 = 0 ∧ ad a R + ad b R + ad c R ≤ 2 * R
  · rw [if_pos h, if_pos (by simpa using h), one_mul]
  · rw [if_neg h, if_neg (by simpa using h), zero_mul]

theorem ordBonds_cub (R : ℕ) :
    ordBonds (cub R) = ∑ a ∈ range (2 * R + 1), ∑ b ∈ range (2 * R + 1),
      ∑ c ∈ range (2 * R + 1), ∑ a' ∈ range (2 * R + 1), ∑ b' ∈ range (2 * R + 1),
        ∑ c' ∈ range (2 * R + 1), cubInd R a b c * cubInd R a' b' c'
          * (if isNN (a, b, c) (a', b', c') then 1 else 0) := by
  rw [ordBonds, foldl_add, zero_add, cub_sum_eq]
  refine sum_congr rfl fun a _ => sum_congr rfl fun b _ => sum_congr rfl fun c _ => ?_
  rw [countP_eq_sum, cub_sum_eq, mul_sum]
  refine sum_congr rfl fun a' _ => ?_
  rw [mul_sum]
  refine sum_congr rfl fun b' _ => ?_
  rw [mul_sum]
  refine sum_congr rfl fun c' _ => by ring

/-! ### A bond fixes one coordinate and moves the other two by one -/

theorem isNN_split (a b c a' b' c' : ℕ) :
    (if isNN (a, b, c) (a', b', c') then 1 else 0)
      = (if c = c' ∧ ad a a' = 1 ∧ ad b b' = 1 then 1 else 0)
        + (if b = b' ∧ ad a a' = 1 ∧ ad c c' = 1 then 1 else 0)
        + (if a = a' ∧ ad b b' = 1 ∧ ad c c' = 1 then 1 else 0) := by
  by_cases h : isNN (a, b, c) (a', b', c') = true
  · rw [if_pos h]
    simp only [isNN, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
    unfold ad at h ⊢
    split_ifs <;> omega
  · rw [if_neg h]
    simp only [isNN, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, not_and] at h
    unfold ad at h ⊢
    split_ifs <;> omega

/-! ### Folding an adjacent pair of coordinates -/

theorem pair_fold (R : ℕ) (g : ℕ → ℕ → ℕ) :
    ∑ a ∈ range (2 * R), g (ad a R) (ad (a + 1) R) = ∑ y ∈ range R, (g y (y + 1) + g (y + 1) y) := by
  rw [show 2 * R = R + R by ring, sum_range_add, sum_add_distrib, add_comm]
  congr 1
  · exact sum_congr rfl fun x _ => by congr 1 <;> unfold ad <;> omega
  · rw [← sum_range_reflect (fun y => g (y + 1) y) R]
    exact sum_congr rfl fun a ha => by
      have := mem_range.mp ha; congr 1 <;> unfold ad <;> omega

theorem adj_split (a a' h : ℕ) :
    (if ad a a' = 1 then h else 0) = (if a' = a + 1 then h else 0) + (if a' + 1 = a then h else 0) := by
  unfold ad; split_ifs <;> omega

theorem adj_fold (R : ℕ) (f : ℕ → ℕ → ℕ) :
    ∑ a ∈ range (2 * R + 1), ∑ a' ∈ range (2 * R + 1), (if ad a a' = 1 then f (ad a R) (ad a' R) else 0)
      = 2 * ∑ y ∈ range R, (f y (y + 1) + f (y + 1) y) := by
  have inner : ∀ a, a < 2 * R + 1 →
      ∑ a' ∈ range (2 * R + 1), (if ad a a' = 1 then f (ad a R) (ad a' R) else 0)
      = (if a + 1 < 2 * R + 1 then f (ad a R) (ad (a + 1) R) else 0)
        + (if 1 ≤ a then f (ad a R) (ad (a - 1) R) else 0) := by
    intro a haR
    simp only [adj_split, sum_add_distrib]
    congr 1
    · rw [sum_ite_eq' (range (2 * R + 1)) (a + 1)]; simp only [mem_range]
    · rw [sum_single (2 * R + 1) (a - 1) _ fun x hx => if_neg (by omega)]
      by_cases h1 : 1 ≤ a
      · rw [if_pos (by omega), if_pos (by omega : a - 1 + 1 = a), if_pos h1]
      · rw [if_neg h1]; split_ifs <;> first | rfl | omega
  rw [sum_congr rfl fun a ha => inner a (mem_range.mp ha), sum_add_distrib]
  rw [sum_range_succ, if_neg (by omega), add_zero]
  rw [sum_range_succ', if_neg (by omega), add_zero]
  simp only [show ∀ i, i + 1 - 1 = i from fun i => rfl, if_pos (Nat.le_add_left 1 _)]
  rw [sum_congr rfl fun a ha => if_pos (by have := mem_range.mp ha; omega)]
  rw [pair_fold R f, pair_fold R (fun u v => f v u)]
  rw [two_mul, ← sum_add_distrib, ← sum_add_distrib]
  exact sum_congr rfl fun y _ => by abel

/-! ### The three bond types are one canonical sum -/

/-- The canonical bond sum: `z` fixed, `x` and `y` each move by one. -/
def Kc (R : ℕ) : ℕ :=
  ∑ z ∈ range (2 * R + 1), ∑ x ∈ range (2 * R + 1), ∑ x' ∈ range (2 * R + 1),
    ∑ y ∈ range (2 * R + 1), ∑ y' ∈ range (2 * R + 1),
      (if ad x x' = 1 then (if ad y y' = 1 then cubInd R x y z * cubInd R x' y' z else 0) else 0)

theorem cubInd_swap23 (R a b c : ℕ) : cubInd R a b c = cubInd R a c b := by
  unfold cubInd
  rw [show a + b + c + R = a + c + b + R by ring,
    show ad a R + ad b R + ad c R = ad a R + ad c R + ad b R by ring]

theorem cubInd_cycle (R a b c : ℕ) : cubInd R a b c = cubInd R b c a := by
  unfold cubInd
  rw [show a + b + c + R = b + c + a + R by ring,
    show ad a R + ad b R + ad c R = ad b R + ad c R + ad a R by ring]

theorem pieceC (R : ℕ) :
    ∑ a ∈ range (2 * R + 1), ∑ b ∈ range (2 * R + 1), ∑ c ∈ range (2 * R + 1),
      ∑ a' ∈ range (2 * R + 1), ∑ b' ∈ range (2 * R + 1), ∑ c' ∈ range (2 * R + 1),
        cubInd R a b c * cubInd R a' b' c'
          * (if c = c' ∧ ad a a' = 1 ∧ ad b b' = 1 then 1 else 0) = Kc R := by
  have hcol : ∀ a b c a' b', c < 2 * R + 1 → ∑ c' ∈ range (2 * R + 1),
      cubInd R a b c * cubInd R a' b' c' * (if c = c' ∧ ad a a' = 1 ∧ ad b b' = 1 then 1 else 0)
      = (if ad a a' = 1 then (if ad b b' = 1 then cubInd R a b c * cubInd R a' b' c else 0) else 0) := by
    intro a b c a' b' hc
    rw [sum_single (2 * R + 1) c _ fun c' hc' => by rw [if_neg (fun h => hc' h.1.symm), mul_zero]]
    rw [if_pos hc]
    by_cases h1 : ad a a' = 1 <;> by_cases h2 : ad b b' = 1 <;> simp [h1, h2]
  rw [sum_congr rfl fun a _ => sum_congr rfl fun b _ => sum_congr rfl fun c hc =>
    sum_congr rfl fun a' _ => sum_congr rfl fun b' _ => hcol a b c a' b' (mem_range.mp hc)]
  unfold Kc
  rw [sum_congr rfl fun a _ => sum_comm, sum_comm]
  exact sum_congr rfl fun c _ => sum_congr rfl fun a _ => sum_comm

theorem pieceB (R : ℕ) :
    ∑ a ∈ range (2 * R + 1), ∑ b ∈ range (2 * R + 1), ∑ c ∈ range (2 * R + 1),
      ∑ a' ∈ range (2 * R + 1), ∑ b' ∈ range (2 * R + 1), ∑ c' ∈ range (2 * R + 1),
        cubInd R a b c * cubInd R a' b' c'
          * (if b = b' ∧ ad a a' = 1 ∧ ad c c' = 1 then 1 else 0) = Kc R := by
  have hcol : ∀ a b c a', b < 2 * R + 1 → ∑ b' ∈ range (2 * R + 1), ∑ c' ∈ range (2 * R + 1),
      cubInd R a b c * cubInd R a' b' c' * (if b = b' ∧ ad a a' = 1 ∧ ad c c' = 1 then 1 else 0)
      = ∑ c' ∈ range (2 * R + 1),
          (if ad a a' = 1 then (if ad c c' = 1 then cubInd R a c b * cubInd R a' c' b else 0)
            else 0) := by
    intro a b c a' hb
    rw [sum_single (2 * R + 1) b _ fun b' hb' => sum_eq_zero fun c' _ => by
      rw [if_neg (fun h => hb' h.1.symm), mul_zero]]
    rw [if_pos hb]
    refine sum_congr rfl fun c' _ => ?_
    rw [cubInd_swap23 R a b c, cubInd_swap23 R a' b c']
    by_cases h1 : ad a a' = 1 <;> by_cases h2 : ad c c' = 1 <;> simp [h1, h2]
  rw [sum_congr rfl fun a _ => sum_congr rfl fun b hb => sum_congr rfl fun c _ =>
    sum_congr rfl fun a' _ => hcol a b c a' (mem_range.mp hb)]
  unfold Kc
  rw [sum_comm]
  exact sum_congr rfl fun b _ => sum_congr rfl fun a _ => sum_comm

theorem pieceA (R : ℕ) :
    ∑ a ∈ range (2 * R + 1), ∑ b ∈ range (2 * R + 1), ∑ c ∈ range (2 * R + 1),
      ∑ a' ∈ range (2 * R + 1), ∑ b' ∈ range (2 * R + 1), ∑ c' ∈ range (2 * R + 1),
        cubInd R a b c * cubInd R a' b' c'
          * (if a = a' ∧ ad b b' = 1 ∧ ad c c' = 1 then 1 else 0) = Kc R := by
  have hcol : ∀ a b c, a < 2 * R + 1 → ∑ a' ∈ range (2 * R + 1), ∑ b' ∈ range (2 * R + 1),
      ∑ c' ∈ range (2 * R + 1),
      cubInd R a b c * cubInd R a' b' c' * (if a = a' ∧ ad b b' = 1 ∧ ad c c' = 1 then 1 else 0)
      = ∑ b' ∈ range (2 * R + 1), ∑ c' ∈ range (2 * R + 1),
          (if ad b b' = 1 then (if ad c c' = 1 then cubInd R b c a * cubInd R b' c' a else 0)
            else 0) := by
    intro a b c ha
    rw [sum_single (2 * R + 1) a _ fun a' ha' => sum_eq_zero fun b' _ => sum_eq_zero fun c' _ => by
      rw [if_neg (fun h => ha' h.1.symm), mul_zero]]
    rw [if_pos ha]
    refine sum_congr rfl fun b' _ => sum_congr rfl fun c' _ => ?_
    rw [cubInd_cycle R a b c, cubInd_cycle R a b' c']
    by_cases h1 : ad b b' = 1 <;> by_cases h2 : ad c c' = 1 <;> simp [h1, h2]
  rw [sum_congr rfl fun a ha => sum_congr rfl fun b _ => sum_congr rfl fun c _ =>
    hcol a b c (mem_range.mp ha)]
  unfold Kc
  exact sum_congr rfl fun a _ => sum_congr rfl fun b _ => sum_comm

theorem ordBonds_cub_eq_Kc (R : ℕ) : ordBonds (cub R) = 3 * Kc R := by
  rw [ordBonds_cub]
  simp only [isNN_split, mul_add, sum_add_distrib]
  rw [pieceC, pieceB, pieceA]; ring

/-! ### Evaluating the canonical sum -/

theorem sum_ite_pull (N : ℕ) (A : Prop) [Decidable A] (G : ℕ → ℕ → ℕ) :
    ∑ y ∈ range N, ∑ y' ∈ range N, (if A then G y y' else 0)
      = if A then ∑ y ∈ range N, ∑ y' ∈ range N, G y y' else 0 := by
  by_cases h : A <;> simp [h]

/-- The four ordered-bond products at fixed `(y₁, y₂, k)`. -/
theorem four_products (R t1 t2 k : ℕ) :
    foldInd R t1 t2 k * foldInd R (t1 + 1) (t2 + 1) k
      + foldInd R t1 (t2 + 1) k * foldInd R (t1 + 1) t2 k
      + (foldInd R (t1 + 1) t2 k * foldInd R t1 (t2 + 1) k
        + foldInd R (t1 + 1) (t2 + 1) k * foldInd R t1 t2 k)
      = 2 * (if (t1 + t2 + 2 + k) % 2 = 0 ∧ t1 + t2 + 2 + k ≤ 2 * R then 1 else 0)
        + 2 * (if (t1 + t2 + 1 + k) % 2 = 0 ∧ t1 + t2 + 1 + k ≤ 2 * R then 1 else 0) := by
  unfold foldInd; split_ifs <;> omega

/-- `J(s) = 2R+1 − 2·max(0, s−R)`, as the sum of two parity counts. -/
def Jf (R s : ℕ) : ℕ := if s ≤ R then 2 * R + 1 else 4 * R + 1 - 2 * s

theorem two_parCounts (R t : ℕ) (ht : t + 2 ≤ 2 * R) :
    parCount (min R (2 * R - (t + 2))) ((t + 2) % 2)
      + parCount (min R (2 * R - (t + 1))) ((t + 1) % 2) = Jf R (t + 1) := by
  unfold parCount Jf; split_ifs <;> omega

theorem Kc_eq (R : ℕ) : Kc R = 8 * ∑ y₁ ∈ range R, ∑ y₂ ∈ range R, Jf R (y₁ + y₂ + 1) := by
  unfold Kc
  simp only [cubInd_eq]
  -- inner `y` pair
  have hy : ∀ x x' z, ∑ y ∈ range (2 * R + 1), ∑ y' ∈ range (2 * R + 1),
      (if ad x x' = 1 then (if ad y y' = 1 then foldInd R (ad x R) (ad y R) (ad z R)
        * foldInd R (ad x' R) (ad y' R) (ad z R) else 0) else 0)
      = if ad x x' = 1 then 2 * ∑ y₂ ∈ range R,
          (foldInd R (ad x R) y₂ (ad z R) * foldInd R (ad x' R) (y₂ + 1) (ad z R)
            + foldInd R (ad x R) (y₂ + 1) (ad z R) * foldInd R (ad x' R) y₂ (ad z R)) else 0 := by
    intro x x' z
    rw [sum_ite_pull]
    congr 1
    exact adj_fold R (fun β β' => foldInd R (ad x R) β (ad z R) * foldInd R (ad x' R) β' (ad z R))
  simp only [hy]
  -- outer `x` pair
  have hx : ∀ z, ∑ x ∈ range (2 * R + 1), ∑ x' ∈ range (2 * R + 1),
      (if ad x x' = 1 then 2 * ∑ y₂ ∈ range R,
          (foldInd R (ad x R) y₂ (ad z R) * foldInd R (ad x' R) (y₂ + 1) (ad z R)
            + foldInd R (ad x R) (y₂ + 1) (ad z R) * foldInd R (ad x' R) y₂ (ad z R)) else 0)
      = 2 * ∑ y₁ ∈ range R, (2 * ∑ y₂ ∈ range R,
            (foldInd R y₁ y₂ (ad z R) * foldInd R (y₁ + 1) (y₂ + 1) (ad z R)
              + foldInd R y₁ (y₂ + 1) (ad z R) * foldInd R (y₁ + 1) y₂ (ad z R))
          + 2 * ∑ y₂ ∈ range R,
            (foldInd R (y₁ + 1) y₂ (ad z R) * foldInd R y₁ (y₂ + 1) (ad z R)
              + foldInd R (y₁ + 1) (y₂ + 1) (ad z R) * foldInd R y₁ y₂ (ad z R))) :=
    fun z => adj_fold R (fun α α' => 2 * ∑ y₂ ∈ range R,
      (foldInd R α y₂ (ad z R) * foldInd R α' (y₂ + 1) (ad z R)
        + foldInd R α (y₂ + 1) (ad z R) * foldInd R α' y₂ (ad z R)))
  simp only [hx]
  -- the fixed coordinate
  rw [fold_abs R (fun γ => 2 * ∑ y₁ ∈ range R, (2 * ∑ y₂ ∈ range R,
            (foldInd R y₁ y₂ γ * foldInd R (y₁ + 1) (y₂ + 1) γ
              + foldInd R y₁ (y₂ + 1) γ * foldInd R (y₁ + 1) y₂ γ)
          + 2 * ∑ y₂ ∈ range R,
            (foldInd R (y₁ + 1) y₂ γ * foldInd R y₁ (y₂ + 1) γ
              + foldInd R (y₁ + 1) (y₂ + 1) γ * foldInd R y₁ y₂ γ)))]
  -- collect into one triple sum and swap `k` innermost
  have hcol : ∀ k, sgnW k * (2 * ∑ y₁ ∈ range R, (2 * ∑ y₂ ∈ range R,
            (foldInd R y₁ y₂ k * foldInd R (y₁ + 1) (y₂ + 1) k
              + foldInd R y₁ (y₂ + 1) k * foldInd R (y₁ + 1) y₂ k)
          + 2 * ∑ y₂ ∈ range R,
            (foldInd R (y₁ + 1) y₂ k * foldInd R y₁ (y₂ + 1) k
              + foldInd R (y₁ + 1) (y₂ + 1) k * foldInd R y₁ y₂ k)))
      = 4 * ∑ y₁ ∈ range R, ∑ y₂ ∈ range R, sgnW k *
          (2 * (if (y₁ + y₂ + 2 + k) % 2 = 0 ∧ y₁ + y₂ + 2 + k ≤ 2 * R then 1 else 0)
            + 2 * (if (y₁ + y₂ + 1 + k) % 2 = 0 ∧ y₁ + y₂ + 1 + k ≤ 2 * R then 1 else 0)) := by
    intro k
    have hA : ∀ y₁, 2 * ∑ y₂ ∈ range R,
            (foldInd R y₁ y₂ k * foldInd R (y₁ + 1) (y₂ + 1) k
              + foldInd R y₁ (y₂ + 1) k * foldInd R (y₁ + 1) y₂ k)
          + 2 * ∑ y₂ ∈ range R,
            (foldInd R (y₁ + 1) y₂ k * foldInd R y₁ (y₂ + 1) k
              + foldInd R (y₁ + 1) (y₂ + 1) k * foldInd R y₁ y₂ k)
        = ∑ y₂ ∈ range R, 2 *
          (2 * (if (y₁ + y₂ + 2 + k) % 2 = 0 ∧ y₁ + y₂ + 2 + k ≤ 2 * R then 1 else 0)
            + 2 * (if (y₁ + y₂ + 1 + k) % 2 = 0 ∧ y₁ + y₂ + 1 + k ≤ 2 * R then 1 else 0)) := by
      intro y₁
      rw [mul_sum, mul_sum, ← sum_add_distrib]
      exact sum_congr rfl fun y₂ _ => by rw [← four_products]; ring
    simp only [hA]
    simp only [mul_sum]
    exact sum_congr rfl fun y₁ _ => sum_congr rfl fun y₂ _ => by ring
  rw [sum_congr rfl fun k _ => hcol k, ← mul_sum, sum_comm]
  rw [show (8 : ℕ) = 4 * 2 by norm_num, mul_assoc]
  congr 1
  rw [mul_sum]
  refine sum_congr rfl fun y₁ hy₁ => ?_
  rw [sum_comm, mul_sum]
  refine sum_congr rfl fun y₂ hy₂ => ?_
  have h1 := mem_range.mp hy₁; have h2 := mem_range.mp hy₂
  have e2 := inner_eq R (y₁ + y₂ + 2) (by omega)
  have e1 := inner_eq R (y₁ + y₂ + 1) (by omega)
  have hs : ∀ k, sgnW k * (2 * (if (y₁ + y₂ + 2 + k) % 2 = 0 ∧ y₁ + y₂ + 2 + k ≤ 2 * R then 1 else 0)
        + 2 * (if (y₁ + y₂ + 1 + k) % 2 = 0 ∧ y₁ + y₂ + 1 + k ≤ 2 * R then 1 else 0))
      = 2 * (sgnW k * (if (y₁ + y₂ + 2 + k) % 2 = 0 ∧ y₁ + y₂ + 2 + k ≤ 2 * R then 1 else 0))
        + 2 * (sgnW k * (if (y₁ + y₂ + 1 + k) % 2 = 0 ∧ y₁ + y₂ + 1 + k ≤ 2 * R then 1 else 0)) :=
    fun k => by ring
  rw [sum_congr rfl fun k _ => hs k, sum_add_distrib, ← mul_sum, ← mul_sum, e2, e1, ← mul_add,
    two_parCounts R (y₁ + y₂) (by omega)]

/-- `Σ_{y₂<R} J(y₁+y₂+1) + y₁(y₁+1) = R(2R+1)` for `y₁ < R`. -/
theorem Jrow (R y₁ : ℕ) (h : y₁ < R) :
    ∑ y₂ ∈ range R, Jf R (y₁ + y₂ + 1) + y₁ * (y₁ + 1) = R * (2 * R + 1) := by
  obtain ⟨d, rfl⟩ : ∃ d, R = d + y₁ := ⟨R - y₁, by omega⟩
  rw [sum_range_add]
  have hA : ∑ y₂ ∈ range d, Jf (d + y₁) (y₁ + y₂ + 1) = d * (2 * (d + y₁) + 1) := by
    rw [sum_congr rfl fun y₂ hy => by
      have := mem_range.mp hy; unfold Jf; rw [if_pos (by omega)]]
    simp
  have hB : ∀ m, m ≤ y₁ → ∑ x ∈ range m, Jf (d + y₁) (y₁ + (d + x) + 1)
      + m * (m + 1) = m * (2 * (d + y₁) + 1) := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      intro hm
      rw [sum_range_succ]
      have := ih (by omega)
      have hJ : Jf (d + y₁) (y₁ + (d + m) + 1) = 4 * (d + y₁) + 1 - 2 * (y₁ + (d + m) + 1) := by
        unfold Jf; rw [if_neg (by omega)]
      rw [hJ]
      zify [show 2 * (y₁ + (d + m) + 1) ≤ 4 * (d + y₁) + 1 by omega] at this ⊢
      linear_combination this
  have := hB y₁ le_rfl
  rw [hA]
  zify at this ⊢
  linear_combination this

theorem ysq_sum (n : ℕ) : 3 * ∑ y ∈ range n, y * (y + 1) = (n - 1) * n * (n + 1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ, mul_add, ih]
    cases n with
    | zero => simp
    | succ n => simp only [Nat.add_sub_cancel]; ring

/-- **F8's cuboctahedron bond count, for every `R`:** `ordBonds (cub R) = 2·(20R³ + 12R² + 4R)`. -/
theorem cub_bonds (R : ℕ) : ordBonds (cub R) = 2 * (20 * R ^ 3 + 12 * R ^ 2 + 4 * R) := by
  rw [ordBonds_cub_eq_Kc, Kc_eq]
  have hrow : ∑ y₁ ∈ range R, ∑ y₂ ∈ range R, Jf R (y₁ + y₂ + 1)
      + ∑ y₁ ∈ range R, y₁ * (y₁ + 1) = R * (R * (2 * R + 1)) := by
    rw [← sum_add_distrib, sum_congr rfl fun y₁ hy => Jrow R y₁ (mem_range.mp hy)]
    simp
  have hy := ysq_sum R
  rcases Nat.eq_zero_or_pos R with rfl | hR
  · simp
  zify [show 1 ≤ R by omega] at hrow hy ⊢
  linear_combination 24 * hrow - 8 * hy

end MathlibExt.CitedLattice
