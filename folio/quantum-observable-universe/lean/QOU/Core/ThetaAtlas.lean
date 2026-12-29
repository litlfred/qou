import QOU.Core.ArchimedeanStep
import QOU.Core.CutAtlas
import QOU.Core.OddPowerStep
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Data.Nat.Choose.Central
import Mathlib.Data.Nat.Choose.Bounds
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Algebra.Polynomial.Div
import Mathlib.Algebra.Field.GeomSum
import Mathlib.Tactic.LinearCombination
import Mathlib.NumberTheory.Harmonic.Defs

/-!
# QOU.Core.ThetaAtlas — `θ₃²` in the Legendre variable, on cuts

`θ₃(τ)² = F(μ) = Σ_n C(2n,n)² μⁿ` with `μ = λ/16` (the modular λ-function), integer
coefficients. This file puts `F` on located cuts at rational points near the cusp `λ = 0`, in
the adelic form of `QOU.Core.ArchimedeanStep`:

* **Finite places** (`thetaTower`): the stages `Fₙ = Σ_{k<n} C(2k,k)² Xᵏ ∈ ℤ[X]`, an `X`-adic
  cut.
* **The functional equation at the finite places** (`picardFuchs_stage_mem`): the
  Picard–Fuchs operator `X(1−16X)∂² + (1−32X)∂ − 4` maps stage `n + 1` into `(Xⁿ)`. The
  equation that encodes `τ ↦ −1/τ` (`QOU.Core.LegendreThetaFormal`) holds level by level,
  modulo the level's ideal, with no analysis.
* **The real place** (`thetaStep`): at rational `μ` with `|μ| ≤ 3/64` the realised stages have
  the explicit tail rate `4 · (3/4)ⁿ` (from `C(2k,k) ≤ 4ᵏ`). This is the one archimedean input.

The patch at the other cusp `λ = 1` and the logarithmic jump between the two patches (the
monodromy of the Legendre equation, i.e. the factor `√(−iτ)`) are the next step.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.ThetaAtlas

open QOU.Core.LawvereCut QOU.Core.ArchimedeanStep Polynomial Finset

/-- The coefficients `c_k = C(2k,k)²`. -/
def c (k : ℕ) : ℤ := (k.centralBinom : ℤ) ^ 2

/-- Stage `n`: `Fₙ = Σ_{k<n} C(2k,k)² Xᵏ`. -/
noncomputable def thetaPoly (n : ℕ) : ℤ[X] := ∑ k ∈ range n, C (c k) * X ^ k

/-- The `X`-adic ideals `(Xⁿ)` of `ℤ[X]`. -/
noncomputable def xIdeal (n : ℕ) : Ideal ℤ[X] := Ideal.span {X ^ n}

theorem xIdeal_anti : Antitone xIdeal := fun _ _ hnm =>
  Ideal.span_singleton_le_span_singleton.mpr (pow_dvd_pow X hnm)

/-- **Finite places.** `Fₙ₊₁ − Fₙ = c_n Xⁿ ∈ (Xⁿ)`. -/
noncomputable def thetaTower : AdicCut ℤ[X] where
  ideal := xIdeal
  ideal_anti := xIdeal_anti
  stage := thetaPoly
  compat n := by
    rw [thetaPoly, thetaPoly, Finset.sum_range_succ, add_sub_cancel_left]
    exact Ideal.mul_mem_left _ _ (Ideal.subset_span rfl)

theorem coeff_thetaPoly (n d : ℕ) : (thetaPoly n).coeff d = if d < n then c d else 0 := by
  simp only [thetaPoly, finset_sum_coeff, coeff_C_mul_X_pow]
  rw [Finset.sum_ite_eq]
  simp [Finset.mem_range]

/-- The Picard–Fuchs operator in `μ`: `X(1−16X)p″ + (1−32X)p′ − 4p`. -/
noncomputable def pfOp (p : ℤ[X]) : ℤ[X] :=
  X * (1 - 16 * X) * derivative (derivative p) + (1 - 32 * X) * derivative p - 4 * p

/-- The coefficients of `pfOp p`: `(d+1)² a_(d+1) − 4(2d+1)² a_d`. -/
theorem coeff_pfOp (p : ℤ[X]) (d : ℕ) :
    (pfOp p).coeff d =
      ((d : ℤ) + 1) ^ 2 * p.coeff (d + 1) - 4 * (2 * (d : ℤ) + 1) ^ 2 * p.coeff d := by
  have e : pfOp p = X * derivative (derivative p) + derivative p
      - C 16 * (X * (X * derivative (derivative p))) - C 32 * (X * derivative p) - C 4 * p := by
    simp only [pfOp, map_ofNat]; ring
  rw [e]
  rcases d with _ | _ | d
  · simp [coeff_derivative]
  · simp [coeff_derivative, coeff_X_mul]
    push_cast; ring
  · simp [coeff_derivative, coeff_X_mul]
    push_cast; ring

