import MathlibExt.PBWCrystal.LusztigPair
import MathlibExt.PBWCrystal.BraidMove

/-!
# Lusztig's action on generators of the quantum group

`IsUq C q r g` says that a family `g = (E_i, F_i, K_i)` in an algebra satisfies the relations of the quantum group of the
Cartan matrix `C`. `tw C q i g` is the family `(T_i(E_j), T_i(F_j), T_i(K_j))` with `T_i = T''_{i,1}` of Lusztig.

**Theorem** (`IsUq.twist`). If `g` satisfies the relations, so does `tw C q i g`, when the bonds of `C` are simple or double, there
are no triangles, and a double bond meets only simple bonds at its short end (`Laced`: this contains the types
`A, B, C, D, E, F`).

*Idea.* In the opposite algebra, `(F_i, E_i, K_i⁻¹)` satisfies the relations for `q⁻¹` (`IsUq.flip`), and this change
commutes with `T_i` (`flip_tw`). So every statement about `F`'s follows from the one about `E`'s, and only the identities of
`LusztigPair` for `E`'s are needed.

-- Ref: Lusztig, *Introduction to quantum groups*, 37.1.3, 37.2, 39.2
-/

namespace QuantumWeight.PBWCrystal.Lusztig

open UqMinus MulOpposite

/-! ### Weights -/

section Weight

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- `g x = c x g`. -/
def Wt (g : Aˣ) (c : Rˣ) (x : A) : Prop := (g : A) * x = (c : R) • (x * g)

variable {g g' : Aˣ} {c c' : Rˣ} {x y : A}

