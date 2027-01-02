import Mathlib.RingTheory.Localization.Defs
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.NumberTheory.Cyclotomic.PrimitiveRoots
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Which divisions by `q`-integers a construction forces

* `not_isUnit_qNum_succ`: after inverting `q - q⁻¹` and `[1], …, [N]`, the `q`-integer `[N + 1]` is still not a unit. So a scalar made
  with these divisions is never a unit divided by a multiple of `[N + 1]` (`no_unit_over`).
* `dvd_of_lowering`: a map that commutes with the lowering operator multiplies the top vector by a multiple of `[t]`.
* `inv_mul_succ`: `1/([n][n+1])` is a difference of two neighbouring terms.
* `sum_boundary`: a telescoping sum of boundaries leaves the last pair.
-/

namespace MathlibExt.SplittingOrder

open LaurentPolynomial Finset

/-- The `q`-integer `[n] = q^(n-1) + q^(n-3) + ⋯ + q^(1-n)` at a unit `q`. -/
def qNum {A : Type*} [CommRing A] (q : Aˣ) (n : ℕ) : A :=
  ∑ i ∈ range n, ((q ^ ((n : ℤ) - 1 - 2 * i) : Aˣ) : A)

theorem qNum_mul {A : Type*} [CommRing A] (q : Aˣ) (n : ℕ) :
    qNum q n * ((q : A) - (q⁻¹ : Aˣ)) = (q ^ (n : ℤ) : Aˣ) - (q ^ (-(n : ℤ)) : Aˣ) := by
  have key : ∀ m ≤ n, (∑ i ∈ range m, ((q ^ ((n : ℤ) - 1 - 2 * i) : Aˣ) : A)) * ((q : A) - (q⁻¹ : Aˣ))
      = (q ^ (n : ℤ) : Aˣ) - (q ^ ((n : ℤ) - 2 * m) : Aˣ) := by
    intro m
    induction m with
    | zero => intro _; simp
    | succ m ih =>
      intro h
      rw [sum_range_succ, add_mul, ih (by omega), mul_sub, ← Units.val_mul, ← Units.val_mul]
      have e1 : q ^ ((n : ℤ) - 1 - 2 * m) * q = q ^ ((n : ℤ) - 2 * m) := by
        rw [← zpow_add_one]; congr 1; ring
      have e2 : q ^ ((n : ℤ) - 1 - 2 * m) * q⁻¹ = q ^ ((n : ℤ) - 2 * ((m + 1 : ℕ) : ℤ)) := by
        rw [← zpow_sub_one]; congr 1; push_cast; ring
      rw [e1, e2]; ring
  have := key n le_rfl
  rw [show (n : ℤ) - 2 * n = -n by ring] at this
  exact this

theorem map_qNum {A B : Type*} [CommRing A] [CommRing B] (f : A →+* B) (q : Aˣ) (n : ℕ) :
    f (qNum q n) = qNum (Units.map (f : A →* B) q) n := by
  simp only [qNum, map_sum, ← map_zpow, Units.coe_map, MonoidHom.coe_ofClass]

/-- The unit `q` of the ring of Laurent polynomials. -/
noncomputable def qL : (LaurentPolynomial ℤ)ˣ :=
  ⟨T 1, T (-1), by rw [← T_add]; simp, by rw [← T_add]; simp⟩

/-- The divisions by `q - q⁻¹` and `[1], …, [N]`. -/
noncomputable def divs (N : ℕ) : Submonoid (LaurentPolynomial ℤ) :=
  Submonoid.closure (insert ((qL : LaurentPolynomial ℤ) - (qL⁻¹ : (LaurentPolynomial ℤ)ˣ)) {x | ∃ j, 1 ≤ j ∧ j ≤ N ∧ x = qNum qL j})

