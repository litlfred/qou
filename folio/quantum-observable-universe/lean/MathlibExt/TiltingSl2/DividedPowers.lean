import MathlibExt.QuantumWeightReducibility
import MathlibExt.QuantumWeightTensor
import Mathlib.Algebra.FreeAlgebra
import Mathlib.Algebra.RingQuot
import Mathlib.LinearAlgebra.Prod

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Divided powers of `U_q(sl₂)` over a commutative ring

Let `A` be a commutative ring and `q ∈ Aˣ`. A system `DP q 𝓔` in an `A`-algebra `𝓔` consists of the
divided powers `E^{(k)}`, `F^{(k)}` of Lusztig, orthogonal weight projections `P_μ`, `μ ∈ ℤ`, and
`K^{±1}` with `K P_μ = q^μ P_μ`. It satisfies

* `E^{(a)} E^{(b)} = [a+b choose a] E^{(a+b)}`, and the same for `F`;
* `E^{(a)} F^{(b)} P_μ = ∑_t [μ+a-b choose t] F^{(b-t)} E^{(a-t)} P_μ`.

The index of `E^{(k)}`, `F^{(k)}` is an integer, and both are `0` for `k < 0`. `U q` is the algebra
with these generators and relations (`DP.univ`, `U.lift`). No condition is put on `q`; at a root of
unity this is the algebra whose tilting modules are studied.

`DP.twist` gives the operators on `M ⊗ V`, where `V = A v₊ ⊕ A v₋` is the two-dimensional module.
With `x ⊗ v₊ + y ⊗ v₋` written as `(x, y)` they are

  `E^{(k)} (x, y) = (q^k E^{(k)} x + E^{(k-1)} y, q^{-k} E^{(k)} y)`,
  `F^{(k)} (x, y) = (F^{(k)} x, F^{(k)} y + q^{k-1} F^{(k-1)} K⁻¹ x)`,

which is the coproduct `Δ E = E ⊗ K + 1 ⊗ E`, `Δ F = F ⊗ 1 + K⁻¹ ⊗ F`.

-- Ref: [chari1994guide] Chari–Pressley, "A Guide to Quantum Groups", §9.3
-/

set_option autoImplicit false

namespace MathlibExt.TiltingSl2

open QuantumWeight

/-! ### Binomials with an integer on top -/

section Binomials

variable {A : Type*} [CommRing A] (q : Aˣ)

/-- The power `q^n` in the ring, `n ∈ ℤ`. -/
def z (n : ℤ) : A := ((q ^ n : Aˣ) : A)

theorem z_add (m n : ℤ) : z q (m + n) = z q m * z q n := by
  rw [z, z, z, zpow_add, Units.val_mul]

@[simp] theorem z_zero : z q 0 = 1 := by simp [z]

theorem z_nat (n : ℕ) : z q n = (q : A) ^ n := by simp [z]

theorem z_neg_nat (n : ℕ) : z q (-n) = ((q⁻¹ : Aˣ) : A) ^ n := by
  rw [z, zpow_neg, zpow_natCast, ← inv_pow, Units.val_pow_eq_pow_val]

/-- `[m choose t]` for `m ∈ ℤ`. -/
def qbz (m : ℤ) (t : ℕ) : A :=
  if 0 ≤ m then qBinom q m.toNat t else (-1) ^ t * qBinom q ((-m).toNat + t - 1) t

theorem qbz_nat (n t : ℕ) : qbz q n t = qBinom q n t := by simp [qbz]

theorem qbz_neg (n t : ℕ) : qbz q (-(n + 1 : ℕ)) t = (-1) ^ t * qBinom q (n + t) t := by
  rw [qbz, if_neg (by omega)]
  congr 2
  omega

theorem qbz_zero (m : ℤ) : qbz q m 0 = 1 := by
  unfold qbz; split_ifs <;> simp [qBinom_zero]