/-- The recurrence `(d+1)² c_(d+1) = 4(2d+1)² c_d`. -/
theorem c_rec (d : ℕ) : ((d : ℤ) + 1) ^ 2 * c (d + 1) = 4 * (2 * (d : ℤ) + 1) ^ 2 * c d := by
  have h := Nat.succ_mul_centralBinom_succ d
  have h' : ((d + 1 : ℤ)) * ((d + 1).centralBinom : ℤ) = 2 * (2 * d + 1) * d.centralBinom := by
    exact_mod_cast h
  have := congrArg (· ^ 2) h'
  try simp only at this
  unfold c
  linear_combination this

/-- **Picard–Fuchs at the finite places.** `pfOp Fₙ₊₁ ∈ (Xⁿ)`. -/
theorem picardFuchs_stage_mem (n : ℕ) : pfOp (thetaPoly (n + 1)) ∈ xIdeal n := by
  rw [xIdeal, Ideal.mem_span_singleton, X_pow_dvd_iff]
  intro d hd
  rw [coeff_pfOp, coeff_thetaPoly, coeff_thetaPoly, if_pos (by omega), if_pos (by omega),
    c_rec, sub_self]

/-! ## The real place at `|μ| ≤ 3/64` -/

theorem c_le (k : ℕ) : (c k : ℚ) ≤ 16 ^ k := by
  have h : k.centralBinom ≤ 4 ^ k := by
    rw [Nat.centralBinom_eq_two_mul_choose]
    calc (2 * k).choose k ≤ 2 ^ (2 * k) := Nat.choose_le_two_pow _ _
      _ = 4 ^ k := by rw [pow_mul]; norm_num
  have h' : (k.centralBinom : ℚ) ≤ 4 ^ k := by exact_mod_cast h
  unfold c
  push_cast
  calc ((k.centralBinom : ℚ)) ^ 2 ≤ (4 ^ k) ^ 2 :=
        pow_le_pow_left₀ (Nat.cast_nonneg _) h' 2
    _ = 16 ^ k := by rw [← pow_mul, mul_comm, pow_mul]; norm_num

/-- The term bound `|c_k μᵏ| ≤ 2⁻ᵏ` at `|μ| ≤ 3/64`. -/
theorem abs_term_le {μ : ℚ} (hμ : |μ| ≤ 3 / 64) (k : ℕ) :
    |(c k : ℚ) * μ ^ k| ≤ (3 / 4) ^ k := by
  rw [abs_mul, abs_pow]
  have hc0 : (0 : ℚ) ≤ c k := by unfold c; positivity
  rw [abs_of_nonneg hc0]
  calc (c k : ℚ) * |μ| ^ k ≤ 16 ^ k * (3 / 64) ^ k :=
        mul_le_mul (c_le k) (pow_le_pow_left₀ (abs_nonneg _) hμ k) (by positivity)
          (by positivity)
    _ = (3 / 4) ^ k := by rw [← mul_pow]; norm_num

/-- Realised stage `n` at `μ`. -/
theorem eval_thetaPoly (μ : ℚ) (n : ℕ) :
    ((thetaPoly n).map (Int.castRingHom ℚ)).eval μ = ∑ k ∈ range n, (c k : ℚ) * μ ^ k := by
  simp [thetaPoly, Polynomial.map_sum, eval_finset_sum]

