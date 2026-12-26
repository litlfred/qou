import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Data.Complex.Basic
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.FieldTheory.AlgebraicClosure
import Mathlib.RingTheory.AlgebraicIndependent.TranscendenceBasis
import QOU.Core.GrothendieckPeriodConjecture
import QOU.Core.GrothendieckPeriodDischargeAlgebra
import QOU.Transcendental.MathlibExt.HermiteLindemann.Pi

/-!
# `QOU.Transcendental.MassTheory.GrothendieckPeriodDischarge` — Conditional GPC Discharge & Unconditional Special Cases (`(SC2)` & `(SC4)`)

Workplan Track C (`qou-s028`). Lives behind `QOU/Transcendental/` because it specialises the
algebraic `[GrothendieckPeriodConjecture]` framework of `QOU.Core.GrothendieckPeriodConjecture`
to `[Field K]` rational-function inversion and the archimedean carriers `ℝ` and `ℂ` (`0 sorry`,
**zero `axiom` declarations**).

## Main Unconditional & Conditional Theorems (`0 sorry`)

1. **`(SC4)` Unconditional Bidirectional Proton-Pin Equivalence (`Transcendental ℚ V ↔ Transcendental ℚ q₀`)**:
   Along any rational mass-ratio lock
   $$r_p = 2 \frac{V}{(1 - q_0^{-1})^2} \frac{P(q_0)}{Q(q_0)} - 12$$
   with $q_0 \notin \{0, 1\}$, $P(q_0) \ne 0$, $Q(q_0) \ne 0$, and non-vanishing cleared polynomial
   $(r_p + 12)(X - 1)^2 Q(X) \ne 2 V X^2 P(X)$ (discharged automatically whenever $r_p + 12 \ne 0$
   and $Q(0) \ne 0$, or whenever $V \ne 0$ and $P(1) \ne 0$):
   - **`unconditional_cds1_transcendental_iff`**: `IsAlgebraic ℚ V ↔ IsAlgebraic ℚ q₀` and
     **`Transcendental ℚ V ↔ Transcendental ℚ q₀`** (using `IsAlgebraic.restrictScalars ℚ` over
     `algebraicClosure ℚ K` — **zero GPC hypothesis**!).
2. **`(SC2)` Unconditional Pure Tate Collapses (`ℚ(1), ℚ(2), ℚ(3)`), `Algebra.trdeg = 1`, Baker Prime-Log Independence & Cosine Exclusion**:
   - **`unconditional_tate_triple_dependencies`** (zero hypotheses!): proves $5 A_0 - \pi^2 = 0$,
     $6 \zeta_2 - \pi^2 = 0$, $125 S_3 - 4 \pi^3 = 0$, pairwise/triple algebraic dependence, and
     $$\mathbb{Q}[\pi, \tfrac{\pi^2}{5}, \tfrac{\pi^2}{6}, \tfrac{4\pi^3}{125}] = \mathbb{Q}[\pi].$$
   - **`unconditional_tate_collapses_and_trdeg_one`**: from Lindemann's theorem
     `Real.transcendental_pi`, transfers transcendence to Bring's $A_0 = \pi^2/5$, $\zeta(2) = \pi^2/6$, and
     Jonquière's $S_3(2\pi/5) = 4\pi^3/125$, instantiates `GrothendieckPeriodConjecture ℝ (tateMotiveWitness Real.pi)`,
     and proves **`Algebra.trdeg ℚ ℚ[π, π²/5, π²/6, 4π³/125] = 1`**.
   - **`baker_prime_logs_linearIndependent`**: proves unconditionally (`0 sorry`) that $\{\ln p_i\}$
     for distinct primes $p_i$ is $\mathbb{Q}$-linearly independent (covering the $4_1$ 1-loop
     Reidemeister torsion logarithm $\ln|\tau_{\mathrm{DG}}(4_1)| = \tfrac{1}{2}\ln 3 - \ln 2$).
   - **`isAlgebraic_real_cos_rat_pi` & `unconditional_vol_transcendental_excludes_rational_cos`**:
     proves unconditionally (`0 sorry`) that $\cos(2\pi k / N)$ is algebraic over $\mathbb{Q}$ for
     every $k \in \mathbb{Z}$ and $N \ne 0$, so `Transcendental ℚ vol41` rules out every rational
     cosine value for `q₀_proton`.
3. **`gpc_discharges_proton_pin_q0_transcendental_and_cds1`** (`ℝ` and `ℂ`):
   Conditional on `[GrothendieckPeriodConjecture ℝ (qouFourKnotMotiveWitness Real.pi vol41 catalanG vol52)]`,
   discharges 4-period algebraic independence, `Transcendental ℚ q₀_proton`, and `cds1` Route-5
   exclusion against every rational function $A(\zeta)/B(\zeta)$ of every root of unity $\zeta \in \mathbb{C}$.

Archimedean step: T3 `isAlgebraic_vol_of_isAlgebraic_q0`. The remaining 3 statement(s) of this file are one per module in the `GrothendieckPeriodDischarge/` chain; import `QOU.Transcendental.MassTheory.GrothendieckPeriodDischarge.GpcDischargesProtonPinQ0TranscendentalAndCds1` for all of them.

-/

namespace QOU.Transcendental.MassTheory.GrothendieckPeriodDischarge

open Polynomial QOU.Core.GrothendieckPeriod


