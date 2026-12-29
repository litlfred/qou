import HeckeTemperleyLieb.JonesFourthRoot
import HeckeTemperleyLieb.JonesClosedBraidDerivative
import Mathlib.RingTheory.AdjoinRoot
import Mathlib.NumberTheory.Zsqrtd.GaussianInt

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Jones 1985, Corollary 18, and the value `W_K(i)`

For a knot `K`, presented as a closed braid, with `1 − V_K(t) = (1 − t)(1 − t³) W_K(t)`:

* `jones_knot_sq`: `V_K² = 1` where `t² = −1`, in every commutative ring. This removes the condition on `2` from
  `jones_sq_eq_one_of_knot`: over `ℤ[√t, 1/√t]` the polynomial `√t⁴ + 1` divides `V_K² − 1`.
* `jonesW_gauss`: `W_K(i)` is `0` or `1`.
* `conway_knot_mod_eight`: `Δ_K(−1) = 1 − 4 W_K(−1)`, so it is `1` or `5` modulo `8` (Corollary 18); and it is `1` when
  `W_K(i) = 0`, and `5` when `W_K(i) = 1`.

Jones's Theorem 19 says that `W_K(i)` is the Arf invariant of `K`.
-/

namespace QOU.LinkCarrier

open LaurentPolynomial

theorem map_eval_int {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S) (x : Rˣ) (p : ℤ[T;T⁻¹]) :
    φ (eval₂ (Int.castRingHom R) x p) = eval₂ (Int.castRingHom S) (Units.map φ.toMonoidHom x) p := by
  induction p using LaurentPolynomial.induction_on' with
  | add p q hp hq => rw [map_add, map_add, map_add, hp, hq]
  | C_mul_T n a =>
    rw [map_mul, map_mul, map_mul, eval₂_C, eval₂_C, eval₂_T, eval₂_T, ← map_zpow, eq_intCast, eq_intCast, map_intCast]
    rfl

