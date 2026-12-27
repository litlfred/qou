/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Polynomial.Div
import Mathlib.Algebra.Polynomial.Eval.Coeff
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import QOU.MassTheory.Backing.KoideCentralBalance

/-!
# No rational mass rule satisfies Koide's balance

Koide's balance for a root-mass vector `u` is `3‖u‖² = 2S²`, `S = u₀ + u₁ + u₂`. As a quadratic
form in `u` it has no nonzero zero over `ℤ`, because `a² + b² = 3c²` has only the zero solution.
Here this is pushed from the roots `uᵢ` to the masses `uᵢ²`, and from `ℤ` to polynomials.

* `NoThree A`: `a² + b² = 3c²` has only the zero solution in `A`. It holds for `ℤ`
  (`noThree_int`) and passes from `A` to `A[X]` (`NoThree.polynomial`), so it holds for `ℤ[v][q]`.
* `koide_masses_not_rational`: let `φ : A → R` be an injective map to an ordered ring. If the three
  masses `uᵢ²` are proportional to elements of `φ(A)`, by one positive factor, and `u` satisfies
  the balance, then `u = 0`. The roots `uᵢ` themselves are arbitrary in `R`, of either sign.
* `muon_rule_and_koide_tau_not_rational`: if `q`, `v` satisfy no polynomial relation over `ℤ`, the
  electron mass is not zero, and the muon obeys `(q − 1)² m_μ = q² v m_e`, then under the balance
  `m_τ/m_e` is no quotient of integer polynomials in `q` and `v`.
* `own_trace_forces_massless`: the trace of the three-dimensional generation space itself gives
  the doublet twice the singlet weight. For nonnegative roots this makes two of the masses vanish.

So a derivation of the balance needs an input that is not a rational expression in `q` and the
volume. No measured value is used. Base rings: commutative rings, ordered where signs matter.
-/

set_option autoImplicit false

namespace QOU.MassTheory.Backing.KoideRationalNoGo

open Polynomial
open QOU.MassTheory.Backing.KoideFibreGenerationWeight
open QOU.MassTheory.Backing.KoideCentralBalance

/-! ## `a² + b² = 3c²` -/

/-- `a² + b² = 3c²` has only the zero solution in `A`. -/
def NoThree (A : Type*) [CommRing A] : Prop :=
  ∀ a b c : A, a ^ 2 + b ^ 2 = 3 * c ^ 2 → a = 0 ∧ b = 0 ∧ c = 0

