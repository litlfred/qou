import MathlibExt.PBWCrystal.LusztigPair
import MathlibExt.PBWCrystal.BraidMove

/-!
# Lusztig's automorphisms of the quantum group, simply laced types

`UqG C q r` is the quantum group of a symmetrizable Cartan matrix `C` over a commutative ring: generators `E_i, F_i, K_i^{±1}`
(`K_i` stands for `K_{α_i}`, that is `q^{d_i h_i}`), the weight relations, `[E_i, F_j] = δ_{ij} r_i (K_i − K_i⁻¹)` and the quantum
Serre relations. The scalar `r_i` is the inverse of `q_i − q_i⁻¹`, `q_i = q^{d_i}`.

**Theorem** (`T`, `braidData`). Let `C` be simply laced without triangles (every type `A_n`, `D_n`, `E_n`), and let
`q_i − q_i⁻¹` and `1 + q_i²` be units. Then

  `T_i(E_i) = −F_iK_i`, `T_i(F_i) = −K_i⁻¹E_i`, `T_i(K_j) = K_jK_i^{−a_{ij}}`,
  `T_i(E_j) = E_iE_j − q_i⁻¹E_jE_i`, `T_i(F_j) = F_jF_i − q_iF_iF_j` for `a_{ij} = −1`,

and `T_i` fixes `E_j`, `F_j` for `a_{ij} = 0`. This defines algebra maps that satisfy the braid relations.

*Proof.* `IsUq.twist`: the new generators satisfy the relations. Every relation involves at most three vertices, and the
identities are in `LusztigPair`. The braid relations are checked on generators. ∎

So `BraidData` has an instance, and the move theorems of `BraidMove` hold in these quantum groups (`simplyLaced_move_two`,
`simplyLaced_move_three`).

-- Ref: Lusztig, *Introduction to quantum groups*, 37.1.3 (`T''_{i,1}`), 39.4.3
-/

namespace QuantumWeight.PBWCrystal.Lusztig

open UqMinus

/-! ### Units that commute with an element up to a scalar -/

section Weight

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- `g x = c x g`. -/
def Wt (g : Aˣ) (c : Rˣ) (x : A) : Prop := (g : A) * x = (c : R) • (x * g)

variable {g g' : Aˣ} {c c' : Rˣ} {x y : A}