/-! ## §1 — Field-Generic Proton-Pin Lock & `(SC4)` Unconditional Equivalence `Transcendental ℚ V ↔ Transcendental ℚ q₀` -/


section FieldProtonPinLock


variable {K : Type*} [Field K] [Algebra ℚ K]


/-- **Forward direction (`q₀ ∈ ℚ̄ ⟹ V ∈ ℚ̄`, `0 sorry`):**
If `r_p ∈ ℚ` relates `V : K` and `q₀ : K` via
`algebraMap ℚ K r_p = 2 * (V / (1 - q₀⁻¹) ^ 2) * (aeval q₀ P / aeval q₀ Q) - 12`
with `q₀ ≠ 0`, `q₀ ≠ 1`, `aeval q₀ P ≠ 0`, and `aeval q₀ Q ≠ 0`, then
`IsAlgebraic ℚ q₀ → IsAlgebraic ℚ V`. -/
theorem isAlgebraic_vol_of_isAlgebraic_q0
    {r_p : ℚ} {P Q : Polynomial ℚ} {q₀ V : K}
    (hq0_ne0 : q₀ ≠ 0) (hq0_ne1 : q₀ ≠ 1)
    (hP : Polynomial.aeval q₀ P ≠ 0) (hQ : Polynomial.aeval q₀ Q ≠ 0)
    (hpin : algebraMap ℚ K r_p =
      2 * (V / (1 - q₀⁻¹) ^ 2) * (Polynomial.aeval q₀ P / Polynomial.aeval q₀ Q) - 12)
    (hq0_alg : IsAlgebraic ℚ q₀) :
    IsAlgebraic ℚ V := by
  haveI : CharZero K := algebraRat.charZero K
  have h1 : q₀ - 1 ≠ 0 := sub_ne_zero.2 hq0_ne1
  have hV : V = (algebraMap ℚ K r_p + 12) * (1 - q₀⁻¹) ^ 2 * aeval q₀ Q * (2 * aeval q₀ P)⁻¹ := by
    rw [hpin]; field_simp; ring
  have hn : ∀ n : ℕ, IsAlgebraic ℚ (n : K) := isAlgebraic_nat
  rw [hV]
  exact ((((isAlgebraic_algebraMap r_p).add (hn 12)).mul
    ((isAlgebraic_one.sub hq0_alg.inv).pow 2)).mul (isAlgebraic_aeval Q hq0_alg)).mul
    ((hn 2).mul (isAlgebraic_aeval P hq0_alg)).inv

section FieldProtonPinLock
variable {K : Type*} [Field K] [Algebra ℚ K]

/-- **Contrapositive transcendence transfer:** under the rational proton-pin lock,
`Transcendental ℚ V → Transcendental ℚ q₀`. -/
theorem transcendental_q0_of_transcendental_vol
    {r_p : ℚ} {P Q : Polynomial ℚ} {q₀ V : K}
    (hq0_ne0 : q₀ ≠ 0) (hq0_ne1 : q₀ ≠ 1)
    (hP : Polynomial.aeval q₀ P ≠ 0) (hQ : Polynomial.aeval q₀ Q ≠ 0)
    (hpin : algebraMap ℚ K r_p =
      2 * (V / (1 - q₀⁻¹) ^ 2) * (Polynomial.aeval q₀ P / Polynomial.aeval q₀ Q) - 12)
    (hV_tr : Transcendental ℚ V) :
    Transcendental ℚ q₀ :=
  fun hq0_alg => hV_tr (isAlgebraic_vol_of_isAlgebraic_q0 hq0_ne0 hq0_ne1 hP hQ hpin hq0_alg)


end FieldProtonPinLock

section FieldProtonPinLock
variable {K : Type*} [Field K] [Algebra ℚ K]

/-- **`(SC4a)` Reverse direction (`V ∈ ℚ̄ ⟹ q₀ ∈ ℚ̄`, `0 sorry`, zero GPC):**
Along the rational proton-pin equation, whenever the cleared polynomial
`C (algebraMap ℚ K (r_p + 12)) * (X - 1)^2 * Q_K - C (2 * V) * X^2 * P_K` is nonzero in `K[X]`,
`IsAlgebraic ℚ V → IsAlgebraic ℚ q₀` via `IsAlgebraic.restrictScalars ℚ` over `algebraicClosure ℚ K`. -/
theorem isAlgebraic_q0_of_isAlgebraic_vol
    {r_p : ℚ} {P Q : Polynomial ℚ} {q₀ V : K}
    (hq0_ne0 : q₀ ≠ 0) (hq0_ne1 : q₀ ≠ 1)
    (hQ : Polynomial.aeval q₀ Q ≠ 0)
    (hnondeg :
      Polynomial.C (algebraMap ℚ K (r_p + 12)) * (X - 1) ^ 2 * Q.map (algebraMap ℚ K) -
        Polynomial.C (2 * V) * X ^ 2 * P.map (algebraMap ℚ K) ≠ 0)
    (hpin : algebraMap ℚ K r_p =
      2 * (V / (1 - q₀⁻¹) ^ 2) * (Polynomial.aeval q₀ P / Polynomial.aeval q₀ Q) - 12)
    (hV_alg : IsAlgebraic ℚ V) :
    IsAlgebraic ℚ q₀ := by
  let S := algebraicClosure ℚ K
  let v : S := ⟨V, mem_algebraicClosure_iff.2 hV_alg⟩
  let Ψ : S[X] := C (algebraMap ℚ S (r_p + 12)) * (X - 1) ^ 2 * Q.map (algebraMap ℚ S) -
    C (2 * v) * X ^ 2 * P.map (algebraMap ℚ S)
  have hΨ : Ψ.map (algebraMap S K) = C (algebraMap ℚ K (r_p + 12)) * (X - 1) ^ 2 *
      Q.map (algebraMap ℚ K) - C (2 * V) * X ^ 2 * P.map (algebraMap ℚ K) := by
    simp only [Ψ, Polynomial.map_sub, Polynomial.map_mul, Polynomial.map_pow, map_C, map_X,
      Polynomial.map_one, Polynomial.map_map, ← IsScalarTower.algebraMap_eq,
      ← IsScalarTower.algebraMap_apply]
    rfl
  have h1 : q₀ - 1 ≠ 0 := sub_ne_zero.2 hq0_ne1
  refine IsAlgebraic.restrictScalars ℚ (S := S) ⟨Ψ, fun h => hnondeg (by rw [← hΨ, h, Polynomial.map_zero]), ?_⟩
  rw [aeval_def, ← eval_map, hΨ]
  simp only [eval_sub, eval_mul, eval_pow, eval_C, eval_X, eval_one, eval_map, ← aeval_def]
  rw [map_add, map_ofNat (algebraMap ℚ K) 12, hpin]
  field_simp
  ring


