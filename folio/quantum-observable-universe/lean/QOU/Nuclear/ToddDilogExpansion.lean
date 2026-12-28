import Mathlib.NumberTheory.Bernoulli
import MathlibExt.RingTheory.DividedPowers.ExpLog
import Mathlib.Tactic

/-!
# The `q → 1` dilogarithm expansion as a divided-power & formal Todd-operator identity (`qou-vipn`)

1. **Denominator-free `[CommRing R]` divided-power formulation (`section DividedPowerTodd`, `0` `1/n!`, `0` `1/m²`):**
   Over **any** commutative ring `R` with divided-power ideal `(I, hI)` and `ħ ∈ I`, let `b : ℕ → R`
   satisfy the integer Todd binomial recursion `IsToddSeq b`:
   $$\sum_{i + j = n,\; j \ge 1} (-1)^{j+1} \binom{n}{i}\, b_i = [n = 1].$$
   Then the `m²`-cleared divided-power `xᵐ` series `toddPochClearedDP hI b ħ m := dpSeries hI b (m ħ)`
   satisfies over **every `[CommRing R]`** (requiring zero `[Field]`, zero `1/n!`, and zero `1/m²`):
   * `toddPochClearedDP_spec`: `toddPochClearedDP hI b ħ m * (1 - exp(-m ħ X)) = (m ħ) X`;
   * `coeff_toddPochClearedDP`: the `Xⁿ` coefficient is `b_n · mⁿ · γ_n(ħ)`;
   * `toddPochClearedDoubleDP_eq_expansion`: double-series identity against the denominator-free
     positive-index polylogarithm `polylogPos R n = ∑_{m ≥ 0} mⁿ xᵐ`;
   * `dpSeries_cayleyKummerTodd_eq_diff` & `dpSeries_dyadicCayleyKummerTodd_eq_diff`: the
     Cayley–Kummer twist `(cⁿ - 1) b_n` and universal dyadic von Staudt–Clausen / Fermat twist
     `2ⁿ (2ⁿ - 1) b_n` correspond in `R⟦X⟧` to `Todd(c a X) - Todd(a X)` and
     `Todd(4 a X) - Todd(2 a X)`.

2. **Unconditional `ℚ` / `[Algebra ℚ A]` Bernoulli recursion bridge (`section BernoulliRecursionBridge`):**
   * `bernoulli'_isToddSeq`: proves for **all `n : ℕ`** (`0 sorry`) that `bernoulli' : ℕ → ℚ`
     satisfies `IsToddSeq bernoulli'`, deduced from `bernoulli'PowerSeries ℚ * (1 - e^{-X}) = X`
     by clearing `n!` via `Nat.choose_mul_factorial_mul_factorial`;
   * `algebraMap_bernoulli'_isToddSeq`: transports `IsToddSeq` to any `[CommRing A] [Algebra ℚ A]`;
   * `dyadicToddInt`, `dyadicToddInt_eq_dyadicCayleyKummer`,
     `dyadicCayleyKummer_bernoulli'_mem_int`, & `bernoulli'_eq_dyadicToddInt_div`:
     defines the pure-integer division-free recurrence `d_0 = 0`,
     `d_{m+1} = [m = 0] + ∑_{i=0}^m C(m+1, i) (-2)^{m-i} d_i ∈ ℤ`, and proves for **all `n : ℕ`**
     (`0 sorry`) that `2ⁿ (2ⁿ - 1) B'_n = (dyadicToddInt n : ℚ) ∈ ℤ` (plus explicit table check
     `dyadicCayleyKummer_bernoulli'_int_through_12` through `n = 12`).

3. **`ℚ`-algebra specialization (`[CommRing A] [Algebra ℚ A]`, §7c; over a characteristic-zero
   field this is the former `[Field A] [CharZero A]` statement):**
   Retains the normalized series `hbarLogPochCoeff A m = m⁻² · Todd(mħ)` (with `m⁻¹` the image of
   `(m : ℚ)⁻¹`) and double-series expansion
   `−ħ · log (x; e^{−ħ})_∞ = Σ_{n ≥ 0} (B'_n / n!) · ħⁿ · Li_{2−n}(x)` (`hbarLogPoch_eq_todd_expansion`).

Audit: `/mnt/project-files/qou-categorify-audit/analytic-steps-ranked-2026-11-15.md`, item 11; bean `qou-vipn`.
-/

namespace QOU.QBeta.ToddDilogExpansion

open PowerSeries
open scoped BigOperators Nat

/-! ### 1. Denominator-free `[CommRing R]` divided-power Todd & Cayley–Kummer identities (`qou-vipn`) -/

section DividedPowerTodd

/-- **Integer Todd binomial recursion** over any commutative ring `R`:
`∑_{i + j = n, j ≥ 1} (-1)^{j+1} C(n, i) b_i = [n = 1]`. -/
def IsToddSeq {R : Type*} [CommRing R] (b : ℕ → R) : Prop :=
  ∀ n : ℕ,
    DividedPowers.binConv b (fun j => if j = 0 then (0 : R) else (-1) ^ (j + 1)) n =
      if n = 1 then 1 else 0

/-- Evaluating `IsToddSeq b` at `n = 1` forces `b 0 = 1` over every `[CommRing R]`. -/
theorem isToddSeq_zero {R : Type*} [CommRing R] {b : ℕ → R} (hb : IsToddSeq b) : b 0 = 1 := by
  have h1 := hb 1
  have hant : Finset.antidiagonal 1 = {(0, 1), (1, 0)} := by decide
  unfold DividedPowers.binConv at h1
  rw [hant, Finset.sum_insert (by decide), Finset.sum_singleton] at h1
  simpa using h1

variable {R : Type*} [CommRing R] {I : Ideal R} (hI : DividedPowers I)

/-- **`m²`-cleared divided-power `xᵐ` coefficient** of `−ħ · log (x; e^{−ħ})_∞` over `[CommRing R]`:
`toddPochClearedDP hI b ħ m = ∑_{n ≥ 0} b_n γ_n(m ħ) Xⁿ`, with zero `1/n!` and zero `1/m²`. -/
noncomputable def toddPochClearedDP (b : ℕ → R) (ħ : R) (m : ℕ) : PowerSeries R :=
  DividedPowers.dpSeries hI b ((m : R) * ħ)

/-- **Defining `[CommRing R]` equation (`0` division):**
`toddPochClearedDP hI b ħ m · (1 − exp(−m ħ X)) = (m ħ) X` whenever `ħ ∈ I` and `IsToddSeq b`. -/
theorem toddPochClearedDP_spec {b : ℕ → R} {ħ : R} (hħ : ħ ∈ I) (hb : IsToddSeq b) (m : ℕ) :
    toddPochClearedDP hI b ħ m * DividedPowers.oneSubExpNeg hI ((m : R) * ħ) =
      C ((m : R) * ħ) * X :=
  DividedPowers.todd_mul_oneSubExpNeg hI (I.mul_mem_left (m : R) hħ) b hb

/-- **Divided-power `Xⁿ` coefficient (`0` factorial denominators):**
`coeff n (toddPochClearedDP hI b ħ m) = b_n · mⁿ · γ_n(ħ)`. -/
theorem coeff_toddPochClearedDP (b : ℕ → R) {ħ : R} (hħ : ħ ∈ I) (m n : ℕ) :
    coeff n (toddPochClearedDP hI b ħ m) = b n * (m : R) ^ n * hI.dpow n ħ := by
  rw [toddPochClearedDP, DividedPowers.dpSeries, coeff_mk, hI.dpow_mul hħ]
  ring

/-- Denominator-free formal polylogarithm `Li_{-n}(x) = ∑_{m ≥ 0} mⁿ xᵐ` over `[CommRing R]`. -/
def polylogPos (R : Type*) [CommRing R] (n : ℕ) : PowerSeries R :=
  mk fun m => (m : R) ^ n