theorem Wt.mul (h : Wt g c x) (h' : Wt g c' y) : Wt g (c * c') (x * y) := by
  unfold Wt at *
  rw [← mul_assoc, h, smul_mul_assoc, mul_assoc, h', mul_smul_comm, smul_smul, Units.val_mul, mul_assoc]
theorem Wt.smul (a : R) (h : Wt g c x) : Wt g c (a • x) := by
  unfold Wt at *; rw [mul_smul_comm, h, smul_mul_assoc, smul_comm]
theorem Wt.sub (h : Wt g c x) (h' : Wt g c y) : Wt g c (x - y) := by
  unfold Wt at *; rw [mul_sub, h, h', sub_mul, smul_sub]
theorem Wt.neg (h : Wt g c x) : Wt g c (-x) := by
  unfold Wt at *; rw [mul_neg, h, neg_mul, smul_neg]
theorem Wt.gmul (h : Wt g c x) (h' : Wt g' c' x) : Wt (g * g') (c * c') x := by
  unfold Wt at *
  rw [Units.val_mul, mul_assoc, h', mul_smul_comm, ← mul_assoc, h, smul_mul_assoc, smul_smul, mul_assoc,
    Units.val_mul, mul_comm (c' : R)]
theorem Wt.inv (h : Wt g c x) : Wt g⁻¹ c⁻¹ x := by
  unfold Wt at *
  have h1 : (c : R) • (((g⁻¹ : Aˣ) : A) * x) = x * ((g⁻¹ : Aˣ) : A) := by
    calc (c : R) • (((g⁻¹ : Aˣ) : A) * x) = ((g⁻¹ : Aˣ) : A) * ((c : R) • (x * g)) * ((g⁻¹ : Aˣ) : A) := by
          simp only [mul_smul_comm, smul_mul_assoc, mul_assoc, Units.mul_inv, mul_one]
      _ = _ := by rw [← h, ← mul_assoc, Units.inv_mul, one_mul]
  rw [← h1, smul_smul, Units.inv_mul, one_smul]
theorem Wt.one : Wt (1 : Aˣ) (1 : Rˣ) x := by simp [Wt]
theorem Wt.zpow (h : Wt g c x) (n : ℤ) : Wt (g ^ n) (c ^ n) x := by
  have h0 : ∀ n : ℕ, Wt (g ^ n) (c ^ n) x := by
    intro n
    induction n with
    | zero => simpa using Wt.one
    | succ n ih => rw [pow_succ, pow_succ]; exact ih.gmul h
  cases n with
  | ofNat n => simpa using h0 n
  | negSucc n => rw [zpow_negSucc, zpow_negSucc]; exact (h0 _).inv
theorem Wt.unit (h : Commute g g') : Wt g (1 : Rˣ) (g' : A) := by
  unfold Wt; rw [Units.val_one, one_smul, ← Units.val_mul, h.eq, Units.val_mul]

end Weight

variable {I : Type*} [DecidableEq I] (C : SymmCartan I) {K : Type*} [CommRing K] (q : Kˣ) (r : I → K)

/-- The relations of the quantum group, for elements of an algebra. -/
structure IsUq {A : Type*} [Ring A] [Algebra K A] (e f : I → A) (k : I → Aˣ) : Prop where
  kk : ∀ i j, Commute (k i) (k j)
  ke : ∀ i j, Wt (k i) (q ^ ((C.d i : ℤ) * C.A i j)) (e j)
  kf : ∀ i j, Wt (k i) (q ^ (-((C.d i : ℤ) * C.A i j))) (f j)
  ef : ∀ i j, e i * f j - f j * e i = if i = j then r i • ((k i : A) - ((k i)⁻¹ : Aˣ)) else 0
  se : ∀ i j, i ≠ j → serreElt C q i j (e i) (e j) = 0
  sf : ∀ i j, i ≠ j → serreElt C q i j (f i) (f j) = 0

/-- Simply laced, without triangles. -/
structure SimplyLaced : Prop where
  entry : ∀ i j, i ≠ j → C.A i j = 0 ∨ C.A i j = -1
  tree : ∀ i j k, C.A i j = -1 → C.A i k = -1 → j ≠ k → C.A j k = 0

variable {C} in
omit [DecidableEq I] in
theorem SimplyLaced.symm (hC : SimplyLaced C) {i j : I} : C.A i j = -1 → C.A j i = -1 := by
  intro h
  have hij : j ≠ i := by rintro rfl; rw [C.diag] at h; omega
  rcases hC.entry j i hij with h' | h'
  · have := C.symm i j; have := C.d_pos i; rw [h, h'] at *; omega
  · exact h'

variable {C} in
omit [DecidableEq I] in
theorem zero_symm {i j : I} (h : C.A i j = 0) : C.A j i = 0 := by
  have h1 := C.symm i j; have h2 := C.d_pos j
  rw [h, mul_zero] at h1
  rcases mul_eq_zero.1 h1.symm with h3 | h3
  · omega
  · exact h3

section Serre

variable {C q} {A : Type*} [Ring A] [Algebra K A]

omit [DecidableEq I] in
theorem serre_zero_iff {i j : I} (h : C.A i j = 0) (x y : A) : serreElt C q i j x y = 0 ↔ x * y = y * x := by
  have hl : C.serreLen i j = 1 := by simp [SymmCartan.serreLen, h]
  rw [serreElt, hl]
  have : QuantumWeight.serre (q ^ C.d i) 1 x y = x * y - y * x := by
    simp [QuantumWeight.serre, Finset.sum_range_succ, qBinom, sub_eq_add_neg]
  rw [this, sub_eq_zero]

omit [DecidableEq I] in
theorem serre_one_iff {i j : I} (h : C.A i j = -1) (x y : A) :
    serreElt C q i j x y = 0 ↔ S (q ^ C.d i) x y = 0 := by
  have hl : C.serreLen i j = 2 := by simp [SymmCartan.serreLen, h]
  rw [serreElt, hl, serre_two, S]

end Serre

/-! ### The new generators -/

section Twist

variable {A : Type*} [Ring A] [Algebra K A] (e f : I → A) (k : I → Aˣ)

/-- `T_i(E_j)`. -/
def tE (i j : I) : A :=
  if j = i then -(f i * k i) else if C.A i j = 0 then e j else br (q ^ C.d i) (e i) (e j)
/-- `T_i(F_j)`. -/
def tF (i j : I) : A :=
  if j = i then -(((k i)⁻¹ : Aˣ) * e i) else if C.A i j = 0 then f j else rb (q ^ C.d i) (f i) (f j)
/-- `T_i(K_j)`. -/
def tK (i j : I) : Aˣ := k j * k i ^ (-C.A i j)

variable {C q r e f k}

theorem tE_self (i : I) : tE C q e f k i i = -(f i * k i) := if_pos rfl
theorem tF_self (i : I) : tF C q e f k i i = -(((k i)⁻¹ : Aˣ) * e i) := if_pos rfl
theorem tE_zero {i j : I} (h : C.A i j = 0) : tE C q e f k i j = e j := by
  have hij : j ≠ i := by rintro rfl; rw [C.diag] at h; omega
  rw [tE, if_neg hij, if_pos h]
theorem tF_zero {i j : I} (h : C.A i j = 0) : tF C q e f k i j = f j := by
  have hij : j ≠ i := by rintro rfl; rw [C.diag] at h; omega
  rw [tF, if_neg hij, if_pos h]
theorem tE_one {i j : I} (h : C.A i j = -1) : tE C q e f k i j = br (q ^ C.d i) (e i) (e j) := by
  have hij : j ≠ i := by rintro rfl; rw [C.diag] at h; omega
  rw [tE, if_neg hij, if_neg (by omega)]
theorem tF_one {i j : I} (h : C.A i j = -1) : tF C q e f k i j = rb (q ^ C.d i) (f i) (f j) := by
  have hij : j ≠ i := by rintro rfl; rw [C.diag] at h; omega
  rw [tF, if_neg hij, if_neg (by omega)]

/-- The three cases for a vertex `j` seen from `i`. -/
theorem SimplyLaced.cases (hC : SimplyLaced C) (i j : I) : j = i ∨ C.A i j = 0 ∨ C.A i j = -1 := by
  by_cases h : j = i
  · exact Or.inl h
  · exact Or.inr (hC.entry i j (Ne.symm h))

variable (hr : ∀ i, r i * (((q ^ C.d i : Kˣ) : K) - (((q ^ C.d i)⁻¹ : Kˣ) : K)) = 1)
  (h2 : ∀ i, IsUnit (1 + ((q ^ C.d i : Kˣ) : K) ^ 2)) (hC : SimplyLaced C) (H : IsUq C q r e f k)
include hC H

/-! Weights in the form used by `LusztigPair`. -/

omit [DecidableEq I] hC H in
theorem Wt.cast {g : Aˣ} {c c' : Kˣ} {x : A} (h : Wt g c x) (hc : c = c') : (g : A) * x = (c' : K) • (x * g) := by
  subst hc; exact h

omit hC in
theorem wE (i j : I) (h : C.A i j = -1) : (k i : A) * e j = (((q ^ C.d i)⁻¹ : Kˣ) : K) • (e j * k i) :=
  (H.ke i j).cast (by rw [h, mul_neg, mul_one, zpow_neg, zpow_natCast])
omit hC in
theorem wE' (i j : I) (h : C.A i j = -1) :
    (((k i)⁻¹ : Aˣ) : A) * e j = ((q ^ C.d i : Kˣ) : K) • (e j * ((k i)⁻¹ : Aˣ)) :=
  (H.ke i j).inv.cast (by rw [h, mul_neg, mul_one, zpow_neg, zpow_natCast, inv_inv])
omit hC in
theorem wF (i j : I) (h : C.A i j = -1) : (k i : A) * f j = ((q ^ C.d i : Kˣ) : K) • (f j * k i) :=
  (H.kf i j).cast (by rw [h, mul_neg, mul_one, neg_neg, zpow_natCast])
omit hC in
theorem wF' (i j : I) (h : C.A i j = -1) :
    (((k i)⁻¹ : Aˣ) : A) * f j = (((q ^ C.d i)⁻¹ : Kˣ) : K) • (f j * ((k i)⁻¹ : Aˣ)) :=
  (H.kf i j).inv.cast (by rw [h, mul_neg, mul_one, neg_neg, zpow_natCast])
omit hC in
theorem wEE (i : I) : (((k i)⁻¹ : Aˣ) : A) * e i = (((q ^ C.d i)⁻¹ : Kˣ) : K) ^ 2 • (e i * ((k i)⁻¹ : Aˣ)) := by
  rw [← Units.val_pow_eq_pow_val]
  exact (H.ke i i).inv.cast (by rw [C.diag, zpow_mul, zpow_natCast, ← inv_zpow]; rfl)
omit hC in
theorem wFF (i : I) : (((k i)⁻¹ : Aˣ) : A) * f i = ((q ^ C.d i : Kˣ) : K) ^ 2 • (f i * ((k i)⁻¹ : Aˣ)) := by
  rw [← Units.val_pow_eq_pow_val]
  exact (H.kf i i).inv.cast (by rw [C.diag, zpow_neg, inv_inv, zpow_mul, zpow_natCast]; rfl)
omit [DecidableEq I] hC H in
theorem d_eq {i j : I} (h : C.A i j = -1) (h' : C.A j i = -1) : C.d i = C.d j := by
  have := C.symm i j; rw [h, h'] at this; omega
omit hC in
theorem comm_ef {i j : I} (h : i ≠ j) : e i * f j = f j * e i := by
  have := H.ef i j; rw [if_neg h] at this; exact sub_eq_zero.1 this
omit hC in
theorem ef_self (i : I) : e i * f i - f i * e i = r i • ((k i : A) - ((k i)⁻¹ : Aˣ)) := by
  rw [H.ef, if_pos rfl]
omit hC in
theorem comm_e {i j : I} (h : C.A i j = 0) : e i * e j = e j * e i := by
  have hij : i ≠ j := by rintro rfl; rw [C.diag] at h; omega
  exact (serre_zero_iff h _ _).1 (H.se i j hij)
omit hC in
theorem comm_f {i j : I} (h : C.A i j = 0) : f i * f j = f j * f i := by
  have hij : i ≠ j := by rintro rfl; rw [C.diag] at h; omega
  exact (serre_zero_iff h _ _).1 (H.sf i j hij)
omit hC in
theorem Se {i j : I} (h : C.A i j = -1) : S (q ^ C.d i) (e i) (e j) = 0 := by
  have hij : i ≠ j := by rintro rfl; rw [C.diag] at h; omega
  exact (serre_one_iff h _ _).1 (H.se i j hij)
omit hC in
theorem Sf {i j : I} (h : C.A i j = -1) : S (q ^ C.d i) (f i) (f j) = 0 := by
  have hij : i ≠ j := by rintro rfl; rw [C.diag] at h; omega
  exact (serre_one_iff h _ _).1 (H.sf i j hij)

/-- The weight of `T_i(E_j)` under any `K_m`. -/
theorem wt_tE (i j m : I) : Wt (k m) (q ^ ((C.d m : ℤ) * (C.A m j - C.A i j * C.A m i))) (tE C q e f k i j) := by
  rcases hC.cases i j with rfl | h | h
  · rw [tE_self, C.diag]
    have := ((H.kf m j).mul (Wt.unit (R := K) (H.kk m j))).neg
    convert this using 2
    rw [mul_one]; congr 1; ring
  · rw [tE_zero h, h, zero_mul, sub_zero]; exact H.ke m j
  · rw [tE_one h, h, br]
    have h1 := (H.ke m i).mul (H.ke m j)
    have h2 := (H.ke m j).mul (H.ke m i)
    rw [mul_comm (q ^ _ : Kˣ)] at h2
    convert h1.sub (h2.smul _) using 2
    rw [← zpow_add]; congr 1; ring

/-- The weight of `T_i(F_j)` under any `K_m`. -/
theorem wt_tF (i j m : I) : Wt (k m) (q ^ (-((C.d m : ℤ) * (C.A m j - C.A i j * C.A m i)))) (tF C q e f k i j) := by
  rcases hC.cases i j with rfl | h | h
  · rw [tF_self, C.diag]
    have := ((Wt.unit (R := K) (H.kk m j).inv_right).mul (H.ke m j)).neg
    convert this using 2
    rw [one_mul]; congr 1; ring
  · rw [tF_zero h, h, zero_mul, sub_zero]; exact H.kf m j
  · rw [tF_one h, h, rb]
    have h1 := (H.kf m i).mul (H.kf m j)
    have h2 := (H.kf m j).mul (H.kf m i)
    rw [mul_comm (q ^ _ : Kˣ)] at h2
    convert h2.sub (h1.smul _) using 2
    rw [← zpow_add]; congr 1; ring

theorem w_y {i j : I} (h : C.A i j = -1) : (k i : A) * br (q ^ C.d i) (e i) (e j)
    = ((q ^ C.d i : Kˣ) : K) • (br (q ^ C.d i) (e i) (e j) * k i) := by
  have := wt_tE hC H i j i
  rw [tE_one h] at this
  exact this.cast (by rw [h, C.diag]; norm_num)
theorem w_y' {i j : I} (h : C.A i j = -1) : (((k i)⁻¹ : Aˣ) : A) * br (q ^ C.d i) (e i) (e j)
    = (((q ^ C.d i)⁻¹ : Kˣ) : K) • (br (q ^ C.d i) (e i) (e j) * ((k i)⁻¹ : Aˣ)) := by
  have := (wt_tE hC H i j i).inv
  rw [tE_one h] at this
  exact this.cast (by rw [h, C.diag]; norm_num)
theorem w_z {i j : I} (h : C.A i j = -1) : (k i : A) * rb (q ^ C.d i) (f i) (f j)
    = (((q ^ C.d i)⁻¹ : Kˣ) : K) • (rb (q ^ C.d i) (f i) (f j) * k i) := by
  have := wt_tF hC H i j i
  rw [tF_one h] at this
  exact this.cast (by rw [h, C.diag]; norm_num)
theorem w_z' {i j : I} (h : C.A i j = -1) : (((k i)⁻¹ : Aˣ) : A) * rb (q ^ C.d i) (f i) (f j)
    = ((q ^ C.d i : Kˣ) : K) • (rb (q ^ C.d i) (f i) (f j) * ((k i)⁻¹ : Aˣ)) := by
  have := (wt_tF hC H i j i).inv
  rw [tF_one h] at this
  exact this.cast (by rw [h, C.diag]; norm_num)

omit hC in
theorem tK_comm (i a b : I) : Commute (tK C k i a) (tK C k i b) := by
  have := H.kk
  exact ((this a b).mul_right ((this a i).zpow_right _)).mul_left
    (((this i b).zpow_left _).mul_right (((this i i).zpow_left _).zpow_right _))

theorem t_ke (i m j : I) : Wt (tK C k i m) (q ^ ((C.d m : ℤ) * C.A m j)) (tE C q e f k i j) := by
  convert (wt_tE hC H i j m).gmul ((wt_tE hC H i j i).zpow (-C.A i m)) using 1
  rw [← zpow_mul, ← zpow_add, C.diag]; congr 1
  linear_combination (C.A i j) * C.symm m i

theorem t_kf (i m j : I) : Wt (tK C k i m) (q ^ (-((C.d m : ℤ) * C.A m j))) (tF C q e f k i j) := by
  convert (wt_tF hC H i j m).gmul ((wt_tF hC H i j i).zpow (-C.A i m)) using 1
  rw [← zpow_mul, ← zpow_add, C.diag]; congr 1
  linear_combination (-C.A i j) * C.symm m i

include hr

omit hC in
theorem t_Fy {i j : I} (h : C.A i j = -1) : f i * br (q ^ C.d i) (e i) (e j) - br (q ^ C.d i) (e i) (e j) * f i
    = e j * ((k i)⁻¹ : Aˣ) := by
  have hij : j ≠ i := by rintro rfl; rw [C.diag] at h; omega
  exact F_y _ (hr i) (ef_self H i) (comm_ef H hij) (wE H i j h) (wE' H i j h)
omit hC in
theorem t_Ez {i j : I} (h : C.A i j = -1) : e i * rb (q ^ C.d i) (f i) (f j) - rb (q ^ C.d i) (f i) (f j) * e i
    = -(((q ^ C.d i : Kˣ) : K) • (f j * k i)) := by
  have hij : i ≠ j := by rintro rfl; rw [C.diag] at h; omega
  exact E_z _ (hr i) (ef_self H i) (comm_ef H hij) (wF H i j h) (wF' H i j h)
theorem t_Hy {i j : I} (h : C.A i j = -1) : (f i * k i) * br (q ^ C.d i) (e i) (e j)
    - ((q ^ C.d i : Kˣ) : K) • (br (q ^ C.d i) (e i) (e j) * (f i * k i)) = ((q ^ C.d i : Kˣ) : K) • e j :=
  H_y _ (t_Fy hr H h) (w_y hC H h) (Units.inv_mul _)
theorem t_Gz {i j : I} (h : C.A i j = -1) : (((k i)⁻¹ : Aˣ) * e i) * rb (q ^ C.d i) (f i) (f j)
    - ((q ^ C.d i : Kˣ) : K) • (rb (q ^ C.d i) (f i) (f j) * (((k i)⁻¹ : Aˣ) * e i)) = -f j :=
  G_z _ (t_Ez hr H h) (w_z' hC H h) (wF' H i j h) (Units.inv_mul _)

theorem t_ef (i a b : I) : tE C q e f k i a * tF C q e f k i b - tF C q e f k i b * tE C q e f k i a
    = if a = b then r a • ((tK C k i a : A) - ((tK C k i a)⁻¹ : Aˣ)) else 0 := by
  have hb0 := hC.cases i b
  rcases hC.cases i a with rfl | ha | ha <;> rcases hb0 with rfl | hb | hb
  · rw [if_pos rfl, tE_self, tF_self, tK, C.diag]
    have h1 : k b * k b ^ (-2 : ℤ) = (k b)⁻¹ := by group
    rw [h1, inv_inv, neg_mul_neg, neg_mul_neg]
    exact H_G _ (ef_self H b) (wEE H b) (wFF H b) (Units.mul_inv _) (Units.inv_mul _)
  · have hab : a ≠ b := by rintro rfl; rw [C.diag] at hb; omega
    rw [if_neg hab, tE_self, tF_zero hb, sub_eq_zero, neg_mul, mul_neg]
    have h1 := (H.kf a b).cast (c' := 1) (by rw [hb]; simp)
    rw [Units.val_one, one_smul] at h1
    rw [mul_assoc, h1, ← mul_assoc, comm_f H hb, mul_assoc]
  · have hab : a ≠ b := by rintro rfl; rw [C.diag] at hb; omega
    rw [if_neg hab, tE_self, tF_one hb, sub_eq_zero, neg_mul, mul_neg]
    rw [H_z _ (F_z _ (Sf H hb)) (w_z hC H hb)]
  · have hab : a ≠ b := by rintro rfl; rw [C.diag] at ha; omega
    rw [if_neg hab, tF_self, tE_zero ha, sub_eq_zero, neg_mul, mul_neg]
    have h1 := (H.ke b a).inv.cast (c' := 1) (by rw [ha]; simp)
    rw [Units.val_one, one_smul] at h1
    rw [mul_assoc, comm_e H ha, ← mul_assoc, ← mul_assoc, h1]
  · rw [tE_zero ha, tF_zero hb, H.ef, tK, ha]
    simp
  · have hab : a ≠ b := by rintro rfl; omega
    have hai : a ≠ i := by rintro rfl; rw [C.diag] at ha; omega
    rw [if_neg hab, tE_zero ha, tF_one hb, rb, sub_eq_zero]
    simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc]
    rw [← mul_assoc, ← mul_assoc, comm_ef H hab, comm_ef H hai, mul_assoc, mul_assoc, comm_ef H hab,
      comm_ef H hai, ← mul_assoc, ← mul_assoc]
  · have hab : a ≠ b := by rintro rfl; rw [C.diag] at ha; omega
    rw [if_neg hab, tF_self, tE_one ha, sub_eq_zero, neg_mul, mul_neg]
    rw [y_G _ (E_y _ (Se H ha)) (w_y' hC H ha)]
  · have hab : a ≠ b := by rintro rfl; omega
    have hbi : i ≠ b := by rintro rfl; rw [C.diag] at hb; omega
    rw [if_neg hab, tE_one ha, tF_zero hb, br, sub_eq_zero]
    simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc]
    rw [mul_assoc, mul_assoc, comm_ef H hab, comm_ef H hbi, ← mul_assoc, ← mul_assoc, comm_ef H hab,
      comm_ef H hbi, mul_assoc, mul_assoc]
  · rw [tE_one ha, tF_one hb]
    have hbi : i ≠ b := by rintro rfl; rw [C.diag] at hb; omega
    by_cases hab : a = b
    · subst hab
      have ha' := hC.symm ha
      have hd : C.d a = C.d i := d_eq ha' ha
      rw [if_pos rfl, tK, ha, neg_neg, zpow_one]
      have h3 := wE H a i ha'
      have h4 := wE' H a i ha'
      have h5 := wF H a i ha'
      rw [hd] at h3 h4 h5
      have hra : r a = r i := by
        have e1 := hr a
        have e2 := hr i
        rw [hd] at e1
        linear_combination (r i) * e1 - (r a) * e2
      have hef := ef_self H a
      rw [hra] at hef ⊢
      have := y_z _ (hr i) (ef_self H i) hef (t_Fy hr H ha) (comm_ef H hbi) h3 h4 h5 (wF' H i a ha)
        (by rw [← Units.val_mul, ← Units.val_mul, ((H.kk a i).inv_right).eq])
      rw [this, (H.kk a i).eq, mul_inv_rev, Units.val_mul, Units.val_mul]
    · rw [if_neg hab, sub_eq_zero]
      exact y_z_ne _ (t_Fy hr H ha) (comm_ef H hbi) (comm_ef H hab) (wF' H i b hb)

include h2

theorem t_se (i a b : I) (hab : a ≠ b) : serreElt C q a b (tE C q e f k i a) (tE C q e f k i b) = 0 := by
  have hb0 := hC.cases i b
  rcases hC.cases i a with rfl | ha | ha <;> rcases hb0 with rfl | hb | hb
  · exact absurd rfl hab
  · rw [serre_zero_iff hb, tE_self, tE_zero hb, neg_mul, mul_neg]
    have h1 := (H.ke a b).cast (c' := 1) (by rw [hb]; simp)
    rw [Units.val_one, one_smul] at h1
    rw [mul_assoc, h1, ← mul_assoc, ← comm_ef H hab.symm, mul_assoc]
  · rw [serre_one_iff hb, tE_self, tE_one hb, S_neg_left]
    refine (S_H _ (t_Hy hr hC H hb) (comm_ef H hab.symm) (wE H a b hb) ?_).1
    have := Se H (hC.symm hb); rwa [d_eq (hC.symm hb) hb] at this
  · rw [serre_zero_iff (zero_symm ha), tE_self, tE_zero ha, neg_mul, mul_neg]
    have h1 := (H.ke b a).cast (c' := 1) (by rw [ha]; simp)
    rw [Units.val_one, one_smul] at h1
    rw [mul_assoc, h1, ← mul_assoc, comm_ef H hab, mul_assoc]
  · rw [tE_zero ha, tE_zero hb]; exact H.se a b hab
  · rw [tE_zero ha, tE_one hb]
    rcases hC.entry a b hab with h | h
    · rw [serre_zero_iff h, br]
      simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc]
      rw [← mul_assoc, ← mul_assoc, comm_e H h, comm_e H (zero_symm ha), mul_assoc, mul_assoc, comm_e H h,
        comm_e H (zero_symm ha), ← mul_assoc, ← mul_assoc]
    · rw [serre_one_iff h]
      have hd : C.d a = C.d i := (d_eq h (hC.symm h)).trans (d_eq (hC.symm hb) hb)
      have := Se H h
      rw [hd] at this ⊢
      exact root_serre' _ (comm_e H ha) this
  · rw [serre_one_iff (hC.symm ha), tE_self, tE_one ha, S_neg_right, neg_eq_zero]
    have hd := d_eq (hC.symm ha) ha
    have h3 := Se H (hC.symm ha)
    rw [hd] at h3 ⊢
    exact (S_H _ (t_Hy hr hC H ha) (comm_ef H hab) (wE H b a ha) h3).2
  · rw [tE_one ha, tE_zero hb]
    rcases hC.entry a b hab with h | h
    · rw [serre_zero_iff h, br]
      simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc]
      rw [mul_assoc, mul_assoc, comm_e H h, comm_e H hb, ← mul_assoc, ← mul_assoc, comm_e H h,
        comm_e H hb, mul_assoc, mul_assoc]
    · rw [serre_one_iff h]
      have hd := d_eq (hC.symm ha) ha
      have h3 := Se H h
      rw [hd] at h3 ⊢
      exact root_serre _ (h2 i) (comm_e H hb) (Se H ha) h3
  · have h := hC.tree i a b ha hb hab
    rw [serre_zero_iff h, tE_one ha, tE_one hb]
    exact root_comm _ (h2 i) (comm_e H h) (Se H ha) (Se H hb)

theorem t_sf (i a b : I) (hab : a ≠ b) : serreElt C q a b (tF C q e f k i a) (tF C q e f k i b) = 0 := by
  have hb0 := hC.cases i b
  rcases hC.cases i a with rfl | ha | ha <;> rcases hb0 with rfl | hb | hb
  · exact absurd rfl hab
  · rw [serre_zero_iff hb, tF_self, tF_zero hb, neg_mul, mul_neg]
    have h1 := (H.kf a b).inv.cast (c' := 1) (by rw [hb]; simp)
    rw [Units.val_one, one_smul] at h1
    rw [mul_assoc, comm_ef H hab, ← mul_assoc, h1, mul_assoc]
  · rw [serre_one_iff hb, tF_self, tF_one hb, S_neg_left]
    refine (S_G _ (t_Gz hr hC H hb) (comm_ef H hab) (wF' H a b hb) ?_).1
    have := Sf H (hC.symm hb); rwa [d_eq (hC.symm hb) hb] at this
  · rw [serre_zero_iff (zero_symm ha), tF_self, tF_zero ha, neg_mul, mul_neg]
    have h1 := (H.kf b a).inv.cast (c' := 1) (by rw [ha]; simp)
    rw [Units.val_one, one_smul] at h1
    rw [mul_assoc, comm_ef H hab.symm, ← mul_assoc, ← mul_assoc, h1]
  · rw [tF_zero ha, tF_zero hb]; exact H.sf a b hab
  · rw [tF_zero ha, tF_one hb, rb_eq]
    rcases hC.entry a b hab with h | h
    · rw [serre_zero_iff h, mul_smul_comm, smul_mul_assoc, br]
      simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc]
      rw [← mul_assoc, ← mul_assoc, comm_f H h, comm_f H (zero_symm ha), mul_assoc, mul_assoc, comm_f H h,
        comm_f H (zero_symm ha), ← mul_assoc, ← mul_assoc]
    · rw [serre_one_iff h, S_smul_right]
      have hd : C.d a = C.d i := (d_eq h (hC.symm h)).trans (d_eq (hC.symm hb) hb)
      have := Sf H h
      rw [hd] at this ⊢
      rw [root_serre' _ (comm_f H ha) this, smul_zero]
  · rw [serre_one_iff (hC.symm ha), tF_self, tF_one ha, S_neg_right, neg_eq_zero]
    have hd := d_eq (hC.symm ha) ha
    have h3 := Sf H (hC.symm ha)
    rw [hd] at h3 ⊢
    exact (S_G _ (t_Gz hr hC H ha) (comm_ef H hab.symm) (wF' H b a ha) h3).2
  · rw [tF_one ha, tF_zero hb, rb_eq]
    rcases hC.entry a b hab with h | h
    · rw [serre_zero_iff h, mul_smul_comm, smul_mul_assoc, br]
      simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc]
      rw [mul_assoc, mul_assoc, comm_f H h, comm_f H hb, ← mul_assoc, ← mul_assoc, comm_f H h,
        comm_f H hb, mul_assoc, mul_assoc]
    · rw [serre_one_iff h, S_smul_left]
      have hd := d_eq (hC.symm ha) ha
      have h3 := Sf H h
      rw [hd] at h3 ⊢
      rw [root_serre _ (h2 i) (comm_f H hb) (Sf H ha) h3, smul_zero]
  · have h := hC.tree i a b ha hb hab
    rw [serre_zero_iff h, tF_one ha, tF_one hb, rb_eq, rb_eq]
    simp only [smul_mul_assoc, mul_smul_comm]
    rw [root_comm _ (h2 i) (comm_f H h) (Sf H ha) (Sf H hb)]

/-- **The new generators satisfy the relations of the quantum group.** -/
theorem IsUq.twist (i : I) : IsUq C q r (tE C q e f k i) (tF C q e f k i) (tK C k i) where
  kk := tK_comm H i
  ke m j := t_ke hC H i m j
  kf m j := t_kf hC H i m j
  ef := t_ef hr hC H i
  se := t_se hr h2 hC H i
  sf := t_sf hr h2 hC H i

end Twist

/-! ### The algebra -/

section Algebra

/-- The generators. -/
inductive Gen (I : Type*)
  | E (i : I)
  | F (i : I)
  | K (i : I)
  | L (i : I)

local notation "ιE" i => FreeAlgebra.ι K (Gen.E i)
local notation "ιF" i => FreeAlgebra.ι K (Gen.F i)
local notation "ιK" i => FreeAlgebra.ι K (Gen.K i)
local notation "ιL" i => FreeAlgebra.ι K (Gen.L i)

/-- The relations. -/
inductive URel : FreeAlgebra K (Gen I) → FreeAlgebra K (Gen I) → Prop
  | kl (i : I) : URel ((ιK i) * ιL i) 1
  | lk (i : I) : URel ((ιL i) * ιK i) 1
  | kk (i j : I) : URel ((ιK i) * ιK j) ((ιK j) * ιK i)
  | ke (i j : I) : URel ((ιK i) * ιE j) (((q ^ ((C.d i : ℤ) * C.A i j) : Kˣ) : K) • ((ιE j) * ιK i))
  | kf (i j : I) : URel ((ιK i) * ιF j) (((q ^ (-((C.d i : ℤ) * C.A i j)) : Kˣ) : K) • ((ιF j) * ιK i))
  | ef (i j : I) : URel ((ιE i) * (ιF j) - (ιF j) * ιE i) (if i = j then r i • ((ιK i) - ιL i) else 0)
  | se (i j : I) (h : i ≠ j) : URel (serreElt C q i j (ιE i) (ιE j)) 0
  | sf (i j : I) (h : i ≠ j) : URel (serreElt C q i j (ιF i) (ιF j)) 0

/-- **The quantum group** of the Cartan matrix `C`. -/
abbrev UqG : Type _ := RingQuot (URel C q r)

namespace UqG

/-- The quotient map. -/
noncomputable def mk : FreeAlgebra K (Gen I) →ₐ[K] UqG C q r := RingQuot.mkAlgHom K (URel C q r)

/-- `E_i`. -/
noncomputable def E (i : I) : UqG C q r := mk C q r (ιE i)
/-- `F_i`. -/
noncomputable def F (i : I) : UqG C q r := mk C q r (ιF i)
/-- `K_i`, a unit. -/
noncomputable def k (i : I) : (UqG C q r)ˣ where
  val := mk C q r (ιK i)
  inv := mk C q r (ιL i)
  val_inv := by rw [← map_mul, mk, RingQuot.mkAlgHom_rel K (URel.kl i), map_one]
  inv_val := by rw [← map_mul, mk, RingQuot.mkAlgHom_rel K (URel.lk i), map_one]

theorem mk_serreElt (i j : I) (x y : FreeAlgebra K (Gen I)) :
    mk C q r (serreElt C q i j x y) = serreElt C q i j (mk C q r x) (mk C q r y) := by
  simp only [serreElt, QuantumWeight.serre, map_sum, map_smul, map_mul, map_pow]

theorem isUq : IsUq C q r (E C q r) (F C q r) (k C q r) where
  kk i j := by
    apply Units.ext
    change mk C q r _ * mk C q r _ = mk C q r _ * mk C q r _
    rw [← map_mul, ← map_mul, mk, RingQuot.mkAlgHom_rel K (URel.kk i j)]
  ke i j := by
    change mk C q r _ * mk C q r _ = _ • (mk C q r _ * mk C q r _)
    rw [← map_mul, ← map_mul, ← map_smul, mk, RingQuot.mkAlgHom_rel K (URel.ke i j)]
  kf i j := by
    change mk C q r _ * mk C q r _ = _ • (mk C q r _ * mk C q r _)
    rw [← map_mul, ← map_mul, ← map_smul, mk, RingQuot.mkAlgHom_rel K (URel.kf i j)]
  ef i j := by
    change mk C q r _ * mk C q r _ - mk C q r _ * mk C q r _ = if i = j then r i • (mk C q r _ - mk C q r _) else 0
    rw [← map_mul, ← map_mul, ← map_sub, ← map_sub, ← map_smul]
    have := RingQuot.mkAlgHom_rel K (URel.ef (C := C) (q := q) (r := r) i j)
    rw [mk, this]; split_ifs <;> simp
  se i j h := by
    rw [E, E, ← mk_serreElt, mk, RingQuot.mkAlgHom_rel K (URel.se i j h), map_zero]
  sf i j h := by
    rw [F, F, ← mk_serreElt, mk, RingQuot.mkAlgHom_rel K (URel.sf i j h), map_zero]

variable {C q r} {A : Type*} [Ring A] [Algebra K A]

/-- An algebra map out of the quantum group from elements that satisfy the relations. -/
noncomputable def lift {e f : I → A} {g : I → Aˣ} (H : IsUq C q r e f g) : UqG C q r →ₐ[K] A :=
  RingQuot.liftAlgHom K ⟨FreeAlgebra.lift K fun
    | Gen.E i => e i
    | Gen.F i => f i
    | Gen.K i => (g i : A)
    | Gen.L i => ((g i)⁻¹ : Aˣ), by
    intro x y h
    cases h with
    | kl i => simp
    | lk i => simp
    | kk i j => simpa using congrArg Units.val (H.kk i j).eq
    | ke i j => simpa [Wt] using H.ke i j
    | kf i j => simpa [Wt] using H.kf i j
    | ef i j => have := H.ef i j; split_ifs at this ⊢ <;> simpa using this
    | se i j h => simpa [serreElt, QuantumWeight.serre, map_sum, map_smul, map_mul, map_pow] using H.se i j h
    | sf i j h => simpa [serreElt, QuantumWeight.serre, map_sum, map_smul, map_mul, map_pow] using H.sf i j h⟩

variable {e f : I → A} {g : I → Aˣ} (H : IsUq C q r e f g)

@[simp] theorem lift_E (i : I) : lift H (E C q r i) = e i := by simp [lift, E, mk]
@[simp] theorem lift_F (i : I) : lift H (F C q r i) = f i := by simp [lift, F, mk]
@[simp] theorem lift_k (i : I) : lift H (k C q r i : UqG C q r) = g i := by simp [lift, k, mk]
theorem map_k (i : I) : Units.map (lift H : UqG C q r →* A) (k C q r i) = g i := Units.ext (lift_k H i)

/-- Algebra maps out of the quantum group are determined on `E_i`, `F_i` and `K_i`. -/
theorem hom_ext {φ ψ : UqG C q r →ₐ[K] A} (hE : ∀ i, φ (E C q r i) = ψ (E C q r i))
    (hF : ∀ i, φ (F C q r i) = ψ (F C q r i)) (hK : ∀ i, φ (k C q r i : UqG C q r) = ψ (k C q r i : UqG C q r)) :
    φ = ψ := by
  apply RingQuot.ringQuot_ext' K
  apply FreeAlgebra.hom_ext
  funext x
  cases x with
  | E i => exact hE i
  | F i => exact hF i
  | K i => exact hK i
  | L i =>
    have h : Units.map (φ : UqG C q r →* A) (k C q r i) = Units.map (ψ : UqG C q r →* A) (k C q r i) :=
      Units.ext (hK i)
    exact congrArg (fun u : Aˣ => ((u⁻¹ : Aˣ) : A)) h

end UqG

end Algebra

/-! ### The automorphisms -/

section Action

variable {C q r}
  (hr : ∀ i, r i * (((q ^ C.d i : Kˣ) : K) - (((q ^ C.d i)⁻¹ : Kˣ) : K)) = 1)
  (h2 : ∀ i, IsUnit (1 + ((q ^ C.d i : Kˣ) : K) ^ 2)) (hC : SimplyLaced C)

/-- **Lusztig's `T_i`.** -/
noncomputable def T (i : I) : UqG C q r →ₐ[K] UqG C q r := UqG.lift ((UqG.isUq C q r).twist hr h2 hC i)

local notation "𝐄" => UqG.E C q r
local notation "𝐅" => UqG.F C q r
local notation "𝐊" => UqG.k C q r

theorem T_E (i j : I) : T hr h2 hC i (𝐄 j) = tE C q 𝐄 𝐅 𝐊 i j := UqG.lift_E _ j
theorem T_F (i j : I) : T hr h2 hC i (𝐅 j) = tF C q 𝐄 𝐅 𝐊 i j := UqG.lift_F _ j

/-- `T_i` on units. -/
noncomputable def Tu (i : I) : (UqG C q r)ˣ →* (UqG C q r)ˣ := Units.map (T hr h2 hC i : UqG C q r →* UqG C q r)

theorem Tu_k (i j : I) : Tu hr h2 hC i (𝐊 j) = 𝐊 j * 𝐊 i ^ (-C.A i j) := UqG.map_k _ j
theorem Tu_val (i : I) (g : (UqG C q r)ˣ) : T hr h2 hC i (g : UqG C q r) = Tu hr h2 hC i g := rfl

theorem T_br (i : I) (p : Kˣ) (x y : UqG C q r) :
    T hr h2 hC i (br p x y) = br p (T hr h2 hC i x) (T hr h2 hC i y) := by simp [br]
theorem T_rb (i : I) (p : Kˣ) (x y : UqG C q r) :
    T hr h2 hC i (rb p x y) = rb p (T hr h2 hC i x) (T hr h2 hC i y) := by simp [rb]

/-- `T_iT_j(E_i) = E_j` for neighbours. -/
theorem TT_E {i j : I} (h : C.A i j = -1) : T hr h2 hC i (T hr h2 hC j (𝐄 i)) = 𝐄 j := by
  have h' := hC.symm h
  have H := UqG.isUq C q r
  rw [T_E, tE_one h', T_br, T_E, T_E, tE_one h, tE_self, d_eq h' h]
  exact br_back _ (t_Hy hr hC H h)

/-- `T_iT_j(F_i) = F_j` for neighbours. -/
theorem TT_F' {i j : I} (h : C.A i j = -1) : T hr h2 hC i (T hr h2 hC j (𝐅 i)) = 𝐅 j := by
  have h' := hC.symm h
  have H := UqG.isUq C q r
  rw [T_F, tF_one h', T_rb, T_F, T_F, tF_one h, tF_self, d_eq h' h]
  exact rb_back _ (t_Gz hr hC H h)

/-- The braid relation of commuting vertices. -/
theorem braid_two {i j : I} (h : C.A i j = 0) :
    (T hr h2 hC i).comp (T hr h2 hC j) = (T hr h2 hC j).comp (T hr h2 hC i) := by
  have h' := zero_symm h
  have H := UqG.isUq C q r
  have key : ∀ {i j : I}, C.A i j = 0 → ∀ m, m ≠ j → C.A i m = 0 → ∀ (hm : C.A j m = 0 ∨ C.A j m = -1),
      T hr h2 hC i (T hr h2 hC j (𝐄 m)) = T hr h2 hC j (T hr h2 hC i (𝐄 m)) ∧
      T hr h2 hC i (T hr h2 hC j (𝐅 m)) = T hr h2 hC j (T hr h2 hC i (𝐅 m)) := by
    intro i j h m _ him hm
    rcases hm with hm | hm
    · constructor
      · rw [T_E, T_E, tE_zero hm, tE_zero him, T_E, T_E, tE_zero hm, tE_zero him]
      · rw [T_F, T_F, tF_zero hm, tF_zero him, T_F, T_F, tF_zero hm, tF_zero him]
    · constructor
      · rw [T_E, T_E, tE_one hm, tE_zero him, T_E, tE_one hm, T_br, T_E, T_E, tE_zero h, tE_zero him]
      · rw [T_F, T_F, tF_one hm, tF_zero him, T_F, tF_one hm, T_rb, T_F, T_F, tF_zero h, tF_zero him]
  have self : ∀ {i j : I}, C.A i j = 0 →
      T hr h2 hC i (T hr h2 hC j (𝐄 j)) = T hr h2 hC j (T hr h2 hC i (𝐄 j)) ∧
      T hr h2 hC i (T hr h2 hC j (𝐅 j)) = T hr h2 hC j (T hr h2 hC i (𝐅 j)) := by
    intro i j h
    have hk : Tu hr h2 hC i (𝐊 j) = 𝐊 j := by rw [Tu_k, h]; simp
    constructor
    · rw [T_E, T_E, tE_zero h, tE_self, T_E, tE_self, map_neg, map_mul, T_F, tF_zero h, Tu_val, hk]
    · rw [T_F, T_F, tF_zero h, tF_self, T_F, tF_self, map_neg, map_mul, T_E, tE_zero h, Tu_val, map_inv, hk]
  have main : ∀ m, T hr h2 hC i (T hr h2 hC j (𝐄 m)) = T hr h2 hC j (T hr h2 hC i (𝐄 m)) ∧
      T hr h2 hC i (T hr h2 hC j (𝐅 m)) = T hr h2 hC j (T hr h2 hC i (𝐅 m)) := by
    intro m
    have hj0 := hC.cases j m
    rcases hC.cases i m with rfl | him | him
    · exact ⟨(self h').1.symm, (self h').2.symm⟩
    · rcases hj0 with rfl | hjm
      · exact self h
      · exact key h m (by rintro rfl; rw [C.diag] at hjm; omega) him hjm
    · rcases hj0 with rfl | hjm | hjm
      · exact self h
      · have := key h' m (by rintro rfl; rw [C.diag] at him; omega) hjm (Or.inr him)
        exact ⟨this.1.symm, this.2.symm⟩
      · have hc := comm_e H h
        have hf := comm_f H h
        constructor
        · rw [T_E, T_E, tE_one hjm, tE_one him, T_br, T_br, T_E, T_E, T_E, T_E, tE_zero h, tE_zero h',
            tE_one hjm, tE_one him]
          simp only [br]
          linear_combination (norm := (simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_assoc]; module))
            -(hc * 𝐄 m) + ((((q ^ C.d j)⁻¹ : Kˣ) : K) * (((q ^ C.d i)⁻¹ : Kˣ) : K)) • (𝐄 m * hc)
        · rw [T_F, T_F, tF_one hjm, tF_one him, T_rb, T_rb, T_F, T_F, T_F, T_F, tF_zero h, tF_zero h',
            tF_one hjm, tF_one him]
          simp only [rb]
          linear_combination (norm := (simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_assoc]; module))
            (𝐅 m * hf) - (((q ^ C.d j : Kˣ) : K) * ((q ^ C.d i : Kˣ) : K)) • (hf * 𝐅 m)
  refine UqG.hom_ext (fun m => (main m).1) (fun m => (main m).2) fun m => ?_
  suffices e : Tu hr h2 hC i (Tu hr h2 hC j (𝐊 m)) = Tu hr h2 hC j (Tu hr h2 hC i (𝐊 m)) from
    congrArg (fun u : (UqG C q r)ˣ => (u : UqG C q r)) e
  rw [Tu_k, Tu_k, map_mul, map_mul, map_zpow, map_zpow, Tu_k, Tu_k, Tu_k, Tu_k, h, h', neg_zero, zpow_zero, zpow_zero,
    mul_one, mul_one, mul_assoc, mul_assoc, (((H.kk i j).zpow_left _).zpow_right _).eq]

/-- The braid relation of neighbours. -/
theorem braid_three {i j : I} (h : C.A i j = -1) :
    (T hr h2 hC i).comp ((T hr h2 hC j).comp (T hr h2 hC i))
      = (T hr h2 hC j).comp ((T hr h2 hC i).comp (T hr h2 hC j)) := by
  have H := UqG.isUq C q r
  have hk : ∀ {i j : I}, C.A i j = -1 → ∀ m, Tu hr h2 hC i (Tu hr h2 hC j (Tu hr h2 hC i (𝐊 m)))
      = 𝐊 m * (𝐊 i * 𝐊 j) ^ (-C.A i m - C.A j m) := by
    intro i j h m
    have h' := hC.symm h
    have hc := H.kk i j
    have e1 : Tu hr h2 hC i (Tu hr h2 hC j (𝐊 i)) = 𝐊 j := by
      rw [Tu_k, h', neg_neg, zpow_one, map_mul, Tu_k, Tu_k, h, C.diag, neg_neg, zpow_one, hc.eq.symm]
      group
    have e2 : Tu hr h2 hC i (Tu hr h2 hC j (𝐊 m)) = 𝐊 m * 𝐊 i ^ (-C.A i m) * (𝐊 i * 𝐊 j) ^ (-C.A j m) := by
      rw [Tu_k, map_mul, map_zpow, Tu_k, Tu_k, h, neg_neg, zpow_one, hc.eq]
    rw [Tu_k, map_mul, map_mul, map_zpow, map_zpow, e1, e2, sub_eq_add_neg, zpow_add, hc.mul_zpow, hc.mul_zpow]
    simp only [mul_assoc]
    congr 2
    rw [← mul_assoc (𝐊 j ^ _), ((hc.symm.zpow_left (-C.A i m)).zpow_right (-C.A j m)).eq, mul_assoc]
    congr 1
    exact (((Commute.refl (𝐊 j)).zpow_left _).zpow_right _).eq
  -- the generators at `i` and at `j`
  have hE : ∀ {i j : I}, C.A i j = -1 → T hr h2 hC i (T hr h2 hC j (T hr h2 hC i (𝐄 i)))
      = T hr h2 hC j (T hr h2 hC i (T hr h2 hC j (𝐄 i))) := by
    intro i j h
    have h' := hC.symm h
    have e1 : Tu hr h2 hC i (Tu hr h2 hC j (𝐊 i)) = 𝐊 j := by
      rw [Tu_k, h', neg_neg, zpow_one, map_mul, Tu_k, Tu_k, h, C.diag, neg_neg, zpow_one, (H.kk i j).eq.symm]
      group
    rw [TT_E hr h2 hC h, T_E, T_E, tE_self, tE_self, map_neg, map_neg, map_mul, map_mul, TT_F' hr h2 hC h, Tu_val,
      Tu_val, e1]
  have hF : ∀ {i j : I}, C.A i j = -1 → T hr h2 hC i (T hr h2 hC j (T hr h2 hC i (𝐅 i)))
      = T hr h2 hC j (T hr h2 hC i (T hr h2 hC j (𝐅 i))) := by
    intro i j h
    have h' := hC.symm h
    have e1 : Tu hr h2 hC i (Tu hr h2 hC j (𝐊 i)) = 𝐊 j := by
      rw [Tu_k, h', neg_neg, zpow_one, map_mul, Tu_k, Tu_k, h, C.diag, neg_neg, zpow_one, (H.kk i j).eq.symm]
      group
    rw [TT_F' hr h2 hC h, T_F, T_F, tF_self, tF_self, map_neg, map_neg, map_mul, map_mul, TT_E hr h2 hC h, Tu_val,
      Tu_val, map_inv, map_inv, e1]
  -- a third vertex `m` that is not a neighbour of `j`
  have third : ∀ {i j : I}, C.A i j = -1 → ∀ m, C.A j m = 0 → (C.A i m = 0 ∨ C.A i m = -1) →
      T hr h2 hC i (T hr h2 hC j (T hr h2 hC i (𝐄 m))) = T hr h2 hC j (T hr h2 hC i (T hr h2 hC j (𝐄 m))) ∧
      T hr h2 hC i (T hr h2 hC j (T hr h2 hC i (𝐅 m))) = T hr h2 hC j (T hr h2 hC i (T hr h2 hC j (𝐅 m))) := by
    intro i j h m hjm him
    have h' := hC.symm h
    have ej : T hr h2 hC j (𝐄 m) = 𝐄 m := by rw [T_E, tE_zero hjm]
    have fj : T hr h2 hC j (𝐅 m) = 𝐅 m := by rw [T_F, tF_zero hjm]
    rcases him with him | him
    · have ei : T hr h2 hC i (𝐄 m) = 𝐄 m := by rw [T_E, tE_zero him]
      have fi : T hr h2 hC i (𝐅 m) = 𝐅 m := by rw [T_F, tF_zero him]
      exact ⟨by rw [ei, ej, ei, ej], by rw [fi, fj, fi, fj]⟩
    · have ei : T hr h2 hC i (𝐄 m) = br (q ^ C.d i) (𝐄 i) (𝐄 m) := by rw [T_E, tE_one him]
      have fi : T hr h2 hC i (𝐅 m) = rb (q ^ C.d i) (𝐅 i) (𝐅 m) := by rw [T_F, tF_one him]
      have hc := comm_e H hjm
      have hf := comm_f H hjm
      constructor
      · rw [ei, T_br, T_br, TT_E hr h2 hC h, ej, ei, T_br, ej, T_E, tE_one h', d_eq h' h]
        simp only [br]
        linear_combination (norm := (simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_assoc]; module))
          -((((q ^ C.d i)⁻¹ : Kˣ) : K) • (hc * 𝐄 i)) + (((q ^ C.d i)⁻¹ : Kˣ) : K) • (𝐄 i * hc)
      · rw [fi, T_rb, T_rb, TT_F' hr h2 hC h, fj, fi, T_rb, fj, T_F, tF_one h', d_eq h' h]
        simp only [rb]
        linear_combination (norm := (simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_assoc]; module))
          ((q ^ C.d i : Kˣ) : K) • (𝐅 i * hf) - ((q ^ C.d i : Kˣ) : K) • (hf * 𝐅 i)
  have h' := hC.symm h
  have main : ∀ m, T hr h2 hC i (T hr h2 hC j (T hr h2 hC i (𝐄 m)))
        = T hr h2 hC j (T hr h2 hC i (T hr h2 hC j (𝐄 m))) ∧
      T hr h2 hC i (T hr h2 hC j (T hr h2 hC i (𝐅 m))) = T hr h2 hC j (T hr h2 hC i (T hr h2 hC j (𝐅 m))) := by
    intro m
    have hj0 := hC.cases j m
    rcases hC.cases i m with rfl | him | him
    · exact ⟨hE h, hF h⟩
    · rcases hj0 with rfl | hjm | hjm
      · rw [h] at him; omega
      · exact third h m hjm (Or.inl him)
      · have := third h' m him (Or.inr hjm)
        exact ⟨this.1.symm, this.2.symm⟩
    · rcases hj0 with rfl | hjm | hjm
      · exact ⟨(hE h').symm, (hF h').symm⟩
      · exact third h m hjm (Or.inr him)
      · by_cases hjm' : j = m
        · subst hjm'; rw [C.diag] at hjm; omega
        · have := hC.tree i j m h him hjm'
          omega
  refine UqG.hom_ext (fun m => (main m).1) (fun m => (main m).2) fun m => ?_
  suffices e : Tu hr h2 hC i (Tu hr h2 hC j (Tu hr h2 hC i (𝐊 m)))
      = Tu hr h2 hC j (Tu hr h2 hC i (Tu hr h2 hC j (𝐊 m))) from
    congrArg (fun u : (UqG C q r)ˣ => (u : UqG C q r)) e
  rw [hk h, hk h', (H.kk i j).eq]
  congr 2; ring

/-- **The quantum group with Lusztig's automorphisms is an instance** of the setting of `BraidMove`. -/
noncomputable def braidData : BraidData C q (UqG C q r) where
  F := 𝐅
  T := T hr h2 hC
  serre := (UqG.isUq C q r).sf
  braid_two _ _ h := braid_two hr h2 hC h
  T_F_zero i j h := by rw [T_F, tF_zero h]
  braid_three _ _ h _ := braid_three hr h2 hC h
  T_F_one i j h := by rw [T_F, tF_one h, rb]
  TT_F _ _ h _ := TT_F' hr h2 hC h
  braid_four i j h h' := by have := hC.symm h; omega
  T_F_two i j h h' := by have := hC.symm h; omega
  TT_F_long i j h h' := by have := hC.symm h; omega
  TT_F_short i j h h' := by have := hC.symm h; omega
  TTT_F_long i j h h' := by have := hC.symm h; omega
  TTT_F_short i j h h' := by have := hC.symm h; omega

end Action

/-! ### Braid moves in simply laced types -/

section Moves

variable {C q r}

omit [DecidableEq I] in
/-- At `q = 0` the scalars `r_i` exist: `q_i − q_i⁻¹` is a unit. -/
theorem exists_scalar {S : Subring K} (hS : AtZero S q) :
    ∃ r : I → K, ∀ i, r i * (((q ^ C.d i : Kˣ) : K) - (((q ^ C.d i)⁻¹ : Kˣ) : K)) = 1 := by
  have h : ∀ i, ∃ x : K, x * (((q ^ C.d i : Kˣ) : K) - (((q ^ C.d i)⁻¹ : Kˣ) : K)) = 1 := by
    intro i
    have hp := hS.pow (C.d_pos i)
    obtain ⟨b, -, hb⟩ := hp.inv (-((q ^ C.d i : Kˣ) : K)) (S.neg_mem hp.mem)
    have h1 := qp (q ^ C.d i)
    exact ⟨-(((q ^ C.d i : Kˣ) : K) * b), by linear_combination hb + b * h1⟩
  choose r hr using h
  exact ⟨r, hr⟩

omit [DecidableEq I] in
/-- At `q = 0` the scalars `1 + q_i²` are units. -/
theorem isUnit_one_add {S : Subring K} (hS : AtZero S q) (i : I) : IsUnit (1 + ((q ^ C.d i : Kˣ) : K) ^ 2) := by
  have hp := hS.pow (C.d_pos i)
  obtain ⟨b, -, hb⟩ := hp.inv ((q ^ C.d i : Kˣ) : K) hp.mem
  exact isUnit_of_mul_eq_one _ b (by rw [pow_two]; exact hb)

variable {S : Subring K} (hS : AtZero S q)
  (hr : ∀ i, r i * (((q ^ C.d i : Kˣ) : K) - (((q ^ C.d i)⁻¹ : Kˣ) : K)) = 1) (hC : SimplyLaced C)

/-- The quantum group of a simply laced type with Lusztig's automorphisms, for coefficients as in Lemma 2.16. -/
noncomputable abbrev data : BraidData C q (UqG C q r) := braidData hr (isUnit_one_add hS) hC

/-- **Lemma 2.16, last sentence, 2-term move**, in every simply laced type: in any word, the data of two adjacent
commuting letters are exchanged with the letters, and the other data do not change.
Cited result: arxiv-1606.01978v2#lemma:2.16 (part; missing:
that the classes of the PBW monomials are the elements of `B(∞)`, for types other than rank two) -/
theorem simplyLaced_move_two {i j : I} (hij : i ≠ j) (h : C.A i j = 0) (a b : List (I × ℕ)) (c₁ c₂ : ℕ) :
    Cong q ((data hS hr hC).lat S ((a ++ [(i, c₁), (j, c₂)] ++ b).map Prod.fst))
      ((data hS hr hC).mon (a ++ [(j, c₂), (i, c₁)] ++ b)) ((data hS hr hC).mon (a ++ [(i, c₁), (j, c₂)] ++ b)) := by
  have := ((data hS hr hC).move_A1 (S := S) hij h (zero_symm h) (a.map Prod.fst) (b.map Prod.fst)).2 a b rfl rfl c₁ c₂
  simpa using this

/-- **Lemma 2.16, last sentence, 3-term move**, in every simply laced type, with the formulas of the paper: if `(c₁, c₁₂, c₂)`
are the data at three letters `i, j, i` of a word, those at `j, i, j` are `(c₂', c₁₂', c₁')`, and the other data do not
change.
Cited result: arxiv-1606.01978v2#lemma:2.16 (part; missing:
that the classes of the PBW monomials are the elements of `B(∞)`, for types other than rank two) -/
theorem simplyLaced_move_three [Nontrivial K] {i j : I} (h : C.A i j = -1) (a b : List (I × ℕ))
    {c₁ c₁₂ c₂ c₁' c₁₂' c₂' : ℕ} (h₁ : (c₁' : ℤ) = max (c₁₂ : ℤ) (c₁ + c₁₂ - c₂)) (h₁₂ : (c₁₂' : ℤ) = min (c₁ : ℤ) c₂)
    (h₂ : (c₂' : ℤ) = max (c₁₂ : ℤ) (c₂ + c₁₂ - c₁)) :
    Cong q ((data hS hr hC).lat S ((a ++ [(i, c₁), (j, c₁₂), (i, c₂)] ++ b).map Prod.fst))
      ((data hS hr hC).mon (a ++ [(j, c₂'), (i, c₁₂'), (j, c₁')] ++ b))
      ((data hS hr hC).mon (a ++ [(i, c₁), (j, c₁₂), (i, c₂)] ++ b)) := by
  have key := ((data hS hr hC).move_A2 hS h (hC.symm h) (a.map Prod.fst) (b.map Prod.fst)).2 a b rfl rfl (c₁, c₁₂, c₂)
  obtain ⟨m₁, m₁₂, m₂⟩ := A2.M_eq c₁ c₁₂ c₂
  have e₁ : (A2.M (c₁, c₁₂, c₂)).1 = c₁' := by omega
  have e₁₂ : (A2.M (c₁, c₁₂, c₂)).2.1 = c₁₂' := by omega
  have e₂ : (A2.M (c₁, c₁₂, c₂)).2.2 = c₂' := by omega
  rw [e₁, e₁₂, e₂] at key
  simpa using key

/-- The `S`-span of the PBW monomials does not change under a 3-term move. -/
theorem simplyLaced_lat_three [Nontrivial K] {i j : I} (h : C.A i j = -1) (u v : List I) :
    (data hS hr hC).lat S (u ++ [j, i, j] ++ v) = (data hS hr hC).lat S (u ++ [i, j, i] ++ v) :=
  ((data hS hr hC).move_A2 hS h (hC.symm h) u v).1

/-- The `S`-span of the PBW monomials does not change under a 2-term move. -/
theorem simplyLaced_lat_two {i j : I} (hij : i ≠ j) (h : C.A i j = 0) (u v : List I) :
    (data hS hr hC).lat S (u ++ [j, i] ++ v) = (data hS hr hC).lat S (u ++ [i, j] ++ v) :=
  ((data hS hr hC).move_A1 (S := S) hij h (zero_symm h) u v).1

/-- The quantum group is not zero: `E_i, F_i ↦ 0`, `K_i ↦ 1` is an algebra map to `K`. -/
theorem uqG_nontrivial [Nontrivial K] : Nontrivial (UqG C q r) := by
  have hs : ∀ i j : I, i ≠ j → serreElt C q i j (0 : K) 0 = 0 := by
    intro i j _; simp [serreElt, QuantumWeight.serre]
  have H : IsUq C q r (fun _ => (0 : K)) (fun _ => 0) (fun _ => 1) :=
    ⟨fun _ _ => Commute.refl _, fun _ _ => by simp [Wt], fun _ _ => by simp [Wt], fun _ _ => by simp, hs, hs⟩
  exact (UqG.lift H).toRingHom.domain_nontrivial

end Moves

/-- The Cartan matrix of type `A_n`. -/
def typeA (n : ℕ) : SymmCartan (Fin n) where
  A i j := if i = j then 2 else if (i : ℕ) + 1 = j ∨ (j : ℕ) + 1 = i then -1 else 0
  d _ := 1
  d_pos _ := one_pos
  diag i := if_pos rfl
  offDiag i j h := by rw [if_neg h]; split_ifs <;> norm_num
  symm i j := by simp only [eq_comm (a := i), or_comm (a := (i : ℕ) + 1 = j)]

/-- Type `A_n` satisfies the hypotheses. -/
theorem simplyLaced_typeA (n : ℕ) : SimplyLaced (typeA n) where
  entry i j h := by simp only [typeA, if_neg h]; split_ifs <;> simp
  tree i j k hj hk hjk := by
    simp only [typeA] at hj hk ⊢
    split_ifs at hj hk ⊢ <;> first | rfl | omega

end QuantumWeight.PBWCrystal.Lusztig