/-- **Descent.** If a cancellable `p` divides every solution, then so does every power of `p`. -/
theorem pow_dvd_of_step {A : Type*} [CommRing A] {p : A} (hp : IsLeftRegular p)
    (step : ∀ a b c : A, a ^ 2 + b ^ 2 = 3 * c ^ 2 → p ∣ a ∧ p ∣ b ∧ p ∣ c) (n : ℕ) :
    ∀ a b c : A, a ^ 2 + b ^ 2 = 3 * c ^ 2 → p ^ n ∣ a ∧ p ^ n ∣ b ∧ p ^ n ∣ c := by
  induction n with
  | zero => intro a b c _; simp
  | succ n ih =>
    intro a b c h
    obtain ⟨⟨a', rfl⟩, ⟨b', rfl⟩, ⟨c', rfl⟩⟩ := step a b c h
    have h' : a' ^ 2 + b' ^ 2 = 3 * c' ^ 2 := by
      apply hp; apply hp
      show p * (p * (a' ^ 2 + b' ^ 2)) = p * (p * (3 * c' ^ 2))
      linear_combination h
    obtain ⟨ha, hb, hc⟩ := ih a' b' c' h'
    simp only [pow_succ']
    exact ⟨mul_dvd_mul_left p ha, mul_dvd_mul_left p hb, mul_dvd_mul_left p hc⟩

private theorem three_dvd_of_sq_add_sq {a b : ℤ} (h : (3 : ℤ) ∣ a ^ 2 + b ^ 2) :
    3 ∣ a ∧ 3 ∣ b := by
  have ha : a % 3 = 0 ∨ a % 3 = 1 ∨ a % 3 = 2 := by omega
  have hb : b % 3 = 0 ∨ b % 3 = 1 ∨ b % 3 = 2 := by omega
  have h0 : (a ^ 2 + b ^ 2) % 3 = 0 := Int.emod_eq_zero_of_dvd h
  rcases ha with ha | ha | ha <;> rcases hb with hb | hb | hb <;>
    first
      | exact ⟨Int.dvd_of_emod_eq_zero ha, Int.dvd_of_emod_eq_zero hb⟩
      | simp [Int.add_emod, pow_two, Int.mul_emod, ha, hb] at h0

/-- `3` is not a sum of two rational squares, in integer form. -/
theorem noThree_int : NoThree ℤ := by
  have step : ∀ a b c : ℤ, a ^ 2 + b ^ 2 = 3 * c ^ 2 → 3 ∣ a ∧ 3 ∣ b ∧ 3 ∣ c := by
    intro a b c h
    obtain ⟨⟨a', rfl⟩, ⟨b', rfl⟩⟩ := three_dvd_of_sq_add_sq ⟨c ^ 2, h⟩
    refine ⟨dvd_mul_right _ _, dvd_mul_right _ _, ?_⟩
    have hc : (3 : ℤ) ∣ c ^ 2 + 0 ^ 2 := ⟨a' ^ 2 + b' ^ 2, by linarith⟩
    exact (three_dvd_of_sq_add_sq hc).1
  have zero : ∀ x : ℤ, (∀ n : ℕ, (3 : ℤ) ^ n ∣ x) → x = 0 := by
    intro x hx
    refine Int.eq_zero_of_abs_lt_dvd (hx x.natAbs) ?_
    rw [Int.abs_eq_natAbs]
    exact_mod_cast Nat.lt_pow_self (by norm_num : 1 < 3)
  have hreg : IsLeftRegular (3 : ℤ) := fun x y h => by
    have : (3 : ℤ) * x = 3 * y := h
    omega
  intro a b c h
  have H := fun n => pow_dvd_of_step hreg step n a b c h
  exact ⟨zero a fun n => (H n).1, zero b fun n => (H n).2.1, zero c fun n => (H n).2.2⟩

/-- The property passes from `A` to polynomials over `A`: put `X = 0`, then divide by `X`. -/
theorem NoThree.polynomial {A : Type*} [CommRing A] (hA : NoThree A) : NoThree A[X] := by
  have step : ∀ a b c : A[X], a ^ 2 + b ^ 2 = 3 * c ^ 2 → X ∣ a ∧ X ∣ b ∧ X ∣ c := by
    intro a b c h
    have h0 := congrArg (eval 0) h
    simp only [eval_add, eval_pow, eval_mul, eval_ofNat] at h0
    obtain ⟨ha, hb, hc⟩ := hA _ _ _ h0
    simp only [X_dvd_iff, coeff_zero_eq_eval_zero]
    exact ⟨ha, hb, hc⟩
  have zero : ∀ x : A[X], (∀ n : ℕ, X ^ n ∣ x) → x = 0 := by
    intro x hx
    ext d
    exact (X_pow_dvd_iff.mp (hx (d + 1))) d (Nat.lt_succ_self d)
  have hreg : IsLeftRegular (X : A[X]) := fun x y h => by
    ext d
    have := congrArg (fun r => coeff r (d + 1)) (show X * x = X * y from h)
    simpa using this
  intro a b c h
  have H := fun n => pow_dvd_of_step hreg step n a b c h
  exact ⟨zero a fun n => (H n).1, zero b fun n => (H n).2.1, zero c fun n => (H n).2.2⟩

/-- The form at work for expressions in `q` and the volume. -/
theorem noThree_int_two_variables : NoThree ℤ[X][X] := noThree_int.polynomial.polynomial

/-! ## Masses proportional to elements of `A` -/

section Masses

variable {A R : Type*} [CommRing A] [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The first mass vanishes. The products `xy` and `xz` are forced into the fraction field of `A`,
so `(x², xy, xz)` is a zero of Koide's form with entries there. -/
private theorem first_zero (hA : NoThree A) (φ : A →+* R) (hφ : Function.Injective φ)
    {x y z d s : R} {a₀ a₁ a₂ : A} (hd : 0 < d) (hs : 0 < s)
    (h₀ : d * x ^ 2 = s * φ a₀) (h₁ : d * y ^ 2 = s * φ a₁) (h₂ : d * z ^ 2 = s * φ a₂)
    (H : x ^ 2 + y ^ 2 + z ^ 2 = 4 * (x * y + y * z + z * x)) : x = 0 := by
  have nn : ∀ {w : R} {a : A}, d * w ^ 2 = s * φ a → 0 ≤ φ a := fun {w a} h =>
    nonneg_of_mul_nonneg_right (h ▸ mul_nonneg hd.le (sq_nonneg w)) hs
  have n₀ := nn h₀
  have n₁ := nn h₁
  have n₂ := nn h₂
  have hs0 : s ≠ 0 := hs.ne'
  have K : s * (φ a₀ + φ a₁ + φ a₂) = 4 * (d * x * y + d * y * z + d * z * x) := by
    linear_combination d * H - h₀ - h₁ - h₂
  have hxx : (d * x * y) ^ 2 = s ^ 2 * φ a₀ * φ a₁ := by
    linear_combination (d * y ^ 2) * h₀ + s * φ a₀ * h₁
  have hyy : (d * y * z) ^ 2 = s ^ 2 * φ a₁ * φ a₂ := by
    linear_combination (d * z ^ 2) * h₁ + s * φ a₁ * h₂
  have hzz : (d * z * x) ^ 2 = s ^ 2 * φ a₀ * φ a₂ := by
    linear_combination (d * z ^ 2) * h₀ + s * φ a₀ * h₂
  -- `d·xy` and `d·zx` lie in `s · φ(A)`, up to a factor from `φ(A)`
  have hxy : 8 * (4 * φ a₂ + (φ a₀ + φ a₁ + φ a₂)) * (d * x * y) =
      s * ((φ a₀ + φ a₁ + φ a₂) ^ 2 + 16 * φ a₀ * φ a₁ - 16 * φ a₀ * φ a₂ - 16 * φ a₁ * φ a₂) := by
    apply mul_left_cancel₀ hs0
    linear_combination
      -(s * (φ a₀ + φ a₁ + φ a₂) - 4 * (d * x * y) + 4 * (d * y * z + d * z * x)) * K +
        16 * hxx - 16 * hyy - 16 * hzz - 32 * (d * x * y) * h₂
  have hzx : 8 * (4 * φ a₁ + (φ a₀ + φ a₁ + φ a₂)) * (d * z * x) =
      s * ((φ a₀ + φ a₁ + φ a₂) ^ 2 + 16 * φ a₀ * φ a₂ - 16 * φ a₀ * φ a₁ - 16 * φ a₁ * φ a₂) := by
    apply mul_left_cancel₀ hs0
    linear_combination
      -(s * (φ a₀ + φ a₁ + φ a₂) - 4 * (d * z * x) + 4 * (d * x * y + d * y * z)) * K +
        16 * hzz - 16 * hxx - 16 * hyy - 32 * (d * z * x) * h₁
  -- the same elements, named in `A`
  let Dy : A := 8 * (4 * a₂ + (a₀ + a₁ + a₂))
  let Dz : A := 8 * (4 * a₁ + (a₀ + a₁ + a₂))
  let Ny : A := (a₀ + a₁ + a₂) ^ 2 + 16 * a₀ * a₁ - 16 * a₀ * a₂ - 16 * a₁ * a₂
  let Nz : A := (a₀ + a₁ + a₂) ^ 2 + 16 * a₀ * a₂ - 16 * a₀ * a₁ - 16 * a₁ * a₂
  have ey : φ Dy * (d * x * y) = s * φ Ny := by
    simpa only [Dy, Ny, map_add, map_sub, map_mul, map_pow, map_ofNat] using hxy
  have ez : φ Dz * (d * z * x) = s * φ Nz := by
    simpa only [Dz, Nz, map_add, map_sub, map_mul, map_pow, map_ofNat] using hzx
  let P : A := a₀ * Dy * Dz
  let Q : A := Ny * Dz
  let W : A := Nz * Dy
  have eP : s * φ P = φ Dy * φ Dz * d * x * x := by
    simp only [P, map_mul]; linear_combination -(φ Dy * φ Dz) * h₀
  have eQ : s * φ Q = φ Dy * φ Dz * d * x * y := by
    simp only [Q, map_mul]; linear_combination -(φ Dz) * ey
  have eW : s * φ W = φ Dy * φ Dz * d * x * z := by
    simp only [W, map_mul]; linear_combination -(φ Dy) * ez
  have hA0 : (W - 2 * (P + Q)) ^ 2 + (3 * Q) ^ 2 = 3 * (P + 2 * Q) ^ 2 := by
    apply hφ
    apply mul_left_cancel₀ (pow_ne_zero 2 hs0)
    have key : (s * φ W) ^ 2 + (s * φ P) ^ 2 + (s * φ Q) ^ 2 =
        4 * ((s * φ P) * (s * φ Q) + (s * φ Q) * (s * φ W) + (s * φ W) * (s * φ P)) := by
      rw [eP, eQ, eW]
      linear_combination (φ Dy * φ Dz * d * x) ^ 2 * H
    simp only [map_add, map_sub, map_mul, map_pow, map_ofNat]
    linear_combination key
  obtain ⟨-, h3Q, hPQ⟩ := hA _ _ _ hA0
  have h3P : 3 * φ P = 0 := by
    have e : 3 * P = 0 := by linear_combination 3 * hPQ - 2 * h3Q
    simpa only [map_mul, map_ofNat, map_zero] using congrArg φ e
  have hP : φ a₀ * φ Dy * φ Dz = 0 := by
    have : φ P = 0 := by linarith
    simpa only [P, map_mul] using this
  have dy : φ Dy = 8 * (4 * φ a₂ + (φ a₀ + φ a₁ + φ a₂)) := by
    simp only [Dy, map_add, map_mul, map_ofNat]
  have dz : φ Dz = 8 * (4 * φ a₁ + (φ a₀ + φ a₁ + φ a₂)) := by
    simp only [Dz, map_add, map_mul, map_ofNat]
  have a0 : φ a₀ = 0 := by
    rcases mul_eq_zero.mp hP with h | h
    · rcases mul_eq_zero.mp h with h | h
      · exact h
      · rw [dy] at h; linarith
    · rw [dz] at h; linarith
  rw [a0, mul_zero] at h₀
  exact pow_eq_zero_iff (two_ne_zero) |>.mp ((mul_eq_zero.mp h₀).resolve_left hd.ne')

/-- **No rational masses satisfy Koide's balance.** Let `φ : A → R` be injective into an ordered
ring, where `a² + b² = 3c²` has only the zero solution in `A`. If the masses `uᵢ²` are proportional
to elements `φ(aᵢ)`, `d · uᵢ² = s · φ(aᵢ)` with `d, s > 0`, and `3‖u‖² = 2S²`, then `u = 0`. -/
theorem koide_masses_not_rational (hA : NoThree A) (φ : A →+* R) (hφ : Function.Injective φ)
    {d s : R} (hd : 0 < d) (hs : 0 < s) (u : Fin 3 → R) (a : Fin 3 → A)
    (hu : ∀ i, d * u i ^ 2 = s * φ (a i)) (hK : 3 * nsq u = 2 * tot u ^ 2) : u = 0 := by
  unfold nsq tot at hK
  have H : u 0 ^ 2 + u 1 ^ 2 + u 2 ^ 2 = 4 * (u 0 * u 1 + u 1 * u 2 + u 2 * u 0) := by
    linear_combination hK
  have e₀ : u 0 = 0 := first_zero hA φ hφ hd hs (hu 0) (hu 1) (hu 2) H
  have e₁ : u 1 = 0 := first_zero hA φ hφ hd hs (hu 1) (hu 2) (hu 0) (by linear_combination H)
  have e₂ : u 2 = 0 := first_zero hA φ hφ hd hs (hu 2) (hu 0) (hu 1) (by linear_combination H)
  funext i
  fin_cases i
  exacts [e₀, e₁, e₂]

/-- Integer masses: only zero satisfies the balance, whatever the (real) roots are. -/
theorem koide_masses_not_integer (u : Fin 3 → R) (m : Fin 3 → ℤ) (hu : ∀ i, u i ^ 2 = m i)
    (hK : 3 * nsq u = 2 * tot u ^ 2) : u = 0 :=
  koide_masses_not_rational noThree_int (Int.castRingHom R) Int.cast_injective one_pos one_pos u m
    (fun i => by simpa using hu i) hK

/-- Evaluation of a polynomial in `q` (outer variable) and `v` (inner variable). -/
noncomputable def evalQV (q v : R) : ℤ[X][X] →+* R :=
  eval₂RingHom (eval₂RingHom (Int.castRingHom R) v) q

/-- **The volume rule for the muon and the balance make `m_τ/m_e` irrational over `ℤ[q, v]`.**
Suppose `q` and `v` satisfy no polynomial relation over `ℤ`, `m_e ≠ 0`, and
`(q − 1)² m_μ = q² v m_e` (the relation `m_μ/m_e = v/ħ_q²`, cleared). If the balance holds, then
`D(q, v) · m_τ = N(q, v) · m_e` is impossible for integer polynomials `D ≠ 0` and `N`. -/
theorem muon_rule_and_koide_tau_not_rational {q v : R}
    (hqv : Function.Injective (evalQV q v)) (u : Fin 3 → R) (he : u 0 ≠ 0)
    (hmu : (q - 1) ^ 2 * u 1 ^ 2 = q ^ 2 * v * u 0 ^ 2) (hK : 3 * nsq u = 2 * tot u ^ 2)
    (D N : ℤ[X][X]) (hD : D ≠ 0) :
    evalQV q v D * u 2 ^ 2 ≠ evalQV q v N * u 0 ^ 2 := by
  intro ht
  have eq : evalQV q v X = q := by simp [evalQV]
  have ev : evalQV q v (C X) = v := by simp [evalQV]
  have hD' : evalQV q v D ≠ 0 := fun h => hD (hqv (by rw [h, map_zero]))
  have hq : q - 1 ≠ 0 := by
    intro h
    have h1 : (X : ℤ[X][X]) = 1 := hqv (by rw [eq, map_one]; linear_combination h)
    exact X_ne_C (1 : ℤ[X]) (by rw [h1, C_1])
  have hd : 0 < ((q - 1) * evalQV q v D) ^ 2 := by positivity
  have hs : 0 < u 0 ^ 2 := by positivity
  refine he (congrFun (koide_masses_not_rational noThree_int_two_variables (evalQV q v) hqv hd hs u
    ![((X - 1) * D) ^ 2, X ^ 2 * C X * D ^ 2, (X - 1) ^ 2 * D * N] ?_ hK) 0)
  intro i
  fin_cases i
  · simp [eq]; ring
  · simp [eq, ev]; linear_combination (evalQV q v D) ^ 2 * hmu
  · simp [eq]; linear_combination (q - 1) ^ 2 * evalQV q v D * ht

/-! ## The trace of the generation space itself -/

/-- On the three-dimensional generation space the ranks are `1` (singlet) and `2` (doublet). A
nonnegative root vector whose sector weights are in that ratio has two vanishing masses: every
product `uᵢ uⱼ` is zero. -/
theorem own_trace_forces_massless (u : Fin 3 → R) (h0 : ∀ i, 0 ≤ u i)
    (h : doubletW u = 2 * singletW u) :
    u 0 * u 1 = 0 ∧ u 1 * u 2 = 0 ∧ u 2 * u 0 = 0 := by
  unfold doubletW singletW nsq tot at h
  have a := mul_nonneg (h0 0) (h0 1)
  have b := mul_nonneg (h0 1) (h0 2)
  have c := mul_nonneg (h0 2) (h0 0)
  have e : u 0 * u 1 + u 1 * u 2 + u 2 * u 0 = 0 := by linarith
  refine ⟨?_, ?_, ?_⟩ <;> linarith

end Masses

end QOU.MassTheory.Backing.KoideRationalNoGo
