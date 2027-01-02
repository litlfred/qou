import QOU.Nuclear.FiveTwoStokesIndex
import Mathlib.RingTheory.LaurentSeries

/-!
# The two constants of `5₂` from the index: every item in one theorem

`FiveTwoStokesIndex` computes the two constants as finite sums of coefficients. Here the same numbers
are the constant terms of products of Laurent series in `t` over `ℤ`, with `q = t²`:

* `rotL m s` is the series `N_{m,s}`; its coefficients are finite sums, and it starts at `t⁻¹⁵` or
  later;
* `inQ` puts a power series in `q` into the Laurent series in `t`, and `inQ_serC` says that the six
  factors solve `den * x = num`;
* `coeff_mul_window` reads a coefficient of a product from a finite window.
-/

namespace QOU.QBeta.FiveTwoIndex

open QOU.QBeta.TetIndexDegree QOU.QBeta.TetIndexTriality Finset

/-- A shortcut: the search for powers of Laurent series does not end without it. -/
noncomputable local instance : Monoid (LaurentSeries ℤ) :=
  (HahnSeries.instCommRing (Γ := ℤ) (R := ℤ)).toCommSemiring.toSemiring.toMonoidWithZero.toMonoid

/-- The series `N_{m,s}` for `|m|, |s| ≤ 2`; it is `0` outside this range. -/
noncomputable def rotL (m s : ℤ) : LaurentSeries ℤ :=
  HahnSeries.ofSuppBddBelow (fun n => if |m| ≤ 2 ∧ |s| ≤ 2 then rot m s n else 0)
    ⟨-15, fun n hn => not_lt.mp fun h => hn (by
      change (if |m| ≤ 2 ∧ |s| ≤ 2 then rot m s n else 0) = 0
      split_ifs with h2
      · exact rot_low h2.1 h2.2 h
      · rfl)⟩

theorem rotL_coeff {m s : ℤ} (hm : |m| ≤ 2) (hs : |s| ≤ 2) (n : ℤ) :
    (rotL m s).coeff n = rot m s n := if_pos ⟨hm, hs⟩

/-- Doubling the exponent. -/
def dbl : ℕ →+ ℤ where
  toFun n := 2 * n
  map_zero' := rfl
  map_add' a b := by push_cast; ring

/-- A power series in `q`, as a Laurent series in `t` with `q = t²`. -/
noncomputable def inQ : PowerSeries ℤ →+* LaurentSeries ℤ :=
  (HahnSeries.embDomainRingHom dbl (fun a b h => by change (2 : ℤ) * a = 2 * b at h; omega)
    (fun a b => by change (2 : ℤ) * a ≤ 2 * b ↔ _; omega)).comp
    (HahnSeries.toPowerSeries (R := ℤ)).symm.toRingHom

theorem inQ_coeff (c : ℕ → ℤ) (k : ℤ) : (inQ (PowerSeries.mk c)).coeff k = tq c k := by
  unfold tq
  split_ifs with h
  · obtain ⟨j, rfl⟩ : ∃ j : ℕ, k = 2 * j := ⟨(k / 2).toNat, by omega⟩
    have h1 : (2 * (j : ℤ) / 2).toNat = j := by omega
    rw [h1]
    exact (HahnSeries.embDomain_coeff (f := ⟨⟨dbl, _⟩, _⟩) (a := j)).trans (by
      exact PowerSeries.coeff_mk j c)
  · refine HahnSeries.embDomain_notin_range ?_
    rintro ⟨j, hj⟩
    change (2 : ℤ) * j = k at hj
    omega

theorem inQ_X_pow (j : ℕ) : inQ (PowerSeries.X ^ j) = HahnSeries.single (2 * (j : ℤ)) 1 := by
  have h : (PowerSeries.X ^ j : PowerSeries ℤ) = PowerSeries.mk fun i => if i = j then 1 else 0 := by
    ext i; rw [PowerSeries.coeff_X_pow, PowerSeries.coeff_mk]
  ext k
  rw [h, inQ_coeff, HahnSeries.coeff_single]
  unfold tq
  beta_reduce
  split_ifs <;> first | rfl | omega

