import QOU.Nuclear.FourOneIndexStokes

/-!
# States whose Euler characteristic is the 3D index

The tetrahedron index `I(m, e)` is a series with coefficients of both signs. Here it is the Euler
characteristic of an explicit graded superspace, given by a basis.

* `Graded`: a basis with degrees and signs, bounded below, finite in every degree. `euler_prod` and
  `euler_sigma`: the Euler characteristic of a tensor product is the product of the series, and that of a
  direct sum is the sum.
* `tet m e`: for `m ≤ 0` a basis vector is a number `n ≥ max(0, -e)`, a partition into parts `≤ n` and a
  partition into parts `≤ n + e`. This is a Fock state with `n` fermions and `n + e` bosons. Its
  degree is `n(n+1) - (2n+e)m` plus twice the size of the partitions, and its sign is `(-1)^n`. For `m > 0`
  the triality of the index gives charges with `m ≤ 0`.
* `tet_low`, `tet_euler`: no state lies below Garoufalidis's degree of the index, and the Euler characteristic is
  the index.
* `figureEight`: the sum over the charges of the states of two tetrahedra. Every degree holds finitely many
  states, and the Euler characteristic is the index of the figure-eight knot and the series `S⁺₁₁`.
* `glue`, `glue_euler`: the same for any number of tetrahedra, when only finitely many charges have a state below any bound.

The frame matters. Without the change of frame, states with `m > 0` have degrees far below that of the index, which
cancel, and the glued sum would have infinitely many states in one degree. So the space is a choice, and only its
Euler characteristic is an invariant of the knot.

-- Ref: [dimofte-gaiotto-gukov2013] 1112.5179 (the index of a tetrahedron counts the states of one chiral field)
-- Ref: [garoufalidis2012] 1208.1663 (degree and triality)
-- Ref: [garoufalidis-gu-marino2023peacock] 2012.00062, eq. (21)
-/

set_option autoImplicit false

namespace QOU.QBeta.TetrahedronStates

open Finset QOU.QBeta.TetIndexDegree QOU.QBeta.TetIndexTriality

/-- A basis of a graded superspace: every basis vector has a degree and a sign, the degrees are bounded
below, and every degree holds finitely many vectors. -/
structure Graded where
  State : Type
  deg : State → ℤ
  sign : State → ℤ
  low : ℤ
  low_le : ∀ x, low ≤ deg x
  finite : ∀ k, {x | deg x = k}.Finite

namespace Graded

/-- The Euler characteristic in degree `k`. -/
noncomputable def euler (X : Graded) (k : ℤ) : ℤ := ∑ x ∈ (X.finite k).toFinset, X.sign x

theorem mem (X : Graded) (k : ℤ) (x : X.State) : x ∈ (X.finite k).toFinset ↔ X.deg x = k := by simp

theorem euler_low (X : Graded) {k : ℤ} (h : k < X.low) : X.euler k = 0 :=
  Finset.sum_eq_zero fun x hx => absurd (X.low_le x) (by rw [(X.mem k x).1 hx]; omega)

/-- The tensor product. -/
def prod (X Y : Graded) : Graded where
  State := X.State × Y.State
  deg p := X.deg p.1 + Y.deg p.2
  sign p := X.sign p.1 * Y.sign p.2
  low := X.low + Y.low
  low_le p := add_le_add (X.low_le _) (Y.low_le _)
  finite k := by
    refine ((Finset.Icc X.low (k - Y.low)).finite_toSet.biUnion fun c _ =>
      (X.finite c).prod (Y.finite (k - c))).subset fun p hp => ?_
    have hp : X.deg p.1 + Y.deg p.2 = k := hp
    have h1 := X.low_le p.1
    have h2 := Y.low_le p.2
    simp only [Set.mem_iUnion, Set.mem_prod, Set.mem_ofPred_eq, Finset.coe_Icc, Set.mem_Icc]
    exact ⟨X.deg p.1, ⟨h1, by omega⟩, rfl, by omega⟩