/-- The Pascal rule `[m+1 choose t+1] = q^{t+1} [m choose t+1] + q^{t-m} [m choose t]`. -/
theorem qbz_pascal (m : ℤ) (t : ℕ) :
    qbz q (m + 1) (t + 1) = z q (t + 1) * qbz q m (t + 1) + z q (t - m) * qbz q m t := by
  have h1 : z q ((t : ℤ) + 1) = (q : A) ^ (t + 1) := by exact_mod_cast z_nat q (t + 1)
  obtain ⟨n, rfl | rfl⟩ : ∃ n : ℕ, m = n ∨ m = -((n + 1 : ℕ) : ℤ) := by
    rcases lt_or_ge m 0 with h | h
    · exact ⟨(-m - 1).toNat, Or.inr (by omega)⟩
    · exact ⟨m.toNat, Or.inl (by omega)⟩
  · rw [show ((n : ℤ) + 1) = ((n + 1 : ℕ) : ℤ) by push_cast; rfl, qbz_nat, qbz_nat, qbz_nat, h1]
    rcases le_or_gt t n with h | h
    · obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le h
      rw [qBinom_pascal, show (t : ℤ) - ((t + m : ℕ) : ℤ) = -(m : ℤ) by push_cast; ring, z_neg_nat]
    · rw [qBinom_eq_zero q h, qBinom_eq_zero q (by omega : n + 1 < t + 1),
        qBinom_eq_zero q (by omega : n < t + 1)]
      ring
  · cases n with
    | zero =>
      rw [show (-((0 + 1 : ℕ) : ℤ) + 1) = ((0 : ℕ) : ℤ) by simp, qbz_nat, qbz_neg, qbz_neg,
        qBinom_eq_zero q (by omega : 0 < t + 1), h1, show (t : ℤ) - -((0 + 1 : ℕ) : ℤ)
          = ((t + 1 : ℕ) : ℤ) by push_cast; ring, z_nat, zero_add, zero_add,
        qBinom_symm q (t + 1) (t + 1) 0 (by omega), qBinom_symm q t t 0 (by omega), qBinom_zero,
        qBinom_zero]
      ring
    | succ n =>
      rw [show (-((n + 1 + 1 : ℕ) : ℤ) + 1) = -((n + 1 : ℕ) : ℤ) by push_cast; ring, qbz_neg,
        qbz_neg, qbz_neg, h1, show (t : ℤ) - -((n + 1 + 1 : ℕ) : ℤ)
          = ((t + n + 2 : ℕ) : ℤ) by push_cast; ring, z_nat]
      have h := qBinom_pascal' q t (n + 1)
      rw [show n + 1 + (t + 1) = t + (n + 1) + 1 by ring, show n + 1 + t = t + (n + 1) by ring,
        show n + (t + 1) = t + (n + 1) by ring, h]
      have hq : (q : A) ^ (t + 1) * ((q⁻¹ : Aˣ) : A) ^ (t + 1) = 1 := by
        rw [← mul_pow, Units.mul_inv, one_pow]
      linear_combination (-(-1) ^ (t + 1) * qBinom q (t + (n + 1)) (t + 1)) * hq

end Binomials

/-! ### Systems of divided powers -/

universe u

/-- Divided powers `E^{(k)}`, `F^{(k)}`, weight projections `P_μ` and `K^{±1}` in an algebra. -/
structure DP {A : Type*} [CommRing A] (q : Aˣ) (𝓔 : Type*) [Ring 𝓔] [Algebra A 𝓔] where
  P : ℤ → 𝓔
  E : ℤ → 𝓔
  F : ℤ → 𝓔
  K : 𝓔
  Ki : 𝓔
  P_mul : ∀ μ, P μ * P μ = P μ
  P_ne : ∀ μ ν, μ ≠ ν → P μ * P ν = 0
  E_zero : E 0 = 1
  F_zero : F 0 = 1
  E_neg : ∀ k < 0, E k = 0
  F_neg : ∀ k < 0, F k = 0
  E_mul : ∀ a b : ℕ, E a * E b = qBinom q (a + b) a • E (a + b)
  F_mul : ∀ a b : ℕ, F a * F b = qBinom q (a + b) a • F (a + b)
  E_P : ∀ k μ, E k * P μ = P (μ + 2 * k) * E k
  F_P : ∀ k μ, F k * P μ = P (μ - 2 * k) * F k
  K_Ki : K * Ki = 1
  Ki_K : Ki * K = 1
  K_P : ∀ μ, K * P μ = z q μ • P μ
  P_K : ∀ μ, P μ * K = z q μ • P μ
  K_E : ∀ k, K * E k = z q (2 * k) • (E k * K)
  K_F : ∀ k, K * F k = z q (-(2 * k)) • (F k * K)
  EF : ∀ (a b : ℕ) μ, E a * F b * P μ = ∑ t ∈ Finset.range (a + 1),
    qbz q (μ + a - b) t • (F (b - t) * E (a - t) * P μ)