/-- **`[CommRing R]` Double-Series Divided-Power Todd Expansion (`0` `[Field]`):**
the `(m, n)` coefficient of `mk (toddPochClearedDP hI b ħ)` is `b_n · γ_n(ħ) · coeff_m(Li_{-n})`. -/
theorem toddPochClearedDoubleDP_eq_expansion (b : ℕ → R) {ħ : R} (hħ : ħ ∈ I) :
    (mk (toddPochClearedDP hI b ħ) : PowerSeries (PowerSeries R)) =
      mk fun m => mk fun n => b n * hI.dpow n ħ * coeff m (polylogPos R n) := by
  ext m n
  rw [coeff_mk, coeff_mk, coeff_mk, coeff_toddPochClearedDP hI b hħ m n, polylogPos, coeff_mk]
  ring

/-- **Cayley–Kummer twisted Todd sequence** `(cⁿ - 1) · b_n` over `[CommRing R]`. -/
def cayleyKummerTodd (c : ℕ) (b : ℕ → R) (n : ℕ) : R :=
  ((c : R) ^ n - 1) * b n

/-- **Cayley–Kummer Generating-Function Identity over `[CommRing R]`:**
`∑ (cⁿ - 1) b_n γ_n(a) Xⁿ = Todd_DP(c a) − Todd_DP(a)`. -/
theorem dpSeries_cayleyKummerTodd_eq_diff (c : ℕ) (b : ℕ → R) {a : R} (ha : a ∈ I) :
    DividedPowers.dpSeries hI (cayleyKummerTodd c b) a =
      DividedPowers.dpSeries hI b ((c : R) * a) - DividedPowers.dpSeries hI b a := by
  ext n
  simp only [DividedPowers.dpSeries, cayleyKummerTodd, map_sub, coeff_mk, hI.dpow_mul ha]
  ring