theorem euler_prod_Icc (X Y : Graded) (k : ℤ) :
    (X.prod Y).euler k = ∑ c ∈ Icc X.low (k - Y.low), X.euler c * Y.euler (k - c) := by
  simp only [euler, Finset.sum_mul_sum, ← Finset.sum_product', Finset.sum_sigma']
  refine Finset.sum_bij' (fun p _ => ⟨X.deg p.1, p⟩) (fun p _ => p.2) ?_ ?_ ?_ ?_ ?_
  · intro p hp
    have hp : X.deg p.1 + Y.deg p.2 = k := ((X.prod Y).mem k p).1 hp
    have h1 := X.low_le p.1
    have h2 := Y.low_le p.2
    rw [Finset.mem_sigma, Finset.mem_product, X.mem, Y.mem, Finset.mem_Icc]
    exact ⟨⟨h1, by simp only; omega⟩, rfl, by simp only; omega⟩
  · rintro ⟨c, p⟩ hp
    rw [Finset.mem_sigma, Finset.mem_product, X.mem, Y.mem] at hp
    refine ((X.prod Y).mem k p).2 ?_
    have h1 := hp.2.1
    have h2 := hp.2.2
    change X.deg p.1 + Y.deg p.2 = k
    simp only at h1 h2
    omega
  · intro p _; rfl
  · rintro ⟨c, p⟩ hp
    rw [Finset.mem_sigma, Finset.mem_product, X.mem] at hp
    have := hp.2.1
    simp only at this
    subst this; rfl
  · intro p _; rfl

/-- The Euler characteristic of a tensor product is the product of the two series. -/
theorem euler_prod (X Y : Graded) (k : ℤ) :
    (X.prod Y).euler k = ∑ᶠ c : ℤ, X.euler c * Y.euler (k - c) := by
  rw [euler_prod_Icc, finsum_eq_sum_of_support_subset]
  intro c hc
  rw [Finset.coe_Icc, Set.mem_Icc]
  by_contra h
  refine hc ?_
  rcases not_and_or.1 h with h | h
  · simp only [X.euler_low (not_le.1 h), zero_mul]
  · simp only [Y.euler_low (k := k - c) (by omega), mul_zero]

/-- Double the degrees, shift them, and change the sign by a constant. -/
def rescale (X : Graded) (a : ℕ) (ha : 0 < a) (s ε : ℤ) : Graded where
  State := X.State
  deg x := a * X.deg x + s
  sign x := ε * X.sign x
  low := a * X.low + s
  low_le x := by have := mul_le_mul_of_nonneg_left (X.low_le x) (Int.natCast_nonneg a); omega
  finite k := by
    refine (X.finite ((k - s) / a)).subset fun x hx => ?_
    have hx : a * X.deg x + s = k := hx
    change X.deg x = (k - s) / a
    rw [← hx, add_sub_cancel_right, Int.mul_ediv_cancel_left _ (by omega)]

