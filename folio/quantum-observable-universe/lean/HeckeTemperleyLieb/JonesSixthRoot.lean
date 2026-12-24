import HeckeTemperleyLieb.JonesKnotModEight
import HeckeTemperleyLieb.JonesClosedBraidValues

/-!
# The Jones polynomial at `t = e^{πi/3}`

Jones 1985, remark after Corollary 20: `V(e^{πi/3})` "is always in `1 + 2ℤ(e^{πi/3})`". This is proved here for closed braids with an odd
number of components, so for every knot, where `t² − t + 1 = 0` in any commutative ring (`jones_sixth_root`). For an even number of
components `V` contains `√t`, and the Hopf link has the value `−√t³` (`jones_hopf_sixth_root`).

Proof. Modulo `2` such a `t` is a primitive cube root of unity, and `√t = t²` has `√t + 1/√t = 1`, where `V = (−1)^{p − 1}`
(Theorem 14, `IsJones.eq_closureSign`).
-/

namespace QOU.LinkCarrier

open LaurentPolynomial

variable {R : Type*} [CommRing R]

/-- A value of a Laurent polynomial where `x² − x + 1 = 0`. -/
theorem eval_eisenstein {x : Rˣ} (hx : (x : R) ^ 2 - x + 1 = 0) (p : ℤ[T;T⁻¹]) : ∃ a b : ℤ, eval₂ (Int.castRingHom R) x p = a + b * x := by
  have hi : (↑x⁻¹ : R) = 1 - x := by linear_combination (↑x⁻¹ : R) * hx + (1 - (x : R)) * Units.mul_inv x
  have hz : ∀ n : ℤ, ∃ a b : ℤ, (↑(x ^ n) : R) = a + b * x := fun n => by
    induction n using Int.induction_on with
    | zero => exact ⟨1, 0, by simp⟩
    | succ n ih =>
      obtain ⟨a, b, h⟩ := ih
      refine ⟨-b, a + b, ?_⟩
      rw [zpow_add_one, Units.val_mul, h]; push_cast; linear_combination (b : R) * hx
    | pred n ih =>
      obtain ⟨a, b, h⟩ := ih
      refine ⟨a + b, -a, ?_⟩
      rw [zpow_sub_one, Units.val_mul, h, hi]; push_cast; linear_combination -(b : R) * hx
  induction p using LaurentPolynomial.induction_on' with
  | add p q hp hq =>
    obtain ⟨a, b, h⟩ := hp
    obtain ⟨a', b', h'⟩ := hq
    exact ⟨a + a', b + b', by rw [map_add, h, h']; push_cast; ring⟩
  | C_mul_T n k =>
    obtain ⟨a, b, h⟩ := hz n
    exact ⟨k * a, k * b, by rw [map_mul, eval₂_C, eval₂_T, h, eq_intCast]; push_cast; ring⟩

theorem IsJones.odd_eq_one {s : Rˣ} {V : BraidClosure → R} (h : IsJones s V) (hs : (s : R) + ↑s⁻¹ = 1) {c : BraidClosure}
    (hc : Odd (components c)) : V c = 1 := by
  obtain ⟨k, hk⟩ := hc
  rw [h.eq_closureSign hs, hk, Nat.add_sub_cancel, (even_two_mul k).neg_one_pow]

theorem eval_sqrtT (p : ℤ[T;T⁻¹]) : eval₂ (Int.castRingHom ℤ[T;T⁻¹]) sqrtT p = p := by
  induction p using LaurentPolynomial.induction_on' with
  | add p q hp hq => rw [map_add, hp, hq]
  | C_mul_T n a => rw [map_mul, eval₂_C, eval₂_T, sqrtT_zpow, eq_intCast, eq_intCast]

/-- `V_L(t) − 1` is in the ideal of `2` and `t² − t + 1`, for an odd number of components. -/
theorem jones_mem_ideal {V : BraidClosure → ℤ[T;T⁻¹]} (hV : IsJones sqrtT V) {c : BraidClosure} (hc : Odd (components c)) {w : ℤ[T;T⁻¹]}
    (hw : V c = ofT w) : w - 1 ∈ Ideal.span {(2 : ℤ[T;T⁻¹]), T 1 ^ 2 - T 1 + 1} := by
  let I := Ideal.span {(2 : ℤ[T;T⁻¹]), T 1 ^ 2 - T 1 + 1}
  let φ := Ideal.Quotient.mk I
  let x : (ℤ[T;T⁻¹] ⧸ I)ˣ := Units.map φ.toMonoidHom sqrtT
  have h2 : (2 : ℤ[T;T⁻¹] ⧸ I) = 0 := by
    have := Ideal.Quotient.eq_zero_iff_mem.2 (Ideal.subset_span (Set.mem_insert _ _) : (2 : ℤ[T;T⁻¹]) ∈ I)
    rwa [map_ofNat] at this
  have hx : (x : ℤ[T;T⁻¹] ⧸ I) ^ 2 - x + 1 = 0 := by
    have := Ideal.Quotient.eq_zero_iff_mem.2 (Ideal.subset_span (Set.mem_insert_of_mem _ rfl) : (T 1 ^ 2 - T 1 + 1 : ℤ[T;T⁻¹]) ∈ I)
    rwa [map_add, map_sub, map_pow, map_one] at this
  have h3 : x ^ 3 = 1 := by
    ext1
    rw [Units.val_pow_eq_pow_val, Units.val_one]
    linear_combination ((x : ℤ[T;T⁻¹] ⧸ I) + 1) * hx - h2
  have hs : (x ^ 2) ^ 2 = x := by rw [← pow_mul, show 2 * 2 = 3 + 1 from rfl, pow_succ, h3, one_mul]
  have hi : (x ^ 2)⁻¹ = x := inv_eq_of_mul_eq_one_left (by rw [← pow_succ', h3])
  obtain ⟨W, hW, -⟩ := existsUnique_isJones (x ^ 2)
  have h4 := hW.odd_eq_one (by
    rw [hi, Units.val_pow_eq_pow_val]; linear_combination hx + ((x : ℤ[T;T⁻¹] ⧸ I) - 1) * h2) hc
  rw [hV.eq_eval hW, hw, eval_ofT, hs] at h4
  have h5 : eval₂ (Int.castRingHom (ℤ[T;T⁻¹] ⧸ I)) x w = φ w := by
    have h6 := map_eval_int φ sqrtT w
    change φ _ = eval₂ _ x w at h6
    rw [← h6]
    congr 1
    exact eval_sqrtT w
  rw [h5] at h4
  exact Ideal.Quotient.eq_zero_iff_mem.1 (by rw [map_sub, map_one]; exact sub_eq_zero.2 h4)

/-- **`V_L(e^{πi/3})` is in `1 + 2ℤ[e^{πi/3}]`** for a closed braid with an odd number of components, so for every knot. -/
theorem jones_sixth_root {s : Rˣ} (hs : (s : R) ^ 4 - (s : R) ^ 2 + 1 = 0) {V : BraidClosure → R} (hV : IsJones s V) {c : BraidClosure}
    (hc : Odd (components c)) : ∃ a b : ℤ, V c = 1 + 2 * (a + b * (s : R) ^ 2) := by
  obtain ⟨U, hU⟩ := exists_isJones_laurent
  obtain ⟨w, hw⟩ := (jones_eq_ofT hU c).1 hc
  obtain ⟨g, k, hgk⟩ := Ideal.mem_span_pair.1 (jones_mem_ideal hU hc hw)
  have hx : ((s ^ 2 : Rˣ) : R) ^ 2 - (s ^ 2 : Rˣ) + 1 = 0 := by rw [Units.val_pow_eq_pow_val]; linear_combination hs
  obtain ⟨a, b, hab⟩ := eval_eisenstein hx g
  refine ⟨a, b, ?_⟩
  have h := congrArg (eval₂ (Int.castRingHom R) (s ^ 2)) hgk
  simp only [map_add, map_mul, map_sub, map_pow, map_one, map_ofNat, eval₂_T, zpow_one, hx, mul_zero, add_zero, hab] at h
  rw [hU.eq_eval hV, hw, eval_ofT]
  rw [Units.val_pow_eq_pow_val] at h
  linear_combination -h

/-- The value of the Hopf link: with an even number of components there is a power of `√t`. -/
theorem jones_hopf_sixth_root {s : Rˣ} (hs : (s : R) ^ 4 - (s : R) ^ 2 + 1 = 0) {V : BraidClosure → R} (hV : IsJones s V) :
    V (close ⟨1, σ 0 * σ 0⟩) = -(s : R) ^ 3 := by
  have h1 := hV.skein 1 (σ 0) 1 0
  have h2 := hV.stab 0 1
  have h3 : close ⟨1, σ 0⟩ = QOU.LinkCarrier.unknot := by
    have := Quot.sound (MarkovStep.stabPos 0 1)
    rwa [_root_.map_one, one_mul] at this
  rw [_root_.map_one] at h2
  rw [mul_one, mul_one, mul_one, mul_inv_cancel, h2, h3, show close ⟨0, 1⟩ = QOU.LinkCarrier.unknot from rfl, hV.unknot] at h1
  simp only [Units.val_pow_eq_pow_val] at h1
  linear_combination (s : R) ^ 2 * h1 - (s : R) * hs
    - (((s : R) * ↑s⁻¹ + 1) * V (close ⟨1, σ 0 * σ 0⟩) + (s : R) ^ 3 + s) * Units.mul_inv s

end QOU.LinkCarrier