/-- **Universal Dyadic Cayley–Kummer Twist** `2ⁿ (2ⁿ - 1) · b_n` (which clears all von Staudt–Clausen
primes `p = 2` via `2ⁿ` and odd `(p - 1) ∣ n` via Fermat's `2ⁿ ≡ 1 (mod p)`). -/
def dyadicCayleyKummerTodd (b : ℕ → R) (n : ℕ) : R :=
  ((2 : R) ^ n * ((2 : R) ^ n - 1)) * b n

/-- **Dyadic Cayley–Kummer Generating-Function Identity over `[CommRing R]`:**
`∑ 2ⁿ(2ⁿ - 1) b_n γ_n(a) Xⁿ = Todd_DP(4 a) − Todd_DP(2 a)`. -/
theorem dpSeries_dyadicCayleyKummerTodd_eq_diff (b : ℕ → R) {a : R} (ha : a ∈ I) :
    DividedPowers.dpSeries hI (dyadicCayleyKummerTodd b) a =
      DividedPowers.dpSeries hI b ((4 : R) * a) - DividedPowers.dpSeries hI b ((2 : R) * a) := by
  ext n
  have h4 : ((4 : R) * a) = ((4 : ℕ) : R) * a := by norm_num
  have h2 : ((2 : R) * a) = ((2 : ℕ) : R) * a := by norm_num
  simp only [DividedPowers.dpSeries, dyadicCayleyKummerTodd, map_sub, coeff_mk, hI.dpow_mul ha]
  have hpow : (4 : R) ^ n = (2 : R) ^ n * (2 : R) ^ n := by
    rw [← mul_pow]
    norm_num
  rw [hpow]
  ring

end DividedPowerTodd

/-! ### 2. `ℚ`-algebra Todd–dilogarithm series & unconditional `bernoulli'` bridge

Over any commutative `ℚ`-algebra `A` (§7c: the rational coefficients `1/m`, `1/m²`, `B'_n/n!` enter
through `algebraMap ℚ A`; over a characteristic-zero field these are the former `(m : A)⁻¹` etc.). -/

section FieldTodd

variable (A : Type*) [CommRing A] [Algebra ℚ A]

/-- The Todd series `t/(1 − e^{−t}) = Σ_n B'_n tⁿ/n!`. -/
noncomputable abbrev todd : PowerSeries A := bernoulli'PowerSeries A

/-- **Defining equation of the Todd series:** `Todd(t) · (1 − e^{−t}) = t`. -/
theorem todd_mul_one_sub_exp_neg : todd A * (1 - evalNegHom (exp A)) = X := by
  have h := congrArg (· * evalNegHom (exp A)) (bernoulli'PowerSeries_mul_exp_sub_one A)
  simp only at h
  have hee : exp A * evalNegHom (exp A) = 1 := exp_mul_exp_neg_eq_one
  calc todd A * (1 - evalNegHom (exp A))
      = bernoulli'PowerSeries A * (exp A - 1) * evalNegHom (exp A) := by
        rw [mul_assoc, sub_mul, hee, one_mul]
    _ = X := by rw [h, mul_assoc, hee, mul_one]

/-- `1 − e^{−mħ}`, i.e. `1 − qᵐ` at `q = e^{−ħ}`. -/
noncomputable def oneSubQPow (m : ℕ) : PowerSeries A := 1 - rescale (m : A) (evalNegHom (exp A))

/-- **The `xᵐ` coefficient of `−ħ · log (x; e^{−ħ})_∞`**, i.e. `ħ/(m(1 − e^{−mħ}))`, as
`m⁻² · Todd(mħ)` (`m⁻¹ := algebraMap ℚ A (m⁻¹)`). -/
noncomputable def hbarLogPochCoeff (m : ℕ) : PowerSeries A :=
  C (algebraMap ℚ A ((m : ℚ)⁻¹) ^ 2) * rescale (m : A) (todd A)

omit [Algebra ℚ A] in
theorem rescale_X' (a : A) : rescale a (X : PowerSeries A) = C a * X := by
  ext n; rw [coeff_rescale, coeff_C_mul, coeff_X]; split_ifs with h <;> simp [h]

/-- `hbarLogPochCoeff m` satisfies `F · (1 − e^{−mħ}) = ħ/m`. -/
theorem hbarLogPochCoeff_spec (m : ℕ) (hm : m ≠ 0) :
    hbarLogPochCoeff A m * oneSubQPow A m = C (algebraMap ℚ A ((m : ℚ)⁻¹)) * X := by
  have hm' : (m : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr hm
  have h := congrArg (rescale (m : A)) (todd_mul_one_sub_exp_neg A)
  rw [map_mul, map_sub, map_one, rescale_X'] at h
  rw [hbarLogPochCoeff, oneSubQPow, mul_assoc, h, ← mul_assoc, ← map_mul]
  congr 2
  rw [← map_natCast (algebraMap ℚ A) m, ← map_pow, ← map_mul]
  congr 1
  rw [sq, mul_assoc, inv_mul_cancel₀ hm', mul_one]

theorem oneSubQPow_ne_zero [Nontrivial A] (m : ℕ) (hm : m ≠ 0) : oneSubQPow A m ≠ 0 := by
  intro h
  have h1 := congrArg (coeff 1) h
  have hm' : (m : A) ≠ 0 := by
    rw [← map_natCast (algebraMap ℚ A) m]
    exact (map_ne_zero_iff _ (algebraMap ℚ A).injective).mpr (Nat.cast_ne_zero.mpr hm)
  simp [oneSubQPow, evalNegHom, coeff_rescale, coeff_exp] at h1
  exact hm' h1

/-- **Uniqueness:** the equation `F · (1 − e^{−mħ}) = ħ/m` determines `F`. -/
theorem hbarLogPochCoeff_unique (m : ℕ) (hm : m ≠ 0) {F : PowerSeries A}
    (hF : F * oneSubQPow A m = C (algebraMap ℚ A ((m : ℚ)⁻¹)) * X) :
    F = hbarLogPochCoeff A m := by
  have hm' : (m : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr hm
  have h := congrArg (rescale (m : A)) (todd_mul_one_sub_exp_neg A)
  rw [map_mul, map_sub, map_one, rescale_X'] at h
  -- `oneSubQPow · Todd(mħ) = m X`, so `(F − hbar) · (m X) = 0`
  have key : ∀ G : PowerSeries A, G * oneSubQPow A m = C (algebraMap ℚ A ((m : ℚ)⁻¹)) * X →
      G * (C (m : A) * X) = C (algebraMap ℚ A ((m : ℚ)⁻¹)) * X * rescale (m : A) (todd A) := by
    intro G hG
    rw [← hG, ← h, oneSubQPow]; ring
  have hdiff : (F - hbarLogPochCoeff A m) * (C (m : A) * X) = 0 := by
    rw [sub_mul, key F hF, key _ (hbarLogPochCoeff_spec A m hm), sub_self]
  have hmu : C (algebraMap ℚ A ((m : ℚ)⁻¹)) * C (m : A) = 1 := by
    rw [← map_natCast (algebraMap ℚ A) m, ← map_mul, ← map_mul, inv_mul_cancel₀ hm', map_one,
      map_one]
  have hX : (F - hbarLogPochCoeff A m) * X = 0 := by
    have := congrArg (· * C (algebraMap ℚ A ((m : ℚ)⁻¹))) hdiff
    simp only [zero_mul] at this
    rw [← this]
    calc (F - hbarLogPochCoeff A m) * X
        = (F - hbarLogPochCoeff A m) * X * (C (algebraMap ℚ A ((m : ℚ)⁻¹)) * C (m : A)) := by
          rw [hmu, mul_one]
      _ = _ := by ring
  have h0 : F - hbarLogPochCoeff A m = 0 := by
    ext n
    have := congrArg (coeff (n + 1)) hX
    simpa [coeff_succ_mul_X] using this
  exact sub_eq_zero.mp h0

/-- The formal polylogarithm `Li_{2−n}(x) = Σ_{m ≥ 1} m^{n−2} xᵐ`. -/
noncomputable def polylogNeg (n : ℕ) : PowerSeries A :=
  mk fun m => algebraMap ℚ A ((m : ℚ) ^ n / (m : ℚ) ^ 2)

/-- **The `ħⁿ xᵐ` coefficient** is `(B'_n/n!) · m^{n−2}`. -/
theorem coeff_hbarLogPochCoeff (m n : ℕ) :
    coeff n (hbarLogPochCoeff A m) =
      algebraMap ℚ A (bernoulli' n / n.factorial) * coeff m (polylogNeg A n) := by
  rw [hbarLogPochCoeff, coeff_C_mul, coeff_rescale, todd, bernoulli'PowerSeries, coeff_mk,
    polylogNeg, coeff_mk, ← map_natCast (algebraMap ℚ A) m, ← map_pow, ← map_pow, ← map_mul,
    ← map_mul, ← map_mul]
  congr 1
  ring

/-- `−ħ · log (x; e^{−ħ})_∞` as a power series in `x` with coefficients in `A⟦ħ⟧`. -/
noncomputable def hbarLogPoch : PowerSeries (PowerSeries A) := mk (hbarLogPochCoeff A)

/-- **The Todd expansion**, coefficient by coefficient:
`−ħ · log (x; e^{−ħ})_∞ = Σ_n (B'_n/n!) ħⁿ Li_{2−n}(x)`. -/
theorem hbarLogPoch_eq_todd_expansion :
    hbarLogPoch A = mk fun m => mk fun n =>
      algebraMap ℚ A (bernoulli' n / n.factorial) * coeff m (polylogNeg A n) := by
  ext m n
  rw [hbarLogPoch, coeff_mk, coeff_mk, coeff_mk, coeff_hbarLogPochCoeff]

/-- The leading term is `Li₂`: the `ħ⁰` coefficient of each `xᵐ` is `1/m²`. -/
theorem coeff_zero_hbarLogPochCoeff (m : ℕ) :
    coeff 0 (hbarLogPochCoeff A m) = algebraMap ℚ A (1 / (m : ℚ) ^ 2) := by
  rw [coeff_hbarLogPochCoeff, polylogNeg, coeff_mk, ← map_mul]; congr 1; simp

/-- The first correction is `−½ log(1 − x)`: the `ħ¹` coefficient of each `xᵐ` is
`1/(2m)`. -/
theorem coeff_one_hbarLogPochCoeff (m : ℕ) :
    coeff 1 (hbarLogPochCoeff A m) = algebraMap ℚ A (1 / (2 * (m : ℚ))) := by
  rw [coeff_hbarLogPochCoeff, polylogNeg, coeff_mk, bernoulli'_one, ← map_mul]
  congr 1
  rcases eq_or_ne (m : ℚ) 0 with h | h
  · rw [h]; simp
  · simp only [Nat.factorial_one, Nat.cast_one, div_one, pow_one]
    rw [sq, div_mul_cancel_left₀ h]
    simp only [one_div, mul_inv]

end FieldTodd

/-! ### 3. Unconditional All-`n` Proof That `bernoulli'` Solves `IsToddSeq` (`qou-vipn`) -/

section BernoulliRecursionBridge

/-- **All-orders Bernoulli–Todd binomial recursion theorem (`qou-vipn`):**
`bernoulli' : ℕ → ℚ` satisfies the integer binomial recursion `IsToddSeq` for **every** `n : ℕ`. -/
theorem bernoulli'_isToddSeq : IsToddSeq (bernoulli' : ℕ → ℚ) := by
  intro n
  have hmul := congrArg (fun f : PowerSeries ℚ => (n ! : ℚ) * coeff n f)
    (todd_mul_one_sub_exp_neg ℚ)
  dsimp only at hmul
  have hrhs : (n ! : ℚ) * coeff n (X : PowerSeries ℚ) = if n = 1 then 1 else 0 := by
    rw [coeff_X]
    split_ifs with hn
    · subst hn; norm_num
    · ring
  rw [hrhs, coeff_mul, Finset.mul_sum] at hmul
  rw [← hmul]
  unfold DividedPowers.binConv
  refine Finset.sum_congr rfl fun ⟨i, j⟩ hp => ?_
  have hp_eq : i + j = n := Finset.mem_antidiagonal.mp hp
  have hle : i ≤ n := by omega
  have hsub : n - i = j := by omega
  have hc1 : coeff i (todd ℚ) = bernoulli' i / (i ! : ℚ) := by
    simp [todd, bernoulli'PowerSeries]
  have hc2 : coeff j (1 - evalNegHom (exp ℚ)) =
      if j = 0 then 0 else (-1 : ℚ) ^ (j + 1) / (j ! : ℚ) := by
    by_cases hj : j = 0
    · subst hj
      rw [map_sub, evalNegHom, coeff_rescale, coeff_exp]
      simp
    · simp only [map_sub, coeff_one, hj, if_false, evalNegHom, coeff_rescale, coeff_exp,
        Algebra.algebraMap_self, RingHom.id_apply, pow_succ]
      ring
  rw [hc1, hc2]
  by_cases hj : j = 0
  · simp [hj]
  · simp only [hj, if_false]
    have hf1 : (i ! : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero i)
    have hf2 : (j ! : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero j)
    have hchoose : (n ! : ℚ) = (n.choose i : ℚ) * (i ! : ℚ) * (j ! : ℚ) := by
      have hnat := (Nat.choose_mul_factorial_mul_factorial hle).symm
      rw [hsub] at hnat
      exact_mod_cast hnat
    rw [hchoose]
    symm
    calc ((n.choose i : ℚ) * (i ! : ℚ) * (j ! : ℚ)) *
          (bernoulli' i / (i ! : ℚ) * ((-1 : ℚ) ^ (j + 1) / (j ! : ℚ)))
        = (n.choose i : ℚ) * ((i ! : ℚ) * (bernoulli' i / (i ! : ℚ))) *
            ((j ! : ℚ) * ((-1 : ℚ) ^ (j + 1) / (j ! : ℚ))) := by ring
      _ = (n.choose i : ℚ) * bernoulli' i * (-1 : ℚ) ^ (j + 1) := by
            rw [mul_div_cancel₀ _ hf1, mul_div_cancel₀ _ hf2]

/-- Over any `ℚ`-algebra `A`, `n ↦ algebraMap ℚ A (bernoulli' n)` satisfies `IsToddSeq`. -/
theorem algebraMap_bernoulli'_isToddSeq (A : Type*) [CommRing A] [Algebra ℚ A] :
    IsToddSeq (fun n => algebraMap ℚ A (bernoulli' n)) := by
  intro n
  have h := congrArg (algebraMap ℚ A) (bernoulli'_isToddSeq n)
  have hr : algebraMap ℚ A (if n = 1 then (1 : ℚ) else 0) = if n = 1 then 1 else 0 := by
    split_ifs <;> simp
  unfold DividedPowers.binConv at h ⊢
  rw [map_sum, hr] at h
  refine (Finset.sum_congr rfl fun p _ => ?_).trans h
  dsimp only
  split_ifs <;> simp [map_mul, map_pow]

/-- **Pure-integer (zero-division!) dyadic Cayley–Kummer Todd recurrence** `d_n = 2ⁿ (2ⁿ - 1) B'_n`:
derived from `(Todd(4t) - Todd(2t)) · ((1 + e^{-2t})/2) = t`, where `(1 + e^{-2t})/2` has divided-power
coefficients `1` at `j = 0` and `-(-2)^{j-1} ∈ ℤ` for all `j ≥ 1`. -/
def dyadicToddInt : ℕ → ℤ
  | 0 => 0
  | m + 1 =>
    (if m = 0 then 1 else 0) +
      ∑ i : Fin (m + 1), (Nat.choose (m + 1) i.1 : ℤ) * (-2 : ℤ) ^ (m - i.1) * dyadicToddInt i.1
decreasing_by exact i.2

@[simp] theorem dyadicToddInt_zero : dyadicToddInt 0 = 0 := by
  rw [dyadicToddInt]

theorem dyadicToddInt_succ (m : ℕ) :
    dyadicToddInt (m + 1) =
      (if m = 0 then 1 else 0) +
        ∑ i ∈ Finset.range (m + 1),
          (Nat.choose (m + 1) i : ℤ) * (-2 : ℤ) ^ (m - i) * dyadicToddInt i := by
  conv_lhs => rw [dyadicToddInt]
  exact congrArg ((if m = 0 then (1 : ℤ) else 0) + ·)
    (Fin.sum_univ_eq_sum_range
      (fun i => (Nat.choose (m + 1) i : ℤ) * (-2 : ℤ) ^ (m - i) * dyadicToddInt i) (m + 1))

private lemma rescale_two_evalNeg_exp_sq :
    rescale (2 : ℚ) (evalNegHom (exp ℚ)) * rescale (2 : ℚ) (evalNegHom (exp ℚ)) =
      rescale (4 : ℚ) (evalNegHom (exp ℚ)) := by
  ext n
  rw [coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk, coeff_rescale, evalNegHom,
    coeff_rescale, coeff_exp]
  simp only [Algebra.algebraMap_self, eq_ratCast, Rat.cast_div, Rat.cast_one, Rat.cast_natCast]
  have hn_ne : (n ! : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero n)
  apply mul_left_cancel₀ hn_ne
  rw [Finset.mul_sum]
  have hrhs : (n ! : ℚ) * ((4 : ℚ) ^ n * ((-1 : ℚ) ^ n * (1 / (n ! : ℚ)))) =
      ((-2 : ℚ) + (-2 : ℚ)) ^ n := by
    have h4 : (-2 : ℚ) + (-2 : ℚ) = -(4 : ℚ) := by norm_num
    rw [h4, neg_eq_neg_one_mul (4 : ℚ), mul_pow]
    calc (n ! : ℚ) * ((4 : ℚ) ^ n * ((-1 : ℚ) ^ n * (1 / (n ! : ℚ))))
        = (-1 : ℚ) ^ n * (4 : ℚ) ^ n * ((n ! : ℚ) * (1 / (n ! : ℚ))) := by ring
      _ = (-1 : ℚ) ^ n * (4 : ℚ) ^ n := by rw [mul_one_div_cancel hn_ne, mul_one]
  rw [hrhs, add_pow]
  refine Finset.sum_congr rfl fun i hi => ?_
  have hle : i ≤ n := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
  simp only [coeff_rescale, coeff_exp, Algebra.algebraMap_self, eq_ratCast, Rat.cast_div,
    Rat.cast_one, Rat.cast_natCast]
  have hf1 : (i ! : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero i)
  have hf2 : ((n - i)! : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero (n - i))
  have hchoose : (n ! : ℚ) = (n.choose i : ℚ) * (i ! : ℚ) * ((n - i)! : ℚ) := by
    exact_mod_cast (Nat.choose_mul_factorial_mul_factorial hle).symm
  have hneg_i : (2 : ℚ) ^ i * (-1 : ℚ) ^ i = (-2 : ℚ) ^ i := by
    rw [← mul_pow]; norm_num
  have hneg_ni : (2 : ℚ) ^ (n - i) * (-1 : ℚ) ^ (n - i) = (-2 : ℚ) ^ (n - i) := by
    rw [← mul_pow]; norm_num
  rw [hchoose, ← hneg_i, ← hneg_ni]
  calc ((n.choose i : ℚ) * (i ! : ℚ) * ((n - i)! : ℚ)) *
        ((2 : ℚ) ^ i * ((-1 : ℚ) ^ i * (1 / (i ! : ℚ))) *
          ((2 : ℚ) ^ (n - i) * ((-1 : ℚ) ^ (n - i) * (1 / ((n - i)! : ℚ)))))
      = ((2 : ℚ) ^ i * (-1 : ℚ) ^ i) * ((2 : ℚ) ^ (n - i) * (-1 : ℚ) ^ (n - i)) *
          (n.choose i : ℚ) * ((i ! : ℚ) * (1 / (i ! : ℚ))) *
          (((n - i)! : ℚ) * (1 / ((n - i)! : ℚ))) := by ring
    _ = ((2 : ℚ) ^ i * (-1 : ℚ) ^ i) * ((2 : ℚ) ^ (n - i) * (-1 : ℚ) ^ (n - i)) *
          (n.choose i : ℚ) := by
          rw [mul_one_div_cancel hf1, mul_one_div_cancel hf2, mul_one, mul_one]

/-- **Generating-function identity `(Todd(4t) - Todd(2t)) · (1 + e^{-2t}) = 2t` in `PowerSeries ℚ`:** -/
theorem dyadicToddDiff_mul_one_add_exp_neg_two :
    (rescale (4 : ℚ) (todd ℚ) - rescale (2 : ℚ) (todd ℚ)) *
        (1 + rescale (2 : ℚ) (evalNegHom (exp ℚ))) =
      2 * (X : PowerSeries ℚ) := by
  set E2 : PowerSeries ℚ := rescale (2 : ℚ) (evalNegHom (exp ℚ))
  set E4 : PowerSeries ℚ := rescale (4 : ℚ) (evalNegHom (exp ℚ))
  have h1sub2 : 1 - E2 = oneSubQPow ℚ 2 := by simp [E2, oneSubQPow]
  have h1sub4 : 1 - E4 = oneSubQPow ℚ 4 := by simp [E4, oneSubQPow]
  have hprod : (1 + E2) * (1 - E2) = 1 - E4 := by
    calc (1 + E2) * (1 - E2) = 1 - E2 * E2 := by ring
      _ = 1 - E4 := by rw [rescale_two_evalNeg_exp_sq]
  have ht4 : rescale (4 : ℚ) (todd ℚ) * (1 - E4) = C (4 : ℚ) * X := by
    have h := congrArg (rescale (4 : ℚ)) (todd_mul_one_sub_exp_neg ℚ)
    simpa [E4, map_mul, map_sub, map_one, rescale_X'] using h
  have ht2 : rescale (2 : ℚ) (todd ℚ) * (1 - E2) = C (2 : ℚ) * X := by
    have h := congrArg (rescale (2 : ℚ)) (todd_mul_one_sub_exp_neg ℚ)
    simpa [E2, map_mul, map_sub, map_one, rescale_X'] using h
  apply mul_right_cancel₀ (b := 1 - E2)
  · rw [h1sub2]; exact oneSubQPow_ne_zero ℚ 2 (by decide)
  · calc (rescale (4 : ℚ) (todd ℚ) - rescale (2 : ℚ) (todd ℚ)) * (1 + E2) * (1 - E2)
        = rescale (4 : ℚ) (todd ℚ) * ((1 + E2) * (1 - E2)) -
            rescale (2 : ℚ) (todd ℚ) * (1 - E2) * (1 + E2) := by ring
      _ = C (4 : ℚ) * X - (C (2 : ℚ) * X) * (1 + E2) := by rw [hprod, ht4, ht2]
      _ = (2 : PowerSeries ℚ) * X * (1 - E2) := by
          have hc4 : C (4 : ℚ) = (4 : PowerSeries ℚ) := map_ofNat C 4
          have hc2 : C (2 : ℚ) = (2 : PowerSeries ℚ) := map_ofNat C 2
          rw [hc4, hc2]; ring

/-- **All-Orders Integrality & Recurrence Theorem (`qou-vipn`, `0 sorry`):**
for **every** `n : ℕ`, `2ⁿ (2ⁿ - 1) B'_n` in `ℚ` equals the integer `(dyadicToddInt n : ℚ)`. -/
theorem dyadicToddInt_eq_dyadicCayleyKummer (n : ℕ) :
    (dyadicToddInt n : ℚ) = dyadicCayleyKummerTodd (bernoulli' : ℕ → ℚ) n := by
  induction n using Nat.strong_induction_on with
  | h k ih =>
    cases k with
    | zero =>
      simp [dyadicCayleyKummerTodd]
    | succ m =>
      set D : PowerSeries ℚ := rescale (4 : ℚ) (todd ℚ) - rescale (2 : ℚ) (todd ℚ)
      set E2 : PowerSeries ℚ := rescale (2 : ℚ) (evalNegHom (exp ℚ))
      have hD_coeff : ∀ r : ℕ, (r ! : ℚ) * coeff r D = dyadicCayleyKummerTodd (bernoulli' : ℕ → ℚ) r := by
        intro r
        have hrf : (r ! : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero r)
        simp only [D, map_sub, coeff_rescale, todd, bernoulli'PowerSeries, coeff_mk,
          dyadicCayleyKummerTodd, Algebra.algebraMap_self, RingHom.id_apply]
        have hpow : (4 : ℚ) ^ r = (2 : ℚ) ^ r * (2 : ℚ) ^ r := by rw [← mul_pow]; norm_num
        rw [hpow]
        linear_combination
          ((2 : ℚ) ^ r * (2 : ℚ) ^ r - (2 : ℚ) ^ r) * mul_div_cancel₀ (bernoulli' r) hrf
      have hmul := congrArg (fun f : PowerSeries ℚ => ((m + 1)! : ℚ) * coeff (m + 1) f)
        dyadicToddDiff_mul_one_add_exp_neg_two
      dsimp only at hmul
      have hrhs : ((m + 1)! : ℚ) * coeff (m + 1) (2 * X : PowerSeries ℚ) =
          2 * (if m = 0 then (1 : ℚ) else 0) := by
        have h2c : (2 : PowerSeries ℚ) = C (2 : ℚ) := (map_ofNat C 2).symm
        rw [h2c, coeff_C_mul, coeff_X]
        by_cases hm0 : m = 0
        · subst hm0; norm_num
        · simp [hm0]
      rw [hrhs, coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk, Finset.mul_sum,
        Finset.sum_range_succ] at hmul
      have htop : ((m + 1)! : ℚ) * (coeff (m + 1) D * coeff (m + 1 - (m + 1)) (1 + E2)) =
          2 * dyadicCayleyKummerTodd (bernoulli' : ℕ → ℚ) (m + 1) := by
        rw [Nat.sub_self]
        have hc0 : coeff 0 (1 + E2) = 2 := by
          change coeff 0 (1 + rescale (2 : ℚ) (evalNegHom (exp ℚ))) = 2
          rw [map_add, coeff_rescale, evalNegHom, coeff_rescale, coeff_exp]
          simp
          norm_num
        rw [hc0, ← mul_assoc, hD_coeff (m + 1)]
        ring
      have hlow : (∑ i ∈ Finset.range (m + 1),
            ((m + 1)! : ℚ) * (coeff i D * coeff (m + 1 - i) (1 + E2))) =
          -2 * ∑ i ∈ Finset.range (m + 1),
            ((Nat.choose (m + 1) i : ℚ) * (-2 : ℚ) ^ (m - i) *
              dyadicCayleyKummerTodd (bernoulli' : ℕ → ℚ) i) := by
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl fun i hi => ?_
        have hi_lt : i < m + 1 := Finset.mem_range.mp hi
        have hle : i ≤ m + 1 := Nat.le_of_lt hi_lt
        have hsub_pos : m + 1 - i = (m - i) + 1 := by omega
        have hcE : coeff (m + 1 - i) (1 + E2) =
            ((-2 : ℚ) ^ ((m - i) + 1)) / (((m + 1 - i)! : ℚ)) := by
          rw [hsub_pos]
          simp only [E2, map_add, coeff_one, Nat.succ_ne_zero, if_false, zero_add,
            coeff_rescale, evalNegHom, coeff_exp, Algebra.algebraMap_self,
            eq_ratCast, Rat.cast_div, Rat.cast_one, Rat.cast_natCast]
          have hneg : (2 : ℚ) ^ (m - i + 1) * (-1 : ℚ) ^ (m - i + 1) = (-2 : ℚ) ^ (m - i + 1) := by
            rw [← mul_pow]; norm_num
          have hdiv : ((-2 : ℚ) ^ (m - i + 1)) / (((m - i + 1)! : ℚ)) =
              (-2 : ℚ) ^ (m - i + 1) * (1 / (((m - i + 1)! : ℚ))) := by ring
          rw [hdiv, ← hneg]
          ring
        have hchoose : ((m + 1)! : ℚ) =
            (Nat.choose (m + 1) i : ℚ) * (i ! : ℚ) * ((m + 1 - i)! : ℚ) := by
          exact_mod_cast (Nat.choose_mul_factorial_mul_factorial hle).symm
        have hf2 : ((m + 1 - i)! : ℚ) ≠ 0 :=
          Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero (m + 1 - i))
        rw [hcE, hchoose]
        have hterm : (Nat.choose (m + 1) i : ℚ) * (i ! : ℚ) * ((m + 1 - i)! : ℚ) *
              (coeff i D * ((-2 : ℚ) ^ (m - i + 1) / ((m + 1 - i)! : ℚ))) =
            (Nat.choose (m + 1) i : ℚ) * ((i ! : ℚ) * coeff i D) *
              ((-2 : ℚ) ^ (m - i + 1) * (((m + 1 - i)! : ℚ) / ((m + 1 - i)! : ℚ))) := by ring
        rw [hterm, div_self hf2, mul_one, hD_coeff i, pow_succ]
        ring
      rw [hlow, htop] at hmul
      have hrec_q : dyadicCayleyKummerTodd (bernoulli' : ℕ → ℚ) (m + 1) =
          (if m = 0 then (1 : ℚ) else 0) +
            ∑ i ∈ Finset.range (m + 1),
              (Nat.choose (m + 1) i : ℚ) * (-2 : ℚ) ^ (m - i) *
                dyadicCayleyKummerTodd (bernoulli' : ℕ → ℚ) i := by
        linarith
      rw [hrec_q, dyadicToddInt_succ]
      push_cast
      congr 1
      refine Finset.sum_congr rfl fun i hi => ?_
      rw [ih i (Finset.mem_range.mp hi)]

/-- **Universal Dyadic Bernoulli Denominator Clearance (`qou-vipn`):**
for **every** `n : ℕ`, `2ⁿ (2ⁿ - 1) B'_n` is an integer. -/
theorem dyadicCayleyKummer_bernoulli'_mem_int (n : ℕ) :
    ∃ z : ℤ, dyadicCayleyKummerTodd (bernoulli' : ℕ → ℚ) n = (z : ℚ) :=
  ⟨dyadicToddInt n, (dyadicToddInt_eq_dyadicCayleyKummer n).symm⟩

/-- **Single-Division Bernoulli Formula (`qou-vipn`):**
for every `n ≥ 1`, `bernoulli' n` is recovered from the pure-integer sequence `dyadicToddInt n`
by a single division by `2ⁿ (2ⁿ - 1)`. -/
theorem bernoulli'_eq_dyadicToddInt_div {n : ℕ} (hn : 1 ≤ n) :
    bernoulli' n = (dyadicToddInt n : ℚ) / ((2 : ℚ) ^ n * ((2 : ℚ) ^ n - 1)) := by
  have hpow_gt : (1 : ℚ) < (2 : ℚ) ^ n := by
    exact one_lt_pow₀ (by norm_num) (by omega)
  have hden : (2 : ℚ) ^ n * ((2 : ℚ) ^ n - 1) ≠ 0 :=
    mul_ne_zero (by positivity) (sub_ne_zero.mpr hpow_gt.ne')
  rw [dyadicToddInt_eq_dyadicCayleyKummer n, dyadicCayleyKummerTodd,
    mul_div_cancel_left₀ _ hden]

/-- Explicit pure-integer values of `dyadicToddInt n = 2ⁿ (2ⁿ - 1) B'_n ∈ ℤ` for `0 ≤ n ≤ 12`. -/
def dyadicCayleyKummerIntTable : ℕ → ℤ
  | 0 => 0
  | 1 => 1
  | 2 => 2
  | 4 => -8
  | 6 => 96
  | 8 => -2176
  | 10 => 79360
  | 12 => -4245504
  | _ => 0

/-- **Exact Integer-Clearance Table through `n = 12` (`qou-vipn`):** -/
theorem dyadicCayleyKummer_bernoulli'_int_through_12 :
    ∀ n ≤ 12,
      dyadicCayleyKummerTodd (bernoulli' : ℕ → ℚ) n = (dyadicCayleyKummerIntTable n : ℚ) := by
  have d0 : dyadicToddInt 0 = 0 := dyadicToddInt_zero
  have d1 : dyadicToddInt 1 = 1 := by
    rw [dyadicToddInt_succ 0]; simp [d0]
  have d2 : dyadicToddInt 2 = 2 := by
    rw [dyadicToddInt_succ 1]; simp only [Finset.sum_range_succ, Finset.sum_range_zero, d0, d1]; norm_num [Nat.choose]
  have d3 : dyadicToddInt 3 = 0 := by
    rw [dyadicToddInt_succ 2]; simp only [Finset.sum_range_succ, Finset.sum_range_zero, d0, d1, d2]; norm_num [Nat.choose]
  have d4 : dyadicToddInt 4 = -8 := by
    rw [dyadicToddInt_succ 3]; simp only [Finset.sum_range_succ, Finset.sum_range_zero, d0, d1, d2, d3]; norm_num [Nat.choose]
  have d5 : dyadicToddInt 5 = 0 := by
    rw [dyadicToddInt_succ 4]; simp only [Finset.sum_range_succ, Finset.sum_range_zero, d0, d1, d2, d3, d4]; norm_num [Nat.choose]
  have d6 : dyadicToddInt 6 = 96 := by
    rw [dyadicToddInt_succ 5]; simp only [Finset.sum_range_succ, Finset.sum_range_zero, d0, d1, d2, d3, d4, d5]; norm_num [Nat.choose]
  have d7 : dyadicToddInt 7 = 0 := by
    rw [dyadicToddInt_succ 6]; simp only [Finset.sum_range_succ, Finset.sum_range_zero, d0, d1, d2, d3, d4, d5, d6]; norm_num [Nat.choose]
  have d8 : dyadicToddInt 8 = -2176 := by
    rw [dyadicToddInt_succ 7]; simp only [Finset.sum_range_succ, Finset.sum_range_zero, d0, d1, d2, d3, d4, d5, d6, d7]; norm_num [Nat.choose]
  have d9 : dyadicToddInt 9 = 0 := by
    rw [dyadicToddInt_succ 8]; simp only [Finset.sum_range_succ, Finset.sum_range_zero, d0, d1, d2, d3, d4, d5, d6, d7, d8]; norm_num [Nat.choose]
  have d10 : dyadicToddInt 10 = 79360 := by
    rw [dyadicToddInt_succ 9]; simp only [Finset.sum_range_succ, Finset.sum_range_zero, d0, d1, d2, d3, d4, d5, d6, d7, d8, d9]; norm_num [Nat.choose]
  have d11 : dyadicToddInt 11 = 0 := by
    rw [dyadicToddInt_succ 10]; simp only [Finset.sum_range_succ, Finset.sum_range_zero, d0, d1, d2, d3, d4, d5, d6, d7, d8, d9, d10]; norm_num [Nat.choose]
  have d12 : dyadicToddInt 12 = -4245504 := by
    rw [dyadicToddInt_succ 11]; simp only [Finset.sum_range_succ, Finset.sum_range_zero, d0, d1, d2, d3, d4, d5, d6, d7, d8, d9, d10, d11]; norm_num [Nat.choose]
  intro n hn
  rw [← dyadicToddInt_eq_dyadicCayleyKummer n]
  norm_cast
  interval_cases n <;> simp [dyadicCayleyKummerIntTable, d0, d1, d2, d3, d4, d5, d6, d7, d8, d9, d10, d11, d12]

end BernoulliRecursionBridge

section Tangent

/-- `e^{ix} = cos x + i sin x` for formal power series. -/
theorem rescale_I_exp : rescale Complex.I (exp ℂ) = cos ℂ + C Complex.I * sin ℂ := by
  ext n
  rw [coeff_rescale, coeff_exp, map_add, coeff_C_mul, cos, sin, coeff_mk, coeff_mk]
  rcases Nat.even_or_odd n with h | h
  · obtain ⟨k, rfl⟩ := h
    have e : (k + k) / 2 = k := by omega
    have hI : Complex.I ^ (k + k) = (-1) ^ k := by rw [← two_mul, pow_mul, Complex.I_sq]
    simp [e, hI, div_eq_mul_inv]
  · have h' := Nat.not_even_iff_odd.mpr h
    obtain ⟨k, rfl⟩ := h
    have e : (2 * k + 1) / 2 = k := by omega
    have hI : Complex.I ^ (2 * k + 1) = Complex.I * (-1) ^ k := by
      rw [pow_succ, pow_mul, Complex.I_sq, mul_comm]
    simp [e, hI, h', div_eq_mul_inv, mul_assoc]

/-- `e^{-ix} = cos x - i sin x`. -/
theorem rescale_neg_I_exp : rescale (-Complex.I) (exp ℂ) = cos ℂ - C Complex.I * sin ℂ := by
  ext n
  rw [coeff_rescale, coeff_exp, map_sub, coeff_C_mul, cos, sin, coeff_mk, coeff_mk]
  rcases Nat.even_or_odd n with h | h
  · obtain ⟨k, rfl⟩ := h
    have e : (k + k) / 2 = k := by omega
    have hI : (-Complex.I) ^ (k + k) = (-1) ^ k := by
      rw [← two_mul, pow_mul, neg_sq, Complex.I_sq]
    simp [e, hI, div_eq_mul_inv]
  · have h' := Nat.not_even_iff_odd.mpr h
    obtain ⟨k, rfl⟩ := h
    have e : (2 * k + 1) / 2 = k := by omega
    have hI : (-Complex.I) ^ (2 * k + 1) = -(Complex.I * (-1) ^ k) := by
      rw [pow_succ, pow_mul, neg_sq, Complex.I_sq]; ring
    simp [e, hI, h', div_eq_mul_inv, mul_assoc]

/-- The exponential generating series of `d_n` is `Todd(4x) - Todd(2x)`. -/
theorem coeff_dyadicDiff (n : ℕ) :
    coeff n (rescale (4 : ℚ) (todd ℚ) - rescale (2 : ℚ) (todd ℚ)) = (dyadicToddInt n : ℚ) / n ! := by
  rw [dyadicToddInt_eq_dyadicCayleyKummer, map_sub, coeff_rescale, coeff_rescale, todd,
    bernoulli'PowerSeries, coeff_mk, dyadicCayleyKummerTodd]
  have h4 : (4 : ℚ) ^ n = 2 ^ n * 2 ^ n := by rw [← mul_pow]; norm_num
  rw [h4]; simp only [Algebra.algebraMap_self, RingHom.id_apply]; ring

/-- `iⁿ dₙ / n! = i [n = 1] - tₙ₋₁`, with `t` the coefficients of `tan`. -/
theorem dyadicDiff_tan {T : PowerSeries ℚ} (hT : cos ℚ * T = sin ℚ) :
    rescale Complex.I (map (algebraMap ℚ ℂ)
        (rescale (4 : ℚ) (todd ℚ) - rescale (2 : ℚ) (todd ℚ))) =
      C Complex.I * X - X * map (algebraMap ℚ ℂ) T := by
  set D := rescale (4 : ℚ) (todd ℚ) - rescale (2 : ℚ) (todd ℚ)
  have h := congrArg (fun f => rescale Complex.I (map (algebraMap ℚ ℂ) f))
    dyadicToddDiff_mul_one_add_exp_neg_two
  have hv : rescale Complex.I (map (algebraMap ℚ ℂ) (rescale (2 : ℚ) (evalNegHom (exp ℚ)))) =
      rescale (-Complex.I) (exp ℂ) * rescale (-Complex.I) (exp ℂ) := by
    rw [exp_mul_exp_eq_exp_add]
    ext n
    rw [coeff_rescale, coeff_map, coeff_rescale, evalNegHom, coeff_rescale, coeff_rescale,
      coeff_exp, coeff_exp]
    have : (-Complex.I + -Complex.I) = Complex.I * (2 * (-1)) := by ring
    rw [this, mul_pow, mul_pow]
    simp only [map_mul, map_pow, map_neg, map_one, map_ofNat, Algebra.algebraMap_self,
      RingHom.id_apply]
    ring
  have hT' : cos ℂ * map (algebraMap ℚ ℂ) T = sin ℂ := by
    have := congrArg (map (algebraMap ℚ ℂ)) hT
    rwa [map_mul, map_cos, map_sin] at this
  have hc : cos ℂ ≠ 0 := by
    intro h0
    have := congrArg (coeff 0) h0
    simp [cos] at this
  simp only [map_mul, map_add, map_one, map_ofNat, hv, map_X, rescale_X'] at h
  have huv : rescale Complex.I (exp ℂ) * rescale (-Complex.I) (exp ℂ) = 1 := by
    rw [exp_mul_exp_eq_exp_add, add_neg_cancel]
    ext n
    rw [coeff_rescale, coeff_exp, coeff_one]
    rcases n with _ | n <;> simp
  rw [rescale_neg_I_exp] at h huv
  rw [rescale_I_exp] at huv
  have hI : (C Complex.I : PowerSeries ℂ) * C Complex.I = -1 := by
    rw [← map_mul, Complex.I_mul_I, map_neg, map_one]
  have h2 : (2 : PowerSeries ℂ) ≠ 0 := fun h0 => by
    have := congrArg (constantCoeff (R := ℂ)) h0
    rw [map_ofNat, map_zero] at this
    norm_num at this
  apply mul_right_cancel₀ hc
  apply mul_left_cancel₀ h2
  linear_combination (cos ℂ + C Complex.I * sin ℂ) * h + 2 * X * hT' +
    2 * X * sin ℂ * hI -
    rescale Complex.I (map (algebraMap ℚ ℂ) D) * (cos ℂ - C Complex.I * sin ℂ) * huv

/-- **The integers `d_n` and the tangent numbers.** For the power series `tan`: `d_n = 0` for odd
`n ≥ 3`, and `d_{2k} = (-1)^{k-1} 2k · (2k-1)! t_{2k-1}`. -/
theorem dyadicToddInt_tan {T : PowerSeries ℚ} (hT : cos ℚ * T = sin ℚ) (k : ℕ) (hk : 1 ≤ k) :
    dyadicToddInt (2 * k + 1) = 0 ∧
      (dyadicToddInt (2 * k) : ℚ) =
        (-1) ^ (k - 1) * (2 * k) * ((2 * k - 1)! * coeff (2 * k - 1) T) := by
  have key : ∀ n, Complex.I ^ n * algebraMap ℚ ℂ ((dyadicToddInt n : ℚ) / n !) =
      Complex.I * coeff n (X : PowerSeries ℂ) - coeff n (X * map (algebraMap ℚ ℂ) T) := fun n => by
    have h := congrArg (coeff n) (dyadicDiff_tan hT)
    rwa [coeff_rescale, coeff_map, coeff_dyadicDiff, map_sub, coeff_C_mul] at h
  constructor
  · have h := key (2 * k + 1)
    rw [coeff_X, if_neg (by omega), coeff_succ_X_mul, coeff_map, pow_succ, pow_mul,
      Complex.I_sq] at h
    have h2 := congrArg Complex.im h
    have e : ((-1 : ℂ) ^ k * Complex.I * (algebraMap ℚ ℂ) (dyadicToddInt (2 * k + 1) / (2 * k + 1)!)) =
        ((((-1 : ℚ) ^ k * (dyadicToddInt (2 * k + 1) / (2 * k + 1)!) : ℚ) : ℝ) : ℂ) * Complex.I := by
      simp only [eq_ratCast]; push_cast; ring
    rw [e] at h2
    simp only [mul_zero, zero_sub, Complex.neg_im, eq_ratCast,
      Complex.im_ofReal_mul, Complex.I_im, mul_one, Complex.ratCast_im, neg_zero] at h2
    have h3 : (-1 : ℚ) ^ k * (dyadicToddInt (2 * k + 1) / (2 * k + 1)!) = 0 := by exact_mod_cast h2
    have h4 : ((2 * k + 1)! : ℚ) ≠ 0 := by exact_mod_cast Nat.factorial_ne_zero _
    rcases mul_eq_zero.mp h3 with h5 | h5
    · exact absurd h5 (pow_ne_zero _ (by norm_num))
    · exact_mod_cast (div_eq_zero_iff.mp h5).resolve_right h4
  · obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
    have h := key (2 * j + 1 + 1)
    rw [coeff_X, if_neg (by omega), coeff_succ_X_mul, coeff_map] at h
    have hp : Complex.I ^ (2 * j + 1 + 1) = (-1) ^ (j + 1) := by
      rw [show 2 * j + 1 + 1 = 2 * (j + 1) by ring, pow_mul, Complex.I_sq]
    rw [hp] at h
    have h3 : (-1 : ℚ) ^ (j + 1) * (dyadicToddInt (2 * j + 1 + 1) / (2 * j + 1 + 1)!) =
        -coeff (2 * j + 1) T := by
      have : (algebraMap ℚ ℂ) ((-1 : ℚ) ^ (j + 1) * (dyadicToddInt (2 * j + 1 + 1) / (2 * j + 1 + 1)!)) =
          (algebraMap ℚ ℂ) (-coeff (2 * j + 1) T) := by
        simpa only [map_mul, map_pow, map_neg, map_one, mul_zero, zero_sub] using h
      exact (algebraMap ℚ ℂ).injective this
    have hf : ((2 * j + 1 + 1)! : ℚ) = (2 * j + 2) * (2 * j + 1)! := by
      rw [Nat.factorial_succ]; push_cast; ring
    have h4 : ((2 * j + 1 + 1)! : ℚ) ≠ 0 := by exact_mod_cast Nat.factorial_ne_zero _
    have hs : (-1 : ℚ) ^ j * (-1) ^ j = 1 := by rw [← mul_pow]; norm_num
    obtain ⟨x, hx⟩ : ∃ x : ℚ, x = dyadicToddInt (2 * j + 1 + 1) / (2 * j + 1 + 1)! := ⟨_, rfl⟩
    have e : (dyadicToddInt (2 * j + 1 + 1) : ℚ) = x * ((2 * j + 2) * (2 * j + 1)!) := by
      rw [hx, ← hf, div_mul_cancel₀ _ h4]
    have e1 : 2 * (j + 1) = 2 * j + 1 + 1 := by ring
    have e2 : 2 * j + 1 + 1 - 1 = 2 * j + 1 := by omega
    have e3 : j + 1 - 1 = j := by omega
    rw [← hx, pow_succ] at h3
    rw [e1, e2, e3, e]
    push_cast
    linear_combination (-(-1 : ℚ) ^ j * ((2 * j + 2) * (2 * j + 1)!)) * h3 -
      x * ((2 * j + 2) * (2 * j + 1)!) * hs

end Tangent

/-- **Every item of the Bernoulli page.** The integers `d_n` are fixed by `d_0 = 0` and the
division-free recursion; `2ⁿ (2ⁿ - 1) B'_n = d_n` with `B'_n = (-1)ⁿ B_n`; so
`2ⁿ (2ⁿ - 1) B'_n` is an integer and one division gives `B'_n`; and `d_1 = 1`, `d_n = 0` for odd
`n ≥ 3`, `d_{2k} = (-1)^{k-1} 2k (2k-1)! t_{2k-1}` for the power series `tan = ∑ t_n xⁿ`. The first
values are `0, 1, 2, 0, -8, 0, 96, 0, -2176`. The last clause clears the denominators `n!` of the
coefficients `B'_n / n!`. -/
theorem bernoulli_integer_recursion_every_item :
    (dyadicToddInt 0 = 0 ∧ ∀ n, dyadicToddInt (n + 1) = (if n = 0 then 1 else 0) +
      ∑ i ∈ Finset.range (n + 1), (Nat.choose (n + 1) i : ℤ) * (-2) ^ (n - i) * dyadicToddInt i) ∧
    (∀ d : ℕ → ℤ, (d 0 = 0 ∧ ∀ n, d (n + 1) = (if n = 0 then 1 else 0) +
      ∑ i ∈ Finset.range (n + 1), (Nat.choose (n + 1) i : ℤ) * (-2) ^ (n - i) * d i) →
      d = dyadicToddInt) ∧
    (bernoulli' 1 = 1 / 2 ∧ ∀ n, bernoulli' n = (-1) ^ n * bernoulli n) ∧
    (∀ n, (2 : ℚ) ^ n * (2 ^ n - 1) * bernoulli' n = dyadicToddInt n) ∧
    (∀ n, 1 ≤ n → bernoulli' n = dyadicToddInt n / ((2 : ℚ) ^ n * (2 ^ n - 1))) ∧
    (List.range 9).map dyadicToddInt = [0, 1, 2, 0, -8, 0, 96, 0, -2176] ∧
    (∃! T : PowerSeries ℚ, cos ℚ * T = sin ℚ) ∧
    (∀ T : PowerSeries ℚ, cos ℚ * T = sin ℚ → ∀ k, 1 ≤ k → dyadicToddInt (2 * k + 1) = 0 ∧
      (dyadicToddInt (2 * k) : ℚ) =
        (-1) ^ (k - 1) * (2 * k) * ((2 * k - 1)! * coeff (2 * k - 1) T)) ∧
    ∀ n, (n ! * (2 ^ n * (2 ^ n - 1)) : ℚ) * (bernoulli' n / n !) = dyadicToddInt n := by
  have h1 : ∀ n, (2 : ℚ) ^ n * (2 ^ n - 1) * bernoulli' n = dyadicToddInt n := fun n => by
    rw [dyadicToddInt_eq_dyadicCayleyKummer]; rfl
  have hc : constantCoeff (cos ℚ) ≠ 0 := by simp [cos, ← coeff_zero_eq_constantCoeff_apply]
  have hc0 : cos ℚ ≠ 0 := fun h => hc (by rw [h, map_zero])
  refine ⟨⟨dyadicToddInt_zero, dyadicToddInt_succ⟩, fun d hd => funext fun n => ?_,
    ⟨by norm_num [bernoulli'_one], fun n => ?_⟩, h1, fun n hn => bernoulli'_eq_dyadicToddInt_div hn,
    ?_, ⟨(cos ℚ)⁻¹ * sin ℚ, ?_, fun T hT => ?_⟩, fun T hT k hk => dyadicToddInt_tan hT k hk,
    fun n => ?_⟩
  · induction n using Nat.strong_induction_on with
    | h n ih =>
      cases n with
      | zero => rw [hd.1, dyadicToddInt_zero]
      | succ m =>
        rw [hd.2, dyadicToddInt_succ]
        congr 1
        exact Finset.sum_congr rfl fun i hi => by rw [ih i (Finset.mem_range.mp hi)]
  · rw [bernoulli, ← mul_assoc, ← mul_pow]; norm_num
  · have h := dyadicCayleyKummer_bernoulli'_int_through_12
    have e : ∀ n ≤ 12, dyadicToddInt n = dyadicCayleyKummerIntTable n := fun n hn => by
      have := h n hn
      rw [← dyadicToddInt_eq_dyadicCayleyKummer] at this
      exact_mod_cast this
    simp only [List.range_succ, List.range_zero, List.nil_append, List.map_cons,
      List.map_nil, List.cons_append]
    rw [e 0 (by omega), e 1 (by omega), e 2 (by omega), e 3 (by omega), e 4 (by omega),
      e 5 (by omega), e 6 (by omega), e 7 (by omega), e 8 (by omega)]
    rfl
  · show cos ℚ * ((cos ℚ)⁻¹ * sin ℚ) = sin ℚ
    rw [← mul_assoc, PowerSeries.mul_inv_cancel _ hc, one_mul]
  · exact mul_left_cancel₀ hc0 (by rw [hT, ← mul_assoc, PowerSeries.mul_inv_cancel _ hc, one_mul])
  · have h4 : (n ! : ℚ) ≠ 0 := by exact_mod_cast Nat.factorial_ne_zero _
    rw [← h1 n, mul_comm (n ! : ℚ), mul_assoc, mul_div_cancel₀ _ h4]

/-- **Every item of the `q`-Pochhammer expansion.** Over a commutative `ℚ`-algebra, for each `m ≥ 1`
exactly one power series `F` satisfies `F (1 - e^{-mħ}) = ħ / m`; its coefficients are
`B'_n / n! · m^{n-2}`, with `B'_n = (-1)ⁿ B_n`; and the series `∑ F_m xᵐ` over `m ≥ 1` is
`∑ B'_n / n! · ħⁿ Li_{2-n}(x)`, where `Li_{2-n}` has the coefficient `m^{n-2}` at `xᵐ`, `m ≥ 1`. -/
theorem todd_expansion_every_item (A : Type*) [CommRing A] [Algebra ℚ A] :
    (∀ n : ℕ, bernoulli' n = (-1) ^ n * bernoulli n) ∧
    (∀ m : ℕ, m ≠ 0 → ∃! F : PowerSeries A,
      F * (1 - rescale (m : A) (evalNegHom (exp A))) = C (algebraMap ℚ A ((m : ℚ)⁻¹)) * X) ∧
    (∀ m : ℕ, m ≠ 0 → ∀ F : PowerSeries A,
      F * (1 - rescale (m : A) (evalNegHom (exp A))) = C (algebraMap ℚ A ((m : ℚ)⁻¹)) * X →
      ∀ n : ℕ, coeff n F = algebraMap ℚ A (bernoulli' n / n.factorial * (m : ℚ) ^ ((n : ℤ) - 2))) ∧
    ∀ (F : ℕ → PowerSeries A) (Li : ℕ → PowerSeries A), F 0 = 0 →
      (∀ m : ℕ, m ≠ 0 →
        F m * (1 - rescale (m : A) (evalNegHom (exp A))) = C (algebraMap ℚ A ((m : ℚ)⁻¹)) * X) →
      (∀ n, coeff 0 (Li n) = 0) →
      (∀ n m : ℕ, m ≠ 0 → coeff m (Li n) = algebraMap ℚ A ((m : ℚ) ^ ((n : ℤ) - 2))) →
      (mk F : PowerSeries (PowerSeries A)) = mk fun m => mk fun n =>
        algebraMap ℚ A (bernoulli' n / n.factorial) * coeff m (Li n) := by
  have co : ∀ m : ℕ, m ≠ 0 → ∀ F : PowerSeries A,
      F * (1 - rescale (m : A) (evalNegHom (exp A))) = C (algebraMap ℚ A ((m : ℚ)⁻¹)) * X →
      ∀ n : ℕ, coeff n F =
        algebraMap ℚ A (bernoulli' n / n.factorial * (m : ℚ) ^ ((n : ℤ) - 2)) := by
    intro m hm F hF n
    have hm' : (m : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr hm
    rw [hbarLogPochCoeff_unique A m hm hF, coeff_hbarLogPochCoeff, polylogNeg, coeff_mk, ← map_mul,
      zpow_sub₀ hm', zpow_natCast]
    norm_cast
  refine ⟨fun n => ?_, fun m hm => ⟨_, hbarLogPochCoeff_spec A m hm, fun F hF =>
    hbarLogPochCoeff_unique A m hm hF⟩, co, fun F Li h0 hF hL0 hL => ?_⟩
  · rw [bernoulli, ← mul_assoc, ← mul_pow, neg_one_mul, neg_neg, one_pow, one_mul]
  · ext m n
    rw [coeff_mk, coeff_mk, coeff_mk]
    rcases eq_or_ne m 0 with rfl | hm
    · rw [h0, hL0, mul_zero, map_zero]
    · rw [co m hm _ (hF m hm), hL n m hm, ← map_mul]

end QOU.QBeta.ToddDilogExpansion
