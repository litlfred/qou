/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.DividedPowerHurwitzRing
import MathlibExt.FormalBorelDividedPower
import MathlibExt.RingTheory.DividedPowers.ExpLog
import Mathlib.RingTheory.DividedPowers.DPMorphism
import Mathlib.RingTheory.DividedPowers.RatAlgebra
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Divided-Power Structure and Series Composition on the Augmentation Ideal (`DP-1`, `qou-w8fg`)

Constructs over **every commutative ring `[CommRing A]`** (`0 sorry`, `0` custom axioms,
`0` `[Field]` or `[Algebra ℚ A]` hypotheses in the core, `0` `ℝ`/`ℂ` imports, `0` `QOU.*` imports)
the canonical Grothendieck–Berthelot `DividedPowers` structure on the augmentation ideal
`augIdeal A = {f ∈ HurwitzSeries A | f.coeff 0 = 0}` ($\simeq X \cdot A\langle\langle X\rangle\rangle$)
together with general divided-power series composition, exponential, and logarithm mutual inverses,
and transports them into `PowerSeries A` along any divided-power ideal `(I, hI)`:

1. **§1. Augmentation Ideal, Exact Divided-Power Integration, & Differential Uniqueness:**
   - Defines `constCoeffHom A : HurwitzSeries A →+* A` and `augIdeal A := RingHom.ker (constCoeffHom A)`.
   - Constructs the division-free shift-right integral `dpIntegrate : HurwitzSeries A → HurwitzSeries A`,
     satisfying `dpDeriv (dpIntegrate f) = f` and `dpIntegrate (dpDeriv f) = f` on `augIdeal A` in
     every characteristic $p \ge 0$, yielding the four-line uniqueness principle
     `eq_of_coeff_zero_eq_of_dpDeriv_eq`.

2. **§2. Canonical `DividedPowers (augIdeal A)` over Arbitrary `[CommRing A]`:**
   - Defines computable divided powers `hurwitzDpowAux : ℕ → HurwitzSeries A → HurwitzSeries A` by
     `Γ_0(f) = 1`, `Γ_{m+1}(f) = dpIntegrate (Γ_m(f) * dpDeriv f)`, proving `n < m → (Γ_m(f))_n = 0`
     (`coeff_hurwitzDpowAux_eq_zero_of_lt`) and all eight axioms of Mathlib's `DividedPowers`:
     `dpow_null`, `dpow_zero`, `dpow_one`, `dpow_mem`, `dpow_add`, `dpow_mul`, `mul_dpow`, and
     `dpow_comp` (`Nat.uniformBell`), packaged as `dividedPowersAugIdeal A : DividedPowers (augIdeal A)`.

3. **§3. Divided-Power Series Composition Ring Homomorphism & `exp` / `log` Mutual Inverses:**
   - Defines `(G ∘_DP F)_n = ∑_{m=0}^n G_m · (Γ_m(F))_n` (`hurwitzComp`), proving the chain rule
     `dpDeriv_hurwitzComp` and packaging `hurwitzCompHom hF : HurwitzSeries A →+* HurwitzSeries A`
     for every `F ∈ augIdeal A`.
   - Defines `hurwitzExp F := expDP A ∘_DP F` and `hurwitzPdLog F := hurwitzLogGen A ∘_DP F`
     (`log(1 + F) = ∑_{m ≥ 1} (-1)^{m-1} (m-1)! Γ_m(F)` with **zero division**), proving over
     **every `[CommRing A]`**:
     * `dpDeriv_hurwitzExp`: `∂_DP (hurwitzExp F) = hurwitzExp F * ∂_DP F` (the moment–cumulant recursion!);
     * `hurwitzExp_add`: `hurwitzExp (F₁ + F₂) = hurwitzExp F₁ * hurwitzExp F₂`;
     * `one_add_mul_dpDeriv_hurwitzPdLog`: `(1 + F) * ∂_DP (hurwitzPdLog F) = ∂_DP F`;
     * `hurwitzExp_hurwitzPdLog`: `hurwitzExp (hurwitzPdLog F) = 1 + F`;
     * `hurwitzPdLog_hurwitzExp_sub_one`: `hurwitzPdLog (hurwitzExp K - 1) = K`.

4. **§4. Realisation in `PowerSeries A` Along Any Divided-Power Ideal `(I, hI)`:**
   - Constructs `evalHurwitzDP hI ha : HurwitzSeries A →+* PowerSeries A` sending
     `f ↦ DividedPowers.dpSeries hI f.coeff a = ∑_{n ≥ 0} f_n γ_n(a) X^n`, and proves that
     `dpExpCompose hI a κ` (`= evalHurwitzDP (hurwitzExp κ)`) and `dpLogCompose hI a F`
     (`= evalHurwitzDP (hurwitzPdLog F)`) satisfy the formal ODEs, exponential addition law, and
     exact mutual inverse identities in `A[[X]]` with zero `1/n!` division, specialising over any
     `ℚ`-algebra `[Algebra ℚ A]` to standard exponential generating series.

References:
- `-- Ref: [berthelot1974]` P. Berthelot, *Cohomologie cristalline des schémas de caractéristique p > 0*, LNM 407 (1974).
- N. Roby, *Les algèbres à puissances dividées*, Bull. Sci. Math. 89 (1965) 75–91.
- `-- Ref: [keigher1997]` W. F. Keigher, *On the ring of Hurwitz series*, Comm. Algebra 25 (1997) 1845–1859.
-/

set_option autoImplicit false

namespace MathlibExt.PowerSeriesDividedPowers

open Finset
open MathlibExt.DividedPowerHurwitzRing
open MathlibExt.DividedPowerHurwitzRing.HurwitzSeries

/-! ## §1. Augmentation Ideal, Shift-Right Integration, & Differential Uniqueness -/

section AugmentationAndIntegration

variable {A : Type*} [CommRing A]

/-- Constant-term ring homomorphism `HurwitzSeries A →+* A` (`f ↦ f_0`).

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — constant coefficient of Hurwitz series. -/
def constCoeffHom (A : Type*) [CommRing A] : HurwitzSeries A →+* A where
  toFun f := f.coeff 0
  map_one' := rfl
  map_mul' f g := by simp [coeff_mul]
  map_zero' := rfl
  map_add' _ _ := rfl

/-- `@[simp]` evaluation of `constCoeffHom`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `constCoeffHom` simp lemma. -/
@[simp]
theorem constCoeffHom_apply (f : HurwitzSeries A) : constCoeffHom A f = f.coeff 0 := rfl

/-- The augmentation ideal `{f : HurwitzSeries A | f.coeff 0 = 0}` generated by `γ_n` (`n ≥ 1`).

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — augmentation ideal of `HurwitzSeries`. -/
def augIdeal (A : Type*) [CommRing A] : Ideal (HurwitzSeries A) :=
  RingHom.ker (constCoeffHom A)

/-- Membership in `augIdeal A` is vanishing constant term `f.coeff 0 = 0`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `mem_augIdeal_iff`. -/
@[simp]
theorem mem_augIdeal_iff {f : HurwitzSeries A} : f ∈ augIdeal A ↔ f.coeff 0 = 0 :=
  RingHom.mem_ker

/-- Division-free divided-power integration `(∫ f)_0 = 0`, `(∫ f)_{n+1} = f_n` (`∫ γ_n = γ_{n+1}`).

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — formal integration on `HurwitzSeries`. -/
def dpIntegrate (f : HurwitzSeries A) : HurwitzSeries A :=
  ⟨fun n => match n with
    | 0 => 0
    | k + 1 => f.coeff k⟩

