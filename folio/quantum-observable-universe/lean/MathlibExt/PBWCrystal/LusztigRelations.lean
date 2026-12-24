import MathlibExt.PBWCrystal.LusztigTwist

/-!
# The new generators satisfy the relations of the quantum group

**Theorem** (`IsUq.twist`). If `g = (E_i, F_i, K_i)` satisfies the relations of the quantum group of `C`, so does
`(T_i(E_j), T_i(F_j), T_i(K_j))`, for `C` with simple and double bonds as in `Laced`.

The commutators `[T_i(E_a), T_i(F_b)]` are in `t_ef` and the Serre relations in `t_se`. In both, the cases are the positions of
`a` and `b` seen from `i`. Half of the commutators, and all relations between `F`'s, come from the opposite algebra.

-- Ref: Lusztig, *Introduction to quantum groups*, 37.1.3, 37.2, 39.2
-/

namespace QuantumWeight.PBWCrystal.Lusztig

open UqMinus MulOpposite

variable {I : Type*} [DecidableEq I] {C : SymmCartan I} {K : Type*} [CommRing K] {q : Kˣ} {r : I → K}
  {A : Type*} [Ring A] [Algebra K A] {g : Gens I A}

theorem comm_br {x a b : A} (p : K) (h : x * a = a * x) (h' : x * b = b * x) : x * br p a b = br p a b * x := by
  have h1 : Commute x a := h
  have h2 : Commute x b := h'
  exact ((h1.mul_right h2).sub_right ((h2.mul_right h1).smul_right p)).eq
theorem comm_Y {x a b : A} (p : K) (h : x * a = a * x) (h' : x * b = b * x) : x * Y p a b = Y p a b * x := by
  have h1 : Commute x a := h
  have h2 : Commute x (br (p ^ 2) a b) := comm_br _ h h'
  exact ((h1.mul_right h2).sub_right (h2.mul_right h1)).eq

/-- What commutes with `E_i` and `E_a` commutes with `T_i(E_a)`. -/
theorem comm_tE {i a : I} (hai : a ≠ i) {x : A} (h : x * g.e i = g.e i * x) (h' : x * g.e a = g.e a * x) :
    x * tE C q g i a = tE C q g i a * x := by
  unfold tE
  rw [if_neg hai]
  split_ifs
  · exact h'
  · exact comm_br _ h h'
  · rw [mul_smul_comm, comm_Y _ h h', smul_mul_assoc]

/-! ### Commutators of `E`'s and `F`'s -/

/-- `[T_i(E_a), T_i(F_b)]` has the right value. -/
def EF (C : SymmCartan I) (q : Kˣ) (r : I → K) (g : Gens I A) (i a b : I) : Prop :=
  tE C q g i a * tF C q g i b - tF C q g i b * tE C q g i a
    = if a = b then r a • (((g.k a * g.k i ^ (-C.A i a) : Aˣ) : A) - ((g.k a * g.k i ^ (-C.A i a))⁻¹ : Aˣ)) else 0

theorem EF.of_flip {i a b : I} (h : EF C q⁻¹ (fun i => -r i) g.flip i b a) : EF C q r g i a b := by
  unfold EF at h ⊢
  have e1 : tE C q⁻¹ g.flip i b = op (tF C q g i b) := rfl
  have e2 : ∀ a, g.flip.k a * g.flip.k i ^ (-C.A i a) = opu (g.k a * g.k i ^ (-C.A i a))⁻¹ := fun a =>
    (congrFun (congrArg Gens.k (flip_tw (C := C) (q := q) (g := g) i)) a).symm
  rw [e1, tF_flip, e2, ← op_mul, ← op_mul, ← op_sub] at h
  have h := congrArg unop h
  rw [unop_op] at h
  rw [h]
  by_cases hab : b = a
  · subst hab
    rw [if_pos rfl, if_pos rfl]
    change (-r b) • (((g.k b * g.k i ^ (-C.A i b))⁻¹ : Aˣ).val - (((g.k b * g.k i ^ (-C.A i b))⁻¹)⁻¹ : Aˣ).val) = _
    rw [inv_inv]; module
  · rw [if_neg hab, if_neg (Ne.symm hab), unop_zero]

section

variable (hC : Laced C) (H : IsUq C q r g) (G : Good C q r)
include H

theorem EF_self (i : I) : EF C q r g i i i := by
  unfold EF
  rw [if_pos rfl, tE_self, tF_self, C.diag]
  have h1 : g.k i * g.k i ^ (-2 : ℤ) = (g.k i)⁻¹ := by group
  rw [h1, inv_inv, neg_mul_neg, neg_mul_neg]
  exact H_G (ef_self H i) (Units.mul_inv _) (Units.inv_mul _) (lEi H i) (lFi H i)

include hC

theorem EF_i {i a : I} (hai : a ≠ i) : EF C q r g i a i := by
  unfold EF
  rw [if_neg hai, tF_self, sub_eq_zero, mul_neg, neg_mul]
  have key : ∀ n : ℕ, (pp C q i) ^ n • (g.e i * tE C q g i a) = tE C q g i a * g.e i →
      (C.d i : ℤ) * (C.A i a - C.A i a * C.A i i) = n * C.d i →
      tE C q g i a * (((g.k i)⁻¹ : Aˣ) * g.e i) = ((g.k i)⁻¹ : Aˣ) * g.e i * tE C q g i a := fun n h h' =>
    y_G ((pp_unit (C := C) (q := q) i).pow n) h ((wt_tE H hC i a i).inv'.neg_form n _ (by rw [h']))
  rcases hC.pos i a with h | ⟨h, -⟩ | ⟨h, -, -⟩ | ⟨h, -, -⟩ | ⟨h, -, -⟩
  · exact absurd h hai
  · rw [key 0 (by rw [tE_zero h, pow_zero, one_smul, ee H h]) (by rw [h]; simp)]
  · rw [key 1 (by rw [tE_one h, pow_one]; exact E_br (Se H h)) (by rw [h, C.diag]; push_cast; ring)]
  · rw [key 1 (by rw [tE_one h, pow_one]; exact E_br (Se H h)) (by rw [h, C.diag]; push_cast; ring)]
  · rw [key 2 (by rw [tE_two h, mul_smul_comm, smul_mul_assoc, smul_comm, E_Y (Se4 H h)])
      (by rw [h, C.diag]; push_cast; ring)]

omit hC in
theorem EF_zero {i a b : I} (hai : a ≠ i) (hb : C.A i b = 0) : EF C q r g i a b := by
  unfold EF
  rw [tF_zero hb]
  by_cases hab : a = b
  · subst hab
    rw [tE_zero hb, H.ef, if_pos rfl, if_pos rfl, hb]; simp
  · rw [if_neg hab, sub_eq_zero]
    exact (comm_tE hai (ef_ne H (ne_of hb le_rfl)).symm (ef_ne H hab).symm).symm

include G

theorem EF_ne {i a b : I} (hai : a ≠ i) (ha : C.A i a ≠ 0) (hb : C.A i b = -1) (hab : a ≠ b) : EF C q r g i a b := by
  unfold EF
  have hib := ne_of hb (by norm_num)
  have h0 : C.A a b = 0 := hC.tree i a b (Ne.symm hai) hib hab ha (by omega)
  have hL := lF H (i := i) (j := b) i 1 (by rw [hb]; push_cast; ring)
  rw [pow_one] at hL
  have hy : tE C q g i a * g.f b = g.f b * tE C q g i a := (comm_tE hai (ef_ne H hib).symm (ef_ne H hab).symm).symm
  rw [if_neg hab, sub_eq_zero]
  refine cancel (pp_unit (C := C) (q := q) i) ?_
  rw [← mul_smul_comm, ← smul_mul_assoc, pp_tF_one hb]
  rcases hC.pos i a with h | ⟨h, -⟩ | ⟨h, -, -⟩ | ⟨h, -, -⟩ | ⟨h, -, -⟩
  · exact absurd h hai
  · exact absurd h ha
  · exact y_z_ne (F_one H G h) hy (ef_ne H hab) hL
  · exact y_z_ne (F_one H G h) hy (ef_ne H hab) hL
  · exact y_z_ne (F_two H G h) hy (comm_br _ (ef_ne H hib).symm (ef_ne H hab).symm).symm hL

omit hC in
theorem EF_one {i a : I} (h : C.A i a = -1) : EF C q r g i a a := by
  unfold EF
  have hia := ne_of h (by norm_num)
  have hs := C.symm i a
  rw [h] at hs
  have z1 : (C.d a : ℤ) * C.A a i = -((1 : ℕ) * C.d i) := by rw [← hs]; push_cast; ring
  have z2 : (C.d i : ℤ) * C.A i a = -((1 : ℕ) * C.d i) := by rw [h]; push_cast; ring
  have a1 := kE H i 1 z1
  have a2 := lE H i 1 z1
  have a3 := kF H i 1 z1
  have a4 := lF H i 1 z2
  rw [pow_one] at a1 a2 a3 a4
  have h2 := y_f (p := pp C q i) (ef_self H a) (ef_ne H hia) a1 a2
  rw [← tE_one h] at h2
  have := y_z (G.hp i) (F_one H G h) h2 (ef_self H i) (ef_self H a) a3 a4 (ll H a i) (kl H a i)
  refine cancel (pp_unit (C := C) (q := q) i) ?_
  rw [smul_sub, ← mul_smul_comm, ← smul_mul_assoc, pp_tF_one h, this, if_pos rfl, h, neg_neg, zpow_one, (H.kk a i).eq,
    mul_inv_rev, Units.val_mul, Units.val_mul, ll H a i, smul_smul]

omit hC in
theorem EF_two {i a : I} (h : C.A i a = -2) (hd : C.d a = C.d i * 2) : EF C q r g i a a := by
  unfold EF
  have hia := ne_of h (by norm_num)
  have hs := C.symm i a
  rw [h] at hs
  have z1 : (C.d a : ℤ) * C.A a i = -((2 : ℕ) * C.d i) := by rw [← hs]; push_cast; ring
  have z2 : (C.d i : ℤ) * C.A i a = -((2 : ℕ) * C.d i) := by rw [h]; push_cast; ring
  have a1 := kE H i 2 z1
  have a2 := lE H i 2 z1
  have a3 := kF H i 2 z1
  have a4 := lF H i 2 z2
  have a5 := (H.kf a i).inv'.neg_form 2 (C.d i) (by rw [neg_neg, z1])
  have a6 := kF H i 2 z2
  have a7 := kE H i 2 z2
  have u := G.v1 i
  have ha := G.hp a
  rw [pp_sq hd, ← pow_mul] at ha
  have hp := G.hp i
  have e1 := e_x (p := pp C q i) (ef_self H a) (ef_ne H hia.symm) a3 a5
  have e2 := E_x (p := pp C q i) u hp (ef_self H i) (ef_ne H hia) a6 a4
  have e3 := w_x hp rfl e1 e2 (ef_self H i) (ef_self H a) a7 a2 (kk' H a i) (kl H i a).symm
  have e4 := w_f (p := pp C q i) (ef_self H a) (ef_ne H hia) a1 a2
  have e5 := Y_x hp e3 e2 e4 (k_w H h).1 a1 (kEi H i) a2 (lEi H i) (kk' H a i)
  set p := pp C q i
  set w := br (p ^ 2) (g.e i) (g.e a) with hw
  set x := p ^ 2 • (g.f a * g.f i) - g.f i * g.f a with hx
  have up : IsUnit p := pp_unit (C := C) (q := q) i
  have v2 : IsUnit (1 + p ^ 2) := G.v2 i
  -- the values of the scalars
  have s1 : r a * (1 - p ^ 4) = p ^ 2 := ha
  have s2 : r i * (1 - p ^ 4) = p * (1 + p ^ 2) := by linear_combination (1 + p ^ 2) * hp
  have e3' : w * x - x * w = (p ^ 2 * r i) • ((g.k i : A) * g.k a - ((g.k i)⁻¹ : Aˣ) * ((g.k a)⁻¹ : Aˣ)) := by
    refine cancel (up.pow 2) ?_
    refine e3.trans ?_
    rw [smul_smul]; congr 1; linear_combination (p ^ 2 * r i) * s1
  have e5' : Y p (g.e i) (g.e a) * x - x * Y p (g.e i) (g.e a) = (p * (1 + p ^ 2)) • (g.e i * ((g.k i : A) * g.k a)) := by
    refine cancel (up.pow 2) ?_
    refine e5.trans ?_
    rw [smul_smul]; congr 1; linear_combination (r i * (1 - p ^ 4)) * s1 + p ^ 2 * s2
  have hLx : (((g.k i)⁻¹ : Aˣ) : A) * x = x * ((g.k i)⁻¹ : Aˣ) := by
    have h1 := (H.kf i a).mul (H.kf i i)
    have h2 := (H.kf i i).mul (H.kf i a)
    rw [mul_comm] at h2
    have h3 := (h1.smul (p ^ 2)).sub h2
    rw [← zpow_add] at h3
    exact h3.inv'.zero_form (by rw [h, C.diag]; ring)
  have e6 : p • (Y p (g.e i) (g.e a) * (x * g.f i - g.f i * x) - (x * g.f i - g.f i * x) * Y p (g.e i) (g.e a))
      = (r i * (1 + p ^ 2) * p ^ 2) • ((g.k i : A) * ((g.k i : A) * g.k a)
        - ((g.k i)⁻¹ : Aˣ).val * (((g.k i)⁻¹ : Aˣ).val * ((g.k a)⁻¹ : Aˣ).val)) := Y_z u hp (F_YY H G h) e5' e3' (ef_self H i) (kFi H i) a3 hLx (kl H a i).symm (Units.inv_mul _)
    (Units.mul_inv _) (ll H i a)
  have hh : half C q i * (1 + p ^ 2) = p := G.hh i
  have hr : r a * (1 + p ^ 2) = p * r i := G.r_long i hd
  have hk : (g.k a * g.k i ^ (-(-2 : ℤ)) : Aˣ) = g.k i * (g.k i * g.k a) := by
    rw [neg_neg, zpow_ofNat, pow_two, ← mul_assoc (g.k i) (g.k i), ((H.kk a i).mul_right (H.kk a i)).eq]
  have hl : (g.k i * (g.k i * g.k a))⁻¹ = (g.k i)⁻¹ * ((g.k i)⁻¹ * (g.k a)⁻¹) := by
    rw [mul_inv_rev, mul_inv_rev, ((H.kk i a).inv_inv).eq.symm, mul_assoc, ((H.kk i a).inv_inv).eq.symm]
  rw [if_pos rfl, h, hk, hl]
  simp only [Units.val_mul]
  refine cancel ((up.pow 2).mul v2) ?_
  have e7 : p ^ 2 • (tE C q g i a * tF C q g i a - tF C q g i a * tE C q g i a)
      = (half C q i * half C q i) • (Y p (g.e i) (g.e a) * (x * g.f i - g.f i * x)
        - (x * g.f i - g.f i * x) * Y p (g.e i) (g.e a)) := by
    rw [smul_sub, ← mul_smul_comm, ← smul_mul_assoc, pp_tF_two h, tE_two h]
    have : ∀ (c : K) (y z : A), c • y * c • z - c • z * c • y = (c * c) • (y * z - z * y) := fun c y z => by
      rw [smul_mul_smul_comm, smul_mul_smul_comm, smul_sub]
    exact this _ _ _
  refine cancel up ?_
  generalize (g.k i : A) * ((g.k i : A) * (g.k a : A)) - _ = m at *
  generalize tE C q g i a * tF C q g i a - tF C q g i a * tE C q g i a = m' at *
  clear_value p
  linear_combination (norm := module) (p * (1 + p ^ 2)) • e7 + (half C q i * half C q i * (1 + p ^ 2)) • e6
    + ((half C q i * (1 + p ^ 2) + p) * r i * p ^ 2) • (hh • m) - (p ^ 3) • (hr • m)

theorem t_ef (i a b : I) : EF C q r g i a b := by
  have H' := H.flip hC
  have G' := G.flip
  by_cases hai : a = i
  · subst hai
    by_cases hb : b = a
    · subst hb; exact EF_self H b
    · exact .of_flip (EF_i hC H' hb)
  by_cases hbi : b = i
  · subst hbi; exact EF_i hC H hai
  by_cases hb0 : C.A i b = 0
  · exact EF_zero H hai hb0
  by_cases ha0 : C.A i a = 0
  · exact .of_flip (EF_zero H' hbi ha0)
  by_cases hab : a = b
  · subst hab
    rcases hC.pos i a with h | ⟨h, -⟩ | ⟨h, -, -⟩ | ⟨h, -, -⟩ | ⟨h, -, hd⟩
    · exact absurd h hai
    · exact absurd h ha0
    · exact EF_one H G h
    · exact EF_one H G h
    · exact EF_two H G h hd
  rcases hC.entry i b (Ne.symm hbi) with h | h | ⟨h, -⟩
  · exact absurd h hb0
  · exact EF_ne hC H G hai ha0 h hab
  · exact .of_flip (EF_ne hC H' G' hbi hb0 (hC.short i b a h hai hab ha0).1 (Ne.symm hab))

/-! ### Serre relations -/

/-- The Serre relation of `T_i(E_a)` and `T_i(E_b)`. -/
def SE (C : SymmCartan I) (q : Kˣ) (g : Gens I A) (i a b : I) : Prop :=
  serreElt C q a b (tE C q g i a) (tE C q g i b) = 0

omit hC G in
theorem SE_i_zero {i b : I} (hb : C.A i b = 0) : SE C q g i i b ∧ SE C q g i b i := by
  have h := H_e_zero H hb
  unfold SE
  rw [ser_zero hb, ser_zero (zero_symm hb), tE_self, tE_zero hb, neg_mul, mul_neg, h]
  exact ⟨rfl, rfl⟩

omit hC H G in
theorem S_br_h' {p : K} {e h y : A} (h1 : p • (h * y) - y * h = e) (h2 : e * y = p • (y * e)) : S p y (-h) = 0 := by
  rw [S_neg_right, S_br_h h1 h2, neg_zero]

theorem SE_i {i b : I} (hbi : b ≠ i) : SE C q g i i b := by
  rcases hC.pos i b with h | ⟨h, -⟩ | ⟨h, -, -⟩ | ⟨h, -, -⟩ | ⟨h, -, -⟩
  · exact absurd h hbi
  · exact (SE_i_zero H h).1
  iterate 2
    · have h1 := H_e H (i := i) (j := b) i 1 hbi.symm (by rw [h]; push_cast; ring)
      rw [pow_one] at h1
      rw [SE, ser_one h, tE_self, S_neg_left]
      exact S_h_br (H_one H G hC h) h1
  · have h1 := H_e H (i := i) (j := b) i 2 hbi.symm (by rw [h]; push_cast; ring)
    rw [SE, ser_two h, tE_self, S4_neg_left, tE_two h, S4_smul_right,
      S4_h_Y (pp_unit (C := C) (q := q) i) (H_YY H G h) (H_w H G h) h1, smul_zero, neg_zero]

theorem SE_i' {i a : I} (hai : a ≠ i) : SE C q g i a i := by
  rcases hC.pos i a with h | ⟨h, -⟩ | ⟨h, h', hd⟩ | ⟨h, h', hd⟩ | ⟨h, h', hd⟩
  · exact absurd h hai
  · exact (SE_i_zero H h).2
  · have hs := Se H h'
    have h1 := H_one H G hC h
    rw [pp_eq hd] at hs
    rw [SE, ser_one h', tE_self, pp_eq hd]
    exact S_br_h' h1 (by rw [tE_one h]; exact e_br hs)
  · have h1 := H_one H G hC h
    have hs := Se H h
    rw [pp_sq hd] at h1 hs
    have h2 := br_short (Se4 H h') hs
    rw [← pp_sq hd, ← tE_one h] at h2
    rw [← pp_sq hd] at h1
    rw [SE, ser_two h', tE_self, S4_neg_right, neg_eq_zero]
    rw [pp_sq hd] at h1 h2
    exact S4_br_h h1 h2
  · have h1 := Se H h'
    rw [pp_sq hd] at h1
    have h2 := Y_br2 (Se4 H h) h1
    rw [SE, ser_one h', tE_self, S_neg_right, neg_eq_zero, pp_sq hd, tE_two h, S_smul_left,
      S_Y_h (pp_unit (C := C) (q := q) i) (H_YY H G h) h2, smul_zero]

omit hC G in
/-- `a` not a neighbour of `i`. -/
theorem SE_zero {i a b : I} (hbi : b ≠ i) (hab : a ≠ b) (hC : Laced C) (ha : C.A i a = 0) :
    SE C q g i a b := by
  have hc := ee H (zero_symm ha)
  have hs := H.se a b hab
  unfold SE
  rw [tE_zero ha]
  unfold tE
  rw [if_neg hbi]
  split_ifs with h0 h1
  · exact hs
  · rcases hC.entry a b hab with h | h | ⟨h, -⟩
    · rw [ser_zero h] at hs ⊢; exact comm_br _ hc hs
    · rw [ser_one h] at hs ⊢; rw [S_br_right hc, hs, br, mul_zero, zero_mul, smul_zero, sub_zero]
    · rw [ser_two h] at hs ⊢; rw [S4_br_right hc, hs, br, mul_zero, zero_mul, smul_zero, sub_zero]
  · have hY : ∀ p : K, Y p (g.e i) (g.e b) = br (1 : K) (g.e i) (br (p ^ 2) (g.e i) (g.e b)) := fun p => by
      rw [br, one_smul, Y]
    have h0 : ∀ (p : K) (x : A), br p x 0 = 0 := fun p x => by simp [br]
    rcases hC.entry a b hab with h | h | ⟨h, -⟩
    · rw [ser_zero h] at hs ⊢; rw [mul_smul_comm, smul_mul_assoc, comm_Y _ hc hs]
    · rw [ser_one h] at hs ⊢; rw [S_smul_right, hY, S_br_right hc, S_br_right hc, hs, h0, h0, smul_zero]
    · rw [ser_two h] at hs ⊢; rw [S4_smul_right, hY, S4_br_right hc, S4_br_right hc, hs, h0, h0, smul_zero]

/-- `a` a neighbour of `i`, and `b` not. -/
theorem SE_chain {i a b : I} (hai : a ≠ i) (hbi : b ≠ i) (hab : a ≠ b) (ha : C.A i a ≠ 0) (hb : C.A i b = 0) :
    SE C q g i a b := by
  have hc := ee H (zero_symm hb)
  have hs := H.se a b hab
  have b0 : ∀ (p : K) (x : A), br p 0 x = 0 := fun p x => by simp [br]
  unfold SE
  rw [tE_zero hb]
  rcases hC.pos a b with h | ⟨h, -⟩ | ⟨h, -, -⟩ | ⟨h, -, -⟩ | ⟨h, h', hd⟩
  · exact absurd h.symm hab
  · rw [ser_zero h] at hs ⊢; exact (comm_tE hai hc hs.symm).symm
  iterate 2
    · rw [ser_one h] at hs ⊢
      set c := pp C q a with hcdef
      -- `E_a` and `u = E_aE_b − cE_bE_a` commute up to `c`, and so do their root vectors
      have h1 : c • (g.e a * br c (g.e a) (g.e b)) = br c (g.e a) (g.e b) * g.e a := by
        rw [← sub_eq_zero, ← S_eq, hs]
      have huc := (pp_unit (C := C) (q := q) a)
      have h1' : br c (g.e a) (g.e b) * g.e a = c • (g.e a * br c (g.e a) (g.e b)) := h1.symm
      rcases hC.pos i a with t | ⟨t, -⟩ | ⟨t, -, -⟩ | ⟨t, -, -⟩ | ⟨t, -, -⟩
      · exact absurd t hai
      · exact absurd t ha
      iterate 2
        · have s1 := Se H t
          have s2 : S (pp C q i) (g.e i) (br c (g.e a) (g.e b)) = 0 := by rw [S_br_left hc, s1, b0]
          have h2 := root_two (G.v2 i) h1' s2 s1
          rw [S_eq, sub_eq_zero, tE_one t, br_br_left hc, h2]
      · have s1 := Se4 H t
        have s2 : S4 (pp C q i) (g.e i) (br c (g.e a) (g.e b)) = 0 := by rw [S4_br_left hc, s1, b0]
        have h2 := root_two_double (G.v3 i) (G.v4 i) h1' s2 s1
        have hY : ∀ x : A, Y (pp C q i) (g.e i) x = br (1 : K) (g.e i) (br (pp C q i ^ 2) (g.e i) x) := fun x => by
          rw [br, one_smul, Y]
        rw [tE_two t, S_smul_left, S_eq, sub_eq_zero.2, smul_zero]
        rw [hY, br_br_left hc, br_br_left hc, ← hY, ← hY, h2]
  · -- a double bond from `a` to `b`: the bond from `i` to `a` is simple
    obtain ⟨t', t⟩ := hC.short a b i h hai.symm hbi.symm (fun h0 => ha (zero_symm h0))
    have hda : pp C q a = pp C q i := pp_eq (by have := C.symm i a; rw [t, t'] at this; omega)
    rw [ser_two h, hda] at hs ⊢
    rw [tE_one t]
    set p := pp C q i
    have s1 : S p (g.e i) (g.e a) = 0 := Se H t
    have s2 : S p (g.e i) (br (p ^ 2) (g.e a) (g.e b)) = 0 := by rw [S_br_left hc, s1, b0]
    have s3 := S4_comm (pp_unit (C := C) (q := q) i) s1 s2
    have h1 : p ^ 2 • (g.e a * Y p (g.e a) (g.e b)) = Y p (g.e a) (g.e b) * g.e a := by
      rw [← sub_eq_zero, ← S4_eq, hs]
    set z := g.e a * br (p ^ 2) (g.e a) (g.e b) - br (p ^ 2) (g.e a) (g.e b) * g.e a with hz
    have h2 : p ^ 2 • (br p (g.e i) (g.e a) * Y p (g.e i) z) = Y p (g.e i) z * br p (g.e i) (g.e a) :=
      root_skew (G.v3 i) h1 s1 s3
    have h3 := root_comm_eq s1 s2
    have h4 : Y p (br p (g.e i) (g.e a)) (g.e b)
        = br p (g.e i) (g.e a) * br p (g.e i) (br (p ^ 2) (g.e a) (g.e b))
          - br p (g.e i) (br (p ^ 2) (g.e a) (g.e b)) * br p (g.e i) (g.e a) := by
      rw [Y, br_br_left hc]
    rw [← h4, ← hz] at h3
    have v2 : IsUnit (1 + p ^ 2) := G.v2 i
    refine cancel v2 ?_
    rw [S4_eq, smul_zero]
    linear_combination (norm := (simp only [mul_smul_comm, smul_mul_assoc]; module))
      p ^ 2 • (br p (g.e i) (g.e a) * h3) - h3 * br p (g.e i) (g.e a) + p • h2

/-- Two neighbours. -/
theorem SE_two {i a b : I} (hai : a ≠ i) (hbi : b ≠ i) (hab : a ≠ b) (ha : C.A i a ≠ 0) (hb : C.A i b ≠ 0) :
    SE C q g i a b := by
  have h0 := hC.tree i a b hai.symm hbi.symm hab ha hb
  have hc := ee H h0
  unfold SE
  rw [ser_zero h0]
  have one : ∀ {j : I}, j ≠ i → C.A i j ≠ 0 → C.A i j ≠ -2 → C.A i j = -1 := fun {j} hj h1 h2 => by
    rcases hC.entry i j hj.symm with h | h | ⟨h, -⟩
    · exact absurd h h1
    · exact h
    · exact absurd h h2
  have mixed : ∀ {a b : I}, a ≠ i → b ≠ i → a ≠ b → C.A i a = -2 → C.A i b ≠ 0 → g.e a * g.e b = g.e b * g.e a →
      tE C q g i a * tE C q g i b = tE C q g i b * tE C q g i a := by
    intro a b hai hbi hab h hb hc
    have h' := (hC.short i a b h hbi hab.symm hb).1
    rw [tE_two h, tE_one h', smul_mul_assoc, mul_smul_comm, root_mixed (G.v3 i) hc (Se4 H h) (Se H h')]
  by_cases h : C.A i a = -2
  · exact mixed hai hbi hab h hb hc
  by_cases h' : C.A i b = -2
  · exact (mixed hbi hai hab.symm h' ha hc.symm).symm
  · have h1 := root_two (s := 1) (G.v2 i) (by rw [one_smul, hc]) (Se H (one hai ha h)) (Se H (one hbi hb h'))
    rw [tE_one (one hai ha h), tE_one (one hbi hb h'), h1, one_smul]

theorem t_se (i a b : I) (hab : a ≠ b) : SE C q g i a b := by
  by_cases hai : a = i
  · subst hai; exact SE_i hC H G hab.symm
  by_cases hbi : b = i
  · subst hbi; exact SE_i' hC H G hai
  by_cases ha : C.A i a = 0
  · exact SE_zero H hbi hab hC ha
  by_cases hb : C.A i b = 0
  · exact SE_chain hC H G hai hbi hab ha hb
  · exact SE_two hC H G hai hbi hab ha hb

/-- **The new generators satisfy the relations of the quantum group.** -/
theorem IsUq.twist (i : I) : IsUq C q r (tw C q i g) := by
  have kk : ∀ a b, Commute (g.k a * g.k i ^ (-C.A i a)) (g.k b * g.k i ^ (-C.A i b)) := fun a b =>
    ((H.kk a b).mul_right ((H.kk a i).zpow_right _)).mul_left
      (((H.kk i b).zpow_left _).mul_right (((H.kk i i).zpow_left _).zpow_right _))
  have ke : ∀ {q : Kˣ} {r : I → K} {A : Type _} [Ring A] [Algebra K A] {g : Gens I A}, IsUq C q r g → ∀ m j,
      Wt (g.k m * g.k i ^ (-C.A i m)) (q ^ ((C.d m : ℤ) * C.A m j)) (tE C q g i j) := by
    intro q r A _ _ g H m j
    convert (wt_tE H hC i j m).gmul ((wt_tE H hC i j i).zpow (-C.A i m)) using 1
    rw [← zpow_mul, ← zpow_add, C.diag]; congr 1
    linear_combination (C.A i j) * C.symm m i
  refine ⟨kk, ke H, fun m j => ?_, t_ef hC H G i, t_se hC H G i, ?_⟩
  · have h := (ke (H.flip hC) m j).inv'
    have e : (g.flip.k m * g.flip.k i ^ (-C.A i m))⁻¹ = opu (g.k m * g.k i ^ (-C.A i m)) := by
      rw [show g.flip.k m * g.flip.k i ^ (-C.A i m) = opu (g.k m * g.k i ^ (-C.A i m))⁻¹ from
        (congrFun (congrArg Gens.k (flip_tw (C := C) (q := q) (g := g) i)) m).symm]
      rfl
    rw [e] at h
    have h := congrArg unop h
    change tF C q g i j * (g.k m * g.k i ^ (-C.A i m) : Aˣ).val = _ • ((g.k m * g.k i ^ (-C.A i m) : Aˣ).val * tF C q g i j) at h
    change (g.k m * g.k i ^ (-C.A i m) : Aˣ).val * tF C q g i j = _ • (tF C q g i j * (g.k m * g.k i ^ (-C.A i m) : Aˣ).val)
    have e2 : ∀ z : ℤ, q ^ (-z) * q⁻¹ ^ (-z) = 1 := fun z => by rw [← mul_zpow, mul_inv_cancel, one_zpow]
    rw [h, smul_smul, ← Units.val_mul, e2, Units.val_one, one_smul]
  · intro a b hab
    have h := t_se hC (H.flip hC) G.flip i a b hab
    have hq : pp C q⁻¹ a * pp C q a = 1 := by rw [pp_inv, q_pp]
    have hq' : pp C q a * pp C q⁻¹ a = 1 := by rw [mul_comm, hq]
    have hu := pp_unit (C := C) (q := q⁻¹) a
    change serreElt C q⁻¹ a b (op (tF C q g i a)) (op (tF C q g i b)) = 0 at h
    change serreElt C q a b (tF C q g i a) (tF C q g i b) = 0
    rcases hC.entry a b hab with ha | ha | ⟨ha, -⟩
    · rw [ser_zero ha] at h ⊢; exact (congrArg unop h).symm
    · rw [ser_one ha] at h ⊢
      rw [S_inv hq']
      have h := congrArg unop ((S_op _ _ _).symm.trans h)
      rw [show S (pp C q⁻¹ a) (tF C q g i a) (tF C q g i b) = 0 from h, smul_zero]
    · rw [ser_two ha] at h ⊢
      rw [S4_inv hq']
      have h := congrArg unop ((neg_eq_zero.1 ((S4_op _ _ _).symm.trans h)))
      rw [show S4 (pp C q⁻¹ a) (tF C q g i a) (tF C q g i b) = 0 from h, smul_zero]

end

end QuantumWeight.PBWCrystal.Lusztig
