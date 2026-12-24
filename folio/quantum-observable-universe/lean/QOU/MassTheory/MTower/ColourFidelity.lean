import QOU.Core.CharPDenominatorCountermodels
import QCalculus.BraidKnot.QDilogCoeffHasSum
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Data.Rat.Init
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The mass tower in the colour–fidelity chart — `[CommRing R]` & Formal Polylog / `pexp` Core

Algebraic, formal-power-series, and ordered-ring core (§7c / `qou-dk7p`) of
`QOU/MassTheory/MTower/ColourFidelity.lean` (`def:mass-tower-colour-fidelity`), with
**zero** `Real.log`, **zero** `HasSum`, **zero** `tsum`, and **zero** `[Coev]`:

1. **Colour weights (`colourWeight`, `colourWeight_pos`, `inv_ratio_mem`):**
   `w_k = τ(P_k) = [k+1]/[2]^k` over any commutative ring (`Ring.inverse`; ordered results over
   strict ordered commutative rings with the denominators units; `ℝ` specialises automatically).
2. **Formal Polylog & Fermionic Plethystic Exponential (`pexp`) Bridge (`[CommRing R]` & `[Algebra ℚ R]`):**
   * `formalLogOneAdd`, `formalSlotLogTrunc`: stage-$M$ slot logarithm $\sum_{m < M} \log(1 + X p^{2m+1})$.
   * `one_sub_pow_mul_coeff_formalSlotLogTrunc`: cleared finite identity
     $(1 - p^{2n}) [X^n]\bigl(\sum_{m < M} \log(1 + X p^{2m+1})\bigr) = \frac{(-1)^{n-1}}{n} p^n (1 - p^{2nM})$.
   * `formalSlotLogSum`, `coeff_formalSlotLogTrunc_stabilizes`: exact $p$-adic coefficient
     stabilization as $M \to \infty$ in `(PowerSeries R)⟦X⟧` (`p = q⁻¹`, zero `tsum`!).
   * `one_sub_p_pow_mul_coeff_formalSlotLogSum`: formal Fock–Goncharov symmetric $q$-difference
     identity $(1 - p^{2n}) [X^n](\mathrm{formalSlotLogSum}) = [X^n] \log(1 + p X)$.
   * `formalSlotFSeries`, `one_sub_qInv_two_mul_eq_heckeH_bal`: exact formal bridge proving
     $\mathrm{slotF}(q, X) = -\mathrm{Li}_2^q(-X)$ over `[CommRing R] [Algebra ℚ R]` and
     $1 - q^{-2n} = q^{-n} (q - q^{-1}) [n]_q^{\mathrm{bal}}$ over `QouUniversalInput R`.
   * `geomSkipSeries`, `formalExclusionPexp`, `formalExclusionPexp_unique`: computable
     fermionic plethystic exponential $\Xi_\infty(X, p) = \prod_{m \ge 0} (1 + X p^{2m+1}) \in (R⟦p⟧)⟦X⟧$
     over **every** `[CommRing R]` (`0` `ℚ` needed!) and uniqueness of the solution to the
     Fock–Goncharov $q$-difference equation $\Xi(X) = (1 + p X) \Xi(p^2 X)$.
3. **Universal Base-Ring Truncated Mass Tower (`QouUniversalInput R`, `[CommRing R]`):**
   * `colourWeightUniv`, `towerMassSTrunc`, `towerMassDTrunc`, `towerMassSTrunc_vacuum`,
     `towerMassSTrunc_eq_neg_D`, `colourWeightUniv_sum_range`.

The archimedean `Real.log` / `HasSum` / `tsum` evaluation layer (`slotF`, `towerMass`,
`towerMassD`, `towerMassS`, `colourWeight_hasSum`, etc.) lives behind the boundary in
`QOU/Transcendental/MassTheory/MTower/ColourFidelityReal.lean`. No `sorry`, no axiom.
-/

set_option autoImplicit false

namespace QOU.MTower.ColourFidelity

open QOU.Core.DenominatorFreeCommRingFormulations
open QOU.Core.CharPDenominatorCountermodels
open QOU.Core.QStepIdentities
open QOU.BraidKnot.QDilogCoeffHasSum