/-- **`θ₃²` on a located cut at rational `μ`, `|μ| ≤ 3/64`.** -/
noncomputable def thetaStep (μ : ℚ) (hμ : |μ| ≤ 3 / 64) : AdelicStep ℤ[X] ℚ where
  tower := thetaTower
  real := (evalRingHom μ).comp (mapRingHom (Int.castRingHom ℚ))
  rate n := 4 * (3 / 4) ^ n
  tail n m hnm := by
    show |((thetaPoly m).map _).eval μ - ((thetaPoly n).map _).eval μ| ≤ 4 * (3 / 4) ^ n
    rw [eval_thetaPoly, eval_thetaPoly, ← Finset.sum_range_add_sum_Ico _ hnm,
      add_sub_cancel_left]
    calc |∑ k ∈ Ico n m, (c k : ℚ) * μ ^ k| ≤ ∑ k ∈ Ico n m, (3 / 4 : ℚ) ^ k :=
          (abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun k _ => abs_term_le hμ k)
      _ ≤ 4 * (3 / 4) ^ n := by
          rw [geom_sum_Ico (by norm_num) hnm]
          have h0 : (0 : ℚ) ≤ (3 / 4) ^ m := by positivity
          have e : ((3 / 4 : ℚ) ^ m - (3 / 4) ^ n) / (3 / 4 - 1) = 4 * ((3 / 4) ^ n - (3 / 4) ^ m) := by
            ring
          rw [e]
          linarith
  rate_small ε hε := by
    obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (by positivity : 0 < ε / 4)
      (by norm_num : (3 / 4 : ℚ) < 1)
    exact ⟨n, by linarith⟩

/-! ## The logarithmic solution at `λ = 0` (Frobenius), algebraic part

The second solution of the Legendre equation at the cusp `λ = 0` is
`F(μ) log μ + G(μ)` with `G = Σ g_n μⁿ`, `g_n = 4 C(2n,n)² (H_(2n) − H_n)` (harmonic
numbers). Applying the operator, the `log` terms cancel because `F` solves the equation, and
what is left is the algebraic identity `PF(G) = 16 F − 2(1 − 16μ) F′`. Its coefficient form is
`frobenius_rec`. The factor `log μ` itself (the monodromy `2πi · F` around `λ = 0`, i.e. the
jump between the patches at the two cusps) is the archimedean datum; `G` is not. -/

/-- `g_n = 4 C(2n,n)² (H_(2n) − H_n)`. -/
def g (n : ℕ) : ℚ := 4 * (c n : ℚ) * (harmonic (2 * n) - harmonic n)

/-- **Frobenius recurrence.** `(n+1)² g_(n+1) − 4(2n+1)² g_n = 16 c_n + 32 n c_n − 2(n+1) c_(n+1)`,
the coefficient form of `PF(G) = 16F − 2(1−16μ)F′`. -/
theorem frobenius_rec (n : ℕ) :
    ((n : ℚ) + 1) ^ 2 * g (n + 1) - 4 * (2 * (n : ℚ) + 1) ^ 2 * g n
      = 16 * c n + 32 * n * c n - 2 * ((n : ℚ) + 1) * c (n + 1) := by
  have hc : ((n : ℚ) + 1) ^ 2 * c (n + 1) = 4 * (2 * (n : ℚ) + 1) ^ 2 * c n := by
    exact_mod_cast c_rec n
  set a : ℚ := ((2 * n + 1 : ℕ) : ℚ)⁻¹ with ha_def
  set b : ℚ := ((2 * n + 1 + 1 : ℕ) : ℚ)⁻¹ with hb_def
  set e : ℚ := ((n + 1 : ℕ) : ℚ)⁻¹ with he_def
  have ha : (2 * (n : ℚ) + 1) * a = 1 := by
    rw [ha_def]; push_cast; exact mul_inv_cancel₀ (by positivity : (2 * (n : ℚ) + 1) ≠ 0)
  have hb : (2 * (n : ℚ) + 2) * b = 1 := by
    rw [hb_def]; push_cast; rw [show (2 * (n : ℚ) + 1 + 1) = 2 * n + 2 by ring]
    exact mul_inv_cancel₀ (by positivity : (2 * (n : ℚ) + 2) ≠ 0)
  have he : ((n : ℚ) + 1) * e = 1 := by
    rw [he_def]; push_cast; exact mul_inv_cancel₀ (by positivity : ((n : ℚ) + 1) ≠ 0)
  -- `H_(2n+2) − H_(n+1) = (H_(2n) − H_n) + a + b − e`, and `2b = e`
  have hH : harmonic (2 * (n + 1)) - harmonic (n + 1)
      = (harmonic (2 * n) - harmonic n) + a + b - e := by
    rw [show 2 * (n + 1) = (2 * n + 1) + 1 by ring, harmonic_succ, harmonic_succ, harmonic_succ]
    ring
  have hbe : 2 * b = e := by
    linear_combination e * hb - 2 * b * he
  unfold g
  rw [hH]
  set D := harmonic (2 * n) - harmonic n
  linear_combination (4 * (D + a + b - e)) * hc + 16 * (2 * (n : ℚ) + 1) * (c n : ℚ) * ha
    + 16 * (2 * (n : ℚ) + 1) ^ 2 * (c n : ℚ) * hbe + 4 * b * hc
    - 2 * ((n : ℚ) + 1) * (c (n + 1) : ℚ) * hb