/-- The polynomial with a given list of coefficients, as a power series. -/
noncomputable def ofList (l : List ℤ) : PowerSeries ℤ := PowerSeries.mk fun i => l.getD i 0

/-- The expansion of `num/den` solves `den * x = num`. -/
theorem serC_mul (num den : List ℤ) (hden : den.getD 0 0 = 1) :
    PowerSeries.mk (serC num den) * ofList den = ofList num := by
  ext r
  rw [PowerSeries.coeff_mul, ofList, ofList, PowerSeries.coeff_mk, ← serC_rec num den hden r,
    Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
  exact Finset.sum_congr rfl fun i _ => by
    rw [PowerSeries.coeff_mk, PowerSeries.coeff_mk, mul_comm]

theorem ofList_nil : ofList [] = 0 := by ext i; simp [ofList]

theorem ofList_cons (a : ℤ) (l : List ℤ) :
    ofList (a :: l) = (a : PowerSeries ℤ) + PowerSeries.X * ofList l := by
  have ha : (a : PowerSeries ℤ) = PowerSeries.C a := by simp
  ext i
  rw [ha, map_add, PowerSeries.coeff_C]
  cases i with
  | zero => simp [ofList]
  | succ i => rw [PowerSeries.coeff_succ_X_mul]; simp [ofList]

/-- A coefficient of a product, from the window outside which one factor vanishes. -/
theorem coeff_mul_window (f g : LaurentSeries ℤ) (lo hi n : ℤ) (hf : ∀ k < lo, f.coeff k = 0)
    (hg : ∀ k, hi < k → g.coeff (n - k) = 0) :
    (f * g).coeff n = ∑ k ∈ Icc lo hi, f.coeff k * g.coeff (n - k) := by
  rw [HahnSeries.coeff_mul]
  refine Finset.sum_bij_ne_zero (fun ij _ _ => ij.1) (fun ij h h0 => ?_) (fun ij h _ kl h' _ e => ?_)
    (fun k hk h0 => ?_) (fun ij h _ => ?_)
  · have e := (Finset.mem_addAntidiagonal.mp h).2.2
    refine mem_Icc.mpr ⟨not_lt.mp fun hl => h0 (by rw [hf _ hl, zero_mul]),
      not_lt.mp fun hl => h0 ?_⟩
    rw [show ij.2 = n - ij.1 by omega, hg _ hl, mul_zero]
  · have e1 := (Finset.mem_addAntidiagonal.mp h).2.2
    have e2 := (Finset.mem_addAntidiagonal.mp h').2.2
    exact Prod.ext e (by change ij.1 = kl.1 at e; omega)
  · exact ⟨(k, n - k), Finset.mem_addAntidiagonal.mpr
      ⟨left_ne_zero_of_mul h0, right_ne_zero_of_mul h0, by omega⟩, h0, rfl⟩
  · have e := (Finset.mem_addAntidiagonal.mp h).2.2
    rw [show ij.2 = n - ij.1 by omega]

theorem tq_neg (c : ℕ → ℤ) {k : ℤ} (hk : k < 0) : tq c k = 0 := if_neg (by omega)

theorem coeff_shift (f : LaurentSeries ℤ) (d n : ℤ) :
    (HahnSeries.single d (1 : ℤ) * f).coeff n = f.coeff (n - d) := by
  have h := HahnSeries.coeff_single_mul_add (r := (1 : ℤ)) (x := f) (a := n - d) (b := d)
  rwa [sub_add_cancel, one_mul] at h

/-- **Every item of the proposition on the two constants of `5₂`.** The coefficients of `N_{m,s}` are
finite sums, over every finite set that holds the non-zero terms, and `N_{m,s}` has no term below
`t⁻¹⁵`. The six rational functions have expansions in Laurent series in `t`, `q = t²`, and the two
constant terms are `4` and `-3`. -/
theorem constants_every_item :
    (∀ m s : ℤ, |m| ≤ 2 → |s| ≤ 2 →
      (∀ e p, {x : ℤ × ℤ | term m e x.1 x.2 p ≠ 0}.Finite) ∧
      (∀ n, {x : ℤ × ℤ × ℤ | term m x.1 x.2.1 x.2.2 (n - s * x.1) ≠ 0}.Finite ∧
        (∀ P : Finset (ℤ × ℤ × ℤ),
          (∀ x, term m x.1 x.2.1 x.2.2 (n - s * x.1) ≠ 0 → x ∈ P) →
          (rotL m s).coeff n = ∑ x ∈ P, term m x.1 x.2.1 x.2.2 (n - s * x.1)) ∧
        (n < -15 → (rotL m s).coeff n = 0))) ∧
    ∃ R12 L31 R22 L32 R32 L33 : LaurentSeries ℤ, ∃ q qi : LaurentSeries ℤ,
      q = HahnSeries.single 2 1 ∧ q * qi = 1 ∧
      R12 * ((1 - q) ^ 2 * (1 + q)) = 2 - 2 * q - 2 * q ^ 2 + q ^ 3 ∧
      L31 * ((1 - q) ^ 2 * (1 + q)) = -1 + q - q ^ 3 ∧
      R22 * ((1 - q) * (1 - q ^ 3)) = -1 + 2 * q - q ^ 2 + 2 * q ^ 3 - q ^ 4 + q ^ 5 ∧
      L32 * (q * (1 - q) * (1 - q ^ 3)) =
        1 - 2 * q + 2 * q ^ 2 - q ^ 3 + 3 * q ^ 4 - q ^ 5 ∧
      R32 * ((1 - q ^ 2) * (1 - q ^ 3)) = -q ^ 4 ∧
      L33 * ((1 - q ^ 2) * (1 - q ^ 3)) = -q ∧
      (rotL 0 0 * R12 - qi * rotL 1 1 * R22 + qi ^ 4 * rotL 2 2 * R32).coeff 0 = 4 ∧
      (L31 * rotL 0 0 - q * L32 * rotL (-1) 1 + q ^ 4 * L33 * rotL (-2) 2).coeff 0 = -3 := by
  constructor
  · intro m s hm hs
    refine ⟨fun e p => ?_, fun n => ⟨?_, fun P hP => ?_, fun hn => ?_⟩⟩
    · refine (Icc (-Nidx e p) (Nidx e p) ×ˢ Icc (-Nidx e p) (Nidx e p)).finite_toSet.subset
        fun x hx => ?_
      obtain ⟨ha, hb⟩ := term_box hm hx
      exact mem_coe.mpr (mem_product.mpr ⟨mem_Icc.mpr (abs_le.mp ha), mem_Icc.mpr (abs_le.mp hb)⟩)
    · refine (Icc (-Mrot n) (Mrot n) ×ˢ (Icc (-Nrot n) (Nrot n) ×ˢ
        Icc (-Nrot n) (Nrot n))).finite_toSet.subset fun x hx => ?_
      obtain ⟨he, ha, hb⟩ := rot_box hm hs hx
      exact mem_coe.mpr (mem_product.mpr ⟨mem_Icc.mpr (abs_le.mp he),
        mem_product.mpr ⟨mem_Icc.mpr (abs_le.mp ha), mem_Icc.mpr (abs_le.mp hb)⟩⟩)
    · let B := Icc (-Mrot n) (Mrot n) ×ˢ (Icc (-Nrot n) (Nrot n) ×ˢ Icc (-Nrot n) (Nrot n))
      have hB : rot m s n = ∑ x ∈ B, term m x.1 x.2.1 x.2.2 (n - s * x.1) := by
        unfold rot
        rw [Finset.sum_product]
        exact Finset.sum_congr rfl fun e _ => by rw [Finset.sum_product]
      have hb : ∀ x, term m x.1 x.2.1 x.2.2 (n - s * x.1) ≠ 0 → x ∈ B := fun x hx => by
        obtain ⟨he, ha, hb⟩ := rot_box hm hs hx
        exact mem_product.mpr ⟨mem_Icc.mpr (abs_le.mp he),
          mem_product.mpr ⟨mem_Icc.mpr (abs_le.mp ha), mem_Icc.mpr (abs_le.mp hb)⟩⟩
      rw [rotL_coeff hm hs, hB]
      exact Finset.sum_bij_ne_zero (fun x _ _ => x) (fun x _ h => hP x h) (fun _ _ _ _ _ _ h => h)
        (fun x _ h => ⟨x, hb x h, h, rfl⟩) fun _ _ _ => rfl
    · rw [rotL_coeff hm hs, rot_low hm hs hn]
  · have hq : ∀ num den : List ℤ, den.getD 0 0 = 1 →
        inQ (PowerSeries.mk (serC num den)) * inQ (ofList den) = inQ (ofList num) :=
      fun num den h => by rw [← map_mul, serC_mul num den h]
    have hX : inQ PowerSeries.X = HahnSeries.single 2 1 := by
      have := inQ_X_pow 1; rwa [pow_one] at this
    have hqi : (HahnSeries.single 2 1 : LaurentSeries ℤ) * HahnSeries.single (-2) 1 = 1 := by
      rw [HahnSeries.single_mul_single]; simp
    have hqi4 : (HahnSeries.single (-2) 1 : LaurentSeries ℤ) ^ 4 = HahnSeries.single (-8) 1 := by
      rw [HahnSeries.single_pow]; norm_num
    have hq4 : (HahnSeries.single 2 1 : LaurentSeries ℤ) ^ 4 = HahnSeries.single 8 1 := by
      rw [HahnSeries.single_pow]; norm_num
    have hl : ∀ {m s : ℤ}, |m| ≤ 2 → |s| ≤ 2 → ∀ k < (-15 : ℤ), (rotL m s).coeff k = 0 :=
      fun hm hs k hk => by rw [rotL_coeff hm hs, rot_low hm hs hk]
    have n0 : |(0 : ℤ)| ≤ 2 := by norm_num
    have n1 : |(1 : ℤ)| ≤ 2 := by norm_num
    have n2 : |(2 : ℤ)| ≤ 2 := by norm_num
    have m1 : |(-1 : ℤ)| ≤ 2 := by norm_num
    have m2 : |(-2 : ℤ)| ≤ 2 := by norm_num
    refine ⟨inQ (PowerSeries.mk R12c), inQ (PowerSeries.mk L31c), inQ (PowerSeries.mk R22c),
      HahnSeries.single (-2) 1 * inQ (PowerSeries.mk L32c), inQ (PowerSeries.mk R32c),
      inQ (PowerSeries.mk L33c), HahnSeries.single 2 1, HahnSeries.single (-2) 1, rfl, hqi,
      ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · unfold R12c
      have h := hq [2, -2, -2, 1] [1, -1, -1, 1] rfl
      simp only [ofList_cons, ofList_nil, map_add, map_mul, hX, map_intCast, map_zero] at h
      push_cast at h
      linear_combination h
    · unfold L31c
      have h := hq [-1, 1, 0, -1] [1, -1, -1, 1] rfl
      simp only [ofList_cons, ofList_nil, map_add, map_mul, hX, map_intCast, map_zero] at h
      push_cast at h
      linear_combination h
    · unfold R22c
      have h := hq [-1, 2, -1, 2, -1, 1] [1, -1, 0, -1, 1] rfl
      simp only [ofList_cons, ofList_nil, map_add, map_mul, hX, map_intCast, map_zero] at h
      push_cast at h
      linear_combination h
    · have h := hq [1, -2, 2, -1, 3, -1] [1, -1, 0, -1, 1] rfl
      simp only [ofList_cons, ofList_nil, map_add, map_mul, hX, map_intCast, map_zero] at h
      push_cast at h
      change _ * inQ (PowerSeries.mk (serC _ _)) * _ = _
      generalize inQ (PowerSeries.mk (serC [1, -2, 2, -1, 3, -1] [1, -1, 0, -1, 1])) = x at h ⊢
      generalize (HahnSeries.single 2 1 : LaurentSeries ℤ) = q at h hqi ⊢
      linear_combination h + x * ((1 - q) * (1 - q ^ 3)) * hqi
    · unfold R32c
      have h := hq [0, 0, 0, 0, -1] [1, 0, -1, -1, 0, 1] rfl
      simp only [ofList_cons, ofList_nil, map_add, map_mul, hX, map_intCast, map_zero] at h
      push_cast at h
      linear_combination h
    · unfold L33c
      have h := hq [0, -1] [1, 0, -1, -1, 0, 1] rfl
      simp only [ofList_cons, ofList_nil, map_add, map_mul, hX, map_intCast, map_zero] at h
      push_cast at h
      linear_combination h
    · rw [HahnSeries.coeff_add, HahnSeries.coeff_sub, hqi4, mul_assoc, mul_assoc, coeff_shift,
        coeff_shift,
        coeff_mul_window _ _ (-15) 0 _ (hl n0 n0) fun k hk => by
          rw [inQ_coeff]; exact tq_neg _ (by omega),
        coeff_mul_window _ _ (-15) 2 _ (hl n1 n1) fun k hk => by
          rw [inQ_coeff]; exact tq_neg _ (by omega),
        coeff_mul_window _ _ (-15) 0 _ (hl n2 n2) fun k hk => by
          rw [inQ_coeff]
          by_cases h : k ≤ 8
          · exact R32_low _ (mem_Icc.mpr ⟨by omega, by omega⟩)
          · exact tq_neg _ (by omega),
        ← stokes52_12_from_index, stokes12]
      simp only [inQ_coeff, rotL_coeff n0 n0, rotL_coeff n1 n1, rotL_coeff n2 n2, zero_sub, sub_neg_eq_add,
        zero_add]
    · have e : (HahnSeries.single 2 1 : LaurentSeries ℤ) *
          (HahnSeries.single (-2) 1 * inQ (PowerSeries.mk L32c)) = inQ (PowerSeries.mk L32c) := by
        rw [← mul_assoc, hqi, one_mul]
      rw [HahnSeries.coeff_add, HahnSeries.coeff_sub, hq4, e, mul_assoc, coeff_shift,
        mul_comm (inQ (PowerSeries.mk L31c)), mul_comm (inQ (PowerSeries.mk L32c)),
        mul_comm (inQ (PowerSeries.mk L33c)),
        coeff_mul_window _ _ (-15) 0 _ (hl n0 n0) fun k hk => by
          rw [inQ_coeff]; exact tq_neg _ (by omega),
        coeff_mul_window _ _ (-15) 0 _ (hl m1 n1) fun k hk => by
          rw [inQ_coeff]; exact tq_neg _ (by omega),
        coeff_mul_window _ _ (-15) (-10) _ (hl m2 n2) fun k hk => by
          rw [inQ_coeff]
          by_cases h : k ≤ -8
          · exact L33_low _ (mem_Icc.mpr ⟨by omega, by omega⟩)
          · exact tq_neg _ (by omega),
        ← stokes52_31_from_index, stokes31]
      simp only [inQ_coeff, rotL_coeff n0 n0, rotL_coeff m1 n1, rotL_coeff m2 n2, zero_sub]
      simp only [mul_comm, sub_eq_add_neg, add_comm]

end QOU.QBeta.FiveTwoIndex