/-! ## 1. Colour weights & Cauchy–Schwarz orientation over a commutative ring -/

/-- The colour weight `w_k = τ(P_k) = [k+1]/[2]^k` over any commutative ring `K`, with
`qi = q⁻¹` and the denominators as `Ring.inverse` (over a field, with `qi = q⁻¹`:
`((q^{k+1} − q^{−(k+1)})/(q − q⁻¹))/(q + q⁻¹)^k`). -/
noncomputable def colourWeight {K : Type*} [CommRing K] (q qi : K) (k : ℕ) : K :=
  (q ^ (k + 1) - qi ^ (k + 1)) * Ring.inverse (q - qi) * Ring.inverse ((q + qi) ^ k)

/-- In a strict ordered commutative ring, the inverse of a positive unit is positive. -/
private theorem inverse_pos_of_isUnit {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] {x : K} (hx : 0 < x) (hu : IsUnit x) : 0 < Ring.inverse x := by
  have e : x * Ring.inverse x = 1 := Ring.mul_inverse_cancel _ hu
  by_contra h
  push_neg at h
  nlinarith

theorem colourWeight_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {q qi : K} (hqq : q * qi = 1) (hq : 1 < q) (hh : IsUnit (q - qi)) (hb : IsUnit (q + qi))
    (k : ℕ) : 0 < colourWeight q qi k := by
  have hq0 : 0 < q := by linarith
  have hqi0 : 0 < qi := by by_contra h; push_neg at h; nlinarith
  have hqi : qi < 1 := by nlinarith
  have hlt : qi ^ (k + 1) < q ^ (k + 1) :=
    lt_trans (pow_lt_one₀ hqi0.le hqi (by omega)) (one_lt_pow₀ hq (by omega))
  have h1 : 0 < Ring.inverse (q - qi) := inverse_pos_of_isUnit (by linarith) hh
  have h2 : 0 < Ring.inverse ((q + qi) ^ k) :=
    inverse_pos_of_isUnit (pow_pos (by linarith) k) (hb.pow k)
  unfold colourWeight
  have : 0 < q ^ (k + 1) - qi ^ (k + 1) := by linarith
  positivity