/-! ## `G` on located cuts at `|μ| ≤ 3/64`

The algebraic part `G` of the logarithmic solution is itself a located cut near `λ = 0`:
`0 ≤ g_n ≤ 4 c_n` (since `H_(2n) − H_n` is a sum of `n` terms, each at most `1/(n+1)`), so at
`|μ| ≤ 3/64` the tail from `n` is at most `16 · (3/4)ⁿ`. -/

theorem harmonic_diff_le (n : ℕ) : harmonic (2 * n) - harmonic n ≤ 1 := by
  have hs : harmonic (2 * n) - harmonic n = ∑ k ∈ Ico n (2 * n), ((k + 1 : ℕ) : ℚ)⁻¹ := by
    unfold harmonic
    rw [← Finset.sum_range_add_sum_Ico _ (by omega : n ≤ 2 * n)]
    ring
  rw [hs]
  calc ∑ k ∈ Ico n (2 * n), ((k + 1 : ℕ) : ℚ)⁻¹
      ≤ ∑ _k ∈ Ico n (2 * n), ((n + 1 : ℕ) : ℚ)⁻¹ := by
        refine Finset.sum_le_sum fun k hk => ?_
        rw [Finset.mem_Ico] at hk
        apply inv_anti₀ (by positivity)
        exact_mod_cast (by omega : n + 1 ≤ k + 1)
    _ = (n : ℚ) * ((n + 1 : ℕ) : ℚ)⁻¹ := by
        rw [Finset.sum_const, Nat.card_Ico, nsmul_eq_mul, show 2 * n - n = n by omega]
    _ ≤ 1 := by
        rw [← div_eq_mul_inv, div_le_one (by positivity)]
        push_cast
        linarith

theorem g_nonneg (n : ℕ) : 0 ≤ g n := by
  unfold g
  have : harmonic n ≤ harmonic (2 * n) := by
    unfold harmonic
    exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono (by omega : n ≤ 2 * n))
      (fun _ _ _ => by positivity)
  have hc : (0 : ℚ) ≤ c n := by unfold c; positivity
  have := sub_nonneg.2 this
  positivity

theorem g_le (n : ℕ) : g n ≤ 4 * 16 ^ n := by
  unfold g
  have hc : (0 : ℚ) ≤ c n := by unfold c; positivity
  calc 4 * (c n : ℚ) * (harmonic (2 * n) - harmonic n) ≤ 4 * (c n : ℚ) * 1 :=
        mul_le_mul_of_nonneg_left (harmonic_diff_le n) (by positivity)
    _ ≤ 4 * 16 ^ n := by have := c_le n; linarith

/-- Stage `n` of `G`: `Σ_{k<n} g_k Xᵏ ∈ ℚ[X]`. -/
noncomputable def gPoly (n : ℕ) : ℚ[X] := ∑ k ∈ range n, C (g k) * X ^ k

/-- The `X`-adic ideals of `ℚ[X]`. -/
noncomputable def xIdealQ (n : ℕ) : Ideal ℚ[X] := Ideal.span {X ^ n}

/-- **Finite places for `G`.** -/
noncomputable def gTower : AdicCut ℚ[X] where
  ideal := xIdealQ
  ideal_anti := fun _ _ hnm => Ideal.span_singleton_le_span_singleton.mpr (pow_dvd_pow X hnm)
  stage := gPoly
  compat n := by
    rw [gPoly, gPoly, Finset.sum_range_succ, add_sub_cancel_left]
    exact Ideal.mul_mem_left _ _ (Ideal.subset_span rfl)

