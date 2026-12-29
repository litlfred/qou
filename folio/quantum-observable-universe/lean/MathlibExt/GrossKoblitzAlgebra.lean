import MathlibExt.MoritaGamma
import MathlibExt.DworkExp
import MathlibExt.Stickelberger.Exponents
import Mathlib.Algebra.Group.ForwardDiff
import Mathlib.RingTheory.Binomial
import Mathlib.NumberTheory.Padics.MahlerBasis
import Mathlib.NumberTheory.GaussSum

/-!
# Algebra for the Gross–Koblitz formula

The algebraic steps of the proof in `QOU.Transcendental.MathlibExt.GrossKoblitz`, with no limits:

* `factorial_mul_gammaZp_neg` : `n! Γ_p(-n) = (-p)^⌊n/p⌋ ⌊n/p⌋!`, from the functional equation of
  Morita's `Γ_p` at the negative integers.
* `gammaDiff` : the finite differences `b_k = Δ^k f(0)` of `f(z) = Γ_p(-a - p z)`, with
  `Γ_p(-a - p m) = Σ_k C(m, k) b_k` (`gammaZp_eq_sum_choose`) and, for `a < p`,
  `b_k = (-p)^k k! c_{a + p k}` with `c_n` the coefficients of `exp(X + X^p / p)` (`gammaDiff_eq`).
* `rising` : rising factorials at `p`-adic integers, and `C(-t, k) b_k = p^k t(t+1)⋯(t+k-1) c_{a+pk}`.
* `IsTeichmuller` : the Teichmüller character of `𝔽_p`, its order `p - 1` and orthogonality.
-/

set_option autoImplicit false
open Finset PadicInt fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]

/-- `Γ_p(x)` modulo `p^k` is `Γ_p(n)` for every natural number `n ≡ x`. -/
theorem toZModPow_gammaZp_of_eq (hp2 : p ≠ 2) {x : ℤ_[p]} {k n : ℕ}
    (h : toZModPow k x = (n : ZMod (p ^ k))) :
    toZModPow k (gammaZp hp2 x) = (gammaNat p n : ZMod (p ^ k)) := by
  have h1 : toZModPow k (gammaZp hp2 (n : ℤ_[p])) = toZModPow k (gammaZp hp2 x) := by
    rw [toZModPow_gammaZp, toZModPow_gammaZp, h, map_natCast]
  rw [← h1, gammaZp_natCast, map_intCast]

theorem gammaZp_zero (hp2 : p ≠ 2) : gammaZp (p := p) hp2 0 = 1 := by
  have := gammaZp_natCast (p := p) hp2 0
  rwa [Nat.cast_zero, gammaNat_zero, Int.cast_one] at this

