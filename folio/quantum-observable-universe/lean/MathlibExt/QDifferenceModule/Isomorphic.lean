/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import MathlibExt.QDifferenceModule.Ramified
import Mathlib.Data.Real.Archimedean

/-!
# Isomorphisms between the modules `E(c z^{t/n})`

* `isIso_of_pow_eq`: if `c₁^n = c₂^n`, then `E(c₁ z^{t/n})` and `E(c₂ z^{t/n})` are isomorphic;
* `pow_eq_of_isIso`: an isomorphism gives `c₁^n = c₂^n q^l` for an integer `l`;
* `pow_eq_of_isIso_of_normalised`: and so `c₁^n = c₂^n` if `|q| < |c_i^n| ≤ 1`;
* `ramOp_shift`: multiplication by `x^l` replaces `c` by `c r^{-l}`, so each class has such a
  constant.

## Why

The substitution `x ↦ ω x` with `ω^n = 1` is linear over the series in `z = x^n`, and it replaces
`c` by `c ω^t`. When `t` is prime to `n`, the numbers `ω^t` are all the `n`-th roots of unity. For
the converse, `Φ^n` multiplies `1` by the monomial `c^n ρ z^t`, where `ρ` depends only on `r`, `t`,
`n`. A linear isomorphism `F` keeps this factor, and the lowest coefficient of `F 1` gives the
equation.

-- Ref: [vanderput2006] Theorem 3.4.
-/

set_option autoImplicit false

namespace MathlibExt.QDifferenceModule

variable {k : Type*} [CommRing k] [IsDomain k] {v : AbsoluteValue k ℝ}

/-- The substitution `x ↦ ω x`, `ω^n = 1`, is linear over the series in `z`. -/
theorem isIso_of_pow_eq {n : ℕ} [NeZero n] (r c₁ c₂ : kˣ) {t : ℤ} (ht : IsCoprime t (n : ℤ))
    (h : c₁ ^ n = c₂ ^ n) : IsIso v (ramOp (v := v) n r c₁ t) (ramOp (v := v) n r c₂ t) := by
  obtain ⟨a, b, hab⟩ := ht
  set ζ : kˣ := c₂ * c₁⁻¹ with hζ
  have hζn : ζ ^ n = 1 := by rw [hζ, mul_pow, inv_pow, h, mul_inv_cancel]
  have hωn : (ζ ^ a) ^ n = 1 := by rw [← zpow_natCast, zpow_comm, zpow_natCast, hζn, one_zpow]
  have hωt : (ζ ^ a) ^ t = ζ := by
    rw [← zpow_mul, show a * t = 1 + n * (-b) by linear_combination hab, zpow_add, zpow_one,
        zpow_mul,
      zpow_natCast, hζn, one_zpow, mul_one]
  have hb := sigma_bijective (v := v) (ζ ^ a)
  let F : Ramified v n →ₗ[ConvLaurent v] Ramified v n :=
    { toFun := fun f => ram n (sigma v (ζ ^ a) (ser f))
      map_add' := fun f g => map_add (sigma v (ζ ^ a)) (ser f) (ser g)
      map_smul' := fun s f => by
        show sigma v (ζ ^ a) (iota v n s * ser f) = iota v n s * sigma v (ζ ^ a) (ser f)
        rw [map_mul, ← iota_sigma n hωn, sigma_one] }
  refine ⟨LinearEquiv.ofBijective F hb, fun f => ?_⟩
  show sigma v (ζ ^ a) (mono v t (c₁ : k) * sigma v r (ser f)) =
    mono v t (c₂ : k) * sigma v r (sigma v (ζ ^ a) (ser f))
  rw [map_mul, sigma_mono, hωt, sigma_sigma, sigma_sigma, mul_comm r, hζ, ← Units.val_mul,
    inv_mul_cancel_right]