/-- **`G` on a located cut at rational `μ`, `|μ| ≤ 3/64`**, rate `16 · (3/4)ⁿ`. -/
noncomputable def gStep (μ : ℚ) (hμ : |μ| ≤ 3 / 64) : AdelicStep ℚ[X] ℚ where
  tower := gTower
  real := evalRingHom μ
  rate n := 16 * (3 / 4) ^ n
  tail n m hnm := by
    show |(gPoly m).eval μ - (gPoly n).eval μ| ≤ 16 * (3 / 4) ^ n
    simp only [gPoly, eval_finset_sum, eval_mul, eval_C, eval_pow, eval_X]
    rw [← Finset.sum_range_add_sum_Ico _ hnm, add_sub_cancel_left]
    have hterm : ∀ k, |g k * μ ^ k| ≤ 4 * (3 / 4) ^ k := fun k => by
      rw [abs_mul, abs_of_nonneg (g_nonneg k), abs_pow]
      calc g k * |μ| ^ k ≤ 4 * 16 ^ k * (3 / 64) ^ k :=
            mul_le_mul (g_le k) (pow_le_pow_left₀ (abs_nonneg _) hμ k) (by positivity)
              (by positivity)
        _ = 4 * (3 / 4) ^ k := by rw [mul_assoc, ← mul_pow]; norm_num
    calc |∑ k ∈ Ico n m, g k * μ ^ k| ≤ ∑ k ∈ Ico n m, 4 * (3 / 4 : ℚ) ^ k :=
          (abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun k _ => hterm k)
      _ = 4 * ∑ k ∈ Ico n m, (3 / 4 : ℚ) ^ k := by rw [Finset.mul_sum]
      _ ≤ 16 * (3 / 4) ^ n := by
          rw [geom_sum_Ico (by norm_num) hnm]
          have h0 : (0 : ℚ) ≤ (3 / 4) ^ m := by positivity
          have e : ((3 / 4 : ℚ) ^ m - (3 / 4) ^ n) / (3 / 4 - 1) = 4 * ((3 / 4) ^ n - (3 / 4) ^ m) := by
            ring
          rw [e]
          linarith
  rate_small ε hε := by
    obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (by positivity : 0 < ε / 16)
      (by norm_num : (3 / 4 : ℚ) < 1)
    exact ⟨n, by linarith⟩

/-! ## The two cusps and the connection: the one archimedean statement of `θ`

Patch `0` covers `λ ∈ [0, 3/4]` with `F(λ/16)`; patch `1` covers `λ ∈ [1/4, 1)` with
`(F(μ′) log(16/(1−λ)) − G(μ′))/π`, `μ′ = (1−λ)/16`, the logarithmic solution at the other
cusp. Both are located cuts (`thetaStep`, `gStep`, `OddPowerStep.logStep`,
`OddPowerStep.piStep`). On the overlap `λ ∈ [1/4, 3/4]` they agree: that is the **connection
formula** `π F(λ) = F(1−λ) log(16/(1−λ)) − G(1−λ)`, the cut form of `θ(−1/τ) = √(−iτ) θ(τ)`.

`ThetaConnection` names it. Everything around it is proved algebraically in this file and in
`QOU.Core.LegendreThetaFormal` (both sides solve the same Legendre equation, which is
symmetric under `λ ↦ 1 − λ`). What fixes the constant `π` is Legendre's period relation
`EK′ + E′K − KK′ = π/2`: the Wronskian of the two solutions is `c/(λ(1−λ))` algebraically,
and only the value of `c` is transcendental. That value is the one archimedean step of `θ`. -/

/-- The stages of `π·F(λ/16)`. -/
noncomputable def leftStages (lam : ℚ) (h : |lam / 16| ≤ 3 / 64) (n : ℕ) : ℚ :=
  QOU.Core.OddPowerStep.piStep.realStage n * (thetaStep (lam / 16) h).realStage n

/-- The stages of `F(μ′) log(16/(1−λ)) − G(μ′)`, `μ′ = (1−λ)/16`. -/
noncomputable def rightStages (lam : ℚ) (h : |(1 - lam) / 16| ≤ 3 / 64) (hl : lam < 1)
    (n : ℕ) : ℚ :=
  (thetaStep ((1 - lam) / 16) h).realStage n
      * (QOU.Core.OddPowerStep.logStep (16 / (1 - lam)) (by
          have : 0 < 1 - lam := by linarith
          positivity)).realStage n
    - (gStep ((1 - lam) / 16) h).realStage n

/-- **The connection formula of `θ` on cuts** (named; the one archimedean statement). On the
overlap `1/4 ≤ λ ≤ 3/4`, `π F(λ) = F(1−λ) log(16/(1−λ)) − G(1−λ)` as located cuts. -/
def ThetaConnection : Prop :=
  ∀ (lam : ℚ) (h0 : |lam / 16| ≤ 3 / 64) (h1 : |(1 - lam) / 16| ≤ 3 / 64) (hl : lam < 1),
    1 / 4 ≤ lam → lam ≤ 3 / 4 →
      QOU.Core.Atlas.Agree (leftStages lam h0) (rightStages lam h1 hl)

end QOU.Core.ThetaAtlas