/-- The functional equation at the negative integers. -/
theorem gammaZp_neg_natCast (hp2 : p ≠ 2) (n : ℕ) :
    gammaZp hp2 (-(n : ℤ_[p]))
      = (if p ∣ n + 1 then -1 else ((n + 1 : ℕ) : ℤ_[p])) * gammaZp hp2 (-((n + 1 : ℕ) : ℤ_[p])) := by
  rw [← ext_of_toZModPow]; intro k
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · haveI : Subsingleton (ZMod (p ^ 0)) := by rw [pow_zero]; infer_instance
    exact Subsingleton.elim _ _
  have hpk : p ∣ p ^ k := dvd_pow_self p hk.ne'
  obtain ⟨N, hN⟩ : ∃ N, N + (n + 1) = p ^ k * (n + 1) :=
    ⟨p ^ k * (n + 1) - (n + 1), Nat.sub_add_cancel (Nat.le_mul_of_pos_left _ (pow_pos hp.out.pos k))⟩
  have hN' : (N : ZMod (p ^ k)) = -((n + 1 : ℕ) : ZMod (p ^ k)) := by
    have := congrArg (fun m : ℕ => (m : ZMod (p ^ k))) hN
    simp only [Nat.cast_add N, Nat.cast_mul, ZMod.natCast_self, zero_mul] at this
    exact eq_neg_of_add_eq_zero_left this
  have hdvd : p ∣ N ↔ p ∣ n + 1 := by
    have h1 : p ∣ N + (n + 1) := hN ▸ hpk.mul_right _
    exact ⟨fun h => (Nat.dvd_add_right h).mp h1, fun h => (Nat.dvd_add_left h).mp h1⟩
  rw [map_mul, toZModPow_gammaZp_of_eq hp2 (x := -((n + 1 : ℕ) : ℤ_[p])) (n := N)
      (by rw [map_neg, map_natCast, hN']),
    toZModPow_gammaZp_of_eq hp2 (x := -(n : ℤ_[p])) (n := N + 1)
      (by rw [map_neg, map_natCast, Nat.cast_succ, hN', Nat.cast_succ]; ring),
    gammaNat_succ, unitPart, Int.cast_mul, Int.cast_neg]
  congr 1
  by_cases h : p ∣ n + 1
  · rw [if_pos h, if_pos (hdvd.mpr h), map_neg, map_one, Int.cast_one]
  · rw [if_neg h, if_neg (mt hdvd.mp h), Int.cast_natCast, hN', neg_neg, map_natCast]

/-- `n! Γ_p(-n) = (-p)^m m!` with `m = ⌊n/p⌋`. -/
theorem factorial_mul_gammaZp_neg (hp2 : p ≠ 2) (n : ℕ) :
    (n.factorial : ℤ_[p]) * gammaZp hp2 (-(n : ℤ_[p]))
      = (-(p : ℤ_[p])) ^ (n / p) * ((n / p).factorial : ℤ_[p]) := by
  induction n with
  | zero => simp [gammaZp_zero]
  | succ n ih =>
    rw [gammaZp_neg_natCast] at ih
    rw [Nat.succ_div, Nat.factorial_succ]
    by_cases h : p ∣ n + 1
    · rw [if_pos h] at ih ⊢
      have h1 : n / p + 1 = (n + 1) / p := by rw [Nat.succ_div, if_pos h]
      have h2 : (((n + 1 : ℕ) : ℤ_[p])) = p * ((n / p + 1 : ℕ) : ℤ_[p]) := by
        rw [h1, ← Nat.cast_mul, Nat.mul_div_cancel' h]
      rw [Nat.factorial_succ, Nat.cast_mul, Nat.cast_mul (n / p + 1), pow_succ]
      linear_combination (-(p : ℤ_[p]) * ((n / p + 1 : ℕ) : ℤ_[p])) * ih
        + (n.factorial : ℤ_[p]) * gammaZp hp2 (-((n + 1 : ℕ) : ℤ_[p])) * h2
    · rw [if_neg h] at ih ⊢
      rw [add_zero, ← ih, Nat.cast_mul]; ring

/-- The finite differences `b_k = Δ^k f(0)` of `f(z) = Γ_p(-a - p z)`; they are the Mahler
coefficients of `f`. -/
noncomputable def gammaDiff (hp2 : p ≠ 2) (a k : ℕ) : ℤ_[p] :=
  Δ_[1]^[k] (fun z : ℤ_[p] => gammaZp hp2 (-(a : ℤ_[p]) - p * z)) 0

/-- `Γ_p(-a - p m) = Σ_k C(m, k) b_k`. -/
theorem gammaZp_eq_sum_choose (hp2 : p ≠ 2) (a m : ℕ) :
    gammaZp hp2 (-((a + p * m : ℕ) : ℤ_[p]))
      = ∑ k ∈ range (m + 1), (m.choose k : ℤ_[p]) * gammaDiff hp2 a k := by
  have h := shift_eq_sum_fwdDiff_iter (1 : ℤ_[p])
    (fun z : ℤ_[p] => gammaZp hp2 (-(a : ℤ_[p]) - p * z)) m 0
  simp only [nsmul_eq_mul, mul_one, zero_add] at h
  refine Eq.trans ?_ h
  congr 1; push_cast; ring

/-- The Mahler coefficients of `z ↦ Γ_p(-a - p z)` are the coefficients of `exp(X + X^p / p)`. -/
theorem gammaDiff_eq (hp2 : p ≠ 2) {a : ℕ} (ha : a < p) (k : ℕ) :
    (gammaDiff hp2 a k : ℚ_[p]) = (-(p : ℚ_[p])) ^ k * k.factorial * (dworkCoeff p (a + p * k) : ℚ) := by
  induction k using Nat.strong_induction_on with
  | _ m ih =>
    have h1 := congrArg ((↑) : ℤ_[p] → ℚ_[p]) (factorial_mul_gammaZp_neg hp2 (a + p * m))
    have h2 := congrArg ((↑) : ℚ → ℚ_[p]) (sum_choose_dworkCoeff ha m)
    have h3 : (((a + p * m).factorial : ℕ) : ℚ_[p]) ≠ 0 :=
      Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
    rw [Nat.add_mul_div_left _ _ hp.out.pos, Nat.div_eq_of_lt ha, zero_add,
      gammaZp_eq_sum_choose, sum_range_succ] at h1
    rw [sum_range_succ] at h2
    push_cast at h1 h2
    have h4 := mul_left_cancel₀ h3 (h2.trans h1.symm)
    have hs : ((∑ k ∈ range m, (m.choose k : ℤ_[p]) * gammaDiff hp2 a k : ℤ_[p]) : ℚ_[p])
        = ∑ k ∈ range m, (m.choose k : ℚ_[p]) * gammaDiff hp2 a k :=
      (map_sum (PadicInt.Coe.ringHom (p := p)) _ _).trans (sum_congr rfl fun k _ => by
        change ((_ * _ : ℤ_[p]) : ℚ_[p]) = _; push_cast; rfl)
    push_cast at h4
    rw [hs] at h4
    rw [sum_congr rfl fun k hk => by rw [← ih k (mem_range.mp hk)], Nat.choose_self, Nat.cast_one,
      one_mul, one_mul] at h4
    exact (add_left_cancel h4).symm

/-- Rising factorials at `p`-adic integers. -/
noncomputable def rising (k : ℕ) (x : ℤ_[p]) : ℚ_[p] := ((ascPochhammer ℤ_[p] k).eval x : ℤ_[p])

theorem rising_zero (x : ℤ_[p]) : rising 0 x = 1 := by simp [rising]

theorem rising_succ (k : ℕ) (x : ℤ_[p]) : rising (k + 1) x = rising k x * ((x : ℚ_[p]) + k) := by
  rw [rising, rising, ascPochhammer_succ_eval]; push_cast; rfl

theorem rising_succ' (k : ℕ) (x : ℤ_[p]) : rising (k + 1) x = (x : ℚ_[p]) * rising k (x + 1) := by
  rw [rising, rising, ascPochhammer_succ_left]; simp

/-- `C(-t, k) b_k = p^k t(t+1)⋯(t+k-1) c_{a + p k}`. -/
theorem choose_neg_mul_gammaDiff (hp2 : p ≠ 2) {a : ℕ} (ha : a < p) (k : ℕ) (t : ℤ_[p]) :
    ((Ring.choose (-t) k * gammaDiff hp2 a k : ℤ_[p]) : ℚ_[p])
      = (p : ℚ_[p]) ^ k * rising k t * (dworkCoeff p (a + p * k) : ℚ) := by
  have h : (k.factorial : ℤ_[p]) * Ring.choose (-t) k = (-1) ^ k * (ascPochhammer ℤ_[p] k).eval t := by
    rw [Ring.choose_neg, Units.smul_def, zsmul_eq_mul, mul_left_comm, Ring.choose,
      ← nsmul_eq_mul (k.factorial)]
    rw [Ring.factorial_nsmul_multichoose_eq_ascPochhammer, Polynomial.ascPochhammer_smeval_eq_eval]
    congr 1
    · rw [Int.negOnePow_def]; simp
    · congr 1; ring
  have h1 := congrArg ((↑) : ℤ_[p] → ℚ_[p]) h
  push_cast at h1
  rw [PadicInt.coe_mul, gammaDiff_eq hp2 ha, neg_pow, rising]
  have h2 : ((-1 : ℚ_[p]) ^ k) * (-1) ^ k = 1 := by rw [← mul_pow]; norm_num
  linear_combination ((-1) ^ k * (p : ℚ_[p]) ^ k * (dworkCoeff p (a + p * k) : ℚ)) * h1
    + ((p : ℚ_[p]) ^ k * ((ascPochhammer ℤ_[p] k).eval t : ℤ_[p]) * (dworkCoeff p (a + p * k) : ℚ)) * h2

theorem padicValNat_factorial_pow (e : ℕ) :
    (p - 1) * padicValNat p (p ^ e).factorial = p ^ e - 1 := by
  rw [sub_one_mul_padicValNat_factorial]
  have := Nat.digits_base_pow_mul (k := e) (m := 1) hp.out.one_lt one_pos
  rw [mul_one] at this
  rw [this, Nat.digits_of_lt p 1 one_ne_zero hp.out.one_lt]; simp

/-- `ω(x)` is congruent to `x` modulo `p`. -/
def IsTeichmuller (ω : MulChar (ZMod p) ℤ_[p]) : Prop := ∀ a : ZMod p, toZModPow 1 (ω a) = ZMod.cast a

theorem IsTeichmuller.orderOf {ω : MulChar (ZMod p) ℤ_[p]} (hω : IsTeichmuller ω) :
    orderOf ω = p - 1 := by
  refine Nat.dvd_antisymm (orderOf_dvd_of_pow_eq_one ?_) ?_
  · have := Stickelberger.mulChar_pow_card_sub_one ω
    rwa [ZMod.card] at this
  obtain ⟨g, hg⟩ := IsCyclic.exists_generator (α := (ZMod p)ˣ)
  have hord : _root_.orderOf g = p - 1 := by
    rw [orderOf_eq_card_of_forall_mem_zpowers hg, Nat.card_units, Nat.card_eq_fintype_card, ZMod.card]
  rw [← hord]
  refine orderOf_dvd_of_pow_eq_one (Units.ext ?_)
  have h1 := congrArg (fun χ : MulChar (ZMod p) ℤ_[p] => toZModPow 1 (χ g)) (pow_orderOf_eq_one ω)
  (try simp only at h1)
  rw [MulChar.pow_apply_coe, map_pow, hω, MulChar.one_apply_coe, map_one] at h1
  haveI : CharP (ZMod (p ^ 1)) p := by rw [pow_one]; infer_instance
  haveI : Nontrivial (ZMod (p ^ 1)) := by rw [pow_one]; infer_instance
  have h2 : ZMod.castHom (dvd_refl p) (ZMod (p ^ 1)) ((g : ZMod p) ^ _root_.orderOf ω)
      = ZMod.castHom (dvd_refl p) (ZMod (p ^ 1)) 1 := by
    rw [map_pow, map_one]; exact h1
  have h3 := (ZMod.castHom (dvd_refl p) (ZMod (p ^ 1))).injective h2
  rw [Units.val_pow_eq_pow_val, h3, Units.val_one]

theorem pow_card_eq_self (ω : MulChar (ZMod p) ℤ_[p]) (x : ZMod p) : ω x ^ p = ω x := by
  rw [← map_pow, ZMod.pow_card]

/-- Orthogonality for the powers of the Teichmüller character. -/
theorem IsTeichmuller.sum_inv_mul_pow {ω : MulChar (ZMod p) ℤ_[p]} (hω : IsTeichmuller ω)
    (a n : ℕ) : ∑ x, (ω ^ a)⁻¹ x * ω x ^ n = if n ≡ a [MOD p - 1] then ((p - 1 : ℕ) : ℤ_[p]) else 0 := by
  have h1 : ∀ x, (ω ^ a)⁻¹ x * ω x ^ n = ((ω ^ a)⁻¹ * ω ^ n) x := fun x => by
    by_cases hx : IsUnit x
    · obtain ⟨u, rfl⟩ := hx
      rw [MulChar.mul_apply, MulChar.pow_apply_coe]
    · rw [MulChar.map_nonunit _ hx, zero_mul, MulChar.map_nonunit _ hx]
  rw [sum_congr rfl fun x _ => h1 x]
  have h2 : (ω ^ a)⁻¹ * ω ^ n = 1 ↔ n ≡ a [MOD p - 1] := by
    rw [inv_mul_eq_one, pow_eq_pow_iff_modEq, hω.orderOf]; exact Nat.ModEq.comm
  split_ifs with h
  · rw [h2.mpr h, MulChar.sum_one_eq_card_units, ZMod.card_units]
  · exact MulChar.sum_eq_zero_of_ne_one (mt h2.mp h)

/-- `ℤ_p` embeds in every domain over it in which `p ≠ 0`. -/
theorem algebraMap_injective_of_ne_zero {K : Type*} [CommRing K] [IsDomain K] [Algebra ℤ_[p] K] (hpK : (p : K) ≠ 0) :
    Function.Injective (algebraMap ℤ_[p] K) := by
  refine (injective_iff_map_eq_zero _).mpr fun x hx => ?_
  by_contra h0
  rw [unitCoeff_spec h0, map_mul, map_pow, map_natCast] at hx
  exact mul_ne_zero ((unitCoeff h0).isUnit.map (algebraMap ℤ_[p] K)).ne_zero (pow_ne_zero _ hpK) hx

end MoritaGamma