namespace DP

variable {A : Type*} [CommRing A] {q : Aˣ} {𝓔 : Type*} [Ring 𝓔] [Algebra A 𝓔] (ρ : DP q 𝓔)

theorem Ki_P (μ : ℤ) : ρ.Ki * ρ.P μ = z q (-μ) • ρ.P μ := by
  have h : ρ.P μ = z q (-μ) • (ρ.K * ρ.P μ) := by
    rw [ρ.K_P, smul_smul, ← z_add, neg_add_cancel, z_zero, one_smul]
  conv_lhs => rw [h]
  rw [mul_smul_comm, ← mul_assoc, ρ.Ki_K, one_mul]

theorem P_Ki (μ : ℤ) : ρ.P μ * ρ.Ki = z q (-μ) • ρ.P μ := by
  have h : ρ.P μ = z q (-μ) • (ρ.P μ * ρ.K) := by
    rw [ρ.P_K, smul_smul, ← z_add, neg_add_cancel, z_zero, one_smul]
  conv_lhs => rw [h]
  rw [smul_mul_assoc, mul_assoc, ρ.K_Ki, mul_one]

theorem Ki_E (k : ℤ) : ρ.Ki * ρ.E k = z q (-(2 * k)) • (ρ.E k * ρ.Ki) := by
  have h : ρ.E k * ρ.Ki = z q (2 * k) • (ρ.Ki * ρ.E k) := by
    calc ρ.E k * ρ.Ki = ρ.Ki * (ρ.K * ρ.E k) * ρ.Ki := by rw [← mul_assoc, ρ.Ki_K, one_mul]
      _ = z q (2 * k) • (ρ.Ki * ρ.E k) := by
        rw [ρ.K_E, mul_smul_comm, smul_mul_assoc, mul_assoc, mul_assoc, ρ.K_Ki, mul_one]
  rw [h, smul_smul, ← z_add, neg_add_cancel, z_zero, one_smul]

theorem Ki_F (k : ℤ) : ρ.Ki * ρ.F k = z q (2 * k) • (ρ.F k * ρ.Ki) := by
  have h : ρ.F k * ρ.Ki = z q (-(2 * k)) • (ρ.Ki * ρ.F k) := by
    calc ρ.F k * ρ.Ki = ρ.Ki * (ρ.K * ρ.F k) * ρ.Ki := by rw [← mul_assoc, ρ.Ki_K, one_mul]
      _ = z q (-(2 * k)) • (ρ.Ki * ρ.F k) := by
        rw [ρ.K_F, mul_smul_comm, smul_mul_assoc, mul_assoc, mul_assoc, ρ.K_Ki, mul_one]
  rw [h, smul_smul, ← z_add, add_neg_cancel, z_zero, one_smul]

/-- The relation of `E^{(a)}` and `F^{(b)}` for all integers `a`, `b`, with any range of summation
that contains `0, …, a`. -/
theorem EF_int (a b : ℤ) (μ : ℤ) (N : ℕ) (hN : a < N) : ρ.E a * ρ.F b * ρ.P μ =
    ∑ t ∈ Finset.range N, qbz q (μ + a - b) t • (ρ.F (b - t) * ρ.E (a - t) * ρ.P μ) := by
  rcases lt_or_ge a 0 with ha | ha
  · rw [ρ.E_neg a ha, zero_mul, zero_mul]
    exact (Finset.sum_eq_zero fun t _ => by
      rw [ρ.E_neg (a - t) (by omega), mul_zero, zero_mul, smul_zero]).symm
  rcases lt_or_ge b 0 with hb | hb
  · rw [ρ.F_neg b hb, mul_zero, zero_mul]
    exact (Finset.sum_eq_zero fun t _ => by
      rw [ρ.F_neg (b - t) (by omega), zero_mul, zero_mul, smul_zero]).symm
  lift a to ℕ using ha
  lift b to ℕ using hb
  rw [ρ.EF]
  refine Finset.sum_subset (Finset.range_subset_range.2 (by omega)) fun t _ ht => ?_
  rw [Finset.mem_range] at ht
  rw [ρ.E_neg (a - t) (by omega), mul_zero, zero_mul, smul_zero]