/-- A nonzero ring with a unit at which `[N+1]` vanishes and `q - q⁻¹`, `[1], …, [N]` are units. -/
theorem exists_point (N : ℕ) (hN : 1 ≤ N) : ∃ (K : Type) (_ : CommRing K) (_ : Nontrivial K) (z : Kˣ), qNum z (N + 1) = 0 ∧
    IsUnit ((z : K) - (z⁻¹ : Kˣ)) ∧ ∀ j, 1 ≤ j → j ≤ N → IsUnit (qNum z j) := by
  obtain ⟨n, hn⟩ : ∃ n, n = 2 * (N + 1) := ⟨_, rfl⟩
  have h0 : n ≠ 0 := by omega
  have : NeZero n := ⟨h0⟩
  have : NeZero ((n : ℕ) : ℚ) := ⟨Nat.cast_ne_zero.2 h0⟩
  obtain ⟨ζ, hz⟩ : ∃ ζ : CyclotomicField n ℚ, IsPrimitiveRoot ζ n :=
    (CyclotomicField.isCyclotomicExtension n ℚ).exists_isPrimitiveRoot (Set.mem_singleton n) h0
  obtain ⟨z, hzv⟩ := hz.isUnit (NeZero.ne n)
  have hzu : IsPrimitiveRoot z n := IsPrimitiveRoot.coe_units_iff.1 (hzv ▸ hz)
  have ne : ∀ j : ℕ, 1 ≤ j → j ≤ N → ((z ^ (j : ℤ) : (CyclotomicField n ℚ)ˣ) : CyclotomicField n ℚ) - (z ^ (-(j : ℤ)) : (CyclotomicField n ℚ)ˣ) ≠ 0 := by
    intro j h1 h2 h
    have h3 : z ^ (j : ℤ) = z ^ (-(j : ℤ)) := Units.ext (sub_eq_zero.1 h)
    have h4 : z ^ (2 * j) = 1 := by
      have : z ^ ((j : ℤ) + j) = 1 := by rw [zpow_add]; nth_rw 1 [h3]; rw [← zpow_add]; simp
      rw [← zpow_natCast]; rw [← this]; congr 1; push_cast; ring
    have := Nat.le_of_dvd (by omega) (hzu.dvd_of_pow_eq_one _ h4)
    omega
  have h1 : (z : CyclotomicField n ℚ) - (z⁻¹ : (CyclotomicField n ℚ)ˣ) ≠ 0 := by simpa using ne 1 le_rfl hN
  refine ⟨CyclotomicField n ℚ, inferInstance, inferInstance, z, ?_, isUnit_iff_ne_zero.2 h1, fun j a b => isUnit_iff_ne_zero.2 fun h => ne j a b ?_⟩
  · have h2 : z ^ ((N + 1 : ℕ) : ℤ) = z ^ (-((N + 1 : ℕ) : ℤ)) := by
      have : z ^ (((N + 1 : ℕ) : ℤ) + ((N + 1 : ℕ) : ℤ)) = 1 := by
        rw [← Nat.cast_add, zpow_natCast, ← two_mul, ← hn]; exact hzu.pow_eq_one
      rw [zpow_add] at this; rw [zpow_neg]; exact eq_inv_of_mul_eq_one_left this
    have := qNum_mul z (N + 1)
    rw [h2, sub_self] at this
    exact (mul_eq_zero.1 this).resolve_right h1
  · rw [← qNum_mul, h, zero_mul]

/-- **`[N + 1]` is not invertible after the divisions by `q - q⁻¹` and `[1], …, [N]`.** -/
theorem not_isUnit_qNum_succ (N : ℕ) (hN : 1 ≤ N) (A : Type*) [CommRing A] [Algebra (LaurentPolynomial ℤ) A]
    [IsLocalization (divs N) A] : ¬ IsUnit (algebraMap (LaurentPolynomial ℤ) A (qNum qL (N + 1))) := by
  obtain ⟨K, _, _, z, h0, h1, h2⟩ := exists_point N hN
  let φ : LaurentPolynomial ℤ →+* K := eval₂ (Int.castRingHom K) z
  have hq : Units.map (φ : LaurentPolynomial ℤ →* K) qL = z := by
    ext; simp [φ, qL]
  have hx1 : IsUnit (φ ((qL : LaurentPolynomial ℤ) - (qL⁻¹ : (LaurentPolynomial ℤ)ˣ))) := by
    have e1 : φ (qL : LaurentPolynomial ℤ) = z := by rw [← hq]; rfl
    have e2 : φ ((qL⁻¹ : (LaurentPolynomial ℤ)ˣ) : LaurentPolynomial ℤ) = (z⁻¹ : Kˣ) := by rw [← hq, ← map_inv]; rfl
    rw [map_sub, e1, e2]; exact h1
  have hx2 : ∀ j, 1 ≤ j → j ≤ N → IsUnit (φ (qNum qL j)) := by
    intro j a b
    rw [map_qNum, hq]; exact h2 j a b
  have hφ : ∀ y : divs N, IsUnit (φ y) := by
    have hle : divs N ≤ (IsUnit.submonoid K).comap (φ : LaurentPolynomial ℤ →* K) := by
      refine Submonoid.closure_le.2 ?_
      rintro x (rfl | ⟨j, a, b, rfl⟩)
      · exact hx1
      · exact hx2 j a b
    exact fun y => hle y.2
  intro h
  have h' := h.map (IsLocalization.lift hφ : A →+* K)
  rw [IsLocalization.lift_eq, map_qNum, hq, h0] at h'
  exact not_isUnit_zero h'