/-- Zero constant term of `dpIntegrate f`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `coeff_dpIntegrate_zero`. -/
@[simp]
theorem coeff_dpIntegrate_zero (f : HurwitzSeries A) : (dpIntegrate f).coeff 0 = 0 := rfl

/-- Successor coefficients of `dpIntegrate f`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `coeff_dpIntegrate_succ`. -/
@[simp]
theorem coeff_dpIntegrate_succ (f : HurwitzSeries A) (k : ℕ) :
    (dpIntegrate f).coeff (k + 1) = f.coeff k := rfl

/-- Every integrated Hurwitz series lies in `augIdeal A`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `dpIntegrate_mem_augIdeal`. -/
theorem dpIntegrate_mem_augIdeal (f : HurwitzSeries A) : dpIntegrate f ∈ augIdeal A := rfl

/-- `dpDeriv` is a left inverse to `dpIntegrate` over every `[CommRing A]`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `dpDeriv_dpIntegrate`. -/
@[simp]
theorem dpDeriv_dpIntegrate (f : HurwitzSeries A) : dpDeriv (dpIntegrate f) = f := by
  ext n
  rfl

/-- `dpIntegrate` is a left inverse to `dpDeriv` on `augIdeal A` over every `[CommRing A]`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `dpIntegrate_dpDeriv`. -/
theorem dpIntegrate_dpDeriv {f : HurwitzSeries A} (hf : f ∈ augIdeal A) :
    dpIntegrate (dpDeriv f) = f := by
  ext n
  cases n with
  | zero => exact (mem_augIdeal_iff.mp hf).symm
  | succ _ => rfl

omit [CommRing A] in
/-- **Fundamental Differential Uniqueness in `HurwitzSeries A`:**
two Hurwitz series over **any** `[CommRing A]` (including positive characteristic!) with equal
constant terms and equal divided-power derivatives are identical.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `eq_of_coeff_zero_eq_of_dpDeriv_eq`. -/
theorem eq_of_coeff_zero_eq_of_dpDeriv_eq {f g : HurwitzSeries A}
    (h0 : f.coeff 0 = g.coeff 0) (hd : dpDeriv f = dpDeriv g) : f = g := by
  ext n
  cases n with
  | zero => exact h0
  | succ k => exact congrArg (fun h => h.coeff k) hd

/-- Additivity of `dpDeriv`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `dpDeriv_add`. -/
@[simp]
theorem dpDeriv_add (f g : HurwitzSeries A) : dpDeriv (f + g) = dpDeriv f + dpDeriv g := by
  ext n; rfl

/-- Negation under `dpDeriv`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `dpDeriv_neg`. -/
@[simp]
theorem dpDeriv_neg (f : HurwitzSeries A) : dpDeriv (-f) = -dpDeriv f := by
  ext n; rfl

/-- Subtraction under `dpDeriv`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `dpDeriv_sub`. -/
@[simp]
theorem dpDeriv_sub (f g : HurwitzSeries A) : dpDeriv (f - g) = dpDeriv f - dpDeriv g := by
  ext n; rfl

/-- Derivative of `0` is `0`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `dpDeriv_zero`. -/
@[simp]
theorem dpDeriv_zero : dpDeriv (0 : HurwitzSeries A) = 0 := by
  ext n; rfl

/-- Derivative of `1` is `0`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `dpDeriv_one`. -/
@[simp]
theorem dpDeriv_one : dpDeriv (1 : HurwitzSeries A) = 0 := by
  ext n; simp

/-- Derivative of a constant `C c` is `0`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `dpDeriv_C`. -/
@[simp]
theorem dpDeriv_C (c : A) : dpDeriv (HurwitzSeries.C c) = 0 := by
  ext n; simp

/-- Derivative of `(m : HurwitzSeries A) * f`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `dpDeriv_natCast_mul`. -/
theorem dpDeriv_natCast_mul (m : ℕ) (f : HurwitzSeries A) :
    dpDeriv ((m : HurwitzSeries A) * f) = (m : HurwitzSeries A) * dpDeriv f := by
  have hc : (m : HurwitzSeries A) = HurwitzSeries.C (m : A) := rfl
  rw [hc, dpDeriv_mul, dpDeriv_C, zero_mul, zero_add]