/-- Transport along an algebra homomorphism. -/
def map {𝓔' : Type*} [Ring 𝓔'] [Algebra A 𝓔'] (f : 𝓔 →ₐ[A] 𝓔') : DP q 𝓔' where
  P μ := f (ρ.P μ)
  E k := f (ρ.E k)
  F k := f (ρ.F k)
  K := f ρ.K
  Ki := f ρ.Ki
  P_mul μ := by rw [← map_mul, ρ.P_mul]
  P_ne μ ν h := by rw [← map_mul, ρ.P_ne μ ν h, map_zero]
  E_zero := by rw [ρ.E_zero, map_one]
  F_zero := by rw [ρ.F_zero, map_one]
  E_neg k h := by rw [ρ.E_neg k h, map_zero]
  F_neg k h := by rw [ρ.F_neg k h, map_zero]
  E_mul a b := by rw [← map_mul, ρ.E_mul, map_smul]
  F_mul a b := by rw [← map_mul, ρ.F_mul, map_smul]
  E_P k μ := by rw [← map_mul, ρ.E_P, map_mul]
  F_P k μ := by rw [← map_mul, ρ.F_P, map_mul]
  K_Ki := by rw [← map_mul, ρ.K_Ki, map_one]
  Ki_K := by rw [← map_mul, ρ.Ki_K, map_one]
  K_P μ := by rw [← map_mul, ρ.K_P, map_smul]
  P_K μ := by rw [← map_mul, ρ.P_K, map_smul]
  K_E k := by rw [← map_mul, ρ.K_E, map_smul, map_mul]
  K_F k := by rw [← map_mul, ρ.K_F, map_smul, map_mul]
  EF a b μ := by
    rw [← map_mul, ← map_mul, ρ.EF, map_sum]
    exact Finset.sum_congr rfl fun t _ => by rw [map_smul, map_mul, map_mul]

end DP

/-! ### The algebra -/

section Universal

variable {A : Type u} [CommRing A] (q : Aˣ)

/-- The generators. -/
inductive Gen
  | P (μ : ℤ) | E (k : ℤ) | F (k : ℤ) | K | Ki

open Gen in
/-- The relations. -/
inductive Rel : FreeAlgebra A Gen → FreeAlgebra A Gen → Prop
  | P_mul (μ : ℤ) : Rel (.ι A (P μ) * .ι A (P μ)) (.ι A (P μ))
  | P_ne (μ ν : ℤ) : μ ≠ ν → Rel (.ι A (P μ) * .ι A (P ν)) 0
  | E_zero : Rel (.ι A (E 0)) 1
  | F_zero : Rel (.ι A (F 0)) 1
  | E_neg (k : ℤ) : k < 0 → Rel (.ι A (E k)) 0
  | F_neg (k : ℤ) : k < 0 → Rel (.ι A (F k)) 0
  | E_mul (a b : ℕ) : Rel (.ι A (E a) * .ι A (E b)) (qBinom q (a + b) a • .ι A (E (a + b)))
  | F_mul (a b : ℕ) : Rel (.ι A (F a) * .ι A (F b)) (qBinom q (a + b) a • .ι A (F (a + b)))
  | E_P (k μ : ℤ) : Rel (.ι A (E k) * .ι A (P μ)) (.ι A (P (μ + 2 * k)) * .ι A (E k))
  | F_P (k μ : ℤ) : Rel (.ι A (F k) * .ι A (P μ)) (.ι A (P (μ - 2 * k)) * .ι A (F k))
  | K_Ki : Rel (.ι A K * .ι A Ki) 1
  | Ki_K : Rel (.ι A Ki * .ι A K) 1
  | K_P (μ : ℤ) : Rel (.ι A K * .ι A (P μ)) (z q μ • .ι A (P μ))
  | P_K (μ : ℤ) : Rel (.ι A (P μ) * .ι A K) (z q μ • .ι A (P μ))
  | K_E (k : ℤ) : Rel (.ι A K * .ι A (E k)) (z q (2 * k) • (.ι A (E k) * .ι A K))
  | K_F (k : ℤ) : Rel (.ι A K * .ι A (F k)) (z q (-(2 * k)) • (.ι A (F k) * .ι A K))
  | EF (a b : ℕ) (μ : ℤ) : Rel (.ι A (E a) * .ι A (F b) * .ι A (P μ))
      (∑ t ∈ Finset.range (a + 1),
        qbz q (μ + a - b) t • (.ι A (F (b - t)) * .ι A (E (a - t)) * .ι A (P μ)))

