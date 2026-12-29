import CompactQuantumMetrics.HaarIntegralExistence
import CompactQuantumMetrics.OqSU2ObservableUniverse
import Mathlib.NumberTheory.Padics.RingHoms

/-!
# The Haar integral over every commutative ring, and the `p`-adic model

Let `R` be a commutative ring, `q ∈ Rˣ`, and `[k+1] = 1 + q² + ⋯ + q^{2k}`.

* `exists_haar_iff_units`: `O_q(SU(2))` over `R` has a normalised two-sided integral exactly when
  every `[k+1]` is a unit of `R`.
* `not_haar_of_finite`: if `R` has a ring homomorphism to a finite nonzero ring, there is none, for
  any `q`. This covers `ℤ`, `ℤ_p` and every finite field.
* `exists_haar_iff_char_zero`: over a field of characteristic zero there is one exactly when
  `q² = 1` or `q` is not a root of unity.
* `valuation_haar`, `moments_unbounded`: over `ℚ_p`, for `q` not a root of unity, the values
  `h(ζ^k)` are bounded exactly when `v(q) ≠ 0`.

The first item. An integral `g` with `g(1)` a unit is killed by the field `X₊`, and this gives
`[k+1][k+2] g(ζ^{k+1}) = −q [k+1]² g(ζ^k)` up to a power of `q`. If `[k+1]` and `g(ζ^k)` are units,
then the left side is a unit, so each of its factors is one. No division takes place, and zero
divisors do no harm.
-/

set_option autoImplicit false

open DualQuasiBialgebra QOU.Core.FunctorialModels

namespace QOU.AlgebraicSubstrate.PAdicUniverse

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2 QOU.AlgebraicSubstrate.OqSU2.Transmutation
open QOU.AlgebraicSubstrate.OqSU2.HaarRootOfUnity QOU.AlgebraicSubstrate.OqSU2.HaarQuantumIntegers
open QOU.AlgebraicSubstrate.HaarIntegral QOU.FluidDynamics.HaarCoproductInvariance
open QOU.FluidDynamics.HaarFieldInvarianceFull
open MathlibExt.CosemisimpleIntegral

section Ring

variable {R : Type*} [CommRing R] (q : Rˣ)