end FieldProtonPinLock

section FieldProtonPinLock
variable {K : Type*} [Field K] [Algebra ℚ K]

/-- Automatic `V`-independent discharge of `hnondeg` at `X = 0`: whenever `r_p + 12 ≠ 0` and
`Q.eval 0 ≠ 0`, the cleared proton-pin polynomial evaluates to `(r_p + 12) * Q(0) ≠ 0` at `0`. -/
theorem protonPinPoly_ne_zero_of_eval_zero
    {r_p : ℚ} (P Q : Polynomial ℚ) (V : K)
    (hrp : r_p + 12 ≠ 0) (hQ0 : Q.eval 0 ≠ 0) :
    Polynomial.C (algebraMap ℚ K (r_p + 12)) * (X - 1) ^ 2 * Q.map (algebraMap ℚ K) -
      Polynomial.C (2 * V) * X ^ 2 * P.map (algebraMap ℚ K) ≠ 0 := fun h => by
  haveI : CharZero K := algebraRat.charZero K
  have := congrArg (eval (algebraMap ℚ K 0)) h
  simp only [eval_sub, eval_mul, eval_C, eval_pow, eval_X, eval_one, eval_map, eval₂_at_apply] at this
  have hr : (r_p : K) + 12 ≠ 0 := by exact_mod_cast hrp
  simp [hr, hQ0] at this


end FieldProtonPinLock

section FieldProtonPinLock
variable {K : Type*} [Field K] [Algebra ℚ K]

/-- Automatic discharge of `hnondeg` at `X = 1`: whenever `V ≠ 0` and `P.eval 1 ≠ 0`, the cleared
proton-pin polynomial evaluates to `-2 * V * P(1) ≠ 0` at `1`. -/
theorem protonPinPoly_ne_zero_of_eval_one
    (r_p : ℚ) {P : Polynomial ℚ} (Q : Polynomial ℚ) {V : K}
    (hV0 : V ≠ 0) (hP1 : P.eval 1 ≠ 0) :
    Polynomial.C (algebraMap ℚ K (r_p + 12)) * (X - 1) ^ 2 * Q.map (algebraMap ℚ K) -
      Polynomial.C (2 * V) * X ^ 2 * P.map (algebraMap ℚ K) ≠ 0 := fun h => by
  haveI : CharZero K := algebraRat.charZero K
  have := congrArg (eval (algebraMap ℚ K 1)) h
  simp only [eval_sub, eval_mul, eval_C, eval_pow, eval_X, eval_one, eval_map, eval₂_at_apply] at this
  simp [hV0, hP1] at this


end FieldProtonPinLock

section FieldProtonPinLock
variable {K : Type*} [Field K] [Algebra ℚ K]

/-- **`(SC4b)` Unconditional Bidirectional Algebraicity & Transcendence Equivalence (`cds1`, `0 sorry`):**
With **zero** conjecture hypotheses, `IsAlgebraic ℚ V ↔ IsAlgebraic ℚ q₀` and
**`Transcendental ℚ V ↔ Transcendental ℚ q₀`** along any non-degenerate rational proton-pin lock. -/
theorem unconditional_cds1_transcendental_iff
    {r_p : ℚ} {P Q : Polynomial ℚ} {q₀ V : K}
    (hq0_ne0 : q₀ ≠ 0) (hq0_ne1 : q₀ ≠ 1)
    (hP : Polynomial.aeval q₀ P ≠ 0) (hQ : Polynomial.aeval q₀ Q ≠ 0)
    (hnondeg :
      Polynomial.C (algebraMap ℚ K (r_p + 12)) * (X - 1) ^ 2 * Q.map (algebraMap ℚ K) -
        Polynomial.C (2 * V) * X ^ 2 * P.map (algebraMap ℚ K) ≠ 0)
    (hpin : algebraMap ℚ K r_p =
      2 * (V / (1 - q₀⁻¹) ^ 2) * (Polynomial.aeval q₀ P / Polynomial.aeval q₀ Q) - 12) :
    (IsAlgebraic ℚ V ↔ IsAlgebraic ℚ q₀) ∧
    (Transcendental ℚ V ↔ Transcendental ℚ q₀) := by
  have halg_iff : IsAlgebraic ℚ V ↔ IsAlgebraic ℚ q₀ :=
    ⟨isAlgebraic_q0_of_isAlgebraic_vol hq0_ne0 hq0_ne1 hQ hnondeg hpin,
     isAlgebraic_vol_of_isAlgebraic_q0 hq0_ne0 hq0_ne1 hP hQ hpin⟩
  exact ⟨halg_iff, not_congr halg_iff⟩