/-- The algebra of divided powers, with weight projections. -/
def U : Type u := RingQuot (Rel q)

noncomputable instance : Ring (U q) := inferInstanceAs (Ring (RingQuot (Rel q)))
noncomputable instance : Algebra A (U q) := inferInstanceAs (Algebra A (RingQuot (Rel q)))

/-- The generators of `U q`. -/
noncomputable def U.gen (g : Gen) : U q := RingQuot.mkAlgHom A (Rel q) (.ι A g)

theorem U.rel {x y : FreeAlgebra A Gen} (h : Rel q x y) :
    (RingQuot.mkAlgHom A (Rel q) x : U q) = RingQuot.mkAlgHom A (Rel q) y :=
  RingQuot.mkAlgHom_rel A h

/-- The divided powers in `U q`. -/
noncomputable def DP.univ : DP q (U q) where
  P μ := U.gen q (.P μ)
  E k := U.gen q (.E k)
  F k := U.gen q (.F k)
  K := U.gen q .K
  Ki := U.gen q .Ki
  P_mul μ := by first | exact U.rel q (.P_mul μ) | simpa [map_mul, Function.comp_def] using U.rel q (.P_mul μ) | (have h := U.rel q (.P_mul μ); simp only [map_mul, map_one, map_zero, map_add, map_sub, map_pow, map_neg] at h; exact h) | (have h := U.rel q (.P_mul μ); erw [map_mul, map_mul] at h; exact h) | (have h := U.rel q (.P_mul μ); erw [map_mul] at h; exact h)
  P_ne μ ν h := by first | exact U.rel q (.P_ne μ ν h) | simpa [map_mul, map_zero, Function.comp_def] using U.rel q (.P_ne μ ν h) | (have h := U.rel q (.P_ne μ ν h); simp only [map_mul, map_one, map_zero, map_add, map_sub, map_pow, map_neg] at h; exact h) | (have h := U.rel q (.P_ne μ ν h); erw [map_mul, map_mul] at h; exact h) | (have h := U.rel q (.P_ne μ ν h); erw [map_mul] at h; exact h)
  E_zero := by first | exact U.rel q .E_zero | simpa [map_one, Function.comp_def] using U.rel q .E_zero | (have h := U.rel q .E_zero; simp only [map_mul, map_one, map_zero, map_add, map_sub, map_pow, map_neg] at h; exact h) | (have h := U.rel q .E_zero; erw [map_mul, map_mul] at h; exact h) | (have h := U.rel q .E_zero; erw [map_mul] at h; exact h)
  F_zero := by first | exact (U.rel q .F_zero).trans (map_one _) | simpa only [map_one] using U.rel q .F_zero
  E_neg k h := by first | exact (U.rel q (.E_neg k h)).trans (map_zero _) | simpa only [map_zero] using U.rel q (.E_neg k h)
  F_neg k h := by first | exact (U.rel q (.F_neg k h)).trans (map_zero _) | simpa only [map_zero] using U.rel q (.F_neg k h)
  E_mul a b := by have h := U.rel q (.E_mul a b); simp only [map_mul, map_smul] at h; exact h
  F_mul a b := by have h := U.rel q (.F_mul a b); simp only [map_mul, map_smul] at h; exact h
  E_P k μ := by have h := U.rel q (.E_P k μ); simp only [map_mul] at h; exact h
  F_P k μ := by have h := U.rel q (.F_P k μ); simp only [map_mul] at h; exact h
  K_Ki := by have h := U.rel q .K_Ki; simp only [map_mul, map_one] at h; exact h
  Ki_K := by have h := U.rel q .Ki_K; simp only [map_mul, map_one] at h; exact h
  K_P μ := by have h := U.rel q (.K_P μ); simp only [map_mul, map_smul] at h; exact h
  P_K μ := by have h := U.rel q (.P_K μ); simp only [map_mul, map_smul] at h; exact h
  K_E k := by have h := U.rel q (.K_E k); simp only [map_mul, map_smul] at h; exact h
  K_F k := by have h := U.rel q (.K_F k); simp only [map_mul, map_smul] at h; exact h
  EF a b μ := by have h := U.rel q (.EF a b μ); simp only [map_mul, map_smul, map_sum] at h; exact h