/-- If a functional with `g(1)` a unit is killed by `X₊`, every quantum integer is a unit, and so
is every value `g(ζ^k)`. -/
theorem units_of_fieldPlus (g : OqSU2 R q →ₗ[R] R) (h1 : IsUnit (g 1))
    (hp : ∀ x, g (fieldPlus q x) = 0) (n : ℕ) : IsUnit (qSqNum q n) ∧ IsUnit (g (zetaB q ^ n)) := by
  induction n with
  | zero =>
    refine ⟨?_, by rwa [pow_zero]⟩
    rw [qSqNum_eq_jk, jk_one]; exact isUnit_one
  | succ k ih =>
    have h := lap_recursion q g hp k
    have hj : IsUnit (jk (((q⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R)) (k + 1)) := by
      rw [jk_inv_eq, ← qSqNum_eq_jk]
      exact (((q⁻¹).isUnit.mul (q⁻¹).isUnit).pow k).mul ih.1
    have hA := (hj.mul (q.isUnit.mul ih.1)).mul ih.2
    have hB := (IsUnit.neg hA)
    rw [neg_eq_of_add_eq_zero_right h] at hB
    exact ⟨isUnit_of_mul_isUnit_right (isUnit_of_mul_isUnit_left hB), isUnit_of_mul_isUnit_right hB⟩

/-- A right invariant functional is killed by `X₊`. -/
theorem fieldPlus_of_ro (g : OqSU2 R q →ₗ[R] R) (H : ∀ x, ro g x = g x • 1) (x : OqSU2 R q) :
    g (fieldPlus q x) = 0 := by
  show g (leftInvOp q (triFun q 0 1 0) x) = 0
  rw [pair_leftInvOp, ← ro_eq, H, map_smul, triFun_one, smul_zero]

/-- **The criterion over every commutative ring.** -/
theorem exists_haar_iff_units :
    (∃ h : OqSU2 R q →ₗ[R] R, IsIntegral₂ h ∧ h 1 = 1) ↔ ∀ k, IsUnit (qSqNum q k) :=
  ⟨fun ⟨h, hi, h1⟩ k => (units_of_fieldPlus q h (by rw [h1]; exact isUnit_one)
    (fieldPlus_of_ro q h hi.2) k).1,
  fun hu => ⟨_, isIntegral₂_haarState_of_units q hu, haarState_one q⟩⟩

theorem map_qSqNum {S : Type*} [CommRing S] (f : R →+* S) (k : ℕ) :
    f (qSqNum q k) = qSqNum (Units.map (f : R →* S) q) k := by
  simp [qSqNum]

end Ring

/-- In a finite nonzero ring some quantum integer is zero, for every unit `q`. -/
theorem exists_qSqNum_zero_of_finite {S : Type*} [CommRing S] [Finite S] (q : Sˣ) :
    ∃ N, qSqNum q N = 0 := by
  obtain ⟨d, hd, e⟩ := isOfFinOrder_iff_pow_eq_one.1 (isOfFinOrder_of_finite q)
  obtain ⟨c, hc, ec⟩ : ∃ c : ℕ, 0 < c ∧ (c : S) = 0 :=
    ⟨ringChar S, Nat.pos_of_ne_zero (CharP.ringChar_ne_zero_of_finite S), ringChar.Nat.cast_ringChar⟩
  have e' : (q : S) ^ d = 1 := by rw [← Units.val_pow_eq_pow_val, e, Units.val_one]
  refine ⟨d * c - 1, ?_⟩
  have hs : ∀ c : ℕ, ∑ i ∈ Finset.range (d * c), (q : S) ^ (2 * i) =
      (c : S) * ∑ i ∈ Finset.range d, (q : S) ^ (2 * i) := by
    intro c
    induction c with
    | zero => simp
    | succ c ih =>
      rw [Nat.mul_succ, Finset.sum_range_add, ih, Nat.cast_succ, add_mul, _root_.one_mul]
      congr 1
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [show 2 * (d * c + i) = d * (2 * c) + 2 * i by ring, pow_add, pow_mul, e', one_pow, _root_.one_mul]
  rw [qSqNum, Nat.sub_add_cancel (Nat.mul_pos hd hc), hs, ec, zero_mul]

/-- A ring with a homomorphism to a finite nonzero ring has no normalised integral. -/
theorem not_haar_of_finite {R S : Type*} [CommRing R] [CommRing S] [Finite S] [Nontrivial S]
    (f : R →+* S) (q : Rˣ) : ¬ ∃ h : OqSU2 R q →ₗ[R] R, IsIntegral₂ h ∧ h 1 = 1 := by
  rw [exists_haar_iff_units]
  intro hu
  obtain ⟨N, hN⟩ := exists_qSqNum_zero_of_finite (Units.map (f : R →* S) q)
  have := (hu N).map f
  rw [map_qSqNum, hN] at this
  exact not_isUnit_zero this

section CharZero

variable {K : Type*} [CommRing K] (hK : IsField K)
include hK

theorem isUnit_of_ne {x : K} (h : x ≠ 0) : IsUnit x := by
  obtain ⟨b, hb⟩ := hK.mul_inv_cancel h
  exact isUnit_iff_exists_inv.2 ⟨b, hb⟩

theorem units_of_not_root {q : Kˣ} (h : ∀ n : ℕ, 0 < n → (q : K) ^ n ≠ 1) (n : ℕ) (hn : 0 < n) :
    IsUnit ((q : K) ^ n - 1) := isUnit_of_ne hK (sub_ne_zero.2 (h n hn))

/-- The criterion over a field of characteristic zero. -/
theorem exists_haar_iff_char_zero [IsDomain K] [CharZero K] (q : Kˣ) :
    (∃ h : OqSU2 K q →ₗ[K] K, IsIntegral₂ h ∧ h 1 = 1) ↔
      ((q : K) ^ 2 = 1 ∨ ∀ n : ℕ, 0 < n → (q : K) ^ n ≠ 1) := by
  rw [exists_haar_iff_units]
  constructor
  · intro hu
    by_contra hx
    push_neg at hx
    obtain ⟨h2, n, hn, e⟩ := hx
    have h0 := qSqNum_eq_zero_of_root q (N := n - 1)
      (by rw [Nat.sub_add_cancel hn, mul_comm, pow_mul, e, one_pow]) h2
    exact (hu (n - 1)).ne_zero h0
  · rintro (h | h) k
    · refine isUnit_of_ne hK ?_
      have : qSqNum q k = ((k + 1 : ℕ) : K) := by simp [qSqNum, pow_mul, h]
      rw [this]
      exact Nat.cast_ne_zero.2 (Nat.succ_ne_zero k)
    · exact qSqNum_isUnit_of_not_root q (units_of_not_root hK h) k

end CharZero

section Padic

variable (p : ℕ) [Fact p.Prime]

theorem coe_sum (n : ℕ) (y : ℤ_[p]) : ((∑ i ∈ Finset.range n, y ^ (2 * i) : ℤ_[p]) : ℚ_[p]) =
    ∑ i ∈ Finset.range n, (y : ℚ_[p]) ^ (2 * i) := by
  have h := map_sum (PadicInt.Coe.ringHom (p := p)) (fun i => y ^ (2 * i)) (Finset.range n)
  refine h.trans (Finset.sum_congr rfl fun i _ => ?_)
  exact map_pow (PadicInt.Coe.ringHom (p := p)) y _

theorem valuation_unit (u : ℤ_[p]ˣ) : ((u : ℤ_[p]) : ℚ_[p]).valuation = 0 := by
  have h := PadicInt.valuation_mul (p := p) u.ne_zero (u⁻¹).ne_zero
  rw [Units.mul_inv, PadicInt.valuation_one] at h
  rw [PadicInt.valuation_coe]
  omega

/-- An element of `ℚ_p` of valuation `≥ 0` lies in `ℤ_p`. -/
theorem exists_int {x : ℚ_[p]} (h : 0 ≤ x.valuation) : ∃ y : ℤ_[p], (y : ℚ_[p]) = x :=
  ⟨⟨x, (Padic.norm_le_one_iff_val_nonneg x).2 h⟩, rfl⟩

/-- For `v(q) > 0` every quantum integer has valuation `0`. -/
theorem valuation_qSqNum (q : ℚ_[p]ˣ) (h : 0 < (q : ℚ_[p]).valuation) (k : ℕ) :
    (qSqNum q k).valuation = 0 := by
  obtain ⟨y, hy⟩ := exists_int p h.le
  have hn : y ∈ IsLocalRing.maximalIdeal ℤ_[p] := by
    rw [IsLocalRing.mem_maximalIdeal]
    rintro ⟨u, rfl⟩
    rw [← hy, valuation_unit] at h
    exact lt_irrefl _ h
  let t := ∑ i ∈ Finset.range k, y ^ (2 * i)
  have hu : IsUnit (y * (y * t) + 1) := by
    by_contra hc
    have h1 := (IsLocalRing.maximalIdeal ℤ_[p]).sub_mem ((IsLocalRing.mem_maximalIdeal _).2 hc)
      (Ideal.mul_mem_right (y * t) _ hn)
    rw [add_sub_cancel_left] at h1
    exact (IsLocalRing.mem_maximalIdeal _).1 h1 isUnit_one
  have e : qSqNum q k = ((y * (y * t) + 1 : ℤ_[p]) : ℚ_[p]) := by
    rw [qSqNum, Finset.sum_range_succ', ← hy]
    push_cast
    rw [show (t : ℚ_[p]) = _ from coe_sum p k y, pow_zero, Finset.mul_sum, Finset.mul_sum]
    congr 1
    exact Finset.sum_congr rfl fun i _ => by ring
  obtain ⟨u, hu⟩ := hu
  rw [e, ← hu, valuation_unit]

theorem valuation_moment (q : ℚ_[p]ˣ) (k : ℕ) (hk : qSqNum q k ≠ 0) :
    (haarState q (zetaB q ^ k)).valuation = k * (q : ℚ_[p]).valuation - (qSqNum q k).valuation := by
  rw [haarState_zetaB_pow, haarMoment, Ring.inverse_eq_inv', neg_pow, mul_assoc]
  have h1 : ((-1 : ℚ_[p]) ^ k).valuation = 0 := by
    rw [Padic.valuation_pow]
    have := valuation_unit p (-1)
    push_cast at this
    rw [this, mul_zero]
  rw [Padic.valuation_mul (pow_ne_zero _ (neg_ne_zero.2 one_ne_zero))
    (mul_ne_zero (pow_ne_zero _ q.ne_zero) (inv_ne_zero hk)), h1, zero_add,
    Padic.valuation_mul (pow_ne_zero _ q.ne_zero) (inv_ne_zero hk), Padic.valuation_pow, Padic.valuation_inv]
  ring

/-- `q` with `v(q) ≠ 0` is not a root of unity. -/
theorem not_root_of_valuation (q : ℚ_[p]ˣ) (h : (q : ℚ_[p]).valuation ≠ 0) (n : ℕ) (hn : 0 < n) :
    (q : ℚ_[p]) ^ n ≠ 1 := fun e => by
  have := congrArg Padic.valuation e
  rw [Padic.valuation_pow, Padic.valuation_one] at this
  rcases mul_eq_zero.1 this with h1 | h1
  · exact hn.ne' (by exact_mod_cast h1)
  · exact h h1

/-- For `v(q) ≠ 0` the values of the Haar integral are `v(h(ζ^k)) = k |v(q)|`. -/
theorem valuation_haar (q : ℚ_[p]ˣ) (h : (q : ℚ_[p]).valuation ≠ 0) (k : ℕ) :
    (haarState q (zetaB q ^ k)).valuation = k * |(q : ℚ_[p]).valuation| := by
  have h0 : qSqNum q k ≠ 0 := (qSqNum_isUnit_of_not_root q
    (units_of_not_root (Field.toIsField _) (not_root_of_valuation p q h)) k).ne_zero
  rw [valuation_moment p q k h0]
  rcases lt_or_gt_of_ne h with h1 | h1
  · have hi : 0 < ((q⁻¹ : ℚ_[p]ˣ) : ℚ_[p]).valuation := by
      rw [Units.val_inv_eq_inv_val, Padic.valuation_inv]; omega
    have e := congrArg Padic.valuation (jk_inv_eq q k)
    have e1 := valuation_qSqNum p q⁻¹ hi k
    have hi0 : ((q⁻¹ : ℚ_[p]ˣ) : ℚ_[p]) ≠ 0 := (q⁻¹).ne_zero
    rw [qSqNum_eq_jk] at e1
    rw [e1, ← qSqNum_eq_jk, Padic.valuation_mul (pow_ne_zero _ (mul_ne_zero hi0 hi0)) h0,
      Padic.valuation_pow, Padic.valuation_mul hi0 hi0, Units.val_inv_eq_inv_val,
      Padic.valuation_inv] at e
    rw [abs_of_neg h1]
    linarith
  · rw [valuation_qSqNum p q h1, abs_of_pos h1, sub_zero]

/-- For `v(q) = 0`, `q` not a root of unity, the values have arbitrarily large denominators. -/
theorem moments_unbounded (q : ℚ_[p]ˣ) (h : (q : ℚ_[p]).valuation = 0)
    (hq : ∀ n : ℕ, 0 < n → (q : ℚ_[p]) ^ n ≠ 1) (n : ℕ) :
    ∃ k, (haarState q (zetaB q ^ k)).valuation ≤ -n := by
  obtain ⟨y, hy⟩ := exists_int p h.ge
  obtain ⟨z, hz⟩ := exists_int p (x := ((q⁻¹ : ℚ_[p]ˣ) : ℚ_[p]))
    (by rw [Units.val_inv_eq_inv_val, Padic.valuation_inv, h, neg_zero])
  have hyz : y * z = 1 := by
    apply Subtype.ext
    push_cast
    rw [hy, hz, Units.mul_inv]
  let u : ℤ_[p]ˣ := ⟨y, z, hyz, by rw [mul_comm, hyz]⟩
  haveI : NeZero (p ^ n) := ⟨pow_ne_zero _ (Fact.out : p.Prime).ne_zero⟩
  obtain ⟨N, hN⟩ := exists_qSqNum_zero_of_finite
    (Units.map (PadicInt.toZModPow (p := p) n : ℤ_[p] →* ZMod (p ^ n)) u)
  have e : ((qSqNum u N : ℤ_[p]) : ℚ_[p]) = qSqNum q N := by
    simp only [qSqNum, ← hy]
    exact coe_sum p (N + 1) y
  have h0 : qSqNum q N ≠ 0 :=
    (qSqNum_isUnit_of_not_root q (units_of_not_root (Field.toIsField _) hq) N).ne_zero
  have h0' : qSqNum u N ≠ 0 := fun h => h0 (by rw [← e, h]; rfl)
  rw [← map_qSqNum, ← RingHom.mem_ker, PadicInt.ker_toZModPow,
    PadicInt.mem_span_pow_iff_le_valuation _ h0'] at hN
  refine ⟨N, ?_⟩
  rw [valuation_moment p q N h0, h, mul_zero, zero_sub, ← e, PadicInt.valuation_coe]
  omega

end Padic

/-- **Every statement of the example on the `p`-adic model.** Write `[k+1] = 1 + q² + ⋯ + q^{2k}`.

1. Over every commutative ring `R`, for every `q ∈ Rˣ`: `O_q(SU(2))` has a normalised two-sided
   invariant functional exactly when every `[k+1]` is a unit of `R`.
2. If `R` has a homomorphism to a finite nonzero ring, there is none, for any `q`; so there is none
   over `ℤ_p`.
3. Over a field of characteristic zero there is one exactly when `q² = 1` or `q` is not a root of
   unity, and `O_q(SU(2))` is a direct sum of simple subcoalgebras in the same cases.
4. If `s ∈ ℚ_pˣ` is not a root of unity, the comodules of `O_q(SU(2))`, `q = s²`, form an observable
   universe with the Haar state as Haar integral, the comodule `ℚ_p²` as fundamental object and the
   twist `s³`. Every `s` with `v(s) ≠ 0` is such an element, for instance `s = p`.
5. For `v(q) ≠ 0` the Haar state `h` satisfies `v(h(ζ^k)) = k |v(q)|`.
6. For `v(q) = 0`, `q` not a root of unity, `v(h(ζ^k))` is not bounded below. -/
theorem p_adic_every_item :
    (∀ (R : Type*) [CommRing R] (q : Rˣ),
      (∃ h : OqSU2 R q →ₗ[R] R, IsIntegral₂ h ∧ h 1 = 1) ↔ ∀ k, IsUnit (qSqNum q k)) ∧
    ((∀ (R S : Type*) [CommRing R] [CommRing S] [Finite S] [Nontrivial S], (R →+* S) → ∀ q : Rˣ,
      ¬ ∃ h : OqSU2 R q →ₗ[R] R, IsIntegral₂ h ∧ h 1 = 1) ∧
     ∀ (p : ℕ) [Fact p.Prime] (q : ℤ_[p]ˣ),
      ¬ ∃ h : OqSU2 ℤ_[p] q →ₗ[ℤ_[p]] ℤ_[p], IsIntegral₂ h ∧ h 1 = 1) ∧
    (∀ (K : Type*) [CommRing K] [IsDomain K] [CharZero K], IsField K → ∀ q : Kˣ,
      ((∃ h : OqSU2 K q →ₗ[K] K, IsIntegral₂ h ∧ h 1 = 1) ↔
        ((q : K) ^ 2 = 1 ∨ ∀ n : ℕ, 0 < n → (q : K) ^ n ≠ 1)) ∧
      (IsCosemisimple K (OqSU2 K q) ↔
        ((q : K) ^ 2 = 1 ∨ ∀ n : ℕ, 0 < n → (q : K) ^ n ≠ 1))) ∧
    (∀ (p : ℕ) [Fact p.Prime],
      (∀ s : ℚ_[p]ˣ, (∀ n : ℕ, 0 < n → (s : ℚ_[p]) ^ n ≠ 1) →
        ∃ hq : ∀ n : ℕ, 0 < n → IsUnit (((s ^ 2 : ℚ_[p]ˣ) : ℚ_[p]) ^ n - 1),
          (qouModel hq).toQUModel = quModel (isHaar_haarState hq) ∧
            (qouModel hq).fundamentalSource = vObj s ∧ (qouModel hq).exteriorSquareProj = capC s ∧
            (qouModel hq).twistScalar = (s : ℚ_[p]) ^ 3) ∧
      (∀ s : ℚ_[p]ˣ, (s : ℚ_[p]).valuation ≠ 0 → ∀ n : ℕ, 0 < n → (s : ℚ_[p]) ^ n ≠ 1) ∧
      ∃ s : ℚ_[p]ˣ, (s : ℚ_[p]) = p ∧ (s : ℚ_[p]).valuation = 1) ∧
    (∀ (p : ℕ) [Fact p.Prime] (q : ℚ_[p]ˣ), (q : ℚ_[p]).valuation ≠ 0 → ∀ k : ℕ,
      (haarState q (zetaB q ^ k)).valuation = k * |(q : ℚ_[p]).valuation|) ∧
    ∀ (p : ℕ) [Fact p.Prime] (q : ℚ_[p]ˣ), (q : ℚ_[p]).valuation = 0 →
      (∀ n : ℕ, 0 < n → (q : ℚ_[p]) ^ n ≠ 1) → ∀ n : ℕ,
        ∃ k, (haarState q (zetaB q ^ k)).valuation ≤ -n := by
  refine ⟨fun R _ q => exists_haar_iff_units q,
    ⟨fun R S _ _ _ _ f q => not_haar_of_finite f q,
      fun p _ q => not_haar_of_finite (PadicInt.toZMod (p := p)) q⟩,
    fun K _ _ _ hK q => ⟨exists_haar_iff_char_zero hK q,
      (cosemisimple_iff hK).symm.trans (exists_haar_iff_char_zero hK q)⟩,
    fun p _ => ⟨fun s hs => ?_, not_root_of_valuation p,
      ⟨Units.mk0 (p : ℚ_[p]) (Nat.cast_ne_zero.2 (Fact.out : p.Prime).ne_zero), rfl,
        Padic.valuation_p⟩⟩,
    fun p _ q h k => valuation_haar p q h k, fun p _ q h hq n => moments_unbounded p q h hq n⟩
  have h2 : ∀ n : ℕ, 0 < n → ((s ^ 2 : ℚ_[p]ˣ) : ℚ_[p]) ^ n ≠ 1 := fun n hn => by
    rw [Units.val_pow_eq_pow_val, ← pow_mul]
    exact hs (2 * n) (by omega)
  exact ⟨units_of_not_root (Field.toIsField _) h2, rfl, rfl, rfl, rfl⟩

end QOU.AlgebraicSubstrate.PAdicUniverse