theorem euler_rescale (X : Graded) (a : ℕ) (ha : 0 < a) (s ε k : ℤ) :
    (X.rescale a ha s ε).euler (a * k + s) = ε * X.euler k := by
  unfold euler
  rw [Finset.mul_sum]
  refine Finset.sum_congr (Finset.ext fun x => ((X.rescale a ha s ε).mem _ x).trans
    (Iff.trans ?_ (X.mem k x).symm)) fun _ _ => rfl
  change a * X.deg x + s = a * k + s ↔ _
  rw [add_left_inj, mul_right_inj' (by omega)]

theorem euler_rescale_zero (X : Graded) (a : ℕ) (ha : 0 < a) (s ε k : ℤ) (h : ¬ (a : ℤ) ∣ k - s) :
    (X.rescale a ha s ε).euler k = 0 := by
  refine Finset.sum_eq_zero fun x hx => absurd ⟨X.deg x, ?_⟩ h
  have : a * X.deg x + s = k := ((X.rescale a ha s ε).mem k x).1 hx
  omega

/-- The direct sum of a family, when every bound is passed by finitely many members only. -/
def sigma {Λ : Type} (X : Λ → Graded) (low : ℤ) (hl : ∀ i, low ≤ (X i).low)
    (hf : ∀ k, {i | (X i).low ≤ k}.Finite) : Graded where
  State := Σ i, (X i).State
  deg p := (X p.1).deg p.2
  sign p := (X p.1).sign p.2
  low := low
  low_le p := (hl _).trans ((X p.1).low_le _)
  finite k := by
    refine ((hf k).biUnion fun i _ => ((X i).finite k).image (Sigma.mk i)).subset fun p hp => ?_
    have hp : (X p.1).deg p.2 = k := hp
    simp only [Set.mem_iUnion, Set.mem_image, Set.mem_ofPred_eq]
    exact ⟨p.1, hp ▸ (X p.1).low_le _, p.2, hp, rfl⟩

theorem euler_sigma {Λ : Type} (X : Λ → Graded) (low : ℤ) (hl : ∀ i, low ≤ (X i).low)
    (hf : ∀ k, {i | (X i).low ≤ k}.Finite) (k : ℤ) :
    (sigma X low hl hf).euler k = ∑ᶠ i, (X i).euler k := by
  rw [finsum_eq_sum_of_support_subset (s := (hf k).toFinset)]
  · unfold euler
    rw [Finset.sum_sigma']
    refine Finset.sum_congr (Finset.ext fun p => ((sigma X low hl hf).mem k p).trans
      (Iff.trans ?_ Finset.mem_sigma.symm)) fun _ _ => rfl
    exact ⟨fun h => ⟨(Set.Finite.mem_toFinset _).2 (le_trans ((X p.1).low_le _) (le_of_eq h)),
      ((X p.1).mem k p.2).2 h⟩, fun h => ((X p.1).mem k p.2).1 h.2⟩
  · intro i hi
    rw [Set.Finite.coe_toFinset]
    by_contra h
    exact hi ((X i).euler_low (not_le.1 h))

end Graded

open Graded

/-! ### One tetrahedron -/

/-- `i` quanta of size `a`. -/
def quanta (a : ℕ) (ha : 0 < a) : Graded where
  State := ℕ
  deg i := i * a
  sign _ := 1
  low := 0
  low_le i := by positivity
  finite k := by
    refine (Set.finite_Iic k.toNat).subset fun i hi => ?_
    have hi : (i : ℤ) * a = k := hi
    have : (i : ℤ) * 1 ≤ i * a := mul_le_mul_of_nonneg_left (by omega) (Int.natCast_nonneg i)
    rw [Set.mem_Iic]; omega

/-- Partitions into parts of the sizes `1, …, n`, by their multiplicities. -/
def parts : ℕ → Graded
  | 0 => ⟨Unit, fun _ => 0, fun _ => 1, 0, fun _ => le_rfl, fun _ => Set.toFinite _⟩
  | n + 1 => (parts n).prod (quanta (n + 1) n.succ_pos)

theorem parts_low (n : ℕ) : (parts n).low = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => change (parts n).low + 0 = 0; rw [ih]; rfl

theorem quanta_euler (a : ℕ) (ha : 0 < a) (i : ℕ) : (quanta a ha).euler (i * a) = 1 := by
  refine (Finset.sum_eq_single_of_mem (s := ((quanta a ha).finite (i * a)).toFinset)
    (f := (quanta a ha).sign) i (((quanta a ha).mem _ _).2 rfl) fun x hx hne => ?_)
  have h : ((show ℕ from x : ℕ) : ℤ) * a = i * a := ((quanta a ha).mem _ x).1 hx
  exact absurd (Nat.cast_injective (mul_right_cancel₀ (show (a : ℤ) ≠ 0 by omega) h)) hne

theorem quanta_euler_zero (a : ℕ) (ha : 0 < a) (k : ℤ) (h : ¬ (a : ℤ) ∣ k) :
    (quanta a ha).euler k = 0 := by
  refine Finset.sum_eq_zero fun x hx => absurd ⟨((show ℕ from x : ℕ) : ℤ), ?_⟩ h
  have h : ((show ℕ from x : ℕ) : ℤ) * a = k := ((quanta a ha).mem k x).1 hx
  exact h.symm.trans (mul_comm _ _)

theorem parts_euler (n j : ℕ) : (parts n).euler j = pc n j := by
  induction n generalizing j with
  | zero =>
    unfold euler
    by_cases h : j = 0
    · subst h
      exact Finset.sum_eq_single_of_mem (s := ((parts 0).finite ((0 : ℕ) : ℤ)).toFinset)
        (f := (parts 0).sign) () (((parts 0).mem _ _).2 rfl) fun x _ hne => absurd rfl hne
    · rw [Finset.sum_eq_zero fun x hx => absurd (((parts 0).mem _ x).1 hx)
        (show ¬ (0 : ℤ) = j by omega)]
      simp [pc, h]
  | succ n ih =>
    change ((parts n).prod (quanta (n + 1) n.succ_pos)).euler j = _
    rw [euler_prod_Icc, parts_low]
    change ∑ c ∈ Icc (0 : ℤ) (j - 0), _ = _
    rw [pc]
    push_cast
    symm
    refine Finset.sum_of_injOn (fun i : ℕ => (j : ℤ) - i * (n + 1)) ?_ ?_ ?_ ?_
    · intro x _ y _ h
      have h : (j : ℤ) - x * (n + 1) = j - y * (n + 1) := h
      have h2 : (x : ℤ) * (n + 1) = y * (n + 1) := by omega
      exact_mod_cast mul_right_cancel₀ (show ((n : ℤ) + 1) ≠ 0 by omega) h2
    · intro i hi
      have hi := Nat.lt_succ_iff.1 (Finset.mem_range.1 (Finset.mem_coe.1 hi))
      have := (Nat.le_div_iff_mul_le n.succ_pos).1 hi
      have h2 : (i : ℤ) * (n + 1) ≤ j := by exact_mod_cast this
      have h3 : (0 : ℤ) ≤ i * (n + 1) := by positivity
      rw [Finset.mem_coe, Finset.mem_Icc]
      constructor <;> simp only <;> omega
    · intro c hc hn
      have hc := Finset.mem_Icc.1 hc
      rw [quanta_euler_zero, mul_zero]
      rintro ⟨d, hd⟩
      apply hn
      have hd0 : 0 ≤ d := by
        by_contra h
        have : ((n + 1 : ℕ) : ℤ) * d < 0 := mul_neg_of_pos_of_neg (by omega) (by omega)
        omega
      obtain ⟨d, rfl⟩ := Int.eq_ofNat_of_zero_le hd0
      refine ⟨d, ?_, ?_⟩
      · rw [Finset.mem_coe, Finset.mem_range, Nat.lt_succ_iff, Nat.le_div_iff_mul_le n.succ_pos]
        have : (d : ℤ) * (n + 1) ≤ j := by push_cast at hd; rw [mul_comm]; omega
        exact_mod_cast this
      · push_cast at hd
        change (j : ℤ) - d * (n + 1) = c
        rw [mul_comm]; omega
    · intro i hi
      have hi := Nat.lt_succ_iff.1 (Finset.mem_range.1 hi)
      have := (Nat.le_div_iff_mul_le n.succ_pos).1 hi
      have h1 : (j : ℤ) - i * (n + 1) = ((j - i * (n + 1) : ℕ) : ℤ) := by
        rw [Nat.cast_sub this]; push_cast; ring
      have h2 : (j : ℤ) - (j - i * (n + 1)) = i * ((n + 1 : ℕ) : ℤ) := by push_cast; ring
      rw [h2, quanta_euler, mul_one, h1, ih]

theorem pair_euler (a b j : ℕ) : ((parts a).prod (parts b)).euler j = conv a b j := by
  rw [euler_prod_Icc, parts_low, parts_low, sub_zero, conv]
  push_cast
  symm
  refine Finset.sum_of_injOn (fun i : ℕ => (i : ℤ)) (fun _ _ _ _ h => Nat.cast_injective h) ?_ ?_ ?_
  · intro i hi
    have := Finset.mem_range.1 (Finset.mem_coe.1 hi)
    rw [Finset.mem_coe, Finset.mem_Icc]; constructor <;> simp only <;> omega
  · intro c hc hn
    have hc := Finset.mem_Icc.1 hc
    exact absurd ⟨c.toNat, by rw [Finset.mem_coe, Finset.mem_range]; omega, by simp only; omega⟩ hn
  · intro i hi
    have := Finset.mem_range.1 hi
    rw [show (j : ℤ) - i = ((j - i : ℕ) : ℤ) by omega, parts_euler, parts_euler]

/-- The states with `n` fermions and `n + e` bosons. -/
def sector (m e : ℤ) (n : {n : ℕ // 0 ≤ (n : ℤ) + e}) : Graded :=
  ((parts n).prod (parts ((n : ℤ) + e).toNat)).rescale 2 two_pos (start m e n) ((-1) ^ n.1)

theorem sector_low (m e : ℤ) (n : {n : ℕ // 0 ≤ (n : ℤ) + e}) : (sector m e n).low = start m e n := by
  change ((2 : ℕ) : ℤ) * ((parts _).low + (parts _).low) + start m e n = _
  rw [parts_low, parts_low]; simp

theorem sector_euler (m e k : ℤ) (n : {n : ℕ // 0 ≤ (n : ℤ) + e}) :
    (sector m e n).euler k = summand m e k n := by
  unfold summand
  by_cases h1 : start m e n ≤ k
  · by_cases h2 : Even (k - start m e n)
    · rw [ite_eq_left ⟨n.2, h1, h2⟩, ← pair_euler, ← euler_rescale _ 2 two_pos (start m e n)]
      obtain ⟨r, hr⟩ := h2
      have : ((2 : ℕ) : ℤ) * (((k - start m e n) / 2).toNat : ℤ) + start m e n = k := by
        push_cast; omega
      rw [this]; rfl
    · rw [ite_eq_right (fun h => h2 h.2.2)]
      exact euler_rescale_zero _ _ _ _ _ _ fun h => h2 (even_iff_two_dvd.2 (by exact_mod_cast h))
  · rw [ite_eq_right (fun h => h1 h.2.1)]
    exact euler_low _ (by rw [sector_low]; omega)

theorem sector_finite (m e k : ℤ) : {n | (sector m e n).low ≤ k}.Finite := by
  refine ((Set.finite_Iio (cut m e k)).preimage Subtype.val_injective.injOn).subset fun n hn => ?_
  have hn : (sector m e n).low ≤ k := hn
  rw [sector_low] at hn
  by_contra h
  have := summand_start_gt m e k n (not_lt.1 h)
  omega

/-- For `m ≤ 0` no state lies below the degree of the index. -/
theorem start_ge {m e : ℤ} (hm : m ≤ 0) (n : ℕ) (hn : 0 ≤ (n : ℤ) + e) : deg2 m e ≤ start m e n := by
  unfold start
  have h0 : (0 : ℤ) ≤ n := Int.natCast_nonneg n
  rcases le_or_gt 0 e with he | he
  · rw [deg2_C0 hm he]
    nlinarith [mul_nonneg h0 (neg_nonneg.2 hm), mul_nonneg h0 h0]
  · rw [deg2_C1 he.le (by omega)]
    nlinarith [mul_nonneg hn (neg_nonneg.2 hm), mul_nonneg hn (show (0 : ℤ) ≤ n - e by omega)]

/-- The states of a tetrahedron with `m ≤ 0`. -/
def frame (m e : ℤ) (hm : m ≤ 0) : Graded :=
  sigma (sector m e) (deg2 m e) (fun n => by rw [sector_low]; exact start_ge hm n.1 n.2)
    (sector_finite m e)

theorem frame_euler (m e k : ℤ) (hm : m ≤ 0) : (frame m e hm).euler k = tetCoeff m e k := by
  rw [frame, euler_sigma]
  simp only [sector_euler]
  have h : ∀ n : ℕ, ¬ 0 ≤ (n : ℤ) + e → summand m e k n = 0 := fun n hn =>
    ite_eq_right fun h => hn h.1
  rw [finsum_subtype_eq_finsum_cond (f := fun n : ℕ => summand m e k n) (p := fun n : ℕ => 0 ≤ (n : ℤ) + e)] 
  have h2 : ∀ n : ℕ, ∑ᶠ _ : 0 ≤ (n : ℤ) + e, summand m e k n = summand m e k n := fun n => by
    by_cases hn : 0 ≤ (n : ℤ) + e
    · exact finsum_eq_if.trans (ite_eq_left hn)
    · exact finsum_eq_if.trans ((ite_eq_right hn).trans (h n hn).symm)
  simp only [h2]
  rw [finsum_eq_sum_of_support_subset (s := range (cut m e k))]
  · rfl
  · intro n hn
    rw [Finset.mem_coe, Finset.mem_range]
    by_contra hc
    have := summand_start_gt m e k n (not_lt.1 hc)
    exact hn (ite_eq_right fun h => by omega)

theorem deg2_rotate (m e : ℤ) : deg2 e (-e - m) - e = deg2 m e := by
  unfold deg2
  have h : max 0 (max e (-(-e - m))) - e = max 0 (max m (-e)) := by omega
  rw [show e + (-e - m) = -m by ring, show -(-e - m) - e = m by ring, show m + e = -(-e - m) by ring]
  linear_combination h

/-- The states of a tetrahedron with charges `(m, e)`, in a frame in which no state lies below the
degree of the index. -/
def tet (m e : ℤ) : Graded :=
  if hm : m ≤ 0 then frame m e hm
  else if he : e ≤ 0 then (frame e (-e - m) he).rescale 1 one_pos (-e) ((-1) ^ e.natAbs)
  else (frame (-e - m) m (by omega)).rescale 1 one_pos m ((-1) ^ e.natAbs * (-1) ^ (-e - m).natAbs)

theorem tet_low (m e : ℤ) : (tet m e).low = deg2 m e := by
  unfold tet
  split_ifs with hm he
  · rfl
  · change ((1 : ℕ) : ℤ) * deg2 e (-e - m) + -e = _
    rw [← deg2_rotate m e]; push_cast; ring
  · change ((1 : ℕ) : ℤ) * deg2 (-e - m) m + m = _
    have h := deg2_rotate e (-e - m)
    rw [show -(-e - m) - e = m by ring] at h
    rw [← deg2_rotate m e, ← h]; push_cast; ring

/-- **The Euler characteristic of the states of a tetrahedron is the tetrahedron index.** -/
theorem tet_euler (m e k : ℤ) : (tet m e).euler k = tetCoeff m e k := by
  unfold tet
  split_ifs with hm he
  · exact frame_euler m e k hm
  · rw [triality_holds m e k, ← frame_euler e _ _ he,
      ← euler_rescale _ 1 one_pos (-e) ((-1) ^ e.natAbs)]
    congr 1; push_cast; ring
  · have h := triality_holds e (-e - m) (k + e)
    rw [show -(-e - m) - e = m by ring] at h
    rw [triality_holds m e k, h, ← frame_euler (-e - m) m _ (by omega), ← mul_assoc,
      ← euler_rescale _ 1 one_pos m]
    congr 1; push_cast; ring

/-! ### The figure-eight knot -/

theorem abs_le_deg2 (a b : ℤ) : |a| ≤ deg2 a b + deg2 b a ∧ |b| ≤ deg2 a b + deg2 b a := by
  rcases deg2_cases a b with ⟨h1, h2, h⟩ | ⟨h1, h2, h⟩ | ⟨h1, h2, h⟩ <;>
  rcases deg2_cases b a with ⟨g1, g2, g⟩ | ⟨g1, g2, g⟩ | ⟨g1, g2, g⟩ <;>
  rw [h, g] <;> rcases abs_cases a with ⟨ha, _⟩ | ⟨ha, _⟩ <;>
  rcases abs_cases b with ⟨hb, _⟩ | ⟨hb, _⟩ <;> rw [ha, hb] <;> constructor <;> nlinarith

theorem pairs_finite (k : ℤ) :
    {p : ℤ × ℤ | ((tet p.1 p.2).prod (tet p.2 p.1)).low ≤ k}.Finite := by
  refine ((Set.finite_Icc (-k) k).prod (Set.finite_Icc (-k) k)).subset fun p hp => ?_
  have hp : (tet p.1 p.2).low + (tet p.2 p.1).low ≤ k := hp
  rw [tet_low, tet_low] at hp
  have h := abs_le_deg2 p.1 p.2
  exact ⟨Set.mem_Icc.2 (abs_le.1 (h.1.trans hp)), Set.mem_Icc.2 (abs_le.1 (h.2.trans hp))⟩

/-- The states of the two tetrahedra of the figure-eight complement, glued: the direct sum over the
charges `(a, b)` of the states of charges `(a, b)` and `(b, a)`. -/
def figureEight : Graded :=
  sigma (fun p : ℤ × ℤ => (tet p.1 p.2).prod (tet p.2 p.1)) 0
    (fun p => by
      change 0 ≤ (tet p.1 p.2).low + (tet p.2 p.1).low
      rw [tet_low, tet_low]; exact add_nonneg (deg2_nonneg _ _) (deg2_nonneg _ _))
    pairs_finite

/-- **The Euler characteristic of the glued states is the 3D index of the figure-eight knot, and this
is the Stokes entry `S⁺₁₁`**, in every degree. -/
theorem figureEight_euler :
    (∀ k, figureEight.euler k = FourOneIndex.rotIndex k) ∧
      ∀ j, figureEight.euler (2 * j) = cz (QCalculus.FigureEightStokesQSeries.stokesPlus ℤ).m00 j := by
  have h : ∀ k, figureEight.euler k = FourOneIndex.rotIndex k := fun k => by
    rw [figureEight, euler_sigma, ← FourOneIndex.sum_pairs_eq_rotIndex]
    simp only [euler_prod, tet_euler]
  exact ⟨h, fun j => (h _).trans (FourOneIndex.rotIndex_eq_stokes j)⟩

/-! ### Any number of tetrahedra -/

/-- The tensor product of the states of a list of tetrahedra with given charges. -/
def tets : List (ℤ × ℤ) → Graded
  | [] => parts 0
  | p :: l => (tet p.1 p.2).prod (tets l)

/-- The coefficients of the product of the indices of a list of tetrahedra. -/
noncomputable def idx : List (ℤ × ℤ) → ℤ → ℤ
  | [], k => if k = 0 then 1 else 0
  | p :: l, k => ∑ᶠ c : ℤ, tetCoeff p.1 p.2 c * idx l (k - c)

theorem tets_low (l : List (ℤ × ℤ)) : (tets l).low = (l.map fun p => deg2 p.1 p.2).sum := by
  induction l with
  | nil => exact parts_low 0
  | cons p l ih => change (tet p.1 p.2).low + (tets l).low = _; rw [tet_low, ih]; simp

theorem tets_euler (l : List (ℤ × ℤ)) (k : ℤ) : (tets l).euler k = idx l k := by
  induction l generalizing k with
  | nil =>
    rcases lt_trichotomy k 0 with h | h | h
    · rw [idx, ite_eq_right h.ne]; exact euler_low _ (by rw [tets, parts_low]; exact h)
    · subst h; rw [idx, ite_eq_left rfl]; exact (parts_euler 0 0).trans (by decide)
    · rw [idx, ite_eq_right h.ne']
      exact Finset.sum_eq_zero fun x hx => absurd (((parts 0).mem k x).1 hx) h.ne
  | cons p l ih => simp only [tets, idx, euler_prod, tet_euler, ih]

section Glue

variable {Λ : Type} (c ε : Λ → ℤ) (p : Λ → List (ℤ × ℤ))
  (hf : ∀ k : ℤ, {i | ((p i).map fun a => deg2 a.1 a.2).sum + c i ≤ k}.Finite)

theorem glue_low (i : Λ) : ((tets (p i)).rescale 1 one_pos (c i) (ε i)).low =
    ((p i).map fun a => deg2 a.1 a.2).sum + c i := by
  change ((1 : ℕ) : ℤ) * (tets (p i)).low + c i = _
  rw [tets_low]; simp

include hf in
theorem glue_bound : ∃ low : ℤ, ∀ i, low ≤ ((p i).map fun a => deg2 a.1 a.2).sum + c i := by
  obtain ⟨b, hb⟩ := ((hf 0).image fun i => ((p i).map fun a => deg2 a.1 a.2).sum + c i).bddBelow
  refine ⟨min b 0, fun i => ?_⟩
  rcases le_or_gt (((p i).map fun a => deg2 a.1 a.2).sum + c i) 0 with h | h
  · exact (min_le_left _ _).trans (hb ⟨i, h, rfl⟩)
  · exact (min_le_right _ _).trans h.le

/-- The states of glued tetrahedra: the direct sum over the charges `i` of the states of the tetrahedra
`p i`, with the degree shifted by `c i` and the sign multiplied by `ε i`. -/
noncomputable def glue : Graded :=
  sigma (fun i => (tets (p i)).rescale 1 one_pos (c i) (ε i)) (glue_bound c p hf).choose
    (fun i => by rw [glue_low]; exact (glue_bound c p hf).choose_spec i)
    (fun k => by simp only [glue_low]; exact hf k)

theorem glue_euler (k : ℤ) : (glue c ε p hf).euler k = ∑ᶠ i, ε i * idx (p i) (k - c i) := by
  rw [glue, euler_sigma]
  refine finsum_congr fun i => ?_
  have h := euler_rescale (tets (p i)) 1 one_pos (c i) (ε i) (k - c i)
  rw [tets_euler] at h
  rw [← h]; congr 1; push_cast; ring

end Glue

/-- **The states of a triangulation.** No state of a tetrahedron lies below Garoufalidis's degree, and the
Euler characteristic is the index. When only finitely many charges have a state below any bound, the glued
states have the index sum as Euler characteristic. For the figure-eight knot this condition holds, and the
Euler characteristic is the index of the knot and the series `S⁺₁₁`. -/
theorem triangulation_states :
    (∀ m e, (∀ x : (tet m e).State, deg2 m e ≤ (tet m e).deg x) ∧
      ∀ k, (tet m e).euler k = tetCoeff m e k) ∧
    (∀ {Λ : Type} (c ε : Λ → ℤ) (p : Λ → List (ℤ × ℤ))
      (hf : ∀ k : ℤ, {i | ((p i).map fun a => deg2 a.1 a.2).sum + c i ≤ k}.Finite) (k : ℤ),
      (glue c ε p hf).euler k = ∑ᶠ i, ε i * idx (p i) (k - c i)) ∧
    (∀ k : ℤ, {a : ℤ × ℤ | deg2 a.1 a.2 + deg2 a.2 a.1 ≤ k}.Finite) ∧
    (∀ k, figureEight.euler k = FourOneIndex.rotIndex k) ∧
      (∀ j, figureEight.euler (2 * j) = cz (QCalculus.FigureEightStokesQSeries.stokesPlus ℤ).m00 j) ∧
      ∀ j, figureEight.euler (2 * j + 1) = 0 :=
  ⟨fun m e => ⟨fun x => tet_low m e ▸ (tet m e).low_le x, tet_euler m e⟩,
    fun c ε p hf k => glue_euler c ε p hf k,
    fun k => by
      have h := pairs_finite k
      simp only [show ∀ a : ℤ × ℤ, ((tet a.1 a.2).prod (tet a.2 a.1)).low =
        deg2 a.1 a.2 + deg2 a.2 a.1 from fun a => by
          change (tet a.1 a.2).low + (tet a.2 a.1).low = _; rw [tet_low, tet_low]] at h
      exact h,
    figureEight_euler.1, figureEight_euler.2,
    fun j => (figureEight_euler.1 _).trans (FourOneIndex.rotIndex_odd (by simp))⟩

end QOU.QBeta.TetrahedronStates
