import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Data.Complex.Basic
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.RingTheory.AlgebraicIndependent.TranscendenceBasis
import QOU.Core.GrothendieckPeriodConjecture
import QOU.Core.GrothendieckPeriodDischargeAlgebra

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
     `Algebra.adjoin ℚ {V}` — **zero GPC hypothesis**!).
2. **`(SC2)` Unconditional Pure Tate Collapses (`ℚ(1), ℚ(2), ℚ(3)`), `Algebra.trdeg = 1`, Baker Prime-Log Independence & Cosine Exclusion**:
   - **`unconditional_tate_triple_dependencies`** (zero hypotheses!): proves $5 A_0 - \pi^2 = 0$,
     $6 \zeta_2 - \pi^2 = 0$, $125 S_3 - 4 \pi^3 = 0$, pairwise/triple algebraic dependence, and
     $$\mathbb{Q}[\pi, \tfrac{\pi^2}{5}, \tfrac{\pi^2}{6}, \tfrac{4\pi^3}{125}] = \mathbb{Q}[\pi].$$
   - **`unconditional_tate_collapses_and_trdeg_one`**: given `(hpi : Transcendental ℚ Real.pi)`,
     transfers transcendence unconditionally to Bring's $A_0 = \pi^2/5$, $\zeta(2) = \pi^2/6$, and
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
  have hq0_sub1_ne : (q₀ - 1 : K) ≠ 0 := sub_ne_zero.mpr hq0_ne1
  have h1sub_ne : (1 - q₀⁻¹ : K) ≠ 0 := by
    intro hsub
    have hinv1 : q₀⁻¹ = 1 := (sub_eq_zero.mp hsub).symm
    exact hq0_ne1 (inv_eq_one.mp hinv1)
  have hsq_ne : ((1 - q₀⁻¹ : K) ^ 2) ≠ 0 := pow_ne_zero 2 h1sub_ne
  have h2_ne : (2 : K) ≠ 0 := by
    rw [← map_ofNat (algebraMap ℚ K) 2, ← map_zero (algebraMap ℚ K)]
    exact (algebraMap ℚ K).injective.ne (by norm_num)
  have hV_eq : V =
      ((algebraMap ℚ K r_p + algebraMap ℚ K 12) * (1 - q₀⁻¹) ^ 2 * Polynomial.aeval q₀ Q) *
        (algebraMap ℚ K 2 * Polynomial.aeval q₀ P)⁻¹ := by
    have h12 : (12 : K) = algebraMap ℚ K 12 := (map_ofNat (algebraMap ℚ K) 12).symm
    have h2 : (2 : K) = algebraMap ℚ K 2 := (map_ofNat (algebraMap ℚ K) 2).symm
    have hpin' : algebraMap ℚ K r_p + 12 =
        2 * (V / (1 - q₀⁻¹) ^ 2) * (Polynomial.aeval q₀ P / Polynomial.aeval q₀ Q) := by
      linear_combination hpin
    rw [← h12, ← h2, hpin']
    field_simp [hq0_ne0, hq0_sub1_ne, hsq_ne, hP, hQ, h2_ne]
  rw [hV_eq]
  have halg_rp12 : IsAlgebraic ℚ (algebraMap ℚ K r_p + algebraMap ℚ K 12) :=
    (isAlgebraic_algebraMap r_p).add (isAlgebraic_algebraMap 12)
  have halg_1sub : IsAlgebraic ℚ ((1 - q₀⁻¹ : K) ^ 2) := by
    have h1 : IsAlgebraic ℚ (1 : K) := by
      rw [← map_one (algebraMap ℚ K)]
      exact isAlgebraic_algebraMap 1
    have hd : IsAlgebraic ℚ (1 - q₀⁻¹ : K) := h1.sub hq0_alg.inv
    simpa [sq] using hd.mul hd
  have halg_Q : IsAlgebraic ℚ (Polynomial.aeval q₀ Q) := isAlgebraic_aeval Q hq0_alg
  have halg_2P_inv : IsAlgebraic ℚ ((algebraMap ℚ K 2 * Polynomial.aeval q₀ P)⁻¹) :=
    ((isAlgebraic_algebraMap 2).mul (isAlgebraic_aeval P hq0_alg)).inv
  exact ((halg_rp12.mul halg_1sub).mul halg_Q).mul halg_2P_inv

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

/-- **`(SC4a)` Reverse direction (`V ∈ ℚ̄ ⟹ q₀ ∈ ℚ̄`, `0 sorry`, zero GPC):**
Along the rational proton-pin equation, whenever the cleared polynomial
`C (algebraMap ℚ K (r_p + 12)) * (X - 1)^2 * Q_K - C (2 * V) * X^2 * P_K` is nonzero in `K[X]`,
`IsAlgebraic ℚ V → IsAlgebraic ℚ q₀` via `IsAlgebraic.restrictScalars ℚ` over `Algebra.adjoin ℚ {V}`. -/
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
  let S : Subalgebra ℚ K := Algebra.adjoin ℚ ({V} : Set K)
  have hVi : IsIntegral ℚ V := isAlgebraic_iff_isIntegral.mp hV_alg
  have hSint : Algebra.IsIntegral ℚ S := by
    apply Algebra.IsIntegral.adjoin
    intro x hx
    rw [Set.mem_singleton_iff.mp hx]
    exact hVi
  haveI : Algebra.IsAlgebraic ℚ S :=
    ⟨fun x => isAlgebraic_iff_isIntegral.mpr (hSint.isIntegral x)⟩
  let vS : S := ⟨V, Algebra.self_mem_adjoin_singleton ℚ V⟩
  let Ψ : Polynomial S :=
    Polynomial.C (algebraMap ℚ S (r_p + 12)) * (X - 1) ^ 2 * Q.map (algebraMap ℚ S) -
      Polynomial.C (2 * vS) * X ^ 2 * P.map (algebraMap ℚ S)
  have hmap_Ψ : Ψ.map S.val.toRingHom =
      Polynomial.C (algebraMap ℚ K (r_p + 12)) * (X - 1) ^ 2 * Q.map (algebraMap ℚ K) -
        Polynomial.C (2 * V) * X ^ 2 * P.map (algebraMap ℚ K) := by
    have hmapP : (P.map (algebraMap ℚ S)).map S.val.toRingHom = P.map (algebraMap ℚ K) := by
      rw [Polynomial.map_map]
      rfl
    have hmapQ : (Q.map (algebraMap ℚ S)).map S.val.toRingHom = Q.map (algebraMap ℚ K) := by
      rw [Polynomial.map_map]
      rfl
    have hmapC1 : S.val.toRingHom (algebraMap ℚ S (r_p + 12)) = algebraMap ℚ K (r_p + 12) := rfl
    have hmapC2 : S.val.toRingHom (2 * vS) = 2 * V := by
      rw [map_mul, map_ofNat]
      rfl
    simp only [Ψ, Polynomial.map_sub, Polynomial.map_mul, Polynomial.map_pow,
      Polynomial.map_C, Polynomial.map_X, Polynomial.map_one, hmapP, hmapQ, hmapC1, hmapC2]
  have hΨ_ne : Ψ ≠ 0 := by
    intro h0
    apply hnondeg
    rw [← hmap_Ψ, h0, Polynomial.map_zero]
  have hq0_sub1_ne : (q₀ - 1 : K) ≠ 0 := sub_ne_zero.mpr hq0_ne1
  have h1sub_ne : (1 - q₀⁻¹ : K) ≠ 0 := by
    intro hsub
    exact hq0_ne1 (inv_eq_one.mp (sub_eq_zero.mp hsub).symm)
  have hsq_ne : ((1 - q₀⁻¹ : K) ^ 2) ≠ 0 := pow_ne_zero 2 h1sub_ne
  have hΨ_eval : Polynomial.aeval q₀ Ψ = 0 := by
    have haeval_eq : Polynomial.aeval q₀ Ψ = Polynomial.eval q₀ (Ψ.map S.val.toRingHom) := by
      rw [Polynomial.aeval_def, Polynomial.eval_map]
      rfl
    rw [haeval_eq, hmap_Ψ]
    simp only [Polynomial.eval_sub, Polynomial.eval_mul, Polynomial.eval_pow,
      Polynomial.eval_C, Polynomial.eval_X, Polynomial.eval_one]
    have hevalP : Polynomial.eval q₀ (P.map (algebraMap ℚ K)) = Polynomial.aeval q₀ P := by
      rw [Polynomial.eval_map, ← Polynomial.aeval_def]
    have hevalQ : Polynomial.eval q₀ (Q.map (algebraMap ℚ K)) = Polynomial.aeval q₀ Q := by
      rw [Polynomial.eval_map, ← Polynomial.aeval_def]
    rw [hevalP, hevalQ, map_add, map_ofNat (algebraMap ℚ K) 12]
    have hpin' : algebraMap ℚ K r_p + 12 =
        2 * (V / (1 - q₀⁻¹) ^ 2) * (Polynomial.aeval q₀ P / Polynomial.aeval q₀ Q) := by
      linear_combination hpin
    rw [hpin']
    field_simp [hq0_ne0, hq0_sub1_ne, hsq_ne, hQ]
    ring
  have hq0_S : IsAlgebraic S q₀ := ⟨Ψ, hΨ_ne, hΨ_eval⟩
  exact hq0_S.restrictScalars ℚ

/-- Automatic `V`-independent discharge of `hnondeg` at `X = 0`: whenever `r_p + 12 ≠ 0` and
`Q.eval 0 ≠ 0`, the cleared proton-pin polynomial evaluates to `(r_p + 12) * Q(0) ≠ 0` at `0`. -/
theorem protonPinPoly_ne_zero_of_eval_zero
    {r_p : ℚ} (P Q : Polynomial ℚ) (V : K)
    (hrp : r_p + 12 ≠ 0) (hQ0 : Q.eval 0 ≠ 0) :
    Polynomial.C (algebraMap ℚ K (r_p + 12)) * (X - 1) ^ 2 * Q.map (algebraMap ℚ K) -
      Polynomial.C (2 * V) * X ^ 2 * P.map (algebraMap ℚ K) ≠ 0 := by
  intro h0
  have hev := congrArg (Polynomial.eval (0 : K)) h0
  have h0map : (0 : K) = algebraMap ℚ K 0 := (map_zero (algebraMap ℚ K)).symm
  simp only [Polynomial.eval_sub, Polynomial.eval_mul, Polynomial.eval_pow,
    Polynomial.eval_C, Polynomial.eval_X, Polynomial.eval_one, Polynomial.eval_zero] at hev
  have hevQ0 : Polynomial.eval (0 : K) (Q.map (algebraMap ℚ K)) = algebraMap ℚ K (Q.eval 0) := by
    rw [h0map, Polynomial.eval_map, Polynomial.eval₂_at_apply]
  rw [hevQ0] at hev
  have hprod_ne : (r_p + 12) * Q.eval 0 ≠ 0 := mul_ne_zero hrp hQ0
  have hmap_ne : algebraMap ℚ K ((r_p + 12) * Q.eval 0) ≠ 0 := by
    rw [← map_zero (algebraMap ℚ K)]
    exact (algebraMap ℚ K).injective.ne hprod_ne
  apply hmap_ne
  rw [map_mul]
  linear_combination hev

/-- Automatic discharge of `hnondeg` at `X = 1`: whenever `V ≠ 0` and `P.eval 1 ≠ 0`, the cleared
proton-pin polynomial evaluates to `-2 * V * P(1) ≠ 0` at `1`. -/
theorem protonPinPoly_ne_zero_of_eval_one
    (r_p : ℚ) {P : Polynomial ℚ} (Q : Polynomial ℚ) {V : K}
    (hV0 : V ≠ 0) (hP1 : P.eval 1 ≠ 0) :
    Polynomial.C (algebraMap ℚ K (r_p + 12)) * (X - 1) ^ 2 * Q.map (algebraMap ℚ K) -
      Polynomial.C (2 * V) * X ^ 2 * P.map (algebraMap ℚ K) ≠ 0 := by
  intro h0
  have hev := congrArg (Polynomial.eval (1 : K)) h0
  have h1map : (1 : K) = algebraMap ℚ K 1 := (map_one (algebraMap ℚ K)).symm
  simp only [Polynomial.eval_sub, Polynomial.eval_mul, Polynomial.eval_pow,
    Polynomial.eval_C, Polynomial.eval_X, Polynomial.eval_one, Polynomial.eval_zero] at hev
  have hevP1 : Polynomial.eval (1 : K) (P.map (algebraMap ℚ K)) = algebraMap ℚ K (P.eval 1) := by
    rw [h1map, Polynomial.eval_map, Polynomial.eval₂_at_apply]
  rw [hevP1] at hev
  have h2_ne : (2 : K) ≠ 0 := by
    rw [← map_ofNat (algebraMap ℚ K) 2, ← map_zero (algebraMap ℚ K)]
    exact (algebraMap ℚ K).injective.ne (by norm_num)
  have hP1_ne : algebraMap ℚ K (P.eval 1) ≠ 0 := by
    rw [← map_zero (algebraMap ℚ K)]
    exact (algebraMap ℚ K).injective.ne hP1
  have hrhs_ne : 2 * V * algebraMap ℚ K (P.eval 1) ≠ 0 :=
    mul_ne_zero (mul_ne_zero h2_ne hV0) hP1_ne
  apply hrhs_ne
  linear_combination -hev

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

/-- Every rational-function value `A(ζ) / B(ζ)` (`A, B : Polynomial ℚ`) at any `n`-th root of
unity `ζ : K` (`1 ≤ n`, `ζ^n = 1`) is algebraic over `ℚ`. -/
theorem isAlgebraic_ratFunc_root_of_unity {ζ : K} {n : ℕ} (hn : 1 ≤ n) (hζ : ζ ^ n = 1)
    (A B : Polynomial ℚ) :
    IsAlgebraic ℚ (Polynomial.aeval ζ A / Polynomial.aeval ζ B) := by
  rw [div_eq_mul_inv]
  have hζ_alg : IsAlgebraic ℚ ζ := isAlgebraic_of_pow_eq_one hn hζ
  exact (isAlgebraic_aeval A hζ_alg).mul (isAlgebraic_aeval B hζ_alg).inv

/-- Any `Transcendental ℚ q₀` in `K` is distinct from `A(ζ) / B(ζ)` for every root of unity `ζ`. -/
theorem transcendental_ne_ratFunc_root_of_unity {q₀ ζ : K}
    (ht : Transcendental ℚ q₀) {n : ℕ} (hn : 1 ≤ n) (hζ : ζ ^ n = 1)
    (A B : Polynomial ℚ) :
    q₀ ≠ Polynomial.aeval ζ A / Polynomial.aeval ζ B := by
  intro heq
  rw [heq] at ht
  exact ht (isAlgebraic_ratFunc_root_of_unity hn hζ A B)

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
Given `hpi : Transcendental ℚ Real.pi`, Bring's $A_0 = \pi^2/5$, Euler's $\zeta(2) = \pi^2/6$, and
Jonquière's $S_3(2\pi/5) = 4\pi^3/125$ are all transcendental over $\mathbb{Q}$, `tateMotiveWitness Real.pi`
satisfies `GrothendieckPeriodConjecture ℝ`, and the joint $\mathbb{Q}$-algebra
$\mathbb{Q}[\pi, \pi^2/5, \pi^2/6, 4\pi^3/125]$ has exact transcendence degree $1 = \dim \mathbb{G}_m$. -/
theorem unconditional_tate_collapses_and_trdeg_one
    (hpi : Transcendental ℚ Real.pi) :
    Transcendental ℚ (Real.pi ^ 2 / 5) ∧
    Transcendental ℚ (Real.pi ^ 2 / 6) ∧
    Transcendental ℚ (4 * Real.pi ^ 3 / 125) ∧
    GrothendieckPeriodConjecture ℝ (tateMotiveWitness Real.pi) ∧
    Algebra.trdeg ℚ ↥(Algebra.adjoin ℚ
      ({Real.pi, Real.pi ^ 2 / 5, Real.pi ^ 2 / 6, 4 * Real.pi ^ 3 / 125} : Set ℝ)) = 1 := by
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

/-- **`(SC2d)` Unconditional Irrationality / Non-Vanishing of $4_1$ 1-Loop Torsion Log (`0 sorry`):**
`ln|τ_DG(4₁)| = (1/2) ln 3 - ln 2 ≠ 0` and `(ln 2, ln 3, ln 5)` is `ℚ`-linearly independent. -/
theorem fourOne_torsion_log_nonzero_and_prime_triple_independent :
    LinearIndependent ℚ ![Real.log 2, Real.log 3, Real.log 5] ∧
    (1 / 2 : ℝ) * Real.log 3 - Real.log 2 ≠ 0 := by
  have hind : LinearIndependent ℚ ![Real.log 2, Real.log 3, Real.log 5] := by
    have hp : ∀ i : Fin 3, Nat.Prime (![2, 3, 5] i) := by
      intro i; fin_cases i <;> decide
    have hinj : Function.Injective (![2, 3, 5] : Fin 3 → ℕ) := by
      intro i j hij; fin_cases i <;> fin_cases j <;> simp at hij ⊢
    have hraw := baker_prime_logs_linearIndependent hp hinj
    have hvec : (fun i : Fin 3 => Real.log ((![2, 3, 5] i : ℕ) : ℝ)) =
        ![Real.log 2, Real.log 3, Real.log 5] := by
      ext i
      fin_cases i <;> norm_num
    rwa [hvec] at hraw
  refine ⟨hind, ?_⟩
  intro h0
  rw [linearIndependent_iff'] at hind
  let c : Fin 3 → ℚ := ![-1, 1 / 2, 0]
  have hsum : ∑ i : Fin 3, c i • (![Real.log 2, Real.log 3, Real.log 5] i) = 0 := by
    simp [Fin.sum_univ_three, c, Rat.smul_def]
    linarith
  have hc0 := hind Finset.univ c hsum 0 (Finset.mem_univ 0)
  simp [c] at hc0

/-- **`(SC2f)` Unconditional Exclusion of All Rational-Angle Cosines from `Transcendental ℚ V` (`0 sorry`):** -/
theorem unconditional_vol_transcendental_excludes_rational_cos
    {r_p : ℚ} {P Q : Polynomial ℚ} {q₀_proton vol41 : ℝ}
    (hq0_ne0 : q₀_proton ≠ 0) (hq0_ne1 : q₀_proton ≠ 1)
    (hP : Polynomial.aeval q₀_proton P ≠ 0) (hQ : Polynomial.aeval q₀_proton Q ≠ 0)
    (hpin : algebraMap ℚ ℝ r_p =
      2 * (vol41 / (1 - q₀_proton⁻¹) ^ 2) *
        (Polynomial.aeval q₀_proton P / Polynomial.aeval q₀_proton Q) - 12)
    (hvol_tr : Transcendental ℚ vol41)
    (k : ℤ) {N : ℕ} (hN : N ≠ 0) :
    q₀_proton ≠ Real.cos (2 * Real.pi * (k : ℝ) / (N : ℝ)) := by
  /- **`(SC2e)` Every Rational Cosine `Real.cos (2 * π * k / N)` (`N ≠ 0`) is Algebraic over `ℚ` (`0 sorry`):** -/
  have isAlgebraic_real_cos_rat_pi (k : ℤ) {N : ℕ} (hN : N ≠ 0) :
      IsAlgebraic ℚ (Real.cos (2 * Real.pi * (k : ℝ) / (N : ℝ))) := by
    apply isAlgebraic_real_of_complex
    set θ : ℝ := 2 * Real.pi * (k : ℝ) / (N : ℝ)
    let ζ : ℂ := Complex.exp ((θ : ℂ) * Complex.I)
    have hN1 : 1 ≤ N := Nat.one_le_iff_ne_zero.mpr hN
    have hζ_pow : ζ ^ N = 1 := by
      dsimp [ζ, θ]
      rw [← Complex.exp_nat_mul]
      have hN_ne : (N : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hN
      have hexp : (N : ℂ) * (((2 * Real.pi * (k : ℝ) / (N : ℝ) : ℝ) : ℂ) * Complex.I) =
          (k : ℂ) * (2 * (Real.pi : ℂ) * Complex.I) := by
        push_cast
        field_simp [hN_ne]
      rw [hexp, Complex.exp_int_mul, Complex.exp_two_pi_mul_I, one_zpow]
    have hζ_inv : ζ⁻¹ = Complex.exp (-(θ : ℂ) * Complex.I) := by
      rw [neg_mul, Complex.exp_neg]
    have hcos_eq : (Real.cos θ : ℂ) = algebraMap ℚ ℂ (1 / 2) * (ζ + ζ⁻¹) := by
      rw [Complex.ofReal_cos, Complex.cos, hζ_inv]
      have hhalf : algebraMap ℚ ℂ (1 / 2) = (2 : ℂ)⁻¹ := by norm_num
      rw [hhalf]
      ring
    rw [hcos_eq]
    have hζ_alg : IsAlgebraic ℚ ζ := isAlgebraic_of_pow_eq_one hN1 hζ_pow
    exact (isAlgebraic_algebraMap (1 / 2)).mul (hζ_alg.add hζ_alg.inv)
  have hq0_tr := transcendental_q0_of_transcendental_vol hq0_ne0 hq0_ne1 hP hQ hpin hvol_tr
  intro heq
  rw [heq] at hq0_tr
  exact hq0_tr (isAlgebraic_real_cos_rat_pi k hN)

/-! ## §3 — Master Conditional `ℝ`/`ℂ` Discharge of `q₀^{(p)}` Transcendence & `cds1` under GPC -/

/-- **Master Conditional Discharge (`gpc_discharges_proton_pin_q0_transcendental_and_cds1`):**
Assuming `[GrothendieckPeriodConjecture ℝ (qouFourKnotMotiveWitness Real.pi vol41 catalanG vol52)]`
and a rational proton-pin mass-ratio lock on `q₀_proton : ℝ` against `vol41`:
1. `(π, Vol(4₁), G_Catalan, Vol(5₂))` are algebraically independent over `ℚ`;
2. `Vol(4₁)`, `G_Catalan`, and `Vol(5₂)` are transcendental over `ℚ`;
3. `q₀_proton` is transcendental over `ℚ`;
4. (`cds1` Route-5 exclusion) `(q₀_proton : ℂ)` cannot equal `A(ζ) / B(ζ)` for any root of unity
   `ζ ∈ ℂ` (`ζ^n = 1`, `1 ≤ n`) and any `A, B : Polynomial ℚ`, nor `Real.cos (2π k / N)` for any
   `k ∈ ℤ`, `N ≠ 0`. -/
theorem gpc_discharges_proton_pin_q0_transcendental_and_cds1
    (vol41 catalanG vol52 q₀_proton : ℝ)
    [GrothendieckPeriodConjecture ℝ (qouFourKnotMotiveWitness Real.pi vol41 catalanG vol52)]
    {r_p : ℚ} {P Q : Polynomial ℚ}
    (hq0_ne0 : q₀_proton ≠ 0) (hq0_ne1 : q₀_proton ≠ 1)
    (hP : Polynomial.aeval q₀_proton P ≠ 0) (hQ : Polynomial.aeval q₀_proton Q ≠ 0)
    (hpin : algebraMap ℚ ℝ r_p =
      2 * (vol41 / (1 - q₀_proton⁻¹) ^ 2) *
        (Polynomial.aeval q₀_proton P / Polynomial.aeval q₀_proton Q) - 12) :
    AlgebraicIndependent ℚ ![Real.pi, vol41, catalanG, vol52] ∧
    Transcendental ℚ vol41 ∧
    Transcendental ℚ catalanG ∧
    Transcendental ℚ vol52 ∧
    Transcendental ℚ q₀_proton ∧
    (∀ (n : ℕ) (_ : 1 ≤ n) (ζ : ℂ), ζ ^ n = 1 → ∀ A B : Polynomial ℚ,
      (q₀_proton : ℂ) ≠ Polynomial.aeval ζ A / Polynomial.aeval ζ B) := by
  obtain ⟨hind, _, hvol41, hcat, hvol52⟩ :=
    gpc_four_knot_periods_independent_and_transcendental Real.pi vol41 catalanG vol52
  have hq0_tr : Transcendental ℚ q₀_proton :=
    transcendental_q0_of_transcendental_vol hq0_ne0 hq0_ne1 hP hQ hpin hvol41
  have hq0_C : Transcendental ℚ (q₀_proton : ℂ) := transcendental_complex_of_real hq0_tr
  refine ⟨hind, hvol41, hcat, hvol52, hq0_tr, ?_⟩
  intro n hn ζ hζ A B
  exact transcendental_ne_ratFunc_root_of_unity hq0_C hn hζ A B

/-! ## Bundled statement of `thm:grothendieck-period-proton-pin-bridge` -/

/-- **`thm:grothendieck-period-proton-pin-bridge`, parts 1–3.**
1. *(unconditional)* Along a non-degenerate rational proton-pin lock in any field `K ⊇ ℚ`,
   `V ∈ ℚ̄ ↔ q₀ ∈ ℚ̄` and `V ∉ ℚ̄ ↔ q₀ ∉ ℚ̄`; a transcendental `q₀` is no `A(ζ)/B(ζ)` for a root of
   unity `ζ`, and over `ℝ` a transcendental `V` keeps `q₀` off every `cos(2πk/N)`.
2. *(unconditional)* Artin rung; `ℚ`-linear independence of `log p` over distinct primes and
   `½ ln 3 - ln 2 ≠ 0`; the pure Tate collapse `ℚ[π, π²/5, π²/6, 4π³/125] = ℚ[π]`, with
   transcendence degree `1` given Lindemann's theorem (`Transcendental ℚ π`, taken as a hypothesis);
   algebraic independence of `(X, -log(1 - X), Li₂(X))` in `ℚ[[X]]`.
3. *(conditional)* Under the Grothendieck period conjecture for `(π, Vol(4₁), G, Vol(5₂))`, the four
   periods are algebraically independent and transcendental and `q₀` is transcendental; under
   Schanuel at `n = 1`, `z₀` and `exp z₀` are not both algebraic. -/
theorem grothendieck_period_proton_pin_bridge :
    -- Part 1
    (∀ (K : Type) [Field K] [Algebra ℚ K] (r_p : ℚ) (P Q : Polynomial ℚ) (q₀ V : K),
      q₀ ≠ 0 → q₀ ≠ 1 → Polynomial.aeval q₀ P ≠ 0 → Polynomial.aeval q₀ Q ≠ 0 →
      Polynomial.C (algebraMap ℚ K (r_p + 12)) * (X - 1) ^ 2 * Q.map (algebraMap ℚ K) -
          Polynomial.C (2 * V) * X ^ 2 * P.map (algebraMap ℚ K) ≠ 0 →
      algebraMap ℚ K r_p =
          2 * (V / (1 - q₀⁻¹) ^ 2) * (Polynomial.aeval q₀ P / Polynomial.aeval q₀ Q) - 12 →
      (IsAlgebraic ℚ V ↔ IsAlgebraic ℚ q₀) ∧ (Transcendental ℚ V ↔ Transcendental ℚ q₀)) ∧
    (∀ (K : Type) [Field K] [Algebra ℚ K] (q₀ ζ : K), Transcendental ℚ q₀ →
      ∀ n : ℕ, 1 ≤ n → ζ ^ n = 1 → ∀ A B : Polynomial ℚ,
        q₀ ≠ Polynomial.aeval ζ A / Polynomial.aeval ζ B) ∧
    (∀ (r_p : ℚ) (P Q : Polynomial ℚ) (q₀ vol41 : ℝ),
      q₀ ≠ 0 → q₀ ≠ 1 → Polynomial.aeval q₀ P ≠ 0 → Polynomial.aeval q₀ Q ≠ 0 →
      algebraMap ℚ ℝ r_p =
          2 * (vol41 / (1 - q₀⁻¹) ^ 2) * (Polynomial.aeval q₀ P / Polynomial.aeval q₀ Q) - 12 →
      Transcendental ℚ vol41 →
      ∀ (k : ℤ) (N : ℕ), N ≠ 0 → q₀ ≠ Real.cos (2 * Real.pi * (k : ℝ) / (N : ℝ))) ∧
    -- Part 2
    GrothendieckPeriodConjecture ℝ (artinEmptyWitness ℝ) ∧
    (∀ (ι : Type) (p : ι → ℕ), (∀ i, Nat.Prime (p i)) → Function.Injective p →
      LinearIndependent ℚ (fun i => Real.log (p i : ℝ))) ∧
    (1 / 2 : ℝ) * Real.log 3 - Real.log 2 ≠ 0 ∧
    Algebra.adjoin ℚ ({Real.pi, Real.pi ^ 2 / 5, Real.pi ^ 2 / 6, 4 * Real.pi ^ 3 / 125} : Set ℝ) =
      Algebra.adjoin ℚ ({Real.pi} : Set ℝ) ∧
    (Transcendental ℚ Real.pi →
      Algebra.trdeg ℚ ↥(Algebra.adjoin ℚ
        ({Real.pi, Real.pi ^ 2 / 5, Real.pi ^ 2 / 6, 4 * Real.pi ^ 3 / 125} : Set ℝ)) = 1) ∧
    AlgebraicIndependent ℚ ![PowerSeries.X,
      QOU.BraidsAndKnots.FigureEightPachnerAndJetTranscendence.logSeries,
      QOU.BraidsAndKnots.FigureEightPachnerAndJetTranscendence.dilogSeries] ∧
    -- Part 3
    (∀ (vol41 catalanG vol52 q₀ : ℝ)
      [GrothendieckPeriodConjecture ℝ (qouFourKnotMotiveWitness Real.pi vol41 catalanG vol52)]
      (r_p : ℚ) (P Q : Polynomial ℚ),
      q₀ ≠ 0 → q₀ ≠ 1 → Polynomial.aeval q₀ P ≠ 0 → Polynomial.aeval q₀ Q ≠ 0 →
      algebraMap ℚ ℝ r_p =
          2 * (vol41 / (1 - q₀⁻¹) ^ 2) * (Polynomial.aeval q₀ P / Polynomial.aeval q₀ Q) - 12 →
      AlgebraicIndependent ℚ ![Real.pi, vol41, catalanG, vol52] ∧
        Transcendental ℚ vol41 ∧ Transcendental ℚ catalanG ∧ Transcendental ℚ vol52 ∧
        Transcendental ℚ q₀) ∧
    (∀ (C : Type) [CommRing C] [Algebra ℚ C] (expMap : C → C) [SchanuelConjecture C expMap]
      (z₀ : C), LinearIndependent ℚ ![z₀] →
      ¬ (IsAlgebraic ℚ z₀ ∧ IsAlgebraic ℚ (expMap z₀))) :=
  ⟨fun _ _ _ _ _ _ _ _ h0 h1 hP hQ hnd hpin =>
      unconditional_cds1_transcendental_iff h0 h1 hP hQ hnd hpin,
    fun _ _ _ _ _ ht _ hn hζ A B => transcendental_ne_ratFunc_root_of_unity ht hn hζ A B,
    fun _ _ _ _ _ h0 h1 hP hQ hpin ht k _ hN =>
      unconditional_vol_transcendental_excludes_rational_cos h0 h1 hP hQ hpin ht k hN,
    unconditional_artin_gpc ℝ,
    fun _ _ hp hinj => baker_prime_logs_linearIndependent hp hinj,
    fourOne_torsion_log_nonzero_and_prime_triple_independent.2,
    unconditional_tate_triple_dependencies.2.2.2.2.2.2,
    fun hpi => (unconditional_tate_collapses_and_trdeg_one hpi).2.2.2.2,
    formalJet_X_log_dilog_algIndependent,
    fun v c w q _ _ _ _ h0 h1 hP hQ hpin =>
      let h := gpc_discharges_proton_pin_q0_transcendental_and_cds1 v c w q h0 h1 hP hQ hpin
      ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.1⟩,
    fun _ _ _ _ _ _ hlin => (schanuel_implies_hermite_lindemann hlin).1⟩

end QOU.Transcendental.MassTheory.GrothendieckPeriodDischarge