end FieldProtonPinLock

section FieldProtonPinLock
variable {K : Type*} [Field K] [Algebra ℚ K]

/-- Specialization of `unconditional_cds1_transcendental_iff` when `r_p + 12 ≠ 0` and `Q.eval 0 ≠ 0`
(no hypothesis on `V` needed for non-degeneracy). -/
theorem unconditional_cds1_transcendental_iff_of_eval_zero
    {r_p : ℚ} {P Q : Polynomial ℚ} {q₀ V : K}
    (hq0_ne0 : q₀ ≠ 0) (hq0_ne1 : q₀ ≠ 1)
    (hrp : r_p + 12 ≠ 0) (hQ0 : Q.eval 0 ≠ 0)
    (hP : Polynomial.aeval q₀ P ≠ 0) (hQ : Polynomial.aeval q₀ Q ≠ 0)
    (hpin : algebraMap ℚ K r_p =
      2 * (V / (1 - q₀⁻¹) ^ 2) * (Polynomial.aeval q₀ P / Polynomial.aeval q₀ Q) - 12) :
    Transcendental ℚ V ↔ Transcendental ℚ q₀ :=
  (unconditional_cds1_transcendental_iff hq0_ne0 hq0_ne1 hP hQ
    (protonPinPoly_ne_zero_of_eval_zero P Q V hrp hQ0) hpin).2


end FieldProtonPinLock

section FieldProtonPinLock
variable {K : Type*} [Field K] [Algebra ℚ K]

/-- Every rational-function value `A(ζ) / B(ζ)` (`A, B : Polynomial ℚ`) at any `n`-th root of
unity `ζ : K` (`1 ≤ n`, `ζ^n = 1`) is algebraic over `ℚ`. -/
theorem isAlgebraic_ratFunc_root_of_unity {ζ : K} {n : ℕ} (hn : 1 ≤ n) (hζ : ζ ^ n = 1)
    (A B : Polynomial ℚ) :
    IsAlgebraic ℚ (Polynomial.aeval ζ A / Polynomial.aeval ζ B) := by
  rw [div_eq_mul_inv]
  have hζ_alg : IsAlgebraic ℚ ζ := isAlgebraic_of_pow_eq_one hn hζ
  exact (isAlgebraic_aeval A hζ_alg).mul (isAlgebraic_aeval B hζ_alg).inv


end FieldProtonPinLock

section FieldProtonPinLock
variable {K : Type*} [Field K] [Algebra ℚ K]

/-- Any `Transcendental ℚ q₀` in `K` is distinct from `A(ζ) / B(ζ)` for every root of unity `ζ`. -/
theorem transcendental_ne_ratFunc_root_of_unity {q₀ ζ : K}
    (ht : Transcendental ℚ q₀) {n : ℕ} (hn : 1 ≤ n) (hζ : ζ ^ n = 1)
    (A B : Polynomial ℚ) :
    q₀ ≠ Polynomial.aeval ζ A / Polynomial.aeval ζ B := by
  intro heq
  rw [heq] at ht
  exact ht (isAlgebraic_ratFunc_root_of_unity hn hζ A B)


end FieldProtonPinLock

end FieldProtonPinLock


/-! ## §2 — `(SC2)` Pure Tate Collapses (`Algebra.trdeg = 1`), Baker Prime Logs & Rational Cosine Exclusion -/