variable {q} {𝓔 : Type*} [Ring 𝓔] [Algebra A 𝓔] (ρ : DP q 𝓔)

/-- The value of a system on the generators. -/
def DP.onGen : Gen → 𝓔
  | .P μ => ρ.P μ | .E k => ρ.E k | .F k => ρ.F k | .K => ρ.K | .Ki => ρ.Ki

theorem DP.onRel {x y : FreeAlgebra A Gen} (h : Rel q x y) :
    FreeAlgebra.lift A ρ.onGen x = FreeAlgebra.lift A ρ.onGen y := by
  cases h with
  | P_mul μ => simpa [DP.onGen] using ρ.P_mul μ
  | P_ne μ ν h => simpa [DP.onGen] using ρ.P_ne μ ν h
  | E_zero => simpa [DP.onGen] using ρ.E_zero
  | F_zero => simpa [DP.onGen] using ρ.F_zero
  | E_neg k h => simpa [DP.onGen] using ρ.E_neg k h
  | F_neg k h => simpa [DP.onGen] using ρ.F_neg k h
  | E_mul a b => simpa [DP.onGen] using ρ.E_mul a b
  | F_mul a b => simpa [DP.onGen] using ρ.F_mul a b
  | E_P k μ => simpa [DP.onGen] using ρ.E_P k μ
  | F_P k μ => simpa [DP.onGen] using ρ.F_P k μ
  | K_Ki => simpa [DP.onGen] using ρ.K_Ki
  | Ki_K => simpa [DP.onGen] using ρ.Ki_K
  | K_P μ => simpa [DP.onGen] using ρ.K_P μ
  | P_K μ => simpa [DP.onGen] using ρ.P_K μ
  | K_E k => simpa [DP.onGen] using ρ.K_E k
  | K_F k => simpa [DP.onGen] using ρ.K_F k
  | EF a b μ => simpa [DP.onGen, map_sum] using ρ.EF a b μ

/-- The universal property of `U q`. -/
noncomputable def U.lift : U q →ₐ[A] 𝓔 :=
  RingQuot.liftAlgHom A ⟨FreeAlgebra.lift A ρ.onGen, fun _ _ h => ρ.onRel h⟩

theorem U.lift_gen (g : Gen) : U.lift ρ (U.gen q g) = ρ.onGen g :=
  (RingQuot.liftAlgHom_mkAlgHom_apply A _ _ _).trans (FreeAlgebra.lift_ι_apply _ _)

/-- `U q` is generated by the divided powers, the projections and `K^{±1}`. -/
theorem U.adjoin_gen : Algebra.adjoin A (Set.range (U.gen q)) = ⊤ := by
  have h1 := congrArg (Subalgebra.map (RingQuot.mkAlgHom A (Rel q)))
    (FreeAlgebra.adjoin_range_ι (R := A) (X := Gen))
  rw [AlgHom.map_adjoin, ← Set.range_comp, Algebra.map_top,
    (AlgHom.range_eq_top _).2 (RingQuot.mkAlgHom_surjective A (Rel q))] at h1
  exact h1

end Universal

end MathlibExt.TiltingSl2
