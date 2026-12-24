import QOU.MassTheory.FiveTwoOffset.Bounds

/-!
# Perturbation bounds for the 5₂ offset (bean qou-sdx1)

How far the finite tower sums and the offset move when the `E`-values and the tower values
are replaced by nearby centres. Over any ordered field; nothing here takes a limit.

* `pk_lip`: `P_k` moves by at most `(6B + 13)δ` when `E₁, E₂` move by `δ` and the c-slot by `4δ`;
* `sumP_lip`, `sumM_lip`: the six-summand tower sums move by at most `500δ`;
* `offset_lip`: `offsetFormula` moves by at most `12(2Mε + ε²)` when its twelve entries move by
  `ε` around centres bounded by `M`.
-/

namespace QOU.Mass.FiveTwoOffset

variable {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F]

theorem pk_lip {k : ℕ} (hk : k ≤ 2) {b e1 e2 c e1' e2' c' B δ : F} (hb : |b| ≤ B)
    (h1 : |e1| ≤ 1 / 3) (h1' : |e1'| ≤ 1 / 3) (d1 : |e1 - e1'| ≤ δ) (d2 : |e2 - e2'| ≤ δ)
    (dc : |c - c'| ≤ 4 * δ) : |pk k b e1 e2 c - pk k b e1' e2' c'| ≤ (6 * B + 13) * δ := by
  have hδ : 0 ≤ δ := le_trans (abs_nonneg _) d1
  have hB : 0 ≤ B := le_trans (abs_nonneg _) hb
  have hBδ : 0 ≤ B * δ := mul_nonneg hB hδ
  obtain ⟨d1a, d1b⟩ := abs_le.mp d1
  obtain ⟨d2a, d2b⟩ := abs_le.mp d2
  obtain ⟨dca, dcb⟩ := abs_le.mp dc
  interval_cases k
  · simp only [pk, sub_self, abs_zero]; nlinarith
  · simp only [pk]; rw [abs_le]; constructor <;> nlinarith
  · simp only [pk]
    obtain ⟨ba, bb⟩ := abs_le.mp hb
    obtain ⟨ea, eb⟩ := abs_le.mp h1
    obtain ⟨ea', eb'⟩ := abs_le.mp h1'
    have hx : |2 * b - 3 * e1 - 3 * e1'| ≤ 2 * B + 2 := by
      rw [abs_le]; constructor <;> linarith
    have hm : |(e1' - e1) * (2 * b - 3 * e1 - 3 * e1')| ≤ δ * (2 * B + 2) := by
      rw [abs_mul, abs_sub_comm]
      exact mul_le_mul d1 hx (abs_nonneg _) hδ
    obtain ⟨ma, mb⟩ := abs_le.mp hm
    have key : (b - 3 * e1) ^ 2 - 3 * e2 - c - ((b - 3 * e1') ^ 2 - 3 * e2' - c') =
        3 * ((e1' - e1) * (2 * b - 3 * e1 - 3 * e1')) - 3 * (e2 - e2') - (c - c') := by ring
    rw [key, abs_le]; constructor <;> linarith

theorem weight_le {q : F} (h0 : 0 ≤ q) (h1 : q ≤ 1 / 10) (e n : ℕ) :
    |q ^ e / poch q n ^ 3| ≤ 729 / 512 := by
  have hp : 0 < poch q n := by have := eight_ninths_le_poch h0 h1 n; linarith
  rw [abs_of_nonneg (by positivity), div_eq_mul_one_div]
  have hq : q ^ e ≤ 1 := pow_le_one₀ h0 (by linarith)
  calc q ^ e * (1 / poch q n ^ 3) ≤ 1 * (729 / 512) :=
        mul_le_mul hq (inv_poch_cube_le h0 h1 n) (by positivity) zero_le_one
    _ = 729 / 512 := one_mul _

/-- Hypotheses: the `E`-values and their centres `e` on the indices the six-summand sums use. -/
structure ENear (E e : ℕ → ℕ → F) (δ : F) : Prop where
  d1 : ∀ n, n < 6 → |E 1 n - e 1 n| ≤ δ
  d2 : ∀ n, n < 6 → |E 2 n - e 2 n| ≤ δ
  b1 : ∀ n, n < 6 → |E 1 n| ≤ 1 / 3
  c1 : ∀ n, n < 6 → |e 1 n| ≤ 1 / 3

theorem termP_lip {E e : ℕ → ℕ → F} {δ : F} (h : ENear E e δ) {q : F} (h0 : 0 ≤ q)
    (h1 : q ≤ 1 / 10) {k j : ℕ} (hk : k ≤ 2) (hj : j ≤ 2) {n : ℕ} (hn : n < 6) :
    |termP E q k j n - termP e q k j n| ≤ 729 / 512 * ((6 * (2 * (n : F) + 2) + 13) * δ) := by
  unfold termP
  rw [← mul_sub, abs_mul]
  have hb : |2 * (n : F) + j| ≤ 2 * n + 2 := by
    have : (j : F) ≤ 2 := by exact_mod_cast hj
    rw [abs_of_nonneg (by positivity)]; linarith
  have hc : |cPlus (E 2 0) - cPlus (e 2 0)| ≤ 4 * δ := by
    have := h.d2 0 (by norm_num)
    unfold cPlus
    rw [show 1 / 6 - 4 * E 2 0 - (1 / 6 - 4 * e 2 0) = -4 * (E 2 0 - e 2 0) by ring, abs_mul]
    norm_num; linarith
  have hP := pk_lip hk hb (h.b1 n hn) (h.c1 n hn) (h.d1 n hn) (h.d2 n hn) hc
  exact mul_le_mul (weight_le h0 h1 _ _) hP (abs_nonneg _) (by norm_num)

theorem termM_lip {E e : ℕ → ℕ → F} {δ : F} (h : ENear E e δ) {q : F} (h0 : 0 ≤ q)
    (h1 : q ≤ 1 / 10) {k j : ℕ} (hk : k ≤ 2) (hj : j ≤ 2) {n : ℕ} (hn : n < 6) :
    |termM E q k j n - termM e q k j n| ≤ 729 / 512 * ((6 * (2 * (n : F) + 2) + 13) * δ) := by
  unfold termM
  rw [← mul_sub, abs_mul,
    show (-1 : F) ^ n * q ^ expM j n / poch q n ^ 3 = (-1) ^ n * (q ^ expM j n / poch q n ^ 3)
      by ring, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul]
  have hb : |(n : F) + j - 1 / 2| ≤ 2 * n + 2 := by
    have : (j : F) ≤ 2 := by exact_mod_cast hj
    have : (0 : F) ≤ j := Nat.cast_nonneg j
    have : (0 : F) ≤ n := Nat.cast_nonneg n
    rw [abs_le]; constructor <;> linarith
  have hc : |cMinus (E 2 0) - cMinus (e 2 0)| ≤ 4 * δ := by
    have := h.d2 0 (by norm_num)
    have hδ : 0 ≤ δ := le_trans (abs_nonneg _) this
    unfold cMinus
    rw [show 1 / 12 - 2 * E 2 0 - (1 / 12 - 2 * e 2 0) = -2 * (E 2 0 - e 2 0) by ring, abs_mul]
    norm_num; linarith
  have hP := pk_lip hk hb (h.b1 n hn) (h.c1 n hn) (h.d1 n hn) (h.d2 n hn) hc
  exact mul_le_mul (weight_le h0 h1 _ _) hP (abs_nonneg _) (by norm_num)

theorem sum_six_lip {f g : ℕ → F} {δ : F} (hδ : 0 ≤ δ)
    (h : ∀ n, n < 6 → |f n - g n| ≤ 729 / 512 * ((6 * (2 * (n : F) + 2) + 13) * δ)) :
    |∑ n ∈ Finset.range 6, f n - ∑ n ∈ Finset.range 6, g n| ≤ 500 * δ := by
  rw [← Finset.sum_sub_distrib]
  refine le_trans (Finset.abs_sum_le_sum_abs _ _) ?_
  refine le_trans (Finset.sum_le_sum (fun n hn => h n (Finset.mem_range.mp hn))) ?_
  simp only [Finset.sum_range_succ, Finset.sum_range_zero]
  norm_num; nlinarith

theorem sumP_lip {E e : ℕ → ℕ → F} {δ : F} (h : ENear E e δ) {q : F} (h0 : 0 ≤ q)
    (h1 : q ≤ 1 / 10) {k j : ℕ} (hk : k ≤ 2) (hj : j ≤ 2) :
    |∑ n ∈ Finset.range 6, termP E q k j n - ∑ n ∈ Finset.range 6, termP e q k j n| ≤ 500 * δ :=
  sum_six_lip (le_trans (abs_nonneg _) (h.d1 0 (by norm_num)))
    (fun _ hn => termP_lip h h0 h1 hk hj hn)

theorem sumM_lip {E e : ℕ → ℕ → F} {δ : F} (h : ENear E e δ) {q : F} (h0 : 0 ≤ q)
    (h1 : q ≤ 1 / 10) {k j : ℕ} (hk : k ≤ 2) (hj : j ≤ 2) :
    |∑ n ∈ Finset.range 6, termM E q k j n - ∑ n ∈ Finset.range 6, termM e q k j n| ≤ 500 * δ :=
  sum_six_lip (le_trans (abs_nonneg _) (h.d1 0 (by norm_num)))
    (fun _ hn => termM_lip h h0 h1 hk hj hn)

theorem prod_lip {x y a b M ε : F} (hx : |x - a| ≤ ε) (hy : |y - b| ≤ ε) (ha : |a| ≤ M)
    (hb : |b| ≤ M) : |x * y - a * b| ≤ 2 * M * ε + ε * ε := by
  have hε : 0 ≤ ε := le_trans (abs_nonneg _) hx
  have hM : 0 ≤ M := le_trans (abs_nonneg _) ha
  have hY : |y| ≤ M + ε := by
    calc |y| = |(y - b) + b| := by ring_nf
      _ ≤ |y - b| + |b| := abs_add_le _ _
      _ ≤ M + ε := by linarith
  rw [show x * y - a * b = (x - a) * y + a * (y - b) by ring]
  calc |(x - a) * y + a * (y - b)| ≤ |x - a| * |y| + |a| * |y - b| := by
        refine le_trans (abs_add_le _ _) ?_; rw [abs_mul, abs_mul]
    _ ≤ ε * (M + ε) + M * ε := by
        gcongr
    _ = 2 * M * ε + ε * ε := by ring

/-- **Perturbation of the offset** in its twelve entries. -/
theorem offset_lip {hp hm a b : ℕ → ℕ → F} {M ε : F}
    (ha : ∀ k j, k ≤ 2 → 1 ≤ j → j ≤ 2 → |a k j| ≤ M)
    (hb : ∀ k j, k ≤ 2 → 1 ≤ j → j ≤ 2 → |b k j| ≤ M)
    (hpa : ∀ k j, k ≤ 2 → 1 ≤ j → j ≤ 2 → |hp k j - a k j| ≤ ε)
    (hmb : ∀ k j, k ≤ 2 → 1 ≤ j → j ≤ 2 → |hm k j - b k j| ≤ ε) :
    |offsetFormula hp hm - offsetFormula a b| ≤ 12 * (2 * M * ε + ε * ε) := by
  have p : ∀ k j k' j', k ≤ 2 → 1 ≤ j → j ≤ 2 → k' ≤ 2 → 1 ≤ j' → j' ≤ 2 →
      |hm k j * hp k' j' - b k j * a k' j'| ≤ 2 * M * ε + ε * ε :=
    fun k j k' j' h1 h2 h3 h4 h5 h6 =>
      prod_lip (hmb k j h1 h2 h3) (hpa k' j' h4 h5 h6) (hb k j h1 h2 h3) (ha k' j' h4 h5 h6)
  have q1 := abs_le.mp (p 2 1 0 1 (by norm_num) le_rfl (by norm_num) (by norm_num) le_rfl (by norm_num))
  have q2 := abs_le.mp (p 2 1 0 2 (by norm_num) le_rfl (by norm_num) (by norm_num) (by norm_num) le_rfl)
  have q3 := abs_le.mp (p 1 1 1 1 (by norm_num) le_rfl (by norm_num) (by norm_num) le_rfl (by norm_num))
  have q4 := abs_le.mp (p 1 1 1 2 (by norm_num) le_rfl (by norm_num) (by norm_num) (by norm_num) le_rfl)
  have q5 := abs_le.mp (p 0 1 2 1 (by norm_num) le_rfl (by norm_num) (by norm_num) le_rfl (by norm_num))
  have q6 := abs_le.mp (p 0 1 2 2 (by norm_num) le_rfl (by norm_num) (by norm_num) (by norm_num) le_rfl)
  have r1 := abs_le.mp (p 0 2 2 1 (by norm_num) (by norm_num) le_rfl (by norm_num) le_rfl (by norm_num))
  have r2 := abs_le.mp (p 1 2 1 1 (by norm_num) (by norm_num) le_rfl (by norm_num) le_rfl (by norm_num))
  have r3 := abs_le.mp (p 2 2 0 1 (by norm_num) (by norm_num) le_rfl (by norm_num) le_rfl (by norm_num))
  have r4 := abs_le.mp (p 0 2 2 2 (by norm_num) (by norm_num) le_rfl (by norm_num) (by norm_num) le_rfl)
  have r5 := abs_le.mp (p 1 2 1 2 (by norm_num) (by norm_num) le_rfl (by norm_num) (by norm_num) le_rfl)
  have r6 := abs_le.mp (p 2 2 0 2 (by norm_num) (by norm_num) le_rfl (by norm_num) (by norm_num) le_rfl)
  have key : offsetFormula hp hm - offsetFormula a b =
      ((hm 2 1 * hp 0 1 - b 2 1 * a 0 1) + (hm 2 1 * hp 0 2 - b 2 1 * a 0 2)
        + 2 * (hm 1 1 * hp 1 1 - b 1 1 * a 1 1) + 2 * (hm 1 1 * hp 1 2 - b 1 1 * a 1 2)
        + (hm 0 1 * hp 2 1 - b 0 1 * a 2 1) + (hm 0 1 * hp 2 2 - b 0 1 * a 2 2)) / 2
      - (3 * (hm 0 2 * hp 2 1 - b 0 2 * a 2 1) + 6 * (hm 1 2 * hp 1 1 - b 1 2 * a 1 1)
        + 3 * (hm 2 2 * hp 0 1 - b 2 2 * a 0 1) - (hm 0 2 * hp 2 2 - b 0 2 * a 2 2)
        - 2 * (hm 1 2 * hp 1 2 - b 1 2 * a 1 2) - (hm 2 2 * hp 0 2 - b 2 2 * a 0 2)) / 2 := by
    unfold offsetFormula; ring
  rw [key, abs_le]; constructor <;> linarith

end QOU.Mass.FiveTwoOffset