/-- No scalar made with these divisions is a unit divided by a multiple of `[N + 1]`. -/
theorem no_unit_over (N : ℕ) (hN : 1 ≤ N) (A : Type*) [CommRing A] [Algebra (LaurentPolynomial ℤ) A]
    [IsLocalization (divs N) A] (a m : A) (u : Aˣ) : m * algebraMap (LaurentPolynomial ℤ) A (qNum qL (N + 1)) * a ≠ u := by
  intro h
  exact not_isUnit_qNum_succ N hN A (isUnit_of_dvd_unit ⟨m * a, by rw [← h]; ring⟩ u.isUnit)

/-- **The division of one step.** `M` is degree `t`, `L` is degree `t - 1` times the strand, `F` the lowering operators. The vector `x` is the
top vector of `M`, and `F x = [t] y`. A map `f` that commutes with `F` sends `x` to `c n`, and `F n = b + u n'`, where `p` reads the
coefficient of `n'`. Then `c` is a multiple of `[t]`. -/
theorem dvd_of_lowering {k M L : Type*} [CommRing k] [AddCommGroup M] [Module k M] [AddCommGroup L] [Module k L]
    (FM : M →ₗ[k] M) (FL : L →ₗ[k] L) (f : M →ₗ[k] L) (hf : ∀ v, f (FM v) = FL (f v)) (p : L →ₗ[k] k)
    {t c : k} {u : kˣ} {x y : M} {n b n' : L} (hx : FM x = t • y) (hfx : f x = c • n) (hn : FL n = b + (u : k) • n')
    (hb : p b = 0) (hn' : p n' = 1) : t ∣ c := by
  have h := congrArg p (hf x)
  rw [hx, hfx, map_smul, map_smul, map_smul, map_smul, hn, map_add, map_smul, hb, hn', zero_add] at h
  simp only [smul_eq_mul, mul_one] at h
  refine ⟨p (f y) * (u⁻¹ : kˣ), ?_⟩
  rw [← mul_assoc, h, mul_assoc, Units.mul_inv, mul_one]

/-- `1/([n][n+1])` is a difference of two neighbouring terms. Here `a = [n]`, `b = [n+1]`, `w = q^n`, and `b = q⁻¹ a + q^n`; the
letters with `i` are the inverses. -/
theorem inv_mul_succ {R : Type*} [CommRing R] {qi w wi a ai b bi : R} (hw : w * wi = 1) (ha : a * ai = 1) (hb : b * bi = 1)
    (h : b = qi * a + w) : ai * bi = wi * ai - wi * qi * bi := by
  linear_combination (-ai * bi) * hw + wi * ai * hb - wi * qi * bi * ha - wi * ai * bi * h

/-- **The boundary of a telescoping sum.** For an alternating pairing `β`, the terms `-2 β(x n, x (n-1) + x (n+1))` for `n = 2, …, N + 1` add up to
`-2 β(x (N+1), x (N+2))` when `x 1 = 0`. With `x n` the class of `[n]` this is the boundary of the sum of the classes of `1/[n]²`. -/
theorem sum_boundary {G H : Type*} [AddCommGroup G] [AddCommGroup H] (β : G →+ G →+ H) (alt : ∀ a b, β a b = -β b a)
    (x : ℕ → G) (h1 : x 1 = 0) (N : ℕ) :
    ∑ n ∈ range N, (-2 : ℤ) • β (x (n + 2)) (x (n + 1) + x (n + 3)) = (-2 : ℤ) • β (x (N + 1)) (x (N + 2)) := by
  induction N with
  | zero => simp [h1]
  | succ N ih =>
    rw [sum_range_succ, ih, ← smul_add, map_add, alt (x (N + 2)) (x (N + 1))]
    congr 1; abel

end MathlibExt.SplittingOrder