/-- Finite-sum linearity of `dpDeriv`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `dpDeriv_sum`. -/
theorem dpDeriv_sum {ι : Type*} (s : Finset ι) (g : ι → HurwitzSeries A) :
    dpDeriv (∑ i ∈ s, g i) = ∑ i ∈ s, dpDeriv (g i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih => rw [sum_insert ha, dpDeriv_add, ih, sum_insert ha]

/-- Power rule `∂_DP (g^{m+1}) = (m + 1) · g^m · ∂_DP g` over any `[CommRing A]`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `dpDeriv_pow_succ`. -/
theorem dpDeriv_pow_succ (g : HurwitzSeries A) (m : ℕ) :
    dpDeriv (g ^ (m + 1)) = ((m + 1 : ℕ) : HurwitzSeries A) * g ^ m * dpDeriv g := by
  induction m with
  | zero => simp
  | succ k ih =>
    rw [pow_succ g (k + 1), dpDeriv_mul, ih]
    push_cast
    ring

end AugmentationAndIntegration

/-! ## §2. Computable Divided Powers `hurwitzDpowAux` & `DividedPowers (augIdeal A)` -/

section DividedPowerStructure

variable {A : Type*} [CommRing A]

/-- Computable divided-power recursion `Γ_0(f) = 1`, `Γ_{m+1}(f) = ∫ (Γ_m(f) · ∂_DP f)` on
`HurwitzSeries A` (`0` division, valid over every `[CommRing A]`).

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `hurwitzDpowAux`. -/
def hurwitzDpowAux : ℕ → HurwitzSeries A → HurwitzSeries A
  | 0, _ => 1
  | m + 1, f => dpIntegrate (hurwitzDpowAux m f * dpDeriv f)

/-- Zeroth divided power is `1`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `hurwitzDpowAux_zero`. -/
@[simp]
theorem hurwitzDpowAux_zero (f : HurwitzSeries A) : hurwitzDpowAux 0 f = 1 := rfl

/-- Successor unfolding of `hurwitzDpowAux`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `hurwitzDpowAux_succ`. -/
theorem hurwitzDpowAux_succ (m : ℕ) (f : HurwitzSeries A) :
    hurwitzDpowAux (m + 1) f = dpIntegrate (hurwitzDpowAux m f * dpDeriv f) := rfl

/-- Constant term of `hurwitzDpowAux (m + 1) f` is `0`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `coeff_zero_hurwitzDpowAux_succ`. -/
@[simp]
theorem coeff_zero_hurwitzDpowAux_succ (m : ℕ) (f : HurwitzSeries A) :
    (hurwitzDpowAux (m + 1) f).coeff 0 = 0 := rfl

/-- `hurwitzDpowAux m f ∈ augIdeal A` for every `m ≠ 0`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `hurwitzDpowAux_mem_augIdeal`. -/
theorem hurwitzDpowAux_mem_augIdeal {m : ℕ} (hm : m ≠ 0) (f : HurwitzSeries A) :
    hurwitzDpowAux m f ∈ augIdeal A := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hm
  rfl

/-- Chain rule `∂_DP (Γ_{m+1}(f)) = Γ_m(f) · ∂_DP f`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `dpDeriv_hurwitzDpowAux_succ`. -/
@[simp]
theorem dpDeriv_hurwitzDpowAux_succ (m : ℕ) (f : HurwitzSeries A) :
    dpDeriv (hurwitzDpowAux (m + 1) f) = hurwitzDpowAux m f * dpDeriv f :=
  dpDeriv_dpIntegrate _

/-- **Adic Valuation Lower Bound (`coeff_hurwitzDpowAux_eq_zero_of_lt`):**
`(Γ_m(f)).coeff n = 0` whenever `n < m`, guaranteeing finite degreewise sums for infinite series
compositions `∑_{m ≥ 0} g_m Γ_m(f)`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — adic nilpotence of `hurwitzDpowAux`. -/
theorem coeff_hurwitzDpowAux_eq_zero_of_lt {m n : ℕ} (hnm : n < m) (f : HurwitzSeries A) :
    (hurwitzDpowAux m f).coeff n = 0 := by
  induction m generalizing n with
  | zero => omega
  | succ k ih =>
    cases n with
    | zero => rfl
    | succ r =>
      rw [hurwitzDpowAux_succ, coeff_dpIntegrate_succ, coeff_mul]
      refine sum_eq_zero fun i hi => ?_
      have hir : i ≤ r := Nat.lt_succ_iff.mp (mem_range.mp hi)
      rw [ih (by omega : i < k), mul_zero, zero_mul]

/-- First divided power on `augIdeal A` is the identity `Γ_1(f) = f`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `hurwitzDpowAux_one`. -/
theorem hurwitzDpowAux_one {f : HurwitzSeries A} (hf : f ∈ augIdeal A) :
    hurwitzDpowAux 1 f = f := by
  rw [hurwitzDpowAux_succ, hurwitzDpowAux_zero, one_mul, dpIntegrate_dpDeriv hf]

/-- Divided power of `γ₁ = u^{[1]}` is `γ_m = u^{[m]}`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `hurwitzDpowAux_dpGamma_one`. -/
theorem hurwitzDpowAux_dpGamma_one (m : ℕ) :
    hurwitzDpowAux m (dpGamma 1 : HurwitzSeries A) = dpGamma m := by
  induction m with
  | zero => rfl
  | succ k ih =>
    have hd1 : dpDeriv (dpGamma 1 : HurwitzSeries A) = 1 := dpDeriv_dpGamma_succ 0
    rw [hurwitzDpowAux_succ, ih, hd1, mul_one]
    ext n
    cases n with
    | zero => simp
    | succ r => simp [Nat.add_right_cancel_iff]

/-- **Binomial Addition Law (`hurwitzDpowAux_add`):**
`Γ_m(f + g) = ∑_{(i, j) ∈ antidiagonal m} Γ_i(f) * Γ_j(g)` over every `[CommRing A]`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `dpow_add` on `HurwitzSeries`. -/
theorem hurwitzDpowAux_add (m : ℕ) (f g : HurwitzSeries A) :
    hurwitzDpowAux m (f + g) =
      ∑ p ∈ antidiagonal m, hurwitzDpowAux p.1 f * hurwitzDpowAux p.2 g := by
  induction m with
  | zero => simp
  | succ k ih =>
    apply eq_of_coeff_zero_eq_of_dpDeriv_eq
    · rw [coeff_zero_hurwitzDpowAux_succ, ← constCoeffHom_apply, map_sum]
      symm
      refine sum_eq_zero fun p hp => ?_
      rw [mem_antidiagonal] at hp
      rw [map_mul, constCoeffHom_apply, constCoeffHom_apply]
      rcases p with ⟨i, j⟩
      cases i with
      | zero =>
        have hj : j = k + 1 := by omega
        subst hj; simp
      | succ i' => simp
    · rw [dpDeriv_hurwitzDpowAux_succ, dpDeriv_add, ih, mul_add,
        Nat.sum_antidiagonal_eq_sum_range_succ (fun i j => hurwitzDpowAux i f * hurwitzDpowAux j g) k,
        Nat.sum_antidiagonal_eq_sum_range_succ (fun i j => hurwitzDpowAux i f * hurwitzDpowAux j g) (k + 1),
        dpDeriv_sum, sum_congr rfl fun i _ => dpDeriv_mul _ _, sum_add_distrib]
      congr 1
      · symm
        rw [sum_range_succ', hurwitzDpowAux_zero, dpDeriv_one, zero_mul, add_zero]
        symm
        rw [sum_mul]
        refine sum_congr rfl fun i _ => ?_
        rw [dpDeriv_hurwitzDpowAux_succ, Nat.succ_sub_succ_eq_sub]
        ring
      · symm
        rw [sum_range_succ, Nat.sub_self, hurwitzDpowAux_zero, dpDeriv_one, mul_zero, add_zero]
        symm
        rw [sum_mul]
        refine sum_congr rfl fun i hi => ?_
        have hik : i ≤ k := Nat.lt_succ_iff.mp (mem_range.mp hi)
        have hsub : k + 1 - i = (k - i) + 1 := by omega
        rw [hsub, dpDeriv_hurwitzDpowAux_succ]
        ring

/-- **Divided-Power Product Law (`mul_hurwitzDpowAux`):**
`Γ_m(f) * Γ_n(f) = C(m + n, m) · Γ_{m+n}(f)` over every `[CommRing A]`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `mul_dpow` on `HurwitzSeries`. -/
theorem mul_hurwitzDpowAux (m n : ℕ) (f : HurwitzSeries A) :
    hurwitzDpowAux m f * hurwitzDpowAux n f =
      (Nat.choose (m + n) m : HurwitzSeries A) * hurwitzDpowAux (m + n) f := by
  suffices ∀ s m n : ℕ, m + n = s →
      hurwitzDpowAux m f * hurwitzDpowAux n f =
        (Nat.choose (m + n) m : HurwitzSeries A) * hurwitzDpowAux (m + n) f from
    this (m + n) m n rfl
  intro s
  induction s with
  | zero =>
    intro m n hmn
    obtain ⟨rfl, rfl⟩ : m = 0 ∧ n = 0 := by omega
    simp
  | succ s ih =>
    intro m n hmn
    cases m with
    | zero => simp
    | succ a =>
      cases n with
      | zero => simp
      | succ b =>
        have hab : a + b + 1 = s := by omega
        apply eq_of_coeff_zero_eq_of_dpDeriv_eq
        · rw [← constCoeffHom_apply, ← constCoeffHom_apply, map_mul, map_mul,
            constCoeffHom_apply (hurwitzDpowAux (a + 1) f), coeff_zero_hurwitzDpowAux_succ,
            zero_mul, hmn, constCoeffHom_apply (hurwitzDpowAux (s + 1) f),
            coeff_zero_hurwitzDpowAux_succ, mul_zero]
        · rw [dpDeriv_mul, dpDeriv_hurwitzDpowAux_succ, dpDeriv_hurwitzDpowAux_succ,
            dpDeriv_natCast_mul]
          have ih1 := ih a (b + 1) (by omega)
          have ih2 := ih (a + 1) b (by omega)
          have heq1 : a + (b + 1) = s := by omega
          have heq2 : a + 1 + b = s := by omega
          have hsum_eq : a + 1 + (b + 1) = s + 1 := hmn
          have hpas : Nat.choose (s + 1) (a + 1) = Nat.choose s a + Nat.choose s (a + 1) :=
            Nat.choose_succ_succ s a
          calc hurwitzDpowAux a f * dpDeriv f * hurwitzDpowAux (b + 1) f +
                hurwitzDpowAux (a + 1) f * (hurwitzDpowAux b f * dpDeriv f)
              = (hurwitzDpowAux a f * hurwitzDpowAux (b + 1) f +
                  hurwitzDpowAux (a + 1) f * hurwitzDpowAux b f) * dpDeriv f := by ring
            _ = ((Nat.choose s a : HurwitzSeries A) * hurwitzDpowAux s f +
                  (Nat.choose s (a + 1) : HurwitzSeries A) * hurwitzDpowAux s f) * dpDeriv f := by
                  rw [ih1, ih2, heq1, heq2]
            _ = (Nat.choose (a + 1 + (b + 1)) (a + 1) : HurwitzSeries A) *
                  dpDeriv (hurwitzDpowAux (a + 1 + (b + 1)) f) := by
                  rw [hsum_eq, dpDeriv_hurwitzDpowAux_succ, hpas]
                  push_cast
                  ring

/-- **Scalar/Series Homogeneity Law (`hurwitzDpowAux_mul`):**
for any `g : HurwitzSeries A` and `f ∈ augIdeal A`, `Γ_m(g * f) = g^m * Γ_m(f)`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `dpow_mul` on `HurwitzSeries`. -/
theorem hurwitzDpowAux_mul (m : ℕ) (g : HurwitzSeries A) {f : HurwitzSeries A}
    (hf : f ∈ augIdeal A) :
    hurwitzDpowAux m (g * f) = g ^ m * hurwitzDpowAux m f := by
  induction m with
  | zero => simp
  | succ k ih =>
    apply eq_of_coeff_zero_eq_of_dpDeriv_eq
    · rw [coeff_zero_hurwitzDpowAux_succ, ← constCoeffHom_apply, map_mul,
        constCoeffHom_apply (hurwitzDpowAux (k + 1) f), coeff_zero_hurwitzDpowAux_succ, mul_zero]
    · have hf_mul : f * hurwitzDpowAux k f =
          ((k + 1 : ℕ) : HurwitzSeries A) * hurwitzDpowAux (k + 1) f := by
        calc f * hurwitzDpowAux k f
            = hurwitzDpowAux 1 f * hurwitzDpowAux k f := by rw [hurwitzDpowAux_one hf]
          _ = (Nat.choose (1 + k) 1 : HurwitzSeries A) * hurwitzDpowAux (1 + k) f :=
              mul_hurwitzDpowAux 1 k f
          _ = ((k + 1 : ℕ) : HurwitzSeries A) * hurwitzDpowAux (k + 1) f := by
              rw [Nat.add_comm 1 k, Nat.choose_one_right]
      rw [dpDeriv_hurwitzDpowAux_succ, ih, dpDeriv_mul g f, dpDeriv_mul (g ^ (k + 1)),
        dpDeriv_pow_succ, dpDeriv_hurwitzDpowAux_succ]
      calc g ^ k * hurwitzDpowAux k f * (dpDeriv g * f + g * dpDeriv f)
          = g ^ k * dpDeriv g * (f * hurwitzDpowAux k f) +
              g ^ (k + 1) * (hurwitzDpowAux k f * dpDeriv f) := by rw [pow_succ]; ring
        _ = ((k + 1 : ℕ) : HurwitzSeries A) * g ^ k * dpDeriv g * hurwitzDpowAux (k + 1) f +
              g ^ (k + 1) * (hurwitzDpowAux k f * dpDeriv f) := by rw [hf_mul]; ring

/-- **Iterated Divided-Power Composition (`hurwitzDpowAux_comp`):**
for `n ≠ 0`, `Γ_m(Γ_n(f)) = uniformBell(m, n) · Γ_{m * n}(f)` over every `[CommRing A]`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `dpow_comp` on `HurwitzSeries`. -/
theorem hurwitzDpowAux_comp (m : ℕ) {n : ℕ} (hn : n ≠ 0) (f : HurwitzSeries A) :
    hurwitzDpowAux m (hurwitzDpowAux n f) =
      (Nat.uniformBell m n : HurwitzSeries A) * hurwitzDpowAux (m * n) f := by
  obtain ⟨r, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn
  induction m with
  | zero => simp [Nat.uniformBell_zero_left]
  | succ k ih =>
    have hmn : (k + 1) * (r + 1) = (k * (r + 1) + r) + 1 := by ring
    apply eq_of_coeff_zero_eq_of_dpDeriv_eq
    · rw [coeff_zero_hurwitzDpowAux_succ, hmn, ← constCoeffHom_apply, map_mul,
        constCoeffHom_apply (hurwitzDpowAux (k * (r + 1) + r + 1) f),
        coeff_zero_hurwitzDpowAux_succ, mul_zero]
    · rw [dpDeriv_hurwitzDpowAux_succ, ih, dpDeriv_hurwitzDpowAux_succ r f,
        hmn, dpDeriv_natCast_mul, dpDeriv_hurwitzDpowAux_succ]
      have hmul := mul_hurwitzDpowAux (k * (r + 1)) r f
      have hch : Nat.choose (k * (r + 1) + r) (k * (r + 1)) =
          Nat.choose (k * (r + 1) + r) r :=
        Nat.choose_symm_add
      have hbell : Nat.uniformBell (k + 1) (r + 1) =
          Nat.choose (k * (r + 1) + r) r * Nat.uniformBell k (r + 1) := by
        simpa [Nat.add_sub_cancel] using Nat.uniformBell_succ_left k (r + 1)
      calc (Nat.uniformBell k (r + 1) : HurwitzSeries A) * hurwitzDpowAux (k * (r + 1)) f *
              (hurwitzDpowAux r f * dpDeriv f)
          = (Nat.uniformBell k (r + 1) : HurwitzSeries A) *
              (hurwitzDpowAux (k * (r + 1)) f * hurwitzDpowAux r f) * dpDeriv f := by ring
        _ = (Nat.uniformBell (k + 1) (r + 1) : HurwitzSeries A) *
              (hurwitzDpowAux (k * (r + 1) + r) f * dpDeriv f) := by
              rw [hmul, hch, hbell]
              push_cast
              ring

/-- **Canonical `DividedPowers` Structure on `augIdeal A ⊂ HurwitzSeries A` (`dividedPowersAugIdeal`):**
exists unconditionally over **every commutative ring `A`** (`0` characteristic or PD hypotheses on `A`).

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `DividedPowers` on `HurwitzSeries`. -/
noncomputable def dividedPowersAugIdeal (A : Type*) [CommRing A] :
    DividedPowers (augIdeal A) where
  dpow m f := open Classical in if f ∈ augIdeal A then hurwitzDpowAux m f else 0
  dpow_null hf := by classical exact if_neg hf
  dpow_zero {f} hf := by classical rw [if_pos hf]; rfl
  dpow_one {f} hf := by classical rw [if_pos hf, hurwitzDpowAux_one hf]
  dpow_mem {m f} hm hf := by classical rw [if_pos hf]; exact hurwitzDpowAux_mem_augIdeal hm f
  dpow_add {m f g} hf hg := by
    classical
    rw [if_pos ((augIdeal A).add_mem hf hg), hurwitzDpowAux_add]
    refine sum_congr rfl fun p _ => ?_
    rw [if_pos hf, if_pos hg]
  dpow_mul {m g f} hf := by
    classical
    rw [if_pos ((augIdeal A).mul_mem_left g hf), if_pos hf, hurwitzDpowAux_mul m g hf]
  mul_dpow {m n f} hf := by
    classical
    rw [if_pos hf, if_pos hf, if_pos hf, mul_hurwitzDpowAux]
  dpow_comp {m n f} hn hf := by
    classical
    rw [if_pos hf, if_pos (hurwitzDpowAux_mem_augIdeal hn f), if_pos hf, hurwitzDpowAux_comp m hn f]

/-- Agreement of `(dividedPowersAugIdeal A).dpow m f` with computable `hurwitzDpowAux m f` on `augIdeal A`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `dividedPowersAugIdeal_dpow_eq`. -/
theorem dividedPowersAugIdeal_dpow_eq (m : ℕ) {f : HurwitzSeries A} (hf : f ∈ augIdeal A) :
    (dividedPowersAugIdeal A).dpow m f = hurwitzDpowAux m f := by
  classical exact if_pos hf

end DividedPowerStructure

/-! ## §3. Divided-Power Series Composition, Chain Rule, & `exp` / `log` Mutual Inverses -/

section SeriesCompositionAndExpLog

variable {A : Type*} [CommRing A]

/-- **Divided-power formal series composition** `(G ∘_DP F)_n = ∑_{m=0}^n G_m · (Γ_m(F))_n`
over any `[CommRing A]`, requiring **zero division** and converging coefficientwise because
`(Γ_m(F))_n = 0` for `m > n`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `hurwitzComp`. -/
def hurwitzComp (G F : HurwitzSeries A) : HurwitzSeries A :=
  ⟨fun n => ∑ m ∈ range (n + 1), G.coeff m * (hurwitzDpowAux m F).coeff n⟩

/-- Coefficient formula for `hurwitzComp`, extendable to any finite bound `N ≥ n`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `coeff_hurwitzComp_of_le`. -/
theorem coeff_hurwitzComp_of_le (G F : HurwitzSeries A) {n N : ℕ} (hnN : n ≤ N) :
    (hurwitzComp G F).coeff n =
      ∑ m ∈ range (N + 1), G.coeff m * (hurwitzDpowAux m F).coeff n := by
  change (∑ m ∈ range (n + 1), _) = _
  refine sum_subset (Finset.range_mono (Nat.succ_le_succ hnN)) fun m _ hnot => ?_
  have hnm : n < m := by
    simp only [mem_range, not_lt] at hnot
    omega
  rw [coeff_hurwitzDpowAux_eq_zero_of_lt hnm, mul_zero]

/-- Constant term of `hurwitzComp G F` is `G.coeff 0`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `coeff_zero_hurwitzComp`. -/
@[simp]
theorem coeff_zero_hurwitzComp (G F : HurwitzSeries A) :
    (hurwitzComp G F).coeff 0 = G.coeff 0 := by
  change ∑ m ∈ range 1, G.coeff m * (hurwitzDpowAux m F).coeff 0 = G.coeff 0
  simp

/-- Composing a constant series `C c` with `F` returns `C c`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `hurwitzComp_C`. -/
@[simp]
theorem hurwitzComp_C (c : A) (F : HurwitzSeries A) :
    hurwitzComp (HurwitzSeries.C c) F = HurwitzSeries.C c := by
  ext n
  change ∑ m ∈ range (n + 1), (HurwitzSeries.C c).coeff m * (hurwitzDpowAux m F).coeff n = _
  rw [sum_eq_single 0]
  · cases n <;> simp
  · intro m _ hm0
    simp [hm0]
  · intro h0
    exact absurd (mem_range.mpr (Nat.zero_lt_succ n)) h0

/-- Composing `1` with `F` returns `1`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `hurwitzComp_one`. -/
@[simp]
theorem hurwitzComp_one (F : HurwitzSeries A) : hurwitzComp 1 F = 1 :=
  hurwitzComp_C 1 F

/-- Composing `0` with `F` returns `0`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `hurwitzComp_zero`. -/
@[simp]
theorem hurwitzComp_zero (F : HurwitzSeries A) : hurwitzComp 0 F = 0 := by
  have h0 : (0 : HurwitzSeries A) = HurwitzSeries.C 0 := by ext n; simp
  rw [h0, hurwitzComp_C]

/-- Left additivity of `hurwitzComp`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `hurwitzComp_add`. -/
theorem hurwitzComp_add (G₁ G₂ F : HurwitzSeries A) :
    hurwitzComp (G₁ + G₂) F = hurwitzComp G₁ F + hurwitzComp G₂ F := by
  ext n
  change (∑ m ∈ range (n + 1), (G₁.coeff m + G₂.coeff m) * (hurwitzDpowAux m F).coeff n) = _
  simp only [add_mul, sum_add_distrib]
  rfl

/-- Left subtraction under `hurwitzComp`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `hurwitzComp_sub`. -/
theorem hurwitzComp_sub (G₁ G₂ F : HurwitzSeries A) :
    hurwitzComp (G₁ - G₂) F = hurwitzComp G₁ F - hurwitzComp G₂ F := by
  ext n
  change (∑ m ∈ range (n + 1), (G₁.coeff m - G₂.coeff m) * (hurwitzDpowAux m F).coeff n) = _
  simp only [sub_mul, sum_sub_distrib]
  rfl

/-- Composing `γ_m` with `F` yields `hurwitzDpowAux m F`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `hurwitzComp_dpGamma`. -/
@[simp]
theorem hurwitzComp_dpGamma (m : ℕ) (F : HurwitzSeries A) :
    hurwitzComp (dpGamma m) F = hurwitzDpowAux m F := by
  ext n
  rw [coeff_hurwitzComp_of_le (dpGamma m) F (Nat.le_max_left n m),
    sum_eq_single m]
  · simp
  · intro k _ hkm
    simp [hkm]
  · intro hm
    exact absurd (mem_range.mpr (lt_of_le_of_lt (Nat.le_max_right n m) (Nat.lt_succ_self _))) hm

/-- **Divided-Power Chain Rule (`dpDeriv_hurwitzComp`):**
`∂_DP (G ∘_DP F) = ((∂_DP G) ∘_DP F) * ∂_DP F` over every `[CommRing A]`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `dpDeriv_hurwitzComp`. -/
theorem dpDeriv_hurwitzComp (G F : HurwitzSeries A) :
    dpDeriv (hurwitzComp G F) = hurwitzComp (dpDeriv G) F * dpDeriv F := by
  ext n
  rw [coeff_dpDeriv, coeff_mul]
  change (∑ m ∈ range (n + 2), G.coeff m * (hurwitzDpowAux m F).coeff (n + 1)) = _
  rw [sum_range_succ']
  have h0 : (hurwitzDpowAux 0 F).coeff (n + 1) = 0 := by simp
  rw [h0, mul_zero, add_zero]
  calc (∑ k ∈ range (n + 1), G.coeff (k + 1) * (hurwitzDpowAux (k + 1) F).coeff (n + 1))
      = ∑ k ∈ range (n + 1), G.coeff (k + 1) *
          (∑ i ∈ range (n + 1), (Nat.choose n i : A) *
            (hurwitzDpowAux k F).coeff i * (dpDeriv F).coeff (n - i)) := by
          refine sum_congr rfl fun k _ => ?_
          rw [hurwitzDpowAux_succ, coeff_dpIntegrate_succ, coeff_mul]
    _ = ∑ i ∈ range (n + 1), (Nat.choose n i : A) *
          (∑ k ∈ range (n + 1), (dpDeriv G).coeff k * (hurwitzDpowAux k F).coeff i) *
          (dpDeriv F).coeff (n - i) := by
          simp_rw [mul_sum, ← mul_assoc]
          rw [sum_comm]
          refine sum_congr rfl fun i _ => ?_
          rw [sum_mul]
          refine sum_congr rfl fun k _ => ?_
          simp only [coeff_dpDeriv]
          ring
    _ = ∑ i ∈ range (n + 1), (Nat.choose n i : A) *
          (hurwitzComp (dpDeriv G) F).coeff i * (dpDeriv F).coeff (n - i) := by
          refine sum_congr rfl fun i hi => ?_
          have hin : i ≤ n := Nat.lt_succ_iff.mp (mem_range.mp hi)
          rw [coeff_hurwitzComp_of_le (dpDeriv G) F hin]

/-- **Multiplicativity of Divided-Power Composition (`hurwitzComp_mul`):**
`(G₁ * G₂) ∘_DP F = (G₁ ∘_DP F) * (G₂ ∘_DP F)` over every `[CommRing A]`, proved by strong
degree induction via `dpDeriv_hurwitzComp` and `dpDeriv_mul`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `hurwitzComp_mul`. -/
theorem hurwitzComp_mul (G₁ G₂ F : HurwitzSeries A) :
    hurwitzComp (G₁ * G₂) F = hurwitzComp G₁ F * hurwitzComp G₂ F := by
  suffices ∀ n : ℕ, ∀ G₁ G₂ : HurwitzSeries A,
      (hurwitzComp (G₁ * G₂) F).coeff n = (hurwitzComp G₁ F * hurwitzComp G₂ F).coeff n by
    ext n
    exact this n G₁ G₂
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro G₁ G₂
    cases n with
    | zero =>
      simp [coeff_mul]
    | succ k =>
      rw [← coeff_dpDeriv, dpDeriv_hurwitzComp, dpDeriv_mul G₁ G₂, hurwitzComp_add,
        add_mul, coeff_add, coeff_mul, coeff_mul, ← coeff_dpDeriv, dpDeriv_mul, coeff_add,
        dpDeriv_hurwitzComp G₁ F, dpDeriv_hurwitzComp G₂ F]
      have h1 : (hurwitzComp (dpDeriv G₁ * G₂) F * dpDeriv F).coeff k =
          (hurwitzComp (dpDeriv G₁) F * dpDeriv F * hurwitzComp G₂ F).coeff k := by
        rw [mul_right_comm (hurwitzComp (dpDeriv G₁) F) (dpDeriv F) (hurwitzComp G₂ F),
          coeff_mul, coeff_mul]
        refine sum_congr rfl fun i hi => ?_
        have hik : i < k + 1 := mem_range.mp hi
        rw [ih i hik (dpDeriv G₁) G₂]
      have h2 : (hurwitzComp (G₁ * dpDeriv G₂) F * dpDeriv F).coeff k =
          (hurwitzComp G₁ F * (hurwitzComp (dpDeriv G₂) F * dpDeriv F)).coeff k := by
        rw [← mul_assoc (hurwitzComp G₁ F), coeff_mul, coeff_mul]
        refine sum_congr rfl fun i hi => ?_
        have hik : i < k + 1 := mem_range.mp hi
        rw [ih i hik G₁ (dpDeriv G₂)]
      rw [← coeff_mul, ← coeff_mul, h1, h2]

/-- **Divided-Power Composition Ring Homomorphism (`hurwitzCompHom`):**
for any `F : HurwitzSeries A`, `G ↦ G ∘_DP F` is a unital ring homomorphism
`HurwitzSeries A →+* HurwitzSeries A`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `hurwitzCompHom`. -/
def hurwitzCompHom (F : HurwitzSeries A) : HurwitzSeries A →+* HurwitzSeries A where
  toFun G := hurwitzComp G F
  map_one' := hurwitzComp_one F
  map_mul' G₁ G₂ := hurwitzComp_mul G₁ G₂ F
  map_zero' := hurwitzComp_zero F
  map_add' G₁ G₂ := hurwitzComp_add G₁ G₂ F

/-- **Divided-Power Exponential of a Series (`hurwitzExp`):**
`hurwitzExp F := expDP A ∘_DP F = ∑_{m ≥ 0} Γ_m(F)` (`0` division over every `[CommRing A]`).

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `hurwitzExp`. -/
def hurwitzExp (F : HurwitzSeries A) : HurwitzSeries A :=
  hurwitzComp (expDP A) F

/-- Constant term of `hurwitzExp F` is `1`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `coeff_zero_hurwitzExp`. -/
@[simp]
theorem coeff_zero_hurwitzExp (F : HurwitzSeries A) : (hurwitzExp F).coeff 0 = 1 := by
  simp [hurwitzExp, expDP, expDPScaled]

/-- `hurwitzExp 0 = 1`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `hurwitzExp_zero`. -/
@[simp]
theorem hurwitzExp_zero : hurwitzExp (0 : HurwitzSeries A) = 1 := by
  apply eq_of_coeff_zero_eq_of_dpDeriv_eq
  · simp
  · simp [hurwitzExp, dpDeriv_hurwitzComp]

/-- **Differential Equation of `hurwitzExp` (`dpDeriv_hurwitzExp`):**
`∂_DP (hurwitzExp F) = hurwitzExp F * ∂_DP F`, i.e. the exact integer moment–cumulant recursion
`(hurwitzExp F)_{n+1} = ∑_{i=0}^n C(n, i) F_{i+1} (hurwitzExp F)_{n-i}` over every `[CommRing A]`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `dpDeriv_hurwitzExp`. -/
theorem dpDeriv_hurwitzExp (F : HurwitzSeries A) :
    dpDeriv (hurwitzExp F) = hurwitzExp F * dpDeriv F := by
  unfold hurwitzExp
  rw [dpDeriv_hurwitzComp, dpDeriv_expDP]

/-- Explicit binomial moment–cumulant coefficient recurrence of `hurwitzExp F`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `coeff_succ_hurwitzExp`. -/
theorem coeff_succ_hurwitzExp (F : HurwitzSeries A) (n : ℕ) :
    (hurwitzExp F).coeff (n + 1) =
      ∑ i ∈ range (n + 1), (Nat.choose n i : A) * F.coeff (i + 1) * (hurwitzExp F).coeff (n - i) := by
  rw [← coeff_dpDeriv, dpDeriv_hurwitzExp, mul_comm, coeff_mul]
  rfl

/-- **Addition Law of `hurwitzExp` (`hurwitzExp_add`):**
`hurwitzExp (F₁ + F₂) = hurwitzExp F₁ * hurwitzExp F₂` over **every `[CommRing A]`**.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `hurwitzExp_add`. -/
theorem hurwitzExp_add (F₁ F₂ : HurwitzSeries A) :
    hurwitzExp (F₁ + F₂) = hurwitzExp F₁ * hurwitzExp F₂ := by
  have hinv : ∀ G : HurwitzSeries A, hurwitzExp G * hurwitzExp (-G) = 1 := fun G => by
    apply eq_of_coeff_zero_eq_of_dpDeriv_eq
    · rw [← constCoeffHom_apply, map_mul]
      simp
    · rw [dpDeriv_mul, dpDeriv_hurwitzExp, dpDeriv_hurwitzExp, dpDeriv_neg, dpDeriv_one]
      ring
  have hQ : hurwitzExp (-F₁) * hurwitzExp (-F₂) * hurwitzExp (F₁ + F₂) = 1 := by
    apply eq_of_coeff_zero_eq_of_dpDeriv_eq
    · rw [← constCoeffHom_apply, ← constCoeffHom_apply (1 : HurwitzSeries A),
        map_mul, map_mul, map_one]
      simp
    · rw [dpDeriv_mul, dpDeriv_mul (hurwitzExp (-F₁)) (hurwitzExp (-F₂)),
        dpDeriv_hurwitzExp (-F₁), dpDeriv_hurwitzExp (-F₂), dpDeriv_hurwitzExp (F₁ + F₂),
        dpDeriv_neg, dpDeriv_neg, dpDeriv_add, dpDeriv_one]
      ring
  calc hurwitzExp (F₁ + F₂)
      = (hurwitzExp F₁ * hurwitzExp (-F₁)) * (hurwitzExp F₂ * hurwitzExp (-F₂)) *
          hurwitzExp (F₁ + F₂) := by rw [hinv F₁, hinv F₂, one_mul, one_mul]
    _ = (hurwitzExp F₁ * hurwitzExp F₂) *
          (hurwitzExp (-F₁) * hurwitzExp (-F₂) * hurwitzExp (F₁ + F₂)) := by ring
    _ = hurwitzExp F₁ * hurwitzExp F₂ := by rw [hQ, mul_one]

/-- Unit inverse `hurwitzExp F * hurwitzExp (-F) = 1`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `hurwitzExp_mul_neg`. -/
theorem hurwitzExp_mul_neg (F : HurwitzSeries A) :
    hurwitzExp F * hurwitzExp (-F) = 1 := by
  rw [← hurwitzExp_add, add_neg_cancel, hurwitzExp_zero]

/-- Universal divided-power logarithm template `log(1 + u) = ∑_{k ≥ 0} (-1)^k k! γ_{k+1}(u)`
with **pure integer coefficients and zero division**.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `hurwitzLogGen`. -/
def hurwitzLogGen (A : Type*) [CommRing A] : HurwitzSeries A :=
  ⟨fun n => match n with
    | 0 => 0
    | k + 1 => (-1 : A) ^ k * (k.factorial : A)⟩

/-- `(1 + γ₁) * ∂_DP (hurwitzLogGen A) = 1` in `HurwitzSeries A`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `one_add_dpGamma_one_mul_dpDeriv_logGen`. -/
theorem one_add_dpGamma_one_mul_dpDeriv_logGen :
    (1 + dpGamma 1 : HurwitzSeries A) * dpDeriv (hurwitzLogGen A) = 1 := by
  ext n
  rw [add_mul, one_mul, coeff_add, coeff_dpDeriv]
  cases n with
  | zero =>
    have h0 : (dpGamma 1 * dpDeriv (hurwitzLogGen A)).coeff 0 = 0 := by simp [coeff_mul]
    rw [h0]
    simp [hurwitzLogGen]
  | succ k =>
    have hmul : (dpGamma 1 * dpDeriv (hurwitzLogGen A)).coeff (k + 1) =
        ((k + 1 : ℕ) : A) * (hurwitzLogGen A).coeff (k + 1) := by
      rw [coeff_mul, sum_eq_single 1]
      · simp [Nat.choose_one_right]
      · intro i _ hi1
        simp [hi1]
      · intro h1
        exact absurd (mem_range.mpr (by omega)) h1
    rw [hmul]
    simp only [hurwitzLogGen, Nat.factorial_succ, pow_succ, coeff_one, Nat.add_eq_zero_iff,
      one_ne_zero, and_false, ↓reduceIte]
    push_cast
    ring

/-- **Divided-Power Logarithm Composition (`hurwitzPdLog`):**
`hurwitzPdLog F := hurwitzLogGen A ∘_DP F = ∑_{m ≥ 1} (-1)^{m-1} (m - 1)! Γ_m(F)`
for `F ∈ augIdeal A`, i.e. `log(1 + F)` with **zero division**.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `hurwitzPdLog`. -/
def hurwitzPdLog (F : HurwitzSeries A) : HurwitzSeries A :=
  hurwitzComp (hurwitzLogGen A) F

/-- Constant term of `hurwitzPdLog F` is `0`, so `hurwitzPdLog F ∈ augIdeal A`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `hurwitzPdLog_mem_augIdeal`. -/
theorem hurwitzPdLog_mem_augIdeal (F : HurwitzSeries A) : hurwitzPdLog F ∈ augIdeal A := by
  rw [mem_augIdeal_iff, hurwitzPdLog, coeff_zero_hurwitzComp]
  rfl

/-- **Logarithmic Differential Identity (`one_add_mul_dpDeriv_hurwitzPdLog`):**
for every `F ∈ augIdeal A`, `(1 + F) * ∂_DP (hurwitzPdLog F) = ∂_DP F`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `one_add_mul_dpDeriv_hurwitzPdLog`. -/
theorem one_add_mul_dpDeriv_hurwitzPdLog {F : HurwitzSeries A} (hF : F ∈ augIdeal A) :
    (1 + F) * dpDeriv (hurwitzPdLog F) = dpDeriv F := by
  have hhom := congrArg (hurwitzCompHom F) (one_add_dpGamma_one_mul_dpDeriv_logGen (A := A))
  simp only [map_mul, map_add, map_one, hurwitzCompHom, RingHom.coe_mk, MonoidHom.coe_mk,
    OneHom.coe_mk, hurwitzComp_dpGamma, hurwitzDpowAux_one hF] at hhom
  unfold hurwitzPdLog
  rw [dpDeriv_hurwitzComp, ← mul_assoc, hhom, one_mul]

/-- **Exact Exponential–Logarithm Right Inverse (`hurwitzExp_hurwitzPdLog`):**
for **every** `[CommRing A]` and `F ∈ augIdeal A`, `hurwitzExp (hurwitzPdLog F) = 1 + F`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `hurwitzExp_hurwitzPdLog`. -/
theorem hurwitzExp_hurwitzPdLog {F : HurwitzSeries A} (hF : F ∈ augIdeal A) :
    hurwitzExp (hurwitzPdLog F) = 1 + F := by
  set L := hurwitzPdLog F
  have h1 : hurwitzExp (-L) * (1 + F) = 1 := by
    apply eq_of_coeff_zero_eq_of_dpDeriv_eq
    · rw [← constCoeffHom_apply, ← constCoeffHom_apply (1 : HurwitzSeries A),
        map_mul, map_add, map_one, constCoeffHom_apply F,
        mem_augIdeal_iff.mp hF, add_zero, constCoeffHom_apply, coeff_zero_hurwitzExp, mul_one]
    · rw [dpDeriv_mul, dpDeriv_hurwitzExp (-L), dpDeriv_neg, dpDeriv_add, dpDeriv_one, zero_add]
      calc hurwitzExp (-L) * -dpDeriv L * (1 + F) + hurwitzExp (-L) * dpDeriv F
          = hurwitzExp (-L) * (dpDeriv F - (1 + F) * dpDeriv L) := by ring
        _ = 0 := by rw [one_add_mul_dpDeriv_hurwitzPdLog hF, sub_self, mul_zero]
        _ = dpDeriv 1 := dpDeriv_one.symm
  calc hurwitzExp L
      = hurwitzExp L * (hurwitzExp (-L) * (1 + F)) := by rw [h1, mul_one]
    _ = (hurwitzExp L * hurwitzExp (-L)) * (1 + F) := by ring
    _ = 1 + F := by rw [hurwitzExp_mul_neg, one_mul]

/-- **Exact Logarithm–Exponential Left Inverse (`hurwitzPdLog_hurwitzExp_sub_one`):**
for **every** `[CommRing A]` and `K ∈ augIdeal A`, `hurwitzPdLog (hurwitzExp K - 1) = K`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `hurwitzPdLog_hurwitzExp_sub_one`. -/
theorem hurwitzPdLog_hurwitzExp_sub_one {K : HurwitzSeries A} (hK : K ∈ augIdeal A) :
    hurwitzPdLog (hurwitzExp K - 1) = K := by
  set F := hurwitzExp K - 1
  have hF : F ∈ augIdeal A := by
    rw [mem_augIdeal_iff]
    simp [F]
  have h1F : 1 + F = hurwitzExp K := by simp [F]
  apply eq_of_coeff_zero_eq_of_dpDeriv_eq
  · rw [mem_augIdeal_iff.mp (hurwitzPdLog_mem_augIdeal F), mem_augIdeal_iff.mp hK]
  · have hlog := one_add_mul_dpDeriv_hurwitzPdLog hF
    have hdF : dpDeriv F = hurwitzExp K * dpDeriv K := by
      simp [F, dpDeriv_hurwitzExp]
    rw [h1F, hdF] at hlog
    calc dpDeriv (hurwitzPdLog F)
        = (hurwitzExp (-K) * hurwitzExp K) * dpDeriv (hurwitzPdLog F) := by
            rw [mul_comm (hurwitzExp (-K)), hurwitzExp_mul_neg, one_mul]
      _ = hurwitzExp (-K) * (hurwitzExp K * dpDeriv (hurwitzPdLog F)) := by ring
      _ = hurwitzExp (-K) * (hurwitzExp K * dpDeriv K) := by rw [hlog]
      _ = (hurwitzExp K * hurwitzExp (-K)) * dpDeriv K := by ring
      _ = dpDeriv K := by rw [hurwitzExp_mul_neg, one_mul]

end SeriesCompositionAndExpLog

/-! ## §4. Realisation in `PowerSeries A` Along Any Divided-Power Ideal `(I, hI)` -/

section PowerSeriesRealisation

variable {A : Type*} [CommRing A] {I : Ideal A} (hI : DividedPowers I)

/-- Evaluation ring homomorphism `HurwitzSeries A →+* PowerSeries A` along `a ∈ I`, mapping
`f = ∑ f_n γ_n(u)` to `DividedPowers.dpSeries hI f.coeff a = ∑ f_n γ_n(a) X^n ∈ A[[X]]`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `evalHurwitzDP`. -/
noncomputable def evalHurwitzDP {a : A} (ha : a ∈ I) : HurwitzSeries A →+* PowerSeries A where
  toFun f := DividedPowers.dpSeries hI f.coeff a
  map_one' := by
    ext n
    by_cases hn : n = 0
    · subst hn; simp [DividedPowers.dpSeries, hI.dpow_zero ha]
    · simp [DividedPowers.dpSeries, hn]
  map_mul' f g := by
    change DividedPowers.dpSeries hI (f * g).coeff a = _
    rw [DividedPowers.dpSeries_mul hI ha]
    congr 1
    funext n
    rw [coeff_mul, DividedPowers.binConv,
      Nat.sum_antidiagonal_eq_sum_range_succ (fun i j => (n.choose i : A) * f.coeff i * g.coeff j) n]
  map_zero' := by ext n; simp [DividedPowers.dpSeries]
  map_add' f g := by ext n; simp [DividedPowers.dpSeries, add_mul]

/-- Composed divided-power exponential `exp(∑_{n ≥ 1} κ_n γ_n(a) X^n)` in `PowerSeries A`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `dpExpCompose`. -/
noncomputable def dpExpCompose (a : A) (κ : HurwitzSeries A) : PowerSeries A :=
  DividedPowers.dpSeries hI (hurwitzExp κ).coeff a

/-- Composed divided-power logarithm `log(1 + ∑_{n ≥ 1} μ_n γ_n(a) X^n)` in `PowerSeries A`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `dpLogCompose`. -/
noncomputable def dpLogCompose (a : A) (F : HurwitzSeries A) : PowerSeries A :=
  DividedPowers.dpSeries hI (hurwitzPdLog F).coeff a

/-- **Power-Series Exponential ODE, Addition Law, & `exp`–`log` Mutual Inverses (`dpExpCompose_properties`):**
for any `[CommRing A]`, `hI : DividedPowers I`, `a ∈ I`, and `K₁, K₂, F ∈ augIdeal A`:
1. `d/dX (dpExpCompose hI a K₁) = d/dX (dpSeries hI K₁.coeff a) * dpExpCompose hI a K₁`;
2. `dpExpCompose hI a (K₁ + K₂) = dpExpCompose hI a K₁ * dpExpCompose hI a K₂`;
3. `dpExpCompose hI a (hurwitzPdLog F) = 1 + dpSeries hI F.coeff a`;
4. `dpLogCompose hI a (hurwitzExp K₁ - 1) = dpSeries hI K₁.coeff a`.

    TODO upstream: `Mathlib.RingTheory.DividedPowers.PowerSeries` — `dpExpCompose` & `dpLogCompose` laws. -/
theorem dpExpCompose_and_dpLogCompose_laws {a : A} (ha : a ∈ I)
    {K₁ K₂ F : HurwitzSeries A} (hK₁ : K₁ ∈ augIdeal A) (hF : F ∈ augIdeal A) :
    PowerSeries.derivative A (dpExpCompose hI a K₁) =
        PowerSeries.derivative A (DividedPowers.dpSeries hI K₁.coeff a) * dpExpCompose hI a K₁ ∧
      dpExpCompose hI a (K₁ + K₂) = dpExpCompose hI a K₁ * dpExpCompose hI a K₂ ∧
      dpExpCompose hI a (hurwitzPdLog F) = 1 + DividedPowers.dpSeries hI F.coeff a ∧
      dpLogCompose hI a (hurwitzExp K₁ - 1) = DividedPowers.dpSeries hI K₁.coeff a := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · refine DividedPowers.moment_cumulant_ode hI ha (hurwitzExp K₁).coeff K₁.coeff fun n => ?_
    rw [coeff_succ_hurwitzExp, DividedPowers.binConv,
      Nat.sum_antidiagonal_eq_sum_range_succ
        (fun i j => (n.choose i : A) * K₁.coeff (i + 1) * (hurwitzExp K₁).coeff j) n]
  · change evalHurwitzDP hI ha (hurwitzExp (K₁ + K₂)) =
        evalHurwitzDP hI ha (hurwitzExp K₁) * evalHurwitzDP hI ha (hurwitzExp K₂)
    rw [hurwitzExp_add, map_mul]
  · change evalHurwitzDP hI ha (hurwitzExp (hurwitzPdLog F)) = 1 + evalHurwitzDP hI ha F
    rw [hurwitzExp_hurwitzPdLog hF, map_add, map_one]
  · change DividedPowers.dpSeries hI (hurwitzPdLog (hurwitzExp K₁ - 1)).coeff a = _
    rw [hurwitzPdLog_hurwitzExp_sub_one hK₁]

end PowerSeriesRealisation

end MathlibExt.PowerSeriesDividedPowers