/-- The orientation forced by Cauchy–Schwarz: a fidelity ratio `R ≥ 1` (a unit) gives
`R⁻¹ ∈ (0, 1]` (over a field: `1/R ∈ (0, 1]`). -/
theorem inv_ratio_mem {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {R : K} (hR : 1 ≤ R) (hu : IsUnit R) : 0 < Ring.inverse R ∧ Ring.inverse R ≤ 1 := by
  have hR0 : 0 < R := by linarith
  have hp := inverse_pos_of_isUnit hR0 hu
  have e : R * Ring.inverse R = 1 := Ring.mul_inverse_cancel _ hu
  exact ⟨hp, by nlinarith⟩

/-! ## 2. Formal Polylog & Fermionic Plethystic Exponential (`pexp`) Bridge -/

section FormalPolylog

/-- Formal logarithm $\log(1 + c X) = \sum_{n \ge 1} \frac{(-1)^{n-1}}{n} c^n X^n \in S⟦X⟧$
over `[CommRing S] [Algebra ℚ S]`. -/
noncomputable def formalLogOneAdd {S : Type*} [CommRing S] [Algebra ℚ S] (c : S) :
    PowerSeries S :=
  PowerSeries.mk fun n =>
    if n = 0 then 0 else algebraMap ℚ S ((-1 : ℚ) ^ (n - 1) / (n : ℚ)) * c ^ n

@[simp]
theorem constantCoeff_formalLogOneAdd {S : Type*} [CommRing S] [Algebra ℚ S] (c : S) :
    PowerSeries.constantCoeff (formalLogOneAdd c) = 0 := by
  simp [formalLogOneAdd]

theorem coeff_formalLogOneAdd_of_pos {S : Type*} [CommRing S] [Algebra ℚ S] (c : S)
    {n : ℕ} (hn : 1 ≤ n) :
    PowerSeries.coeff n (formalLogOneAdd c) =
      algebraMap ℚ S ((-1 : ℚ) ^ (n - 1) / (n : ℚ)) * c ^ n := by
  rw [formalLogOneAdd, PowerSeries.coeff_mk, if_neg (by omega : n ≠ 0)]

/-- Stage-$M$ truncated formal slot logarithm $\sum_{m < M} \log(1 + X p^{2m+1}) \in S⟦X⟧$. -/
noncomputable def formalSlotLogTrunc {S : Type*} [CommRing S] [Algebra ℚ S] (p : S) (M : ℕ) :
    PowerSeries S :=
  ∑ m ∈ Finset.range M, formalLogOneAdd (p ^ (2 * m + 1))

/-- **Cleared Finite Plethystic Slot Identity (`[CommRing S] [Algebra ℚ S]`):**
For every $p \in S$, $M \in \mathbb{N}$, and $n \ge 1$,
$$(1 - p^{2n}) \cdot [X^n]\Bigl(\sum_{m < M} \log(1 + X\,p^{2m+1})\Bigr) =
  \frac{(-1)^{n-1}}{n} p^n (1 - p^{2nM}).$$ -/
theorem one_sub_pow_mul_coeff_formalSlotLogTrunc {S : Type*} [CommRing S] [Algebra ℚ S]
    (p : S) (M : ℕ) {n : ℕ} (hn : 1 ≤ n) :
    (1 - p ^ (2 * n)) * PowerSeries.coeff n (formalSlotLogTrunc p M) =
      algebraMap ℚ S ((-1 : ℚ) ^ (n - 1) / (n : ℚ)) * p ^ n * (1 - p ^ (2 * n * M)) := by
  unfold formalSlotLogTrunc
  rw [map_sum]
  simp_rw [coeff_formalLogOneAdd_of_pos _ hn, ← pow_mul,
    show ∀ m : ℕ, (2 * m + 1) * n = (1 + 2 * m) * n from fun m => by ring]
  rw [← Finset.mul_sum]
  calc (1 - p ^ (2 * n)) *
          (algebraMap ℚ S ((-1 : ℚ) ^ (n - 1) / (n : ℚ)) *
            ∑ m ∈ Finset.range M, p ^ ((1 + 2 * m) * n))
      = algebraMap ℚ S ((-1 : ℚ) ^ (n - 1) / (n : ℚ)) *
          ((1 - p ^ (2 * n)) * ∑ m ∈ Finset.range M, p ^ ((1 + 2 * m) * n)) := by ring
    _ = algebraMap ℚ S ((-1 : ℚ) ^ (n - 1) / (n : ℚ)) * (p ^ n * (1 - p ^ (2 * n * M))) := by
          rw [cleared_odd_geom_coeff]
    _ = algebraMap ℚ S ((-1 : ℚ) ^ (n - 1) / (n : ℚ)) * p ^ n * (1 - p ^ (2 * n * M)) := by
          ring

/-- Exact infinite formal slot logarithm $\sum_{m \ge 0} \log(1 + X\,p^{2m+1}) \in (R⟦p⟧)⟦X⟧$
(`p = PowerSeries.X = q⁻¹`) over `[CommRing R] [Algebra ℚ R]`, defined coefficientwise with
**zero** `tsum` and **zero** topology. -/
noncomputable def formalSlotLogSum (R : Type*) [CommRing R] [Algebra ℚ R] :
    PowerSeries (PowerSeries R) :=
  PowerSeries.mk fun n =>
    if n = 0 then 0
    else PowerSeries.C (algebraMap ℚ R ((-1 : ℚ) ^ (n - 1) / (n : ℚ))) *
      formalOddPowerSeries R n

private theorem algebraMap_rat_powerSeries {R : Type*} [CommRing R] [Algebra ℚ R] (c : ℚ) :
    algebraMap ℚ (PowerSeries R) c = PowerSeries.C (algebraMap ℚ R c) :=
  PowerSeries.algebraMap_apply

/-- **$p$-Adic Coefficient Stabilization (`coeff_formalSlotLogTrunc_stabilizes`):**
For every $n \ge 1$, $d \in \mathbb{N}$, and truncation depth $M$ with $d < 2 M + 1$,
the $(X^n, p^d)$-coefficient of $\sum_{m < M} \log(1 + X\,p^{2m+1})$ equals the exact
$(X^n, p^d)$-coefficient of `formalSlotLogSum R`. -/
theorem coeff_formalSlotLogTrunc_stabilizes {R : Type*} [CommRing R] [Algebra ℚ R]
    {n : ℕ} (hn : 1 ≤ n) (d M : ℕ) (hdM : d < 2 * M + 1) :
    PowerSeries.coeff d
        (PowerSeries.coeff n (formalSlotLogTrunc (PowerSeries.X : PowerSeries R) M)) =
      PowerSeries.coeff d (PowerSeries.coeff n (formalSlotLogSum R)) := by
  have hn0 : n ≠ 0 := by omega
  unfold formalSlotLogTrunc formalSlotLogSum
  rw [PowerSeries.coeff_mk, if_neg hn0, PowerSeries.coeff_C_mul, formalOddPowerSeries,
    PowerSeries.coeff_mk, map_sum, map_sum]
  set cR : R := algebraMap ℚ R ((-1 : ℚ) ^ (n - 1) / (n : ℚ))
  have hterm : ∀ m : ℕ,
      PowerSeries.coeff d
          (PowerSeries.coeff n (formalLogOneAdd ((PowerSeries.X : PowerSeries R) ^ (2 * m + 1)))) =
        cR * (if d = (2 * m + 1) * n then 1 else 0) := by
    intro m
    rw [coeff_formalLogOneAdd_of_pos _ hn, ← pow_mul, algebraMap_rat_powerSeries,
      PowerSeries.coeff_C_mul, PowerSeries.coeff_X_pow]
  simp_rw [hterm, ← Finset.mul_sum]
  congr 1
  by_cases hcond : d % n = 0 ∧ (d / n) % 2 = 1
  · rw [if_pos hcond]
    rcases hcond with ⟨hmod, hpar⟩
    let m₀ : ℕ := (d / n) / 2
    have hk_odd : 2 * m₀ + 1 = d / n := by
      have hk := Nat.div_add_mod (d / n) 2
      rw [hpar] at hk
      exact hk
    have hd_div : n * (d / n) = d := by
      have hdiv := Nat.div_add_mod d n
      rw [hmod, add_zero] at hdiv
      exact hdiv
    have hd_eq : d = (2 * m₀ + 1) * n := by
      rw [hk_odd, mul_comm, hd_div]
    have hm₀_lt : m₀ < M := by
      have hle : 2 * m₀ + 1 ≤ (2 * m₀ + 1) * n := Nat.le_mul_of_pos_right _ (by omega)
      omega
    rw [Finset.sum_eq_single m₀]
    · simp [hd_eq]
    · intro m _ hne
      have hneq : d ≠ (2 * m + 1) * n := by
        intro heq
        rw [hd_eq] at heq
        have h2 : 2 * m₀ + 1 = 2 * m + 1 := Nat.eq_of_mul_eq_mul_right (by omega : 0 < n) heq
        omega
      simp [hneq]
    · intro hnot
      exact absurd (Finset.mem_range.mpr hm₀_lt) hnot
  · rw [if_neg hcond]
    refine Finset.sum_eq_zero fun m _ => ?_
    have hneq : d ≠ (2 * m + 1) * n := by
      intro heq
      apply hcond
      subst heq
      rw [Nat.mul_mod_left, Nat.mul_div_left _ (by omega : 0 < n)]
      exact ⟨rfl, by omega⟩
    simp [hneq]

/-- **Formal Symmetric $q$-Difference Equation (`one_sub_p_pow_mul_coeff_formalSlotLogSum`):**
In `(PowerSeries R)⟦X⟧` (`p = PowerSeries.X = q⁻¹`), for every $n \ge 1$,
$$(1 - p^{2n}) \cdot [X^n](\mathrm{formalSlotLogSum}) = [X^n]\,\log(1 + p X),$$
i.e., $\mathrm{formalSlotLogSum}(X) - \mathrm{formalSlotLogSum}(p^2 X) = \log(1 + p X)$
(the exact formal counterpart of `towerSum_symm_qdiff`, proved with `0` `Real.log` and `0` `tsum`). -/
theorem one_sub_p_pow_mul_coeff_formalSlotLogSum {R : Type*} [CommRing R] [Algebra ℚ R]
    {n : ℕ} (hn : 1 ≤ n) :
    (1 - (PowerSeries.X : PowerSeries R) ^ (2 * n)) *
        PowerSeries.coeff n (formalSlotLogSum R) =
      PowerSeries.coeff n (formalLogOneAdd (PowerSeries.X : PowerSeries R)) := by
  have hn0 : n ≠ 0 := by omega
  unfold formalSlotLogSum
  rw [PowerSeries.coeff_mk, if_neg hn0, coeff_formalLogOneAdd_of_pos _ hn,
    algebraMap_rat_powerSeries]
  calc (1 - (PowerSeries.X : PowerSeries R) ^ (2 * n)) *
          (PowerSeries.C (algebraMap ℚ R ((-1 : ℚ) ^ (n - 1) / (n : ℚ))) *
            formalOddPowerSeries R n)
      = PowerSeries.C (algebraMap ℚ R ((-1 : ℚ) ^ (n - 1) / (n : ℚ))) *
          ((1 - (PowerSeries.X : PowerSeries R) ^ (2 * n)) * formalOddPowerSeries R n) := by ring
    _ = PowerSeries.C (algebraMap ℚ R ((-1 : ℚ) ^ (n - 1) / (n : ℚ))) *
          (PowerSeries.X : PowerSeries R) ^ n := by
          rw [one_sub_pow_mul_formalOddPowerSeries hn]

/-- Formal scaled slot series $p \cdot \mathrm{slotF}(q, X) = (1 - p^2) \sum_{m \ge 0} \log(1 + X p^{2m+1})$
in `(PowerSeries R)⟦X⟧` (`q - q⁻¹ = p⁻¹(1 - p²)`). -/
noncomputable def formalSlotFSeries (R : Type*) [CommRing R] [Algebra ℚ R] :
    PowerSeries (PowerSeries R) :=
  PowerSeries.C (1 - (PowerSeries.X : PowerSeries R) ^ 2) * formalSlotLogSum R

/-- **Formal $\mathrm{slotF}(q, X) = -\mathrm{Li}_2^q(-X)$ Coefficient Identity:**
For every $n \ge 1$ over `[CommRing R] [Algebra ℚ R]`,
$$(1 - p^{2n}) \cdot [X^n](\mathrm{formalSlotFSeries}) =
  (1 - p^2) \cdot \frac{(-1)^{n-1}}{n} p^n.$$ -/
theorem one_sub_p_pow_mul_coeff_formalSlotFSeries {R : Type*} [CommRing R] [Algebra ℚ R]
    {n : ℕ} (hn : 1 ≤ n) :
    (1 - (PowerSeries.X : PowerSeries R) ^ (2 * n)) *
        PowerSeries.coeff n (formalSlotFSeries R) =
      (1 - (PowerSeries.X : PowerSeries R) ^ 2) *
        PowerSeries.coeff n (formalLogOneAdd (PowerSeries.X : PowerSeries R)) := by
  unfold formalSlotFSeries
  rw [PowerSeries.coeff_C_mul]
  calc (1 - (PowerSeries.X : PowerSeries R) ^ (2 * n)) *
          ((1 - (PowerSeries.X : PowerSeries R) ^ 2) *
            PowerSeries.coeff n (formalSlotLogSum R))
      = (1 - (PowerSeries.X : PowerSeries R) ^ 2) *
          ((1 - (PowerSeries.X : PowerSeries R) ^ (2 * n)) *
            PowerSeries.coeff n (formalSlotLogSum R)) := by ring
    _ = (1 - (PowerSeries.X : PowerSeries R) ^ 2) *
          PowerSeries.coeff n (formalLogOneAdd (PowerSeries.X : PowerSeries R)) := by
          rw [one_sub_p_pow_mul_coeff_formalSlotLogSum hn]

/-- **Universal `[CommRing R]` Balanced-Denominator Bridge (`QouUniversalInput R`):**
Over **every** `[CommRing R]` and `I : QouUniversalInput R`, for every $n \in \mathbb{N}$,
$$1 - q^{-2n} = q^{-n} \cdot (q - q^{-1}) \cdot [n]_q^{\mathrm{bal}},$$
identifying the plethystic radial factor $\frac{(q - q^{-1}) q^{-n}}{1 - q^{-2n}}$ with the
reciprocal balanced $q$-integer $\frac{1}{[n]_q^{\mathrm{bal}}}$ of $-\mathrm{Li}_2^q(-X)$. -/
theorem one_sub_qInv_two_mul_eq_heckeH_bal {R : Type*} [CommRing R]
    (I : QouUniversalInput R) (n : ℕ) :
    1 - ((I.q⁻¹ : Rˣ) : R) ^ (2 * n) =
      ((I.q⁻¹ : Rˣ) : R) ^ n * I.heckeH * bal (qTwo I) n := by
  have hqp : (I.q : R) * ((I.q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv I.q
  have hqn : (I.q : R) ^ n * ((I.q⁻¹ : Rˣ) : R) ^ n = 1 := by
    rw [← mul_pow, hqp, one_pow]
  have hbal : (I.q : R) ^ n - ((I.q⁻¹ : Rˣ) : R) ^ n =
      ((I.q : R) - ((I.q⁻¹ : Rˣ) : R)) * bal (qTwo I) n :=
    (bal_closed hqp n).symm
  have hh : I.heckeH = (I.q : R) - ((I.q⁻¹ : Rˣ) : R) := rfl
  calc 1 - ((I.q⁻¹ : Rˣ) : R) ^ (2 * n)
      = (I.q : R) ^ n * ((I.q⁻¹ : Rˣ) : R) ^ n -
          ((I.q⁻¹ : Rˣ) : R) ^ n * ((I.q⁻¹ : Rˣ) : R) ^ n := by
          rw [hqn, two_mul, pow_add]
    _ = ((I.q⁻¹ : Rˣ) : R) ^ n * ((I.q : R) ^ n - ((I.q⁻¹ : Rˣ) : R) ^ n) := by ring
    _ = ((I.q⁻¹ : Rˣ) : R) ^ n * (I.heckeH * bal (qTwo I) n) := by rw [hbal, ← hh]
    _ = ((I.q⁻¹ : Rˣ) : R) ^ n * I.heckeH * bal (qTwo I) n := by ring

/-! ### Fermionic Plethystic Exponential (`pexp`) $\Xi_\infty(X, p)$ over `[CommRing R]` -/

/-- Explicit inverse $\sum_{m \ge 0} p^{k m} \in R⟦p⟧$ of $1 - p^k$ (`k ≥ 1`)
over **every** `[CommRing R]` (`0` `ℚ` needed). -/
noncomputable def geomSkipSeries (R : Type*) [CommRing R] (k : ℕ) : PowerSeries R :=
  PowerSeries.mk fun d => if d % k = 0 then 1 else 0

theorem one_sub_X_pow_mul_geomSkipSeries {R : Type*} [CommRing R] {k : ℕ} (hk : 1 ≤ k) :
    (1 - (PowerSeries.X : PowerSeries R) ^ k) * geomSkipSeries R k = 1 := by
  ext d
  rw [sub_mul, one_mul, map_sub, PowerSeries.coeff_X_pow_mul', geomSkipSeries,
    PowerSeries.coeff_mk, PowerSeries.coeff_one]
  by_cases hkd : k ≤ d
  · rw [if_pos hkd, PowerSeries.coeff_mk]
    have hd0 : d ≠ 0 := by omega
    rw [if_neg hd0]
    have hmod : (d - k) % k = d % k := by
      have hsub : d = (d - k) + k * 1 := by omega
      conv_rhs => rw [hsub, Nat.add_mul_mod_self_left]
    rw [hmod, sub_self]
  · rw [if_neg hkd, sub_zero]
    by_cases hd0 : d = 0
    · subst hd0; simp
    · have hmod : d % k ≠ 0 := by
        rw [Nat.mod_eq_of_lt (by omega : d < k)]
        exact hd0
      simp [hd0, hmod]

/-- Coefficient sequence $[X^j]\,\Xi_\infty(X, p) = \frac{p^{j^2}}{\prod_{i=1}^j (1 - p^{2i})} \in R⟦p⟧$
of the fermionic plethystic exponential $\prod_{m \ge 0} (1 + X p^{2m+1})$ over `[CommRing R]`. -/
noncomputable def formalExclusionPexpCoeff (R : Type*) [CommRing R] : ℕ → PowerSeries R
  | 0 => 1
  | j + 1 =>
    (PowerSeries.X : PowerSeries R) ^ (2 * j + 1) *
      geomSkipSeries R (2 * (j + 1)) *
      formalExclusionPexpCoeff R j

/-- Fermionic plethystic exponential (`pexp`) partition function
$\Xi_\infty(X, p) = \prod_{m \ge 0} (1 + X\,p^{2m+1}) \in (R⟦p⟧)⟦X⟧$ over **every** `[CommRing R]`. -/
noncomputable def formalExclusionPexp (R : Type*) [CommRing R] : PowerSeries (PowerSeries R) :=
  PowerSeries.mk (formalExclusionPexpCoeff R)

@[simp]
theorem constantCoeff_formalExclusionPexp (R : Type*) [CommRing R] :
    PowerSeries.constantCoeff (formalExclusionPexp R) = 1 := rfl

/-- Exact Fock–Goncharov / exclusion-gas $q$-difference recurrence on coefficients of `formalExclusionPexp`:
$(1 - p^{2(j+1)}) \cdot [X^{j+1}]\,\Xi_\infty = p^{2j+1} \cdot [X^j]\,\Xi_\infty$. -/
theorem formalExclusionPexp_coeff_qdiff (R : Type*) [CommRing R] (j : ℕ) :
    (1 - (PowerSeries.X : PowerSeries R) ^ (2 * (j + 1))) *
        PowerSeries.coeff (j + 1) (formalExclusionPexp R) =
      (PowerSeries.X : PowerSeries R) ^ (2 * j + 1) *
        PowerSeries.coeff j (formalExclusionPexp R) := by
  simp only [formalExclusionPexp, PowerSeries.coeff_mk, formalExclusionPexpCoeff]
  calc (1 - (PowerSeries.X : PowerSeries R) ^ (2 * (j + 1))) *
          ((PowerSeries.X : PowerSeries R) ^ (2 * j + 1) *
            geomSkipSeries R (2 * (j + 1)) * formalExclusionPexpCoeff R j)
      = ((1 - (PowerSeries.X : PowerSeries R) ^ (2 * (j + 1))) *
          geomSkipSeries R (2 * (j + 1))) *
          ((PowerSeries.X : PowerSeries R) ^ (2 * j + 1) * formalExclusionPexpCoeff R j) := by
          ring
    _ = (PowerSeries.X : PowerSeries R) ^ (2 * j + 1) * formalExclusionPexpCoeff R j := by
          rw [one_sub_X_pow_mul_geomSkipSeries (by omega : 1 ≤ 2 * (j + 1)), one_mul]

/-- **Uniqueness of the Fermionic Plethystic Exponential (`formalExclusionPexp_unique`):**
Over **every** `[CommRing R]`, any formal series $A \in (R⟦p⟧)⟦X⟧$ with $A(0) = 1$ satisfying the
Fock–Goncharov $q$-difference equation $A(X) = (1 + p X)\,A(p^2 X)$ coefficientwise
(`(1 - p^{2(j+1)}) [X^{j+1}] A = p^{2j+1} [X^j] A`) equals `formalExclusionPexp R`. -/
theorem formalExclusionPexp_unique {R : Type*} [CommRing R]
    (A : PowerSeries (PowerSeries R))
    (h0 : PowerSeries.constantCoeff A = 1)
    (hqdiff : ∀ j : ℕ,
      (1 - (PowerSeries.X : PowerSeries R) ^ (2 * (j + 1))) * PowerSeries.coeff (j + 1) A =
        (PowerSeries.X : PowerSeries R) ^ (2 * j + 1) * PowerSeries.coeff j A) :
    A = formalExclusionPexp R := by
  refine PowerSeries.ext fun j => ?_
  induction j with
  | zero =>
    rw [PowerSeries.coeff_zero_eq_constantCoeff, h0, constantCoeff_formalExclusionPexp]
  | succ k ih =>
    have hinv := one_sub_X_pow_mul_geomSkipSeries (R := R) (k := 2 * (k + 1)) (by omega)
    calc PowerSeries.coeff (k + 1) A
        = (geomSkipSeries R (2 * (k + 1)) *
            (1 - (PowerSeries.X : PowerSeries R) ^ (2 * (k + 1)))) *
            PowerSeries.coeff (k + 1) A := by
            rw [mul_comm (geomSkipSeries R _), hinv, one_mul]
      _ = geomSkipSeries R (2 * (k + 1)) *
            ((1 - (PowerSeries.X : PowerSeries R) ^ (2 * (k + 1))) *
              PowerSeries.coeff (k + 1) A) := by ring
      _ = geomSkipSeries R (2 * (k + 1)) *
            ((PowerSeries.X : PowerSeries R) ^ (2 * k + 1) * PowerSeries.coeff k A) := by
            rw [hqdiff k]
      _ = (PowerSeries.X : PowerSeries R) ^ (2 * k + 1) *
            geomSkipSeries R (2 * (k + 1)) *
            PowerSeries.coeff k (formalExclusionPexp R) := by
            rw [ih]; ring
      _ = PowerSeries.coeff (k + 1) (formalExclusionPexp R) := by
            simp [formalExclusionPexp, formalExclusionPexpCoeff]

end FormalPolylog

/-! ## 3. Universal Base-Ring Truncated Mass Tower (`QouUniversalInput R`, `[CommRing R]`) -/

section UniversalMassTower

variable {R : Type*} [CommRing R]

/-- Universal `[CommRing R]` colour weight $w_k = \tau(P_k) = [k+1]_q / [2]_q^k \in R$
over `I : QouUniversalInput R` (`0` `[Field]` required). -/
def colourWeightUniv (I : QouUniversalInput R) (k : ℕ) : R :=
  tlProjectorTrace I k

/-- Truncated stage-$K$ scored mass tower (`S`-form) over `QouUniversalInput R`:
$S^{(K)}(x) = \sum_{k < K} w_k (\mathrm{slotVal}(x_k) - \mathrm{slotVal}(1)) \in R$. -/
def towerMassSTrunc (I : QouUniversalInput R) (slotVal : R → R) (x : ℕ → R) (K : ℕ) : R :=
  ∑ k ∈ Finset.range K, colourWeightUniv I k * (slotVal (x k) - slotVal 1)

/-- Truncated stage-$K$ downward-subtracted mass tower (`D`-form) over `QouUniversalInput R`. -/
def towerMassDTrunc (I : QouUniversalInput R) (slotVal : R → R) (x : ℕ → R) (K : ℕ) : R :=
  ∑ k ∈ Finset.range K, colourWeightUniv I k * (slotVal 1 - slotVal (x k))

theorem towerMassSTrunc_vacuum (I : QouUniversalInput R) (slotVal : R → R) (K : ℕ) :
    towerMassSTrunc I slotVal (fun _ => 1) K = 0 := by
  simp [towerMassSTrunc]

theorem towerMassSTrunc_eq_neg_D (I : QouUniversalInput R) (slotVal : R → R)
    (x : ℕ → R) (K : ℕ) :
    towerMassSTrunc I slotVal x K = -towerMassDTrunc I slotVal x K := by
  unfold towerMassSTrunc towerMassDTrunc
  rw [← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun k _ => by ring

/-- Exact finite telescoping partial-weight sum in `QouUniversalInput R`:
$\sum_{k < K} w_k = [2]_q^2 (1 - w_{K+1})$. -/
theorem colourWeightUniv_sum_range (I : QouUniversalInput R) (K : ℕ) :
    ∑ k ∈ Finset.range K, colourWeightUniv I k =
      (qTwo I) ^ 2 * (1 - colourWeightUniv I (K + 1)) :=
  tlProjectorTrace_sum_range I K

end UniversalMassTower

end QOU.MTower.ColourFidelity