/-- The iterates of the operator. -/
theorem iterate_ramOp {n : ℕ} (r c : kˣ) (t : ℤ) (f : Ramified v n) (i : ℕ) :
    ser ((ramOp n r c t)^[i] f) =
      mono v (i * t) ((c ^ i * r ^ (t * (i.choose 2 : ℕ)) : kˣ) : k) * sigma v (r ^ i) (ser f) := by
  induction i with
  | zero => simp [mono_zero_one, sigma_one]
  | succ i ih =>
    rw [Function.iterate_succ_apply', ser_ramOp, ih, map_mul, sigma_mono, sigma_sigma, ← mul_assoc,
      mono_mul_mono, ← Units.val_mul, ← Units.val_mul, ← pow_succ']
    congr 3
    · push_cast; ring
    · rw [Nat.choose_succ_succ' i 1, Nat.choose_one_right, one_add_one_eq_two, Nat.cast_add,
          mul_add, zpow_add, pow_succ,
        mul_comm (i : ℤ) t]
      generalize r ^ (t * (i : ℤ)) = X
      generalize r ^ (t * ((i.choose 2 : ℕ) : ℤ)) = Y
      rw [mul_left_comm X, ← mul_assoc, mul_comm c]

/-- An isomorphism gives `c₁^n = c₂^n q^l` for an integer `l`. -/
theorem pow_eq_of_isIso {n : ℕ} [NeZero n] {q r : kˣ} (hr : r ^ n = q) (c₁ c₂ : kˣ) (t : ℤ)
    (h : IsIso v (ramOp (v := v) n r c₁ t) (ramOp (v := v) n r c₂ t)) : ∃ l : ℤ, c₁ ^ n =
        c₂ ^ n * q ^ l := by
  obtain ⟨F, hF⟩ := h
  have hit : ∀ (i : ℕ) (f : Ramified v n), F ((ramOp n r c₁ t)^[i] f) =
      (ramOp n r c₂ t)^[i] (F f) :=
    fun i f => by
      induction i with
      | zero => rfl
      | succ i ih => rw [Function.iterate_succ_apply', Function.iterate_succ_apply', hF, ih]
  have h1 : ram n (1 : ConvLaurent v) ≠ 0 := one_ne_zero (α := ConvLaurent v)
  have hg : ser (F (ram n 1)) ≠ 0 := fun h => h1 (F.injective (h.trans (map_zero F).symm))
  set ρ : kˣ := r ^ (t * (n.choose 2 : ℕ))
  have hsm : (ramOp n r c₁ t)^[n] (ram n 1) =
      mono v t ((c₁ ^ n * ρ : kˣ) : k) • ram n (1 : ConvLaurent v) := by
    show ser _ = iota v n _ * (1 : ConvLaurent v)
    rw [iterate_ramOp, iota_mono]
    congr 1
    exact map_one _
  have h2 := congrArg ser (hit n (ram n 1))
  rw [hsm, map_smul, ser_smul, iota_mono, iterate_ramOp, hr] at h2
  have h3 := congrArg (cf · (ord (ser (F (ram n 1))) + n * t)) h2
  simp only [cf_mono_mul, add_sub_cancel_right, cf_sigma] at h3
  refine ⟨ord (ser (F (ram n 1))), Units.ext ?_⟩
  have h4 := cf_ord_ne hg
  refine mul_right_cancel₀ (mul_ne_zero ρ.ne_zero h4) ?_
  push_cast at h3 ⊢
  linear_combination h3

/-- For `|q| < |c_i|^n ≤ 1` an isomorphism gives `c₁^n = c₂^n`. -/
theorem pow_eq_of_isIso_of_normalised {n : ℕ} [NeZero n] {q r : kˣ} (hr : r ^ n = q) (c₁ c₂ : kˣ)
    (t : ℤ)
    (h1 : v q < v c₁ ^ n) (h1' : v c₁ ≤ 1) (h2 : v q < v c₂ ^ n) (h2' : v c₂ ≤ 1)
    (h : IsIso v (ramOp (v := v) n r c₁ t) (ramOp (v := v) n r c₂ t)) : c₁ ^ n = c₂ ^ n := by
  have hle : ∀ c : kˣ, v c ≤ 1 → v c ^ n ≤ 1 := fun c hc => pow_le_one₀ (v.nonneg _) hc
  have hq : v q < 1 := h1.trans_le (hle c₁ h1')
  have hpos : ∀ l : ℕ, v (q : k) ^ (l + 1) ≤ v q := fun l => by
    rw [pow_succ]; exact mul_le_of_le_one_left (v.nonneg _) (pow_le_one₀ (v.nonneg _) hq.le)
  have key : ∀ (a b : kˣ) (l : ℕ), v b ≤ 1 → v q < v a ^ n → a ^ n ≠ b ^ n * q ^ (l + 1) :=
    fun a b l hb ha he => by
      have := congrArg (fun u : kˣ => v (u : k)) he
      simp only [Units.val_mul, Units.val_pow_eq_pow_val, map_mul, map_pow] at this
      rw [this] at ha
      exact absurd ha (not_lt.2 ((mul_le_of_le_one_left (pow_nonneg (v.nonneg _) _)
          (hle b hb)).trans
        (hpos l)))
  obtain ⟨l, hl⟩ := pow_eq_of_isIso hr c₁ c₂ t h
  rcases lt_trichotomy l 0 with hl0 | rfl | hl0
  · obtain ⟨j, hj⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ -l - 1 by omega)
    refine absurd ?_ (key c₂ c₁ j h1' h2)
    rw [hl, ← zpow_natCast q (j + 1), mul_assoc, ← zpow_add, show l + ((j + 1 : ℕ) : ℤ) = 0 by
      push_cast; omega, zpow_zero, mul_one]
  · rw [hl, zpow_zero, mul_one]
  · obtain ⟨j, hj⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ l - 1 by omega)
    refine absurd ?_ (key c₁ c₂ j h2' h1)
    rw [hl, ← zpow_natCast q (j + 1), show l = ((j + 1 : ℕ) : ℤ) by push_cast; omega]

/-- Multiplication by `x^l` replaces the constant `c r^l` by `c`. -/
theorem ramOp_shift {n : ℕ} (r c : kˣ) (t l : ℤ) (f : Ramified v n) :
    mono v l 1 * ser (ramOp n r (c * r ^ l) t f) =
        ser (ramOp n r c t (ram n (mono v l 1 * ser f))) := by
  rw [ser_ramOp, ser_ramOp]
  show _ = mono v t (c : k) * sigma v r (mono v l 1 * ser f)
  rw [map_mul, sigma_mono, ← mul_assoc, ← mul_assoc, mono_mul_mono, mono_mul_mono, one_mul,
      mul_one, add_comm,
    Units.val_mul]

/-- Each constant can be multiplied by a power of `r`, `r^n = q`, so that `|q| < |c|^n ≤ 1`. -/
theorem exists_normalised {n : ℕ} [NeZero n] {q r : kˣ} (hr : r ^ n = q) (hq : v q < 1) (c : kˣ) :
    ∃ l : ℤ, v q < v ((c * r ^ l : kˣ) : k) ^ n ∧ v ((c * r ^ l : kˣ) : k) ≤ 1 := by
  have hn : n ≠ 0 := NeZero.ne n
  have hq0 : 0 < v q := v.pos q.ne_zero
  have hc0 : 0 < v c := v.pos c.ne_zero
  obtain ⟨l, h1, h2⟩ := exists_mem_Ioc_zpow (pow_pos hc0 n) (one_lt_inv₀ hq0 |>.2 hq)
  have hz : ∀ l : ℤ, v ((r ^ l : kˣ) : k) ^ n = v q ^ l := fun l => by
    have hzp : ∀ l : ℤ, v ((r ^ l : kˣ) : k) = v r ^ l := fun l => by
      cases l with
      | ofNat m => simp
      | negSucc m =>
        have h0 : v (r : k) ^ (m + 1) ≠ 0 := pow_ne_zero _ (v.pos r.ne_zero).ne'
        rw [zpow_negSucc, zpow_negSucc]
        refine eq_inv_of_mul_eq_one_left ?_
        rw [← map_pow, ← v.map_mul, ← Units.val_pow_eq_pow_val, Units.inv_mul, map_one]
    rw [hzp, ← zpow_natCast, zpow_comm, zpow_natCast, ← map_pow, ← Units.val_pow_eq_pow_val, hr]
  have hv : v ((c * r ^ (l + 1) : kˣ) : k) ^ n = v c ^ n * v q ^ (l + 1) := by
    rw [Units.val_mul, v.map_mul, mul_pow, hz]
  rw [inv_zpow] at h1 h2
  have hp : 0 < v (q : k) ^ l := zpow_pos hq0 l
  have hp' : 0 < v (q : k) ^ (l + 1) := zpow_pos hq0 _
  refine ⟨l + 1, ?_, ?_⟩
  · rw [hv, zpow_add₀ hq0.ne', zpow_one, ← mul_assoc]
    have : 1 < v c ^ n * v q ^ l := (inv_lt_iff_one_lt_mul₀ hp).1 h1
    exact lt_mul_of_one_lt_left hq0 this
  · refine (pow_le_one_iff_of_nonneg (v.nonneg _) hn).1 ?_
    rw [hv]
    have := mul_le_mul_of_nonneg_right h2 hp'.le
    rwa [inv_mul_cancel₀ hp'.ne'] at this

end MathlibExt.QDifferenceModule