theorem Wt.mul (h : Wt g c x) (h' : Wt g c' y) : Wt g (c * c') (x * y) := by
  unfold Wt at *
  rw [← mul_assoc, h, smul_mul_assoc, mul_assoc, h', mul_smul_comm, smul_smul, mul_assoc, Units.val_mul]
theorem Wt.smul (a : R) (h : Wt g c x) : Wt g c (a • x) := by
  unfold Wt at *; rw [mul_smul_comm, h, smul_mul_assoc, smul_comm]
theorem Wt.sub (h : Wt g c x) (h' : Wt g c y) : Wt g c (x - y) := by
  unfold Wt at *; rw [mul_sub, sub_mul, h, h', smul_sub]
theorem Wt.neg (h : Wt g c x) : Wt g c (-x) := by
  unfold Wt at *; rw [mul_neg, neg_mul, h, smul_neg]
theorem Wt.br (p : R) (h : Wt g c x) (h' : Wt g c' y) : Wt g (c * c') (br p x y) :=
  (h.mul h').sub ((mul_comm c c' ▸ h'.mul h).smul p)
theorem Wt.Y (p : R) (h : Wt g c x) (h' : Wt g c' y) : Wt g (c * (c * c')) (Y p x y) :=
  (h.mul (h.br _ h')).sub (mul_comm c (c * c') ▸ (h.br _ h').mul h)
theorem Wt.gmul (h : Wt g c x) (h' : Wt g' c' x) : Wt (g * g') (c * c') x := by
  unfold Wt at *
  rw [Units.val_mul, mul_assoc, h', mul_smul_comm, ← mul_assoc, h, smul_mul_assoc, smul_smul, mul_assoc, mul_comm c c',
    Units.val_mul]
theorem Wt.inv (h : Wt g c x) : Wt g⁻¹ c⁻¹ x := by
  unfold Wt at *
  have h1 : (c : R) • (((g⁻¹ : Aˣ) : A) * x) = x * (g⁻¹ : Aˣ) := by
    calc (c : R) • (((g⁻¹ : Aˣ) : A) * x) = ((g⁻¹ : Aˣ) : A) * ((c : R) • (x * g)) * (g⁻¹ : Aˣ) := by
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

/-- A weight `−nd` in terms of `p = q^{−d}`. -/
theorem Wt.neg_form {q : Rˣ} {z : ℤ} (h : Wt g (q ^ z) x) (n d : ℕ) (hz : z = -(n * d)) :
    (g : A) * x = (((q ^ d)⁻¹ : Rˣ) : R) ^ n • (x * g) := by
  have : q ^ z = (q ^ d)⁻¹ ^ n := by
    rw [hz, zpow_neg, inv_pow, ← pow_mul, ← zpow_natCast, Nat.cast_mul, mul_comm]
  rw [h, this, Units.val_pow_eq_pow_val]
/-- A weight `nd` in terms of `p = q^{−d}`. -/
theorem Wt.pos_form {q : Rˣ} {z : ℤ} (h : Wt g (q ^ z) x) (n d : ℕ) (hz : z = n * d) :
    (((q ^ d)⁻¹ : Rˣ) : R) ^ n • ((g : A) * x) = x * g := by
  have : q ^ z = ((q ^ d)⁻¹ ^ n)⁻¹ := by
    rw [hz, inv_pow, inv_inv, ← pow_mul, ← zpow_natCast, Nat.cast_mul, mul_comm]
  rw [h, this, smul_smul, ← Units.val_pow_eq_pow_val, Units.mul_inv, one_smul]
theorem Wt.zero_form {q : Rˣ} {z : ℤ} (h : Wt g (q ^ z) x) (hz : z = 0) : (g : A) * x = x * g := by
  rw [h, hz, zpow_zero, Units.val_one, one_smul]
theorem Wt.inv' {q : Rˣ} {z : ℤ} (h : Wt g (q ^ z) x) : Wt g⁻¹ (q ^ (-z)) x := by
  rw [zpow_neg]; exact h.inv

end Weight

/-! ### The relations -/

variable {I : Type*} [DecidableEq I] (C : SymmCartan I) {K : Type*} [CommRing K] (q : Kˣ) (r : I → K)

/-- `E_i`, `F_i`, `K_i`. -/
structure Gens (I A : Type*) [Monoid A] where
  e : I → A
  f : I → A
  k : I → Aˣ

/-- The relations of the quantum group. -/
structure IsUq {A : Type*} [Ring A] [Algebra K A] (g : Gens I A) : Prop where
  kk : ∀ i j, Commute (g.k i) (g.k j)
  ke : ∀ i j, Wt (g.k i) (q ^ ((C.d i : ℤ) * C.A i j)) (g.e j)
  kf : ∀ i j, Wt (g.k i) (q ^ (-((C.d i : ℤ) * C.A i j))) (g.f j)
  ef : ∀ i j, g.e i * g.f j - g.f j * g.e i = if i = j then r i • ((g.k i : A) - ((g.k i)⁻¹ : Aˣ)) else 0
  se : ∀ i j, i ≠ j → serreElt C q i j (g.e i) (g.e j) = 0
  sf : ∀ i j, i ≠ j → serreElt C q i j (g.f i) (g.f j) = 0

/-- Bonds are simple or double, there are no triangles, and at the short end of a double bond the other bonds are simple. -/
structure Laced : Prop where
  entry : ∀ i j, i ≠ j → C.A i j = 0 ∨ C.A i j = -1 ∨ C.A i j = -2 ∧ C.A j i = -1
  tree : ∀ i j k, i ≠ j → i ≠ k → j ≠ k → C.A i j ≠ 0 → C.A i k ≠ 0 → C.A j k = 0
  short : ∀ i j k, C.A i j = -2 → k ≠ i → k ≠ j → C.A i k ≠ 0 → C.A i k = -1 ∧ C.A k i = -1

/-- The scalars that are used: `r_i = 1/(q_i − q_i⁻¹)`, and three units. -/
structure Good : Prop where
  hr : ∀ i, r i * (((q ^ C.d i : Kˣ) : K) - (((q ^ C.d i)⁻¹ : Kˣ) : K)) = 1
  u2 : ∀ i, IsUnit (1 + ((q ^ C.d i : Kˣ) : K) ^ 2)
  u3 : ∀ i, IsUnit (1 + ((q ^ C.d i : Kˣ) : K) ^ 2 + ((q ^ C.d i : Kˣ) : K) ^ 4)
  u4 : ∀ i, IsUnit (1 + ((q ^ C.d i : Kˣ) : K) ^ 4)

/-- `p_i = q_i⁻¹`. -/
abbrev pp (i : I) : K := (((q ^ C.d i)⁻¹ : Kˣ) : K)

variable {C q r}

omit [DecidableEq I] in
theorem zero_symm {i j : I} (h : C.A i j = 0) : C.A j i = 0 := by
  have h1 := C.symm i j; have h2 := C.d_pos j
  rw [h, mul_zero] at h1
  rcases mul_eq_zero.1 h1.symm with h3 | h3
  · omega
  · exact h3

omit [DecidableEq I] in
theorem ne_of {i j : I} {n : ℤ} (h : C.A i j = n) (hn : n ≤ 0) : i ≠ j := by
  rintro rfl; rw [C.diag] at h; omega

/-- The position of `j` seen from `i`. -/
inductive Pos (C : SymmCartan I) (i j : I) : Prop
  | self (h : j = i)
  | zero (h : C.A i j = 0) (h' : C.A j i = 0)
  | simple (h : C.A i j = -1) (h' : C.A j i = -1) (hd : C.d j = C.d i)
  | long (h : C.A i j = -1) (h' : C.A j i = -2) (hd : C.d i = C.d j * 2)
  | short (h : C.A i j = -2) (h' : C.A j i = -1) (hd : C.d j = C.d i * 2)

theorem Laced.pos (hC : Laced C) (i j : I) : Pos C i j := by
  by_cases hij : j = i
  · exact .self hij
  have hs := C.symm i j
  have hi := C.d_pos i
  have hj := C.d_pos j
  rcases hC.entry i j (Ne.symm hij) with h | h | ⟨h, h'⟩
  · exact .zero h (zero_symm h)
  · rcases hC.entry j i hij with h' | h' | ⟨h', -⟩
    · rw [zero_symm h'] at h; omega
    · exact .simple h h' (by rw [h, h'] at hs; omega)
    · exact .long h h' (by rw [h, h'] at hs; omega)
  · exact .short h h' (by rw [h, h'] at hs; omega)

omit [DecidableEq I] in
theorem pp_eq {i j : I} (h : C.d j = C.d i) : pp C q j = pp C q i := by rw [pp, h]
omit [DecidableEq I] in
theorem pp_sq {i j : I} (h : C.d i = C.d j * 2) : pp C q i = pp C q j ^ 2 := by
  rw [pp, pp, h, pow_mul, ← Units.val_pow_eq_pow_val, inv_pow]
omit [DecidableEq I] in
theorem pp_unit (i : I) : IsUnit (pp C q i) := Units.isUnit _
omit [DecidableEq I] in
theorem q_pp (i : I) : ((q ^ C.d i : Kˣ) : K) * pp C q i = 1 := Units.mul_inv _

/-! ### Serre relations without denominators -/

section Serre

variable {A : Type*} [Ring A] [Algebra K A]

omit [DecidableEq I] in
theorem ser_zero {i j : I} (h : C.A i j = 0) (x y : A) : serreElt C q i j x y = 0 ↔ x * y = y * x := by
  have hl : C.serreLen i j = 1 := by simp [SymmCartan.serreLen, h]
  rw [serreElt, hl]
  have : QuantumWeight.serre (q ^ C.d i) 1 x y = x * y - y * x := by
    simp [QuantumWeight.serre, Finset.sum_range_succ, qBinom, sub_eq_add_neg]
  rw [this, sub_eq_zero]

theorem smul_iff {c : K} (hc : IsUnit c) {x y : A} (h : c • x = y) : x = 0 ↔ y = 0 :=
  ⟨fun hx => by rw [← h, hx, smul_zero], fun hy => cancel hc (by rw [h, hy, smul_zero])⟩

omit [DecidableEq I] in
theorem ser_one {i j : I} (h : C.A i j = -1) (x y : A) : serreElt C q i j x y = 0 ↔ S (pp C q i) x y = 0 := by
  have hl : C.serreLen i j = 2 := by simp [SymmCartan.serreLen, h]
  have hq := q_pp (C := C) (q := q) i
  refine smul_iff (pp_unit (C := C) (q := q) i) ?_
  rw [serreElt, hl, serre_two, S]
  simp only [pp] at *
  linear_combination (norm := module) -(hq • (x * y * x))

omit [DecidableEq I] in
theorem ser_two {i j : I} (h : C.A i j = -2) (x y : A) : serreElt C q i j x y = 0 ↔ S4 (pp C q i) x y = 0 := by
  have hl : C.serreLen i j = 3 := by simp [SymmCartan.serreLen, h]
  have hq := q_pp (C := C) (q := q) i
  have hq2 : ((q ^ C.d i : Kˣ) : K) ^ 2 * pp C q i ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
  refine smul_iff ((pp_unit (C := C) (q := q) i).pow 2) ?_
  rw [serreElt, hl, serre_three, S4]
  simp only [pp] at *
  linear_combination (norm := (simp only [mul_assoc]; module)) -(hq2 • (x * x * y * x)) + hq2 • (x * y * x * x)

theorem S_op (p : K) (x y : A) : S p (op x) (op y) = op (S p x y) := by
  simp only [S, op_add, op_sub, op_smul, op_mul, mul_assoc]; abel
theorem S4_op (p : K) (x y : A) : S4 p (op x) (op y) = -op (S4 p x y) := by
  simp only [S4, op_add, op_sub, op_smul, op_mul, mul_assoc]; abel
theorem S_inv {u v : K} (h : u * v = 1) (x y : A) : S u x y = u ^ 2 • S v x y := by
  simp only [S]
  linear_combination (norm := module) -((u * h) • (x * x * y)) + ((u * v + 1) * h) • (x * y * x) - (u * h) • (y * (x * x))
theorem S4_inv {u v : K} (h : u * v = 1) (x y : A) : S4 u x y = u ^ 4 • S4 v x y := by
  have h2 : u ^ 2 * v ^ 2 = 1 := by rw [← mul_pow, h, one_pow]
  simp only [S4]
  linear_combination (norm := module) -((u ^ 2 * h2) • (x * x * x * y))
    + ((u ^ 2 * h2) • (x * x * y * x) + ((u ^ 2 * v ^ 2 + 1) * h2) • (x * x * y * x))
    - ((u ^ 2 * h2) • (x * y * x * x) + ((u ^ 2 * v ^ 2 + 1) * h2) • (x * y * x * x)) + (u ^ 2 * h2) • (y * (x * x * x))

theorem S_smul_right (p a : K) (x y : A) : S p x (a • y) = a • S p x y := by
  simp only [S, smul_mul_assoc, mul_smul_comm]; module
theorem S_smul_left (p a : K) (x y : A) : S p (a • x) y = a ^ 2 • S p x y := by
  simp only [S, smul_mul_assoc, mul_smul_comm]; module
theorem S4_smul_right (p a : K) (x y : A) : S4 p x (a • y) = a • S4 p x y := by
  simp only [S4, smul_mul_assoc, mul_smul_comm]; module
theorem S_neg_left (p : K) (x y : A) : S p (-x) y = S p x y := by simp only [S, neg_mul, mul_neg, neg_neg]
theorem S_neg_right (p : K) (x y : A) : S p x (-y) = -S p x y := by simp only [S, neg_mul, mul_neg]; module
theorem S4_neg_left (p : K) (x y : A) : S4 p (-x) y = -S4 p x y := by
  simp only [S4, neg_mul, mul_neg, neg_neg]; module
theorem S4_neg_right (p : K) (x y : A) : S4 p x (-y) = -S4 p x y := by simp only [S4, neg_mul, mul_neg]; module

end Serre

/-! ### The action on generators -/

section Twist

variable (C q) {A : Type*} [Ring A] [Algebra K A]

/-- `1/(q_i + q_i⁻¹)`. -/
noncomputable def half (i : I) : K := Ring.inverse (((q ^ C.d i : Kˣ) : K) + pp C q i)

/-- `T_i(E_j)`. -/
noncomputable def tE (g : Gens I A) (i j : I) : A :=
  if j = i then -(g.f i * g.k i) else if C.A i j = 0 then g.e j else
    if C.A i j = -1 then br (pp C q i) (g.e i) (g.e j) else half C q i • Y (pp C q i) (g.e i) (g.e j)

/-- A unit in the opposite algebra. -/
def opu {M : Type*} [Monoid M] (u : Mˣ) : (Mᵐᵒᵖ)ˣ := ⟨op u, op (u⁻¹ : Mˣ), by rw [← op_mul]; simp, by rw [← op_mul]; simp⟩

/-- `(F_i, E_i, K_i⁻¹)` in the opposite algebra. -/
def Gens.flip (g : Gens I A) : Gens I Aᵐᵒᵖ := ⟨fun i => op (g.f i), fun i => op (g.e i), fun i => opu (g.k i)⁻¹⟩

/-- `T_i(F_j)`: this is `T_i(E_j)` for `q⁻¹` in the opposite algebra; see `tF_self`, `tF_one`, `tF_two` for the formulas. -/
noncomputable def tF (g : Gens I A) (i j : I) : A := unop (tE C q⁻¹ g.flip i j)


/-- `(T_i(E_j), T_i(F_j), T_i(K_j))`. -/
noncomputable def tw (i : I) (g : Gens I A) : Gens I A := ⟨tE C q g i, tF C q g i, fun j => g.k j * g.k i ^ (-C.A i j)⟩

variable {C q} {g : Gens I A}

/-! Formulas for the new generators -/

theorem tE_self (i : I) : tE C q g i i = -(g.f i * g.k i) := if_pos rfl
theorem tE_zero {i j : I} (h : C.A i j = 0) : tE C q g i j = g.e j := by
  rw [tE, if_neg (ne_of h le_rfl).symm, if_pos h]
theorem tE_one {i j : I} (h : C.A i j = -1) : tE C q g i j = br (pp C q i) (g.e i) (g.e j) := by
  rw [tE, if_neg (ne_of h (by norm_num)).symm, if_neg (by omega), if_pos h]
theorem tE_two {i j : I} (h : C.A i j = -2) : tE C q g i j = half C q i • Y (pp C q i) (g.e i) (g.e j) := by
  rw [tE, if_neg (ne_of h (by norm_num)).symm, if_neg (by omega), if_neg (by omega)]

omit [DecidableEq I] in
theorem pp_inv (i : I) : pp C q⁻¹ i = ((q ^ C.d i : Kˣ) : K) := by rw [pp, inv_pow, inv_inv]
omit [DecidableEq I] in
theorem half_inv (i : I) : half C q⁻¹ i = half C q i := by
  rw [half, half, pp_inv, add_comm, pp, inv_pow]

theorem tF_self (i : I) : tF C q g i i = -(((g.k i)⁻¹ : Aˣ) * g.e i) := by
  rw [tF, tE_self]; rfl
theorem tF_zero {i j : I} (h : C.A i j = 0) : tF C q g i j = g.f j := by
  rw [tF, tE_zero h]; rfl
theorem tF_one {i j : I} (h : C.A i j = -1) :
    tF C q g i j = g.f j * g.f i - ((q ^ C.d i : Kˣ) : K) • (g.f i * g.f j) := by
  rw [tF, tE_one h, pp_inv]; rfl
theorem tF_two {i j : I} (h : C.A i j = -2) :
    tF C q g i j = half C q i • ((g.f j * g.f i - ((q ^ C.d i : Kˣ) : K) ^ 2 • (g.f i * g.f j)) * g.f i
      - g.f i * (g.f j * g.f i - ((q ^ C.d i : Kˣ) : K) ^ 2 • (g.f i * g.f j))) := by
  rw [tF, tE_two h, pp_inv, half_inv]; rfl

/-- `p_i T_i(F_j)`, for a bond with `a_{ij} = −1`. -/
theorem pp_tF_one {i j : I} (h : C.A i j = -1) :
    pp C q i • tF C q g i j = pp C q i • (g.f j * g.f i) - g.f i * g.f j := by
  rw [tF_one h]
  linear_combination (norm := module) -(q_pp (C := C) (q := q) i • (g.f i * g.f j))
/-- `p_i² T_i(F_j)`, for a bond with `a_{ij} = −2`. -/
theorem pp_tF_two {i j : I} (h : C.A i j = -2) :
    pp C q i ^ 2 • tF C q g i j = half C q i • ((pp C q i ^ 2 • (g.f j * g.f i) - g.f i * g.f j) * g.f i
      - g.f i * (pp C q i ^ 2 • (g.f j * g.f i) - g.f i * g.f j)) := by
  have h2 : ((q ^ C.d i : Kˣ) : K) ^ 2 * pp C q i ^ 2 = 1 := by rw [← mul_pow, q_pp, one_pow]
  rw [tF_two h]
  simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm]
  linear_combination (norm := module) (-half C q i * h2) • (g.f i * g.f j * g.f i)
    + (half C q i * h2) • (g.f i * (g.f i * g.f j))

/-! Maps, and the opposite algebra -/

/-- The image of the generators under an algebra map. -/
def Gens.map {B : Type*} [Ring B] [Algebra K B] (φ : A →ₐ[K] B) (g : Gens I A) : Gens I B :=
  ⟨fun i => φ (g.e i), fun i => φ (g.f i), fun i => Units.map (φ : A →* B) (g.k i)⟩

theorem br_map {B : Type*} [Ring B] [Algebra K B] (φ : A →ₐ[K] B) (p : K) (x y : A) : φ (br p x y) = br p (φ x) (φ y) := by
  simp [br]
theorem Y_map {B : Type*} [Ring B] [Algebra K B] (φ : A →ₐ[K] B) (p : K) (x y : A) : φ (Y p x y) = Y p (φ x) (φ y) := by
  simp [Y, br]

theorem tE_map {B : Type*} [Ring B] [Algebra K B] (φ : A →ₐ[K] B) (i j : I) :
    tE C q (g.map φ) i j = φ (tE C q g i j) := by
  unfold tE; split_ifs
  · simp [Gens.map]
  · rfl
  · rw [br_map]; rfl
  · rw [map_smul, Y_map]; rfl

theorem tF_map {B : Type*} [Ring B] [Algebra K B] (φ : A →ₐ[K] B) (i j : I) :
    tF C q (g.map φ) i j = φ (tF C q g i j) := by
  have : (g.map φ).flip = g.flip.map (AlgHom.op φ) := by
    unfold Gens.flip Gens.map; congr 1
  rw [tF, this, tE_map]; rfl

theorem tw_map {B : Type*} [Ring B] [Algebra K B] (φ : A →ₐ[K] B) (i : I) : tw C q i (g.map φ) = (tw C q i g).map φ := by
  unfold tw
  rw [Gens.map]
  congr 1
  · funext j; exact tE_map φ i j
  · funext j; exact tF_map φ i j
  · funext j; simp

omit [DecidableEq I] in
theorem flip_flip : g.flip.flip = g.map (AlgEquiv.opOp K A).toAlgHom := by
  unfold Gens.flip Gens.map; congr 1

omit [DecidableEq I] [Algebra K A] in
theorem opu_mul {u v : Aˣ} : opu (u * v) = opu v * opu u := by ext; simp [opu]
omit [DecidableEq I] [Algebra K A] in
theorem opu_zpow (u : Aˣ) (n : ℤ) : opu (u ^ n) = opu u ^ n := by
  have h : ∀ n : ℕ, opu (u ^ n) = opu u ^ n := by
    intro n
    induction n with
    | zero => ext; simp [opu]
    | succ n ih => rw [pow_succ', opu_mul, ih, pow_succ]
  cases n with
  | ofNat n => simpa using h n
  | negSucc n =>
    rw [zpow_negSucc, zpow_negSucc, ← h]; ext; simp [opu]

/-- `T_i(E_j)` is `T_i(F_j)` for `q⁻¹` in the opposite algebra. -/
theorem tF_flip (i j : I) : tF C q⁻¹ g.flip i j = op (tE C q g i j) := by
  rw [tF, inv_inv, flip_flip (K := K), tE_map]; rfl

/-- **`T_i` commutes with the change to the opposite algebra.** -/
theorem flip_tw (i : I) : (tw C q i g).flip = tw C q⁻¹ i g.flip := by
  unfold tw
  rw [Gens.flip]
  congr 1
  · funext j; exact (tF_flip i j).symm
  · funext j
    change opu (g.k j * g.k i ^ (-C.A i j))⁻¹ = opu (g.k j)⁻¹ * opu (g.k i)⁻¹ ^ (-C.A i j)
    rw [mul_inv_rev, opu_mul, ← opu_zpow, inv_zpow]

/-- `(F_i, E_i, K_i⁻¹)` satisfies the relations for `q⁻¹` in the opposite algebra. -/
theorem IsUq.flip (hC : Laced C) (H : IsUq C q r g) : IsUq C q⁻¹ (fun i => -r i) g.flip where
  kk i j := by
    have := (H.kk i j).inv_inv
    change opu _ * opu _ = opu _ * opu _
    rw [← opu_mul, ← opu_mul, this.eq]
  ke i j := by
    have h := (H.kf i j).inv'
    rw [neg_neg] at h
    change op ((g.k i)⁻¹ : Aˣ).val * op (g.f j) = _ • (op (g.f j) * op ((g.k i)⁻¹ : Aˣ).val)
    rw [← op_mul, ← op_mul, h, op_smul, smul_smul, ← Units.val_mul, inv_zpow, inv_mul_cancel, Units.val_one, one_smul]
  kf i j := by
    have h := (H.ke i j).inv'
    change op ((g.k i)⁻¹ : Aˣ).val * op (g.e j) = _ • (op (g.e j) * op ((g.k i)⁻¹ : Aˣ).val)
    rw [← op_mul, ← op_mul, h, op_smul, smul_smul, ← Units.val_mul, inv_zpow, inv_mul_cancel, Units.val_one, one_smul]
  ef i j := by
    have h := H.ef j i
    change op (g.f i) * op (g.e j) - op (g.e j) * op (g.f i) = if i = j then _ • (op _ - op _) else 0
    rw [← op_mul, ← op_mul, ← op_sub, h]
    by_cases hij : i = j
    · subst hij; rw [if_pos rfl, if_pos rfl, inv_inv, op_smul, op_sub]; module
    · rw [if_neg hij, if_neg (Ne.symm hij), op_zero]
  se i j hij := by
    have h := H.sf i j hij
    have hq : pp C q⁻¹ i * pp C q i = 1 := by rw [pp_inv, q_pp]
    change serreElt C q⁻¹ i j (op (g.f i)) (op (g.f j)) = 0
    rcases hC.entry i j hij with ha | ha | ⟨ha, -⟩
    · rw [ser_zero ha] at h ⊢; rw [← op_mul, ← op_mul, h]
    · rw [ser_one ha] at h ⊢; rw [S_op, S_inv hq, h, smul_zero, op_zero]
    · rw [ser_two ha] at h ⊢; rw [S4_op, S4_inv hq, h, smul_zero, op_zero, neg_zero]
  sf i j hij := by
    have h := H.se i j hij
    have hq : pp C q⁻¹ i * pp C q i = 1 := by rw [pp_inv, q_pp]
    change serreElt C q⁻¹ i j (op (g.e i)) (op (g.e j)) = 0
    rcases hC.entry i j hij with ha | ha | ⟨ha, -⟩
    · rw [ser_zero ha] at h ⊢; rw [← op_mul, ← op_mul, h]
    · rw [ser_one ha] at h ⊢; rw [S_op, S_inv hq, h, smul_zero, op_zero]
    · rw [ser_two ha] at h ⊢; rw [S4_op, S4_inv hq, h, smul_zero, op_zero, neg_zero]

omit [DecidableEq I] in
theorem unit_flip {u v c d : K} (h : u * v = 1) (n : ℕ) (hc : IsUnit c) (hd : v ^ n * c = d) : IsUnit d := by
  rw [← hd]; exact ((IsUnit.of_mul_eq_one (a := v) u (by rw [mul_comm, h])).pow n).mul hc

omit [DecidableEq I] in
theorem Good.flip (G : Good C q r) : Good C q⁻¹ (fun i => -r i) := by
  have hq := fun i => q_pp (C := C) (q := q) i
  have e : ∀ i, ((q⁻¹ ^ C.d i : Kˣ) : K) = pp C q i := fun i => by rw [pp, inv_pow]
  have e' : ∀ i, (((q⁻¹ ^ C.d i)⁻¹ : Kˣ) : K) = ((q ^ C.d i : Kˣ) : K) := fun i => pp_inv i
  refine ⟨fun i => ?_, fun i => ?_, fun i => ?_, fun i => ?_⟩
  · rw [e, e']; linear_combination G.hr i
  · rw [e]; exact unit_flip (hq i) 2 (G.u2 i) (by linear_combination (((q ^ C.d i : Kˣ) : K) * pp C q i + 1) * hq i)
  · rw [e]
    exact unit_flip (hq i) 4 (G.u3 i) (by
      linear_combination (pp C q i ^ 2 * (((q ^ C.d i : Kˣ) : K) * pp C q i + 1)
        + (((q ^ C.d i : Kˣ) : K) ^ 2 * pp C q i ^ 2 + 1) * (((q ^ C.d i : Kˣ) : K) * pp C q i + 1)) * hq i)
  · rw [e]
    exact unit_flip (hq i) 4 (G.u4 i) (by
      linear_combination ((((q ^ C.d i : Kˣ) : K) ^ 2 * pp C q i ^ 2 + 1) * (((q ^ C.d i : Kˣ) : K) * pp C q i + 1)) * hq i)

/-! Scalars in terms of `p_i` -/

section Scalars

variable (G : Good C q r) (i : I)
include G

omit [DecidableEq I] in
theorem Good.v2 : IsUnit (1 + pp C q i ^ 2) := by have := G.flip.u2 i; rwa [inv_pow] at this
omit [DecidableEq I] in
theorem Good.v3 : IsUnit (1 + pp C q i ^ 2 + pp C q i ^ 4) := by have := G.flip.u3 i; rwa [inv_pow] at this
omit [DecidableEq I] in
theorem Good.v4 : IsUnit (1 + pp C q i ^ 4) := by have := G.flip.u4 i; rwa [inv_pow] at this
omit [DecidableEq I] in
theorem Good.hp : r i * (1 - pp C q i ^ 2) = pp C q i := by
  linear_combination pp C q i * G.hr i - r i * q_pp (C := C) (q := q) i
omit [DecidableEq I] in
theorem Good.v1 : IsUnit (1 - pp C q i ^ 2) := by
  have h : IsUnit (r i * (1 - pp C q i ^ 2)) := by rw [G.hp]; exact pp_unit i
  exact isUnit_of_mul_isUnit_right h
omit [DecidableEq I] in
theorem Good.hh : half C q i * (1 + pp C q i ^ 2) = pp C q i := by
  have hq := q_pp (C := C) (q := q) i
  have hu : IsUnit (((q ^ C.d i : Kˣ) : K) + pp C q i) := by
    have := G.v2 i
    rw [show 1 + pp C q i ^ 2 = pp C q i * (((q ^ C.d i : Kˣ) : K) + pp C q i) by linear_combination -hq] at this
    exact isUnit_of_mul_isUnit_right this
  have h1 := Ring.inverse_mul_cancel _ hu
  rw [half]
  linear_combination pp C q i * h1 - Ring.inverse (((q ^ C.d i : Kˣ) : K) + pp C q i) * hq
omit [DecidableEq I] in
theorem half_mul : half C q i * (1 + ((q ^ C.d i : Kˣ) : K) ^ 2) = ((q ^ C.d i : Kˣ) : K) := by
  linear_combination ((q ^ C.d i : Kˣ) : K) ^ 2 * G.hh i
    + (((q ^ C.d i : Kˣ) : K) - half C q i * (((q ^ C.d i : Kˣ) : K) * pp C q i + 1)) * q_pp (C := C) (q := q) i
omit [DecidableEq I] in
/-- `r_a` for a long neighbour of `i`. -/
theorem Good.r_long {a : I} (hd : C.d a = C.d i * 2) : r a * (1 + pp C q i ^ 2) = pp C q i * r i := by
  have h1 := G.hp a
  rw [pp_sq hd] at h1
  have h2 := G.hp i
  refine (G.v1 i).mul_left_cancel ?_
  linear_combination h1 - pp C q i * h2
omit [DecidableEq I] in
theorem Good.r_eq {a : I} (hd : C.d a = C.d i) : r a = r i := by
  have h1 := G.hp a
  rw [pp_eq hd] at h1
  exact (G.v1 i).mul_left_cancel (by linear_combination h1 - G.hp i)

end Scalars

/-! ### Weights and commutators with a neighbour -/

section Facts

variable (H : IsUq C q r g)
include H

theorem ef_ne {i j : I} (h : i ≠ j) : g.e i * g.f j = g.f j * g.e i := by
  have := H.ef i j; rw [if_neg h] at this; exact sub_eq_zero.1 this
theorem ef_self (i : I) : g.e i * g.f i - g.f i * g.e i = r i • ((g.k i : A) - ((g.k i)⁻¹ : Aˣ)) := by
  rw [H.ef, if_pos rfl]
theorem ee {i j : I} (h : C.A i j = 0) : g.e i * g.e j = g.e j * g.e i := (ser_zero h _ _).1 (H.se i j (ne_of h le_rfl))
theorem kl (i j : I) : (g.k i : A) * ((g.k j)⁻¹ : Aˣ) = ((g.k j)⁻¹ : Aˣ) * g.k i := by
  rw [← Units.val_mul, ← Units.val_mul, ((H.kk i j).inv_right).eq]
theorem kk' (i j : I) : (g.k i : A) * g.k j = g.k j * g.k i := by rw [← Units.val_mul, ← Units.val_mul, (H.kk i j).eq]
theorem ll (i j : I) : (((g.k i)⁻¹ : Aˣ) : A) * ((g.k j)⁻¹ : Aˣ) = ((g.k j)⁻¹ : Aˣ) * ((g.k i)⁻¹ : Aˣ) := by
  rw [← Units.val_mul, ← Units.val_mul, ((H.kk i j).inv_inv).eq]

/-- `K_i E_j = p_c^n E_j K_i` if `d_i a_{ij} = −n d_c`. -/
theorem kE {i j : I} (c : I) (n : ℕ) (hz : (C.d i : ℤ) * C.A i j = -(n * C.d c)) :
    (g.k i : A) * g.e j = pp C q c ^ n • (g.e j * g.k i) := (H.ke i j).neg_form n _ hz
theorem lE {i j : I} (c : I) (n : ℕ) (hz : (C.d i : ℤ) * C.A i j = -(n * C.d c)) :
    g.e j * ((g.k i)⁻¹ : Aˣ) = pp C q c ^ n • ((((g.k i)⁻¹ : Aˣ) : A) * g.e j) :=
  ((H.ke i j).inv'.pos_form n _ (by rw [hz, neg_neg])).symm
theorem kF {i j : I} (c : I) (n : ℕ) (hz : (C.d i : ℤ) * C.A i j = -(n * C.d c)) :
    pp C q c ^ n • ((g.k i : A) * g.f j) = g.f j * g.k i := (H.kf i j).pos_form n _ (by rw [hz, neg_neg])
theorem lF {i j : I} (c : I) (n : ℕ) (hz : (C.d i : ℤ) * C.A i j = -(n * C.d c)) :
    (((g.k i)⁻¹ : Aˣ) : A) * g.f j = pp C q c ^ n • (g.f j * ((g.k i)⁻¹ : Aˣ)) :=
  (H.kf i j).inv'.neg_form n _ (by rw [hz, neg_neg])
/-- The weights of `E_i`, `F_i` under `K_i`. -/
theorem kEi (i : I) : pp C q i ^ 2 • ((g.k i : A) * g.e i) = g.e i * g.k i :=
  (H.ke i i).pos_form 2 _ (by rw [C.diag]; push_cast; ring)
theorem lEi (i : I) : (((g.k i)⁻¹ : Aˣ) : A) * g.e i = pp C q i ^ 2 • (g.e i * ((g.k i)⁻¹ : Aˣ)) :=
  (H.ke i i).inv'.neg_form 2 _ (by rw [C.diag]; push_cast; ring)
theorem kFi (i : I) : (g.k i : A) * g.f i = pp C q i ^ 2 • (g.f i * g.k i) :=
  (H.kf i i).neg_form 2 _ (by rw [C.diag]; push_cast; ring)
theorem lFi (i : I) : g.f i * ((g.k i)⁻¹ : Aˣ) = pp C q i ^ 2 • ((((g.k i)⁻¹ : Aˣ) : A) * g.f i) :=
  ((H.kf i i).inv'.pos_form 2 _ (by rw [C.diag]; push_cast; ring)).symm

theorem Se {i j : I} (h : C.A i j = -1) : S (pp C q i) (g.e i) (g.e j) = 0 :=
  (ser_one h _ _).1 (H.se i j (ne_of h (by norm_num)))
theorem Se4 {i j : I} (h : C.A i j = -2) : S4 (pp C q i) (g.e i) (g.e j) = 0 :=
  (ser_two h _ _).1 (H.se i j (ne_of h (by norm_num)))

theorem wt_tE (hC : Laced C) (i j m : I) :
    Wt (g.k m) (q ^ ((C.d m : ℤ) * (C.A m j - C.A i j * C.A m i))) (tE C q g i j) := by
  have hij := hC.pos i j
  rcases hij with rfl | ⟨h, -⟩ | ⟨h, -, -⟩ | ⟨h, -, -⟩ | ⟨h, -, -⟩
  · rw [tE_self, C.diag]
    have := ((H.kf m j).mul (Wt.unit (R := K) (H.kk m j))).neg
    convert this using 2
    rw [mul_one]; congr 1; ring
  · rw [tE_zero h, h, zero_mul, sub_zero]; exact H.ke m j
  · rw [tE_one h, h]
    convert (H.ke m i).br _ (H.ke m j) using 1
    rw [← zpow_add]; congr 1; ring
  · rw [tE_one h, h]
    convert (H.ke m i).br _ (H.ke m j) using 1
    rw [← zpow_add]; congr 1; ring
  · rw [tE_two h, h]
    convert ((H.ke m i).Y _ (H.ke m j)).smul _ using 1
    rw [← zpow_add, ← zpow_add]; congr 1; ring

variable (G : Good C q r)
include G

/-- `[F_i, T_i(E_j)] = E_jK_i⁻¹` for `a_{ij} = −1`. -/
theorem F_one {i j : I} (h : C.A i j = -1) : g.f i * tE C q g i j - tE C q g i j * g.f i = g.e j * ((g.k i)⁻¹ : Aˣ) := by
  have hij := ne_of h (by norm_num)
  have h1 := kE H (i := i) (j := j) i 1 (by rw [h]; push_cast; ring)
  have h2 := lE H (i := i) (j := j) i 1 (by rw [h]; push_cast; ring)
  rw [pow_one] at h1 h2
  rw [tE_one h]
  exact F_br (G.v1 i) (G.hp i) (ef_self H i) (ef_ne H hij.symm) h1 h2

/-- `[F_i, w] = (p + p⁻¹) E_jK_i⁻¹` for `w = E_iE_j − p²E_jE_i`, `a_{ij} = −2`. -/
theorem F_w {i j : I} (h : C.A i j = -2) : pp C q i • (g.f i * br (pp C q i ^ 2) (g.e i) (g.e j)
    - br (pp C q i ^ 2) (g.e i) (g.e j) * g.f i) = (1 + pp C q i ^ 2) • (g.e j * ((g.k i)⁻¹ : Aˣ)) := by
  have hij := ne_of h (by norm_num)
  exact F_br2 (G.v1 i) (G.hp i) (ef_self H i) (ef_ne H hij.symm)
    (kE H (i := i) (j := j) i 2 (by rw [h]; push_cast; ring)) (lE H (i := i) (j := j) i 2 (by rw [h]; push_cast; ring))

omit G in
theorem k_w {i j : I} (h : C.A i j = -2) :
    (g.k i : A) * br (pp C q i ^ 2) (g.e i) (g.e j) = br (pp C q i ^ 2) (g.e i) (g.e j) * g.k i ∧
    (((g.k i)⁻¹ : Aˣ) : A) * br (pp C q i ^ 2) (g.e i) (g.e j) = br (pp C q i ^ 2) (g.e i) (g.e j) * ((g.k i)⁻¹ : Aˣ) := by
  have := (H.ke i i).br (pp C q i ^ 2) (H.ke i j)
  rw [← zpow_add] at this
  exact ⟨this.zero_form (by rw [h, C.diag]; ring), this.inv'.zero_form (by rw [h, C.diag]; ring)⟩

theorem F_YY {i j : I} (h : C.A i j = -2) : pp C q i • (g.f i * Y (pp C q i) (g.e i) (g.e j)
    - Y (pp C q i) (g.e i) (g.e j) * g.f i) = (1 + pp C q i ^ 2) • (br (pp C q i ^ 2) (g.e i) (g.e j) * ((g.k i)⁻¹ : Aˣ)) :=
  F_Y (G.v1 i) (G.hp i) (F_w H G h) (ef_self H i) rfl (k_w H h).1 (k_w H h).2 (lEi H i)

/-- `[F_i, T_i(E_j)] = wK_i⁻¹` for `a_{ij} = −2`. -/
theorem F_two {i j : I} (h : C.A i j = -2) : g.f i * tE C q g i j - tE C q g i j * g.f i
    = br (pp C q i ^ 2) (g.e i) (g.e j) * ((g.k i)⁻¹ : Aˣ) := by
  refine cancel (pp_unit (C := C) (q := q) i) ?_
  have h1 := F_YY H G h
  have h2 := G.hh i
  rw [tE_two h]
  simp only [mul_smul_comm, smul_mul_assoc] at *
  linear_combination (norm := module) half C q i • h1 + h2 • (br (pp C q i ^ 2) (g.e i) (g.e j) * ((g.k i)⁻¹ : Aˣ).val)

/-- `T_i(E_j)` against `−T_i(E_i) = F_iK_i`, for `a_{ij} = −1`. -/
theorem H_one (hC : Laced C) {i j : I} (h : C.A i j = -1) :
    pp C q i • (g.f i * g.k i * tE C q g i j) - tE C q g i j * (g.f i * g.k i) = g.e j := by
  have h1 := (wt_tE H hC i j i).pos_form 1 (C.d i) (by rw [h, C.diag]; push_cast; ring)
  rw [pow_one] at h1
  exact H_br (F_one H G h) h1 (Units.inv_mul _)
theorem H_w {i j : I} (h : C.A i j = -2) : pp C q i • (g.f i * g.k i * br (pp C q i ^ 2) (g.e i) (g.e j)
    - br (pp C q i ^ 2) (g.e i) (g.e j) * (g.f i * g.k i)) = (1 + pp C q i ^ 2) • g.e j :=
  H_br2 (F_w H G h) (k_w H h).1 (Units.inv_mul _)
theorem H_YY {i j : I} (h : C.A i j = -2) :
    pp C q i • (pp C q i ^ 2 • (g.f i * g.k i * Y (pp C q i) (g.e i) (g.e j)) - Y (pp C q i) (g.e i) (g.e j) * (g.f i * g.k i))
      = (1 + pp C q i ^ 2) • br (pp C q i ^ 2) (g.e i) (g.e j) := by
  have h1 := ((H.ke i i).Y (pp C q i) (H.ke i j))
  rw [← zpow_add, ← zpow_add] at h1
  exact H_Y (F_YY H G h) (h1.pos_form 2 (C.d i) (by rw [h, C.diag]; push_cast; ring)) (Units.inv_mul _)

omit G in
/-- `F_iK_i` against `E_j`. -/
theorem H_e {i j : I} (c : I) (n : ℕ) (hij : i ≠ j) (hz : (C.d i : ℤ) * C.A i j = -(n * C.d c)) :
    g.f i * g.k i * g.e j = pp C q c ^ n • (g.e j * (g.f i * g.k i)) := by
  rw [mul_assoc, kE H c n hz, mul_smul_comm, ← mul_assoc, ← ef_ne H hij.symm, mul_assoc]
omit G in
theorem H_e_zero {i j : I} (h : C.A i j = 0) : g.f i * g.k i * g.e j = g.e j * (g.f i * g.k i) := by
  have := H_e H i 0 (ne_of h le_rfl) (by rw [h]; simp)
  rwa [pow_zero, one_smul] at this

end Facts

end Twist

end QuantumWeight.PBWCrystal.Lusztig