/-- **`(SC2a)` Unconditional Polynomial Dependencies & `ℚ[π]` Collapse of Pure Tate Periods (`0 sorry`):**
Without *any* transcendence hypothesis on `Real.pi`, Bring's zero mode $A_0 = \pi^2/5$, Euler's
$\zeta(2) = \pi^2/6$, and Jonquière's $S_3(2\pi/5) = 4\pi^3/125$ satisfy exact polynomial
dependencies over $\mathbb{Q}$, fail pairwise/triple algebraic independence, and generate the
exact same $\mathbb{Q}$-subalgebra $\mathbb{Q}[\pi] \subseteq \mathbb{R}$. -/
theorem unconditional_tate_triple_dependencies :
    5 * (Real.pi ^ 2 / 5) - Real.pi ^ 2 = 0 ∧
    6 * (Real.pi ^ 2 / 6) - Real.pi ^ 2 = 0 ∧
    125 * (4 * Real.pi ^ 3 / 125) - 4 * Real.pi ^ 3 = 0 ∧
    ¬ AlgebraicIndependent ℚ ![Real.pi, Real.pi ^ 2 / 5] ∧
    ¬ AlgebraicIndependent ℚ ![Real.pi, 4 * Real.pi ^ 3 / 125] ∧
    ¬ AlgebraicIndependent ℚ ![Real.pi, Real.pi ^ 2 / 5, 4 * Real.pi ^ 3 / 125] ∧
    Algebra.adjoin ℚ ({Real.pi, Real.pi ^ 2 / 5, Real.pi ^ 2 / 6, 4 * Real.pi ^ 3 / 125} : Set ℝ) =
      Algebra.adjoin ℚ ({Real.pi} : Set ℝ) := by
  have hrel1 : 5 * (Real.pi ^ 2 / 5) - Real.pi ^ 2 = 0 := by ring
  have hrel2 : 6 * (Real.pi ^ 2 / 6) - Real.pi ^ 2 = 0 := by ring
  have hrel3 : 125 * (4 * Real.pi ^ 3 / 125) - 4 * Real.pi ^ 3 = 0 := by ring
  have hdep1 : ¬ AlgebraicIndependent ℚ ![Real.pi, Real.pi ^ 2 / 5] := by
    rw [algebraicIndependent_iff]
    intro h
    let P : MvPolynomial (Fin 2) ℚ := MvPolynomial.C 5 * MvPolynomial.X 1 - MvPolynomial.X 0 ^ 2
    have hP_eval : MvPolynomial.aeval ![Real.pi, Real.pi ^ 2 / 5] P = 0 := by
      simp [P, map_sub, map_mul, map_pow]
      ring
    have hP0 := h P hP_eval
    have hev := congrArg (MvPolynomial.eval ![0, 1]) hP0
    simp [P] at hev
  have hdep2 : ¬ AlgebraicIndependent ℚ ![Real.pi, 4 * Real.pi ^ 3 / 125] := by
    rw [algebraicIndependent_iff]
    intro h
    let P : MvPolynomial (Fin 2) ℚ :=
      MvPolynomial.C 125 * MvPolynomial.X 1 - MvPolynomial.C 4 * MvPolynomial.X 0 ^ 3
    have hP_eval : MvPolynomial.aeval ![Real.pi, 4 * Real.pi ^ 3 / 125] P = 0 := by
      simp [P, map_sub, map_mul, map_pow]
      ring
    have hP0 := h P hP_eval
    have hev := congrArg (MvPolynomial.eval ![0, 1]) hP0
    simp [P] at hev
  have hdep3 : ¬ AlgebraicIndependent ℚ ![Real.pi, Real.pi ^ 2 / 5, 4 * Real.pi ^ 3 / 125] := by
    intro h
    apply hdep1
    have hc := h.comp ![0, 1] (by intro i j hij; fin_cases i <;> fin_cases j <;> simp at hij ⊢)
    have hf : (![Real.pi, Real.pi ^ 2 / 5, 4 * Real.pi ^ 3 / 125] ∘ ![0, 1]) =
        ![Real.pi, Real.pi ^ 2 / 5] := by
      ext i
      fin_cases i <;> rfl
    rwa [hf] at hc
  have hadj : Algebra.adjoin ℚ ({Real.pi, Real.pi ^ 2 / 5, Real.pi ^ 2 / 6, 4 * Real.pi ^ 3 / 125} : Set ℝ) =
      Algebra.adjoin ℚ ({Real.pi} : Set ℝ) := by
    apply le_antisymm
    · rw [Algebra.adjoin_le_iff]
      intro x hx
      have hpi_mem : Real.pi ∈ Algebra.adjoin ℚ ({Real.pi} : Set ℝ) :=
        Algebra.self_mem_adjoin_singleton ℚ Real.pi
      rcases hx with rfl | rfl | rfl | hx4
      · exact hpi_mem
      · have h5 : (Real.pi ^ 2 / 5 : ℝ) = algebraMap ℚ ℝ (1 / 5) * Real.pi ^ 2 := by
          norm_num
          ring
        rw [h5]
        exact Subalgebra.mul_mem _ (Subalgebra.algebraMap_mem _ _) (Subalgebra.pow_mem _ hpi_mem 2)
      · have h6 : (Real.pi ^ 2 / 6 : ℝ) = algebraMap ℚ ℝ (1 / 6) * Real.pi ^ 2 := by
          norm_num
          ring
        rw [h6]
        exact Subalgebra.mul_mem _ (Subalgebra.algebraMap_mem _ _) (Subalgebra.pow_mem _ hpi_mem 2)
      · rw [Set.mem_singleton_iff.mp hx4]
        have h125 : (4 * Real.pi ^ 3 / 125 : ℝ) = algebraMap ℚ ℝ (4 / 125) * Real.pi ^ 3 := by
          norm_num
          ring
        rw [h125]
        exact Subalgebra.mul_mem _ (Subalgebra.algebraMap_mem _ _) (Subalgebra.pow_mem _ hpi_mem 3)
    · exact Algebra.adjoin_mono (by intro x hx; rw [Set.mem_singleton_iff.mp hx]; simp)
  exact ⟨hrel1, hrel2, hrel3, hdep1, hdep2, hdep3, hadj⟩