/-- The universal polynomial has every other one as a value. -/
theorem IsJones.eq_eval {V : BraidClosure → ℤ[T;T⁻¹]} (hV : IsJones sqrtT V) {R : Type*} [CommRing R] {s : Rˣ}
    {V' : BraidClosure → R} (hV' : IsJones s V') (c : BraidClosure) : V' c = eval₂ (Int.castRingHom R) s (V c) := by
  have hs : Units.map (eval₂ (Int.castRingHom R) s).toMonoidHom sqrtT = s := by
    ext; simp [sqrtT]
  have h := hV.map (eval₂ (Int.castRingHom R) s)
  rw [hs] at h
  exact congrFun (hV'.unique h) c

theorem eval_ofT {R : Type*} [CommRing R] (s : Rˣ) (p : ℤ[T;T⁻¹]) :
    eval₂ (Int.castRingHom R) s (ofT p) = eval₂ (Int.castRingHom R) (s ^ 2) p := by
  induction p using LaurentPolynomial.induction_on' with
  | add p q hp hq => rw [map_add, map_add, map_add, hp, hq]
  | C_mul_T n a =>
    rw [ofT_C_mul_T, map_mul, map_mul, eval₂_C, eval₂_C, eval₂_T, eval₂_T, zpow_mul]; rfl

/-! ## The ring `ℚ[x]/(x⁴ + 1)` -/

/-- The polynomial `x⁴ + 1`. -/
noncomputable def quart : Polynomial ℤ := Polynomial.X ^ 4 + 1

theorem quart_monic : quart.Monic := by unfold quart; monicity!

/-- The ring `ℚ[x]/(x⁴ + 1)`. -/
abbrev QRing := AdjoinRoot (quart.map (Int.castRingHom ℚ))

theorem qroot_pow : (AdjoinRoot.root (quart.map (Int.castRingHom ℚ)) : QRing) ^ 4 = -1 := by
  have h := AdjoinRoot.eval₂_root (quart.map (Int.castRingHom ℚ))
  simp only [quart, Polynomial.map_add, Polynomial.map_pow, Polynomial.map_X, Polynomial.map_one, Polynomial.eval₂_add,
    Polynomial.eval₂_pow, Polynomial.eval₂_X, Polynomial.eval₂_one] at h
  exact eq_neg_of_add_eq_zero_left h

/-- The class of `x`. -/
noncomputable def qroot : QRingˣ :=
  ⟨AdjoinRoot.root _, -AdjoinRoot.root _ ^ 3, by linear_combination -qroot_pow, by linear_combination -qroot_pow⟩

theorem qroot_root : Root qroot (algebraMap ℚ QRing (1 / 2)) where
  four := qroot_pow
  half := by
    rw [show (2 : QRing) = algebraMap ℚ QRing 2 from (map_ofNat _ 2).symm, ← map_mul]; norm_num

theorem dvd_of_eval_qroot {p : Polynomial ℤ} (h : eval₂ (Int.castRingHom QRing) qroot (Polynomial.toLaurent p) = 0) : quart ∣ p := by
  have h1 : AdjoinRoot.mk (quart.map (Int.castRingHom ℚ)) (p.map (Int.castRingHom ℚ)) = 0 := by
    rw [← h]
    clear h
    induction p using Polynomial.induction_on' with
    | add p q hp hq => rw [Polynomial.map_add, map_add, map_add, map_add, hp, hq]
    | monomial n a =>
      rw [Polynomial.map_monomial, ← Polynomial.C_mul_X_pow_eq_monomial, ← Polynomial.C_mul_X_pow_eq_monomial, map_mul, map_mul,
        map_mul, map_pow, map_pow, Polynomial.toLaurent_X, Polynomial.toLaurent_C, eval₂_C, map_pow, eval₂_T, zpow_one, AdjoinRoot.mk_X]
      simp [qroot]
  exact (Polynomial.map_dvd_map _ (Int.castRingHom ℚ).injective_int quart_monic).1 (AdjoinRoot.mk_eq_zero.1 h1)

/-- `1` and `x²` are independent over the integers. -/
theorem quart_indep {a b : ℤ} (h : (a : QRing) + (b : QRing) * (qroot : QRing) ^ 2 = 0) : a = 0 ∧ b = 0 := by
  set p : Polynomial ℤ := Polynomial.C a + Polynomial.C b * Polynomial.X ^ 2 with hp
  have h1 : quart ∣ p := dvd_of_eval_qroot (by
    simp only [hp, map_add, map_mul, map_pow, Polynomial.toLaurent_X, Polynomial.toLaurent_C, eval₂_C, eval₂_T, zpow_one]
    rw [eq_intCast, eq_intCast]; exact h)
  have h2 : p = 0 := by
    refine Polynomial.eq_zero_of_dvd_of_natDegree_lt h1 ?_
    have h3 : quart.natDegree = 4 := by unfold quart; compute_degree!
    have h4 : p.natDegree ≤ 2 := by rw [hp]; compute_degree
    omega
  refine ⟨?_, ?_⟩
  · simpa [hp] using congrArg (fun p => Polynomial.coeff p 0) h2
  · have h5 : (Polynomial.C a).coeff 2 = 0 := Polynomial.coeff_C_ne_zero (by decide)
    have h6 := congrArg (fun p => Polynomial.coeff p 2) h2
    simp only [hp, Polynomial.coeff_add, h5, Polynomial.coeff_C_mul, Polynomial.coeff_X_pow, if_true, mul_one, zero_add,
      Polynomial.coeff_zero] at h6
    exact h6

/-- `√t⁴ + 1` divides `V_K² − 1`. -/
theorem quart_dvd {V : BraidClosure → ℤ[T;T⁻¹]} (hV : IsJones sqrtT V) {c : BraidClosure} (hc : components c = 1) :
    Polynomial.toLaurent quart ∣ V c ^ 2 - 1 := by
  obtain ⟨W, hW, -⟩ := existsUnique_isJones qroot
  have h1 := jones_sq_eq_one_of_knot qroot_root hW hc
  rw [hV.eq_eval hW] at h1
  obtain ⟨N, p, hp⟩ := exists_T_pow (V c ^ 2 - 1)
  have h2 : quart ∣ p := dvd_of_eval_qroot (by
    rw [hp, map_mul, map_sub, map_pow, h1, map_one, sub_self, zero_mul])
  have h3 := map_dvd Polynomial.toLaurent h2
  rw [hp] at h3
  exact ((isUnit_T _).dvd_mul_right).1 h3

/-- **The Jones polynomial of a knot has `V² = 1` where `t² = −1`**, in every commutative ring. -/
theorem jones_knot_sq {R : Type*} [CommRing R] {s : Rˣ} (hs : (s : R) ^ 4 = -1) {V : BraidClosure → R} (hV : IsJones s V)
    {c : BraidClosure} (hc : components c = 1) : V c ^ 2 = 1 := by
  obtain ⟨U, hU⟩ := exists_isJones_laurent
  have h := map_dvd (eval₂ (Int.castRingHom R) s) (quart_dvd hU hc)
  have h0 : eval₂ (Int.castRingHom R) s (Polynomial.toLaurent quart) = 0 := by
    simp only [quart, map_add, map_pow, map_one, Polynomial.toLaurent_X, eval₂_T, zpow_one]
    rw [hs, neg_add_cancel]
  rw [h0, zero_dvd_iff, map_sub, map_pow, map_one, ← hU.eq_eval hV] at h
  exact sub_eq_zero.1 h

/-! ## Values at `t = i` and `t = −1` -/

/-- The unit `i`. -/
def gaussI : GaussianIntˣ := ⟨⟨0, 1⟩, ⟨0, -1⟩, by decide, by decide⟩

/-- The value `w(i)`. -/
noncomputable def evalI (w : ℤ[T;T⁻¹]) : GaussianInt := eval₂ (Int.castRingHom GaussianInt) gaussI w

theorem eval_eq_evalI {R : Type*} [CommRing R] {x : Rˣ} (hx : (x : R) ^ 2 = -1) (w : ℤ[T;T⁻¹]) :
    eval₂ (Int.castRingHom R) x w = (evalI w).re + (evalI w).im * x := by
  let φ : GaussianInt →+* R :=
    { toFun := fun a => a.re + a.im * x
      map_zero' := by simp
      map_one' := by simp
      map_add' := fun a b => by simp only [Zsqrtd.re_add, Zsqrtd.im_add, Int.cast_add]; ring
      map_mul' := fun a b => by
        simp only [Zsqrtd.re_mul, Zsqrtd.im_mul, Int.cast_add, Int.cast_mul, Int.cast_neg, Int.cast_one]
        linear_combination -(a.im * b.im : R) * hx }
  have h1 : Units.map φ.toMonoidHom gaussI = x := by
    ext1
    change (((0 : ℤ) : R) + ((1 : ℤ) : R) * x) = x
    simp
  have h2 := map_eval_int φ gaussI w
  rw [h1] at h2
  rw [← h2]; rfl

variable {V : BraidClosure → ℤ[T;T⁻¹]} (hV : IsJones sqrtT V) {c : BraidClosure} (hc : components c = 1) {w : ℤ[T;T⁻¹]}
  (hw : 1 - V c = ofT ((1 - T 1) * (1 - T 3) * w))

include hV hw in
theorem jones_eq_W {R : Type*} [CommRing R] {s : Rˣ} {V' : BraidClosure → R} (hV' : IsJones s V') :
    V' c = 1 - (1 - (s : R) ^ 2) * (1 - (s : R) ^ 6) * eval₂ (Int.castRingHom R) (s ^ 2) w := by
  have h := congrArg (eval₂ (Int.castRingHom R) s) hw
  rw [eval_ofT, map_sub, map_one, ← hV.eq_eval hV', map_mul, map_mul, map_sub, map_sub, map_one, eval₂_T, eval₂_T, zpow_one,
    show (3 : ℤ) = ((3 : ℕ) : ℤ) from rfl, zpow_natCast, ← pow_mul, Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val] at h
  linear_combination -h

include hV hc hw in
/-- **`W_K(i)` is `0` or `1`.** -/
theorem jonesW_gauss : evalI w = 0 ∨ evalI w = 1 := by
  obtain ⟨U, hU, -⟩ := existsUnique_isJones qroot
  have h1 := jones_sq_eq_one_of_knot qroot_root hU hc
  have h4 := qroot_root.four
  have h2 := jones_eq_W hV hw hU
  have h3 : ((qroot ^ 2 : QRingˣ) : QRing) ^ 2 = -1 := by rw [Units.val_pow_eq_pow_val, ← pow_mul, h4]
  rw [eval_eq_evalI h3] at h2
  set a := (evalI w).re
  set b := (evalI w).im
  have h5 : U c = 1 - 2 * (a + b * (qroot : QRing) ^ 2) := by
    rw [h2, Units.val_pow_eq_pow_val]
    linear_combination -(a + b * (qroot : QRing) ^ 2) * ((qroot : QRing) ^ 4 - (qroot : QRing) ^ 2 - 1) * h4
  have key : ((a ^ 2 - b ^ 2 - a : ℤ) : QRing) + ((2 * a * b - b : ℤ) : QRing) * (qroot : QRing) ^ 2 = 0 := by
    have hh := qroot_root.half
    rw [h5] at h1
    push_cast
    linear_combination (algebraMap ℚ QRing (1 / 2)) ^ 2 * h1 - b ^ 2 * h4
      - (2 * algebraMap ℚ QRing (1 / 2) + 1) * ((a + b * (qroot : QRing) ^ 2) ^ 2 - (a + b * (qroot : QRing) ^ 2)) * hh
  obtain ⟨e1, e2⟩ := quart_indep key
  have hb : b = 0 := by
    have h7 : b * (2 * a - 1) = 0 := by linear_combination e2
    rcases mul_eq_zero.1 h7 with h | h
    · exact h
    · omega
  rw [hb] at e1
  have h8 : a * (a - 1) = 0 := by linear_combination e1
  rcases mul_eq_zero.1 h8 with h | h
  · left; exact Zsqrtd.ext h hb
  · right; exact Zsqrtd.ext (sub_eq_zero.1 h) hb

/-- `w(−1)` and `w(i)` agree modulo `1 + i`. -/
theorem eval_neg_one_parity (w : ℤ[T;T⁻¹]) {a : ℤ} (ha : evalI w = a) : ((2 : ℕ) : ℤ) ∣ eval₂ (Int.castRingHom ℤ) (-1) w - a := by
  rw [← ZMod.intCast_zmod_eq_zero_iff_dvd _ 2]
  have h1 := map_eval_int (Int.castRingHom (ZMod 2)) (-1) w
  have h2 := eval_eq_evalI (R := ZMod 2) (x := Units.map (Int.castRingHom (ZMod 2)).toMonoidHom (-1)) (by decide) w
  rw [← h1, ha] at h2
  push_cast
  change ((eval₂ (Int.castRingHom ℤ) (-1) w : ℤ) : ZMod 2) = _ at h2
  rw [h2]; simp

/-- **`V_K(−1) = 1 − 4 W_K(−1)`**, in every ring with a square root of `−1`. -/
theorem jones_neg_one_eq_W (hV : IsJones sqrtT V) (hw : 1 - V c = ofT ((1 - T 1) * (1 - T 3) * w)) {R : Type*} [CommRing R] {s : Rˣ}
    (hs : (s : R) ^ 2 = -1) {V' : BraidClosure → R} (hV' : IsJones s V') :
    V' c = ((1 - 4 * eval₂ (Int.castRingHom ℤ) (-1) w : ℤ) : R) := by
  have hu : s ^ 2 = Units.map (Int.castRingHom R).toMonoidHom (-1) := by ext1; simpa using hs
  have h := map_eval_int (Int.castRingHom R) (-1) w
  rw [← hu] at h
  rw [jones_eq_W hV hw hV', ← h, show (s : R) ^ 6 = ((s : R) ^ 2) ^ 3 by ring, hs]
  push_cast
  rw [eq_intCast]; ring

theorem inv_of_sq {R : Type*} [CommRing R] {s : Rˣ} (hs : (s : R) ^ 2 = -1) : (↑s⁻¹ : R) = -s := by
  linear_combination (↑s⁻¹ : R) * hs - (s : R) * Units.mul_inv s

/-- **At `t = −1` the Jones polynomial is the Alexander polynomial**, up to the sign `(−1)^{p−1}`, `p` the number of components. -/
theorem isJones_of_isConway {R : Type*} [CommRing R] {s : Rˣ} (hs : (s : R) ^ 2 = -1) {D : BraidClosure → R} (hD : IsConway s D) :
    IsJones s (fun c => (closureSign c : R) * D c) where
  skein m β γ i := by
    have h := hD.skein m β γ i
    have hi := inv_of_sq hs
    simp only [Units.val_pow_eq_pow_val, hi, closureSign_cross, closureSign_cross_inv, Int.cast_neg, neg_sq, hs] at h ⊢
    linear_combination (closureSign (close ⟨m, β * γ⟩) : R) * h
  unknot := by rw [closureSign_unknot, hD.unknot]; simp
  stab m b := by
    have hi := inv_of_sq hs
    simp only [hD.stab, hi]; ring

theorem isConway_of_isJones {R : Type*} [CommRing R] {s : Rˣ} (hs : (s : R) ^ 2 = -1) {V : BraidClosure → R} (hV : IsJones s V) :
    IsConway s (fun c => (closureSign c : R) * V c) where
  skein m β γ i := by
    have h := hV.skein m β γ i
    have hi := inv_of_sq hs
    simp only [Units.val_pow_eq_pow_val, hi, closureSign_cross, closureSign_cross_inv, Int.cast_neg, neg_sq, hs] at h ⊢
    linear_combination (closureSign (close ⟨m, β * γ⟩) : R) * h
  unknot := by rw [closureSign_unknot, hV.unknot]; simp
  stab m b := by
    have hi := inv_of_sq hs
    simp only [hV.stab, hi]; ring

/-- **Jones 1985, Corollary 18, on closed braids, with the cases of Corollary 20.** Let `D` be a Conway polynomial at `√t = s` with
`s² = −1`, so `D_K = Δ_K(−1)`. For a knot `K` it is an integer `n`. If `W_K(i) = 0` then `n ≡ 1` modulo `8`, and if `W_K(i) = 1`
then `n ≡ 5` modulo `8`; one of the two is the case. -/
theorem conway_knot_mod_eight (hV : IsJones sqrtT V) (hc : components c = 1) (hw : 1 - V c = ofT ((1 - T 1) * (1 - T 3) * w)) :
    ∃ n : ℤ, (∀ {R : Type*} [CommRing R] {s : Rˣ}, (s : R) ^ 2 = -1 → ∀ {D : BraidClosure → R}, IsConway s D → D c = n)
      ∧ ((evalI w = 0 ∧ n % 8 = 1) ∨ (evalI w = 1 ∧ n % 8 = 5)) := by
  refine ⟨1 - 4 * eval₂ (Int.castRingHom ℤ) (-1) w, fun {R _ s} hs {D} hD => ?_, ?_⟩
  · rw [← jones_neg_one_eq_W hV hw hs (isJones_of_isConway hs hD), closureSign_eq, hc]; simp
  · rcases jonesW_gauss hV hc hw with h | h
    · obtain ⟨k, hk⟩ := eval_neg_one_parity w (a := 0) (by rw [h]; simp)
      exact Or.inl ⟨h, by omega⟩
    · obtain ⟨k, hk⟩ := eval_neg_one_parity w (a := 1) (by rw [h]; simp)
      exact Or.inr ⟨h, by omega⟩

/-- **Corollary 18, for the Gaussian integers**: there `Δ(−1)` exists for every closed braid, and for a knot it is an integer which is
`1` or `5` modulo `8`. -/
theorem corollary_18 : ∃! D : BraidClosure → GaussianInt, IsConway gaussI D ∧
    ∀ c, components c = 1 → ∃ n : ℤ, D c = n ∧ (n % 8 = 1 ∨ n % 8 = 5) := by
  have hs : (gaussI : GaussianInt) ^ 2 = -1 := by decide
  obtain ⟨V, hV⟩ := exists_isJones_laurent
  obtain ⟨J, hJ, hu⟩ := existsUnique_isJones gaussI
  refine ⟨_, ⟨isConway_of_isJones hs hJ, fun c hc => ?_⟩, fun D hD => ?_⟩
  · obtain ⟨w, hw, -⟩ := existsUnique_jonesW hV hc
    obtain ⟨n, h1, h2⟩ := conway_knot_mod_eight hV hc hw
    exact ⟨n, h1 hs (isConway_of_isJones hs hJ), h2.imp And.right And.right⟩
  · have h1 := hu _ (isJones_of_isConway hs hD.1)
    funext c
    have h2 : (closureSign c : GaussianInt) * closureSign c = 1 := by exact_mod_cast closureSign_mul_self c
    rw [← h1, ← mul_assoc, h2, one_mul]

end QOU.LinkCarrier