/-- **`(SC2b)` Pure Tate Transcendence Transfer & `Algebra.trdeg = 1` from Lindemann (`0 sorry`):**
Since `π` is transcendental (`Real.transcendental_pi`), Bring's $A_0 = \pi^2/5$, Euler's $\zeta(2) = \pi^2/6$, and
Jonquière's $S_3(2\pi/5) = 4\pi^3/125$ are all transcendental over $\mathbb{Q}$, `tateMotiveWitness Real.pi`
satisfies `GrothendieckPeriodConjecture ℝ`, and the joint $\mathbb{Q}$-algebra
$\mathbb{Q}[\pi, \pi^2/5, \pi^2/6, 4\pi^3/125]$ has exact transcendence degree $1 = \dim \mathbb{G}_m$. -/
theorem unconditional_tate_collapses_and_trdeg_one :
    Transcendental ℚ (Real.pi ^ 2 / 5) ∧
    Transcendental ℚ (Real.pi ^ 2 / 6) ∧
    Transcendental ℚ (4 * Real.pi ^ 3 / 125) ∧
    GrothendieckPeriodConjecture ℝ (tateMotiveWitness Real.pi) ∧
    Algebra.trdeg ℚ ↥(Algebra.adjoin ℚ
      ({Real.pi, Real.pi ^ 2 / 5, Real.pi ^ 2 / 6, 4 * Real.pi ^ 3 / 125} : Set ℝ)) = 1 := by
  have hpi := Real.transcendental_pi
  have hA0 : Transcendental ℚ (Real.pi ^ 2 / 5) := by
    intro halg
    apply hpi
    have hsq : IsAlgebraic ℚ (Real.pi ^ 2) := by
      have hmul : IsAlgebraic ℚ (algebraMap ℚ ℝ 5 * (Real.pi ^ 2 / 5)) :=
        (isAlgebraic_algebraMap 5).mul halg
      have heq : algebraMap ℚ ℝ 5 * (Real.pi ^ 2 / 5) = Real.pi ^ 2 := by
        rw [map_ofNat]
        ring
      rwa [heq] at hmul
    exact hsq.of_pow (by omega)
  have hZ2 : Transcendental ℚ (Real.pi ^ 2 / 6) := by
    intro halg
    apply hpi
    have hsq : IsAlgebraic ℚ (Real.pi ^ 2) := by
      have hmul : IsAlgebraic ℚ (algebraMap ℚ ℝ 6 * (Real.pi ^ 2 / 6)) :=
        (isAlgebraic_algebraMap 6).mul halg
      have heq : algebraMap ℚ ℝ 6 * (Real.pi ^ 2 / 6) = Real.pi ^ 2 := by
        rw [map_ofNat]
        ring
      rwa [heq] at hmul
    exact hsq.of_pow (by omega)
  have hS3 : Transcendental ℚ (4 * Real.pi ^ 3 / 125) := by
    intro halg
    apply hpi
    have hcube : IsAlgebraic ℚ (Real.pi ^ 3) := by
      have hmul : IsAlgebraic ℚ (algebraMap ℚ ℝ (125 / 4) * (4 * Real.pi ^ 3 / 125)) :=
        (isAlgebraic_algebraMap (125 / 4)).mul halg
      have heq : algebraMap ℚ ℝ (125 / 4) * (4 * Real.pi ^ 3 / 125) = Real.pi ^ 3 := by
        rw [map_div₀, map_ofNat, map_ofNat]
        ring
      rwa [heq] at hmul
    exact hcube.of_pow (by omega)
  have hgpc : GrothendieckPeriodConjecture ℝ (tateMotiveWitness Real.pi) :=
    ⟨algebraicIndependent_iff_transcendental.mpr hpi⟩
  have htrdeg :
      Algebra.trdeg ℚ ↥(Algebra.adjoin ℚ
        ({Real.pi, Real.pi ^ 2 / 5, Real.pi ^ 2 / 6, 4 * Real.pi ^ 3 / 125} : Set ℝ)) = 1 := by
    rw [unconditional_tate_triple_dependencies.2.2.2.2.2.2]
    let S := Algebra.adjoin ℚ ({Real.pi} : Set ℝ)
    let x : Fin 1 → S := ![⟨Real.pi, Algebra.self_mem_adjoin_singleton ℚ Real.pi⟩]
    have hx_tr : Transcendental ℚ (x 0) := by
      rintro ⟨p, hp0, hpeval⟩
      apply hpi
      refine ⟨p, hp0, ?_⟩
      have hhom : Polynomial.aeval Real.pi p = ((Polynomial.aeval (x 0) p : S) : ℝ) := by
        simpa [x] using (Polynomial.aeval_algHom_apply S.val (x 0) p)
      rw [hhom, hpeval]
      rfl
    have hx_ind : AlgebraicIndependent ℚ x := by
      have hfun : x = ![x 0] := by ext i; fin_cases i; rfl
      rw [hfun]
      exact algebraicIndependent_iff_transcendental.mpr hx_tr
    have hbasis : IsTranscendenceBasis ℚ x := by
      rw [hx_ind.isTranscendenceBasis_iff]
      intro κ w hw j hj k
      by_contra hne
      have hk_ne : k ≠ j 0 := fun h => hne ⟨0, h.symm⟩
      have hmv_coe : ∀ R : MvPolynomial κ ℚ,
          ((MvPolynomial.aeval w R : S) : ℝ) = MvPolynomial.aeval (fun i => (w i : ℝ)) R := by
        intro R
        induction R using MvPolynomial.induction_on with
        | C a =>
            rw [MvPolynomial.aeval_C, MvPolynomial.aeval_C]
            rfl
        | add p q hp hq =>
            simp only [map_add, Subalgebra.coe_add, hp, hq]
        | mul_X p i hp =>
            simp only [map_mul, Subalgebra.coe_mul, MvPolynomial.aeval_X, hp]
      have hpoly_mv : ∀ R : Polynomial ℚ,
          MvPolynomial.aeval (fun i => (w i : ℝ))
            (Polynomial.eval₂ MvPolynomial.C (MvPolynomial.X (j 0)) R) =
            Polynomial.aeval (w (j 0) : ℝ) R := by
        intro R
        induction R using Polynomial.induction_on' with
        | add p q hp hq =>
            rw [Polynomial.eval₂_add, map_add, map_add, hp, hq]
        | monomial n c =>
            simp [Polynomial.eval₂_monomial, Polynomial.aeval_monomial, map_mul, map_pow]
      classical
      let pt1 : κ → ℚ := fun i => if i = k then 1 else 0
      let pt0 : κ → ℚ := fun _ => 0
      have hpoly_same : ∀ R : Polynomial ℚ,
          MvPolynomial.eval pt1 (Polynomial.eval₂ MvPolynomial.C (MvPolynomial.X (j 0)) R) =
            MvPolynomial.eval pt0 (Polynomial.eval₂ MvPolynomial.C (MvPolynomial.X (j 0)) R) := by
        intro R
        induction R using Polynomial.induction_on' with
        | add p q hp hq =>
            rw [Polynomial.eval₂_add, map_add, map_add, hp, hq]
        | monomial n c =>
            simp [Polynomial.eval₂_monomial, map_mul, map_pow, pt1, pt0, Ne.symm hk_ne]
      have hwk_poly : ∃ P : Polynomial ℚ, (w k : ℝ) = Polynomial.aeval Real.pi P := by
        refine Algebra.adjoin_induction ?_ ?_ ?_ ?_ (w k).2
        · intro y hy
          rw [Set.mem_singleton_iff.mp hy]
          exact ⟨Polynomial.X, by simp⟩
        · intro r
          exact ⟨Polynomial.C r, by simp⟩
        · rintro u v _ _ ⟨Pu, hPu⟩ ⟨Pv, hPv⟩
          exact ⟨Pu + Pv, by simp [map_add, hPu, hPv]⟩
        · rintro u v _ _ ⟨Pu, hPu⟩ ⟨Pv, hPv⟩
          exact ⟨Pu * Pv, by simp [map_mul, hPu, hPv]⟩
      rcases hwk_poly with ⟨P, hP⟩
      have hwj0 : (w (j 0) : ℝ) = Real.pi := by
        have h0 := congrFun hj 0
        simpa [x] using congrArg Subtype.val h0
      let Q : MvPolynomial κ ℚ :=
        MvPolynomial.X k - Polynomial.eval₂ MvPolynomial.C (MvPolynomial.X (j 0)) P
      have hQ_eval : MvPolynomial.aeval w Q = 0 := by
        apply Subtype.ext
        rw [hmv_coe Q, Subalgebra.coe_zero]
        simp only [Q, map_sub, MvPolynomial.aeval_X]
        rw [hpoly_mv P, hwj0, hP, sub_self]
      have hQ0 : Q = 0 := (algebraicIndependent_iff.mp hw) Q hQ_eval
      have hev1 := congrArg (MvPolynomial.eval pt1) hQ0
      have hev0 := congrArg (MvPolynomial.eval pt0) hQ0
      simp only [Q, map_sub, MvPolynomial.eval_X, map_zero, pt1, pt0, if_true] at hev1 hev0
      rw [hpoly_same P] at hev1
      linarith
    exact (hbasis.cardinalMk_eq_trdeg.symm.trans (by simp))
  exact ⟨hA0, hZ2, hS3, hgpc, htrdeg⟩


/-- **`(SC2c)` Unconditional Baker Special Case: `ℚ`-Linear Independence of Prime Logarithms (`0 sorry`):**
For any injective family of primes `p : ι → ℕ`, the real logarithms `i ↦ Real.log (p i)` are
linearly independent over `ℚ` (proved unconditionally via unique prime factorization, covering
the 1-loop Reidemeister torsion logarithm $\ln|\tau_{\mathrm{DG}}(4_1)| = \tfrac{1}{2}\ln 3 - \ln 2$). -/
theorem baker_prime_logs_linearIndependent
    {ι : Type*} {p : ι → ℕ} (hp : ∀ i, Nat.Prime (p i)) (hinj : Function.Injective p) :
    LinearIndependent ℚ (fun i => Real.log (p i : ℝ)) := by
  rw [linearIndependent_iff']
  intro s c hc i₀ hi₀
  by_contra hc0
  classical
  let D : ℕ := ∏ i ∈ s, (c i).den
  have hD_pos : 0 < D := Finset.prod_pos fun i _ => (c i).pos
  have hD_ne : (D : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (ne_of_gt hD_pos)
  let m : ι → ℤ := fun i => (c i).num * ↑(∏ j ∈ s.erase i, (c j).den)
  have hm_cast : ∀ i ∈ s, ((m i : ℚ)) = (D : ℚ) * c i := by
    intro i hi
    have hD_split : (c i).den * (∏ j ∈ s.erase i, (c j).den) = D :=
      Finset.mul_prod_erase s (fun j => (c j).den) hi
    have hD_q : ((c i).den : ℚ) * (∏ j ∈ s.erase i, ((c j).den : ℚ)) = (D : ℚ) := by
      exact_mod_cast hD_split
    have hden_ne : ((c i).den : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (c i).den_nz
    have hnum : ((c i).num : ℚ) = c i * ((c i).den : ℚ) :=
      (div_eq_iff hden_ne).mp (Rat.num_div_den (c i))
    dsimp [m]
    push_cast
    rw [hnum, mul_assoc, hD_q, mul_comm]
  have hzsum : ∑ i ∈ s, (m i : ℝ) * Real.log (p i : ℝ) = 0 := by
    have hmul := congrArg (fun x : ℝ => (D : ℝ) * x) hc
    simp only [mul_zero, Finset.mul_sum] at hmul
    rw [← hmul]
    refine Finset.sum_congr rfl fun i hi => ?_
    have hq : ((m i : ℚ) : ℝ) = ((D : ℚ) : ℝ) * (c i : ℝ) := by
      exact_mod_cast hm_cast i hi
    simp only [Rat.cast_intCast, Rat.cast_natCast] at hq
    rw [hq, mul_assoc]
    rfl
  let aPos : ι → ℕ := fun i => (m i).toNat
  let aNeg : ι → ℕ := fun i => (-m i).toNat
  have hm_diff : ∀ i, (m i : ℝ) = (aPos i : ℝ) - (aNeg i : ℝ) := by
    intro i
    have hz : m i = (aPos i : ℤ) - (aNeg i : ℤ) := by
      dsimp [aPos, aNeg]
      omega
    exact_mod_cast hz
  have hlog_eq :
      ∑ i ∈ s, (aPos i : ℝ) * Real.log (p i : ℝ) =
        ∑ i ∈ s, (aNeg i : ℝ) * Real.log (p i : ℝ) := by
    have hsub :
        (∑ i ∈ s, (aPos i : ℝ) * Real.log (p i : ℝ)) -
          (∑ i ∈ s, (aNeg i : ℝ) * Real.log (p i : ℝ)) = 0 := by
      rw [← Finset.sum_sub_distrib]
      convert hzsum using 2 with i
      rw [hm_diff i, sub_mul]
    linarith
  have hexp_prod : ∀ f : ι → ℕ,
      Real.exp (∑ i ∈ s, (f i : ℝ) * Real.log (p i : ℝ)) =
        ((∏ i ∈ s, (p i) ^ (f i) : ℕ) : ℝ) := by
    intro f
    rw [Real.exp_sum]
    push_cast
    refine Finset.prod_congr rfl fun i _ => ?_
    have hp_pos : (0 : ℝ) < (p i : ℝ) := Nat.cast_pos.mpr (hp i).pos
    rw [Real.exp_nat_mul, Real.exp_log hp_pos]
  have hprod_real := congrArg Real.exp hlog_eq
  rw [hexp_prod aPos, hexp_prod aNeg] at hprod_real
  have hprod_nat : (∏ i ∈ s, (p i) ^ (aPos i)) = (∏ i ∈ s, (p i) ^ (aNeg i)) :=
    Nat.cast_injective hprod_real
  have hm_ne0 : m i₀ ≠ 0 := by
    intro h0
    have hq := hm_cast i₀ hi₀
    rw [h0, Int.cast_zero] at hq
    exact hc0 ((mul_eq_zero.mp hq.symm).resolve_left hD_ne)
  have hnot_dvd_other : ∀ f : ι → ℕ, f i₀ = 0 → ¬ (p i₀ ∣ ∏ i ∈ s, (p i) ^ (f i)) := by
    intro f hf0 hdvd
    rw [Prime.dvd_finset_prod_iff (hp i₀).prime] at hdvd
    rcases hdvd with ⟨j, _, hjdvd⟩
    by_cases hj : j = i₀
    · subst hj
      rw [hf0, pow_zero] at hjdvd
      exact (hp j).not_dvd_one hjdvd
    · have hp_dvd : p i₀ ∣ p j := (hp i₀).dvd_of_dvd_pow hjdvd
      have heq_p : p i₀ = p j := ((hp j).dvd_iff_eq (hp i₀).ne_one).mp hp_dvd |>.symm
      exact hj (hinj heq_p).symm
  by_cases hpos : 0 < m i₀
  · have haPos_pos : 1 ≤ aPos i₀ := by dsimp [aPos]; omega
    have haNeg_zero : aNeg i₀ = 0 := by dsimp [aNeg]; omega
    have hdvd_lhs : p i₀ ∣ ∏ i ∈ s, (p i) ^ (aPos i) := by
      refine dvd_trans ?_ (Finset.dvd_prod_of_mem (fun i => (p i) ^ (aPos i)) hi₀)
      exact dvd_pow_self (p i₀) (by omega)
    rw [hprod_nat] at hdvd_lhs
    exact hnot_dvd_other aNeg haNeg_zero hdvd_lhs
  · have hneg : m i₀ < 0 := lt_of_le_of_ne (not_lt.mp hpos) hm_ne0
    have haNeg_pos : 1 ≤ aNeg i₀ := by dsimp [aNeg]; omega
    have haPos_zero : aPos i₀ = 0 := by dsimp [aPos]; omega
    have hdvd_rhs : p i₀ ∣ ∏ i ∈ s, (p i) ^ (aNeg i) := by
      refine dvd_trans ?_ (Finset.dvd_prod_of_mem (fun i => (p i) ^ (aNeg i)) hi₀)
      exact dvd_pow_self (p i₀) (by omega)
    rw [← hprod_nat] at hdvd_rhs
    exact hnot_dvd_other aPos haPos_zero hdvd_rhs



end QOU.Transcendental.MassTheory.GrothendieckPeriodDischarge
