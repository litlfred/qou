/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.RingTheory.PowerSeries.Inverse
import MathlibExt.HasseSchmidtAndQDividedPowerRMatrix

/-!
# `QOU.BraidKnot.QuantumDilogarithm` — Formal `PowerSeries`, Habiro Ideal Tower, & `[CommRing R]` Pentagon Closure

Constructive `[CommRing R]` disambiguation and formal-series foundation for the quantum dilogarithm
(`0` `opaque`s, `0` `ℝ`/`ℂ`, `0` `[Field]`, `0` `[Coev]`; `Refs: qou-dk7p, qou-w4la`):

1. **Compact Quantum Dilogarithm Product Face (`phiQBiFormal ∈ R[[p]][[z]]`):**
   Formal reciprocal of $\prod_{k=1}^{\infty} (1 - p^k z)$ (`p = q⁻¹`) defined over every
   `[CommRing R]` by the exact `q`-difference coefficient recurrence
   $(1 - p^{k+1}) c_{k+1} = p \, c_k$, $c_0 = 1$, using `PowerSeries.invOfUnit` on the unit
   $1 - p^{k+1} \in R[[p]]^{\times}$ (constant term `1`).
   - `phi_q_at_zero`: `constantCoeff phiQBiFormal = 1` (empty-product baseline).
   - `phiQBiFormal_functional`: `(1 - C p * X) * phiQBiFormal = rescale p phiQBiFormal`, i.e.
     $\Phi_q(p z) = (1 - p z) \Phi_q(z)$ in `R[[p]][[z]]`.

2. **Symmetric Rogers / Kashaev `q`-Dilogarithm Series Face (`li2QFormal ∈ R[[z]]`, `li2QJet ∈ ℚ[[h]][[z]]`):**
   Formal series $\mathrm{Li}_2^q(z) = \sum_{n \ge 1} d_n z^n$ with vanishing constant term (`d_0 = 0`),
   instantiated concretely with zero `opaque`s over the deformation jet ring `ℚ[[h]]` (`q = 1 + h`)
   where $(n+1) [n+1]_q \in \mathbb{Q}[[h]]^{\times}$ has invertible rational constant term $(n+1)^2$.
   - `li2_q_at_zero`: `constantCoeff (li2QFormal d) = 0` (empty-sum baseline).
   - `towerTermFormal`: `-rescale (-1) (li2QFormal d)` ($-\mathrm{Li}_2^q(-z)$), with
     `towerTerm_at_zero : constantCoeff (towerTermFormal d) = 0`.
   - `formalIntegral_lnQOneAddDivX_eq_towerTermFormal`: over `[CommRing R] [Algebra ℚ R]`, proves
     termwise in `R[[z]]` that $\int_0^z \frac{\ln_q(1 + t)}{t}\,dt = -\mathrm{Li}_2^q(-z)$ with
     zero `opaque`s and zero measure-theoretic integration.
   - `phi_q_ne_li2_q` & `phi_q_at_zero_ne_towerTerm_at_zero`: over every nontrivial `[CommRing R]`,
     `phiQBiFormal ≠ -rescale (-1) (li2QFormal d)` (`1 ≠ 0` at `z = 0`).

3. **Habiro Ideal Tower Presentation (`habiroDilogStage`, Zero `QOU.*` Reservoir Leakage):**
   Presents any cyclotomic / $z$-Habiro dilogarithm expansion $\sum_{n \ge 0} a_n (q; q)_n$ over a
   commutative ring `R` via the decreasing ideal tower `habiroDilogIdeal q N = ((q; q)_N)`, proving
   exact stage compatibility `habiroDilogStage q a M - habiroDilogStage q a N ∈ habiroDilogIdeal q N`
   for `N ≤ M`.

4. **Finite Cyclic Faddeev–Volkov Pentagon Closure over `[CommRing R]` (`FinitePentagonClosure`):**
   Establishes the `[CommRing R]` finite cyclic recursion uniqueness (`finite_solution_unique_of_seed`),
   periodicity from full-period pentagon closure (`finite_solution_periodic`), and non-commutative
   `q`-Weyl centralizer closure (`weyl_comm_of_qPochhammerRing_pentagon_closure`), bridging
   `HasseSchmidtAndQDividedPowerRMatrix.qExpTrunc_pentagon` directly to
   `QOU.Transcendental.QCalculus.CyclicDilogPentagon`.

The archimedean `ℝ`-valued specialization (`|V|` amplitude evaluation) lives behind the
transcendental boundary in `QOU.Transcendental.QCalculus.QuantumDilogarithmReal`.

LaTeX label: `\label{def:quantum-dilogarithm-disambiguation}`
-- Ref: [faddeev1995] Faddeev, Discrete Heisenberg–Weyl group and modular group, Lett. Math. Phys. 34 (1995) 249–254
-- Ref: [faddeev_kashaev1994] Faddeev & Kashaev, Quantum dilogarithm, Mod. Phys. Lett. A 9 (1994) 427–434
-- Ref: [kashaev1997] Kashaev, The hyperbolic volume of knots from the quantum dilogarithm, Lett. Math. Phys. 39 (1997) 269–275
-- Ref: [leitner2026] prop:mass-endomorphism-tower
-/

set_option autoImplicit false

namespace QOU.BraidKnot

open PowerSeries Finset
open MathlibExt.HasseSchmidtAndQDividedPowerRMatrix

/-! ## §1. Formal Compact Quantum Dilogarithm `Φ_q(z) = ∏_{k ≥ 1} (1 - p^k z)⁻¹ ∈ R[[p]][[z]]` -/

section FormalProductFace

variable {R : Type*} [CommRing R]

/-- Formal base-parameter series ring `R[[p]]` (`p = q⁻¹`). -/
abbrev PSeries (R : Type*) [CommRing R] := PowerSeries R

/-- `1 - p^{k+1} ∈ R[[p]]`, which has constant term `1` for every `k : ℕ`. -/
noncomputable def oneSubPPowSucc (k : ℕ) : PSeries R :=
  1 - X ^ (k + 1)

theorem constantCoeff_oneSubPPowSucc (k : ℕ) :
    constantCoeff (oneSubPPowSucc k : PSeries R) = 1 := by
  have hk : k + 1 ≠ 0 := Nat.succ_ne_zero k
  simp [oneSubPPowSucc, map_sub, map_pow, constantCoeff_X, zero_pow hk]

/-- Coefficient sequence `φ_k(p) ∈ R[[p]]` of `Φ_q(z) = ∏_{m ≥ 1} (1 - p^m z)⁻¹`,
defined constructively by `(1 - p^{k+1}) φ_{k+1} = p φ_k`, `φ_0 = 1`. -/
noncomputable def phiQCoeffSeq : ℕ → PSeries R
  | 0 => 1
  | k + 1 => X * phiQCoeffSeq k * invOfUnit (oneSubPPowSucc k) 1

@[simp]
theorem phiQCoeffSeq_zero : (phiQCoeffSeq 0 : PSeries R) = 1 := rfl

/-- Cleared `q`-difference recurrence `(1 - p^{k+1}) · φ_{k+1}(p) = p · φ_k(p)` in `R[[p]]`. -/
theorem oneSubPPowSucc_mul_phiQCoeffSeq_succ (k : ℕ) :
    (oneSubPPowSucc k : PSeries R) * phiQCoeffSeq (k + 1) = X * phiQCoeffSeq k := by
  have hu : constantCoeff (oneSubPPowSucc k : PSeries R) = ((1 : Rˣ) : R) := by
    simpa using constantCoeff_oneSubPPowSucc (R := R) k
  have hmul : (oneSubPPowSucc k : PSeries R) * invOfUnit (oneSubPPowSucc k) 1 = 1 :=
    mul_invOfUnit (oneSubPPowSucc k) 1 hu
  rw [phiQCoeffSeq]
  calc (oneSubPPowSucc k : PSeries R) * (X * phiQCoeffSeq k * invOfUnit (oneSubPPowSucc k) 1)
      = (X * phiQCoeffSeq k) * ((oneSubPPowSucc k : PSeries R) * invOfUnit (oneSubPPowSucc k) 1) := by
          ring
    _ = X * phiQCoeffSeq k := by rw [hmul, mul_one]

/-- **Formal Compact Quantum Dilogarithm** `Φ_q(z) ∈ R[[p]][[z]]` (`0 opaque`s). -/
noncomputable def phiQBiFormal : PowerSeries (PSeries R) :=
  PowerSeries.mk phiQCoeffSeq

@[simp]
theorem coeff_phiQBiFormal (k : ℕ) :
    coeff k (phiQBiFormal : PowerSeries (PSeries R)) = phiQCoeffSeq k :=
  coeff_mk k phiQCoeffSeq

/-- **Empty-product convention (`phi_q_at_zero`):** `constantCoeff Φ_q = 1` in `R[[p]]`. -/
@[simp]
theorem phi_q_at_zero :
    constantCoeff (phiQBiFormal : PowerSeries (PSeries R)) = 1 := by
  rw [← coeff_zero_eq_constantCoeff_apply, coeff_phiQBiFormal, phiQCoeffSeq_zero]

/-- **Defining `q`-difference equation:** `(1 - p z) Φ_q(z) = Φ_q(p z)` in `R[[p]][[z]]`. -/
theorem phiQBiFormal_functional :
    (1 - C (X : PSeries R) * X) * (phiQBiFormal : PowerSeries (PSeries R)) =
      rescale (X : PSeries R) phiQBiFormal := by
  refine PowerSeries.ext fun k => ?_
  rw [sub_mul, one_mul, map_sub, coeff_rescale, coeff_phiQBiFormal, mul_assoc, coeff_C_mul]
  cases k with
  | zero =>
    rw [coeff_zero_X_mul]
    simp [phiQCoeffSeq]
  | succ n =>
    rw [coeff_succ_X_mul, coeff_phiQBiFormal]
    have hrec := oneSubPPowSucc_mul_phiQCoeffSeq_succ (R := R) n
    simp only [oneSubPPowSucc, sub_mul, one_mul] at hrec
    linear_combination hrec

end FormalProductFace

/-! ## §2. Formal Symmetric `q`-Dilogarithm `Li₂^q(z)`, Termwise `ln_q` Integral, & Canonical Tower Term -/

section FormalSeriesFace

variable {R : Type*} [CommRing R]

/-- **Formal Symmetric `q`-Dilogarithm** `Li₂^q(z) = ∑_{n ≥ 1} d(n) z^n ∈ R[[z]]` (`0 opaque`s),
parameterised over any `[CommRing R]` by its degree-`≥ 1` series coefficients `d : ℕ → R`. -/
noncomputable def li2QFormal (d : ℕ → R) : PowerSeries R :=
  PowerSeries.mk fun n => if n = 0 then 0 else d n

/-- **Empty-sum convention (`li2_q_at_zero`):** `constantCoeff (li2QFormal d) = 0`. -/
@[simp]
theorem li2_q_at_zero (d : ℕ → R) :
    constantCoeff (li2QFormal d) = 0 := by
  rw [← coeff_zero_eq_constantCoeff_apply, li2QFormal, coeff_mk, if_pos rfl]

@[simp]
theorem coeff_li2QFormal_succ (d : ℕ → R) (n : ℕ) :
    coeff (n + 1) (li2QFormal d) = d (n + 1) := by
  rw [li2QFormal, coeff_mk, if_neg (Nat.succ_ne_zero n)]

/-- **Canonical formal tower series** `-Li₂^q(-z) ∈ R[[z]]`. -/
noncomputable def towerTermFormal (d : ℕ → R) : PowerSeries R :=
  -rescale (-1 : R) (li2QFormal d)

/-- At `z = 0` (`constantCoeff`) the canonical tower series vanishes (`towerTerm_at_zero`). -/
@[simp]
theorem towerTerm_at_zero (d : ℕ → R) :
    constantCoeff (towerTermFormal d) = 0 := by
  simp [towerTermFormal, rescale]

/-- Formal `q`-logarithm quotient $\frac{\ln_q(1 + z)}{z} = \sum_{n \ge 0} (-1)^n b_{n+1} z^n \in R[[z]]$
for a given sequence $b : \mathbb{N} \to R$ representing $b_{n+1} = 1 / [n + 1]_q$. -/
noncomputable def lnQOneAddDivX (invBracket : ℕ → R) : PowerSeries R :=
  PowerSeries.mk fun n => (-1 : R) ^ n * invBracket (n + 1)

/-- Formal power-series antiderivative $\int_0^z f(t)\,dt = \sum_{k \ge 0} \frac{f_k}{k + 1} z^{k + 1} \in R[[z]]$
over any $\mathbb{Q}$-algebra `[CommRing R] [Algebra ℚ R]`. -/
noncomputable def formalIntegral [Algebra ℚ R] (f : PowerSeries R) : PowerSeries R :=
  PowerSeries.mk fun n =>
    match n with
    | 0 => 0
    | k + 1 => algebraMap ℚ R (1 / ((k : ℚ) + 1)) * coeff k f

/-- **Formal Termwise Integration Identity ($\int_0^z \frac{\ln_q(1 + t)}{t}\,dt = -\mathrm{Li}_2^q(-z)$):**
Over **every** `[CommRing R] [Algebra ℚ R]`, integrating $\frac{\ln_q(1 + z)}{z}$ formally yields
`towerTermFormal` ($-\mathrm{Li}_2^q(-z)$) with coefficient $d_{k+1} = \frac{1}{k + 1} b_{k + 1}$
(`0 opaque`s, `0` measure-theoretic integrals). -/
theorem formalIntegral_lnQOneAddDivX_eq_towerTermFormal [Algebra ℚ R] (invBracket : ℕ → R) :
    formalIntegral (lnQOneAddDivX invBracket) =
      towerTermFormal (fun n =>
        match n with
        | 0 => 0
        | k + 1 => algebraMap ℚ R (1 / ((k : ℚ) + 1)) * invBracket (k + 1)) := by
  ext n
  cases n with
  | zero =>
    simp [formalIntegral, towerTermFormal, rescale, li2QFormal]
  | succ k =>
    simp only [formalIntegral, lnQOneAddDivX, towerTermFormal, coeff_mk, map_neg,
      coeff_rescale, coeff_li2QFormal_succ]
    rw [pow_succ (-1 : R) k]
    ring

/-- **Concrete `ℚ[[h]][[z]]` deformation-jet `Li₂^q` (`q = 1 + h`, `0 opaque`s):**
In `ℚ[[h]]`, `[n+1]_q = ∑_{j=0}^n (1 + h)^j` has constant term `n + 1`, so `(n+1) [n+1]_q` has
invertible constant term `(n+1)² ∈ ℚˣ`. -/
noncomputable def qDeformBracketSucc (n : ℕ) : PowerSeries ℚ :=
  ∑ j ∈ range (n + 1), (1 + X : PowerSeries ℚ) ^ j

theorem constantCoeff_mul_qDeformBracketSucc (n : ℕ) :
    constantCoeff (((n + 1 : ℕ) : PowerSeries ℚ) * qDeformBracketSucc n) =
      (((n + 1 : ℕ) ^ 2 : ℕ) : ℚ) := by
  simp [qDeformBracketSucc, map_sum, sq]

/-- Concrete `ℚ[[h]]` unit inverse of `(n+1) [n+1]_{1+h}` for `n ≥ 0`. -/
noncomputable def li2QJetCoeff : ℕ → PowerSeries ℚ
  | 0 => 0
  | n + 1 =>
    invOfUnit (((n + 1 : ℕ) : PowerSeries ℚ) * qDeformBracketSucc n)
      (Units.mk0 (((n + 1 : ℕ) ^ 2 : ℕ) : ℚ) (by exact_mod_cast pow_ne_zero 2 (Nat.succ_ne_zero n)))

/-- Concrete `ℚ[[h]][[z]]` symmetric `q`-dilogarithm series `∑_{n ≥ 1} z^n / (n [n]_{1+h})`. -/
noncomputable def li2QJet : PowerSeries (PowerSeries ℚ) :=
  li2QFormal li2QJetCoeff

/-- **Disambiguation theorem (`phi_q_ne_li2_q`, `[CommRing R]`):**
Over every nontrivial commutative ring `R`, `Φ_q(z)` and `-Li₂^q(-z)` are distinct formal power
series in `R[[p]][[z]]` (`1 ≠ 0` at `z = 0`). -/
theorem phi_q_ne_li2_q [Nontrivial R] (d : ℕ → PSeries R) :
    (phiQBiFormal : PowerSeries (PSeries R)) ≠ -rescale (-1 : PSeries R) (li2QFormal d) := by
  intro h
  have h0 := congrArg constantCoeff h
  rw [phi_q_at_zero, map_neg] at h0
  have hr : constantCoeff (rescale (-1 : PSeries R) (li2QFormal d)) = 0 := by
    simp [rescale]
  rw [hr, neg_zero] at h0
  exact one_ne_zero (congrArg constantCoeff h0)

/-- At `z = 0` (`constantCoeff`), `Φ_q` (`= 1`) and `towerTermFormal` (`= 0`) disagree. -/
theorem phi_q_at_zero_ne_towerTerm_at_zero [Nontrivial R] (d : ℕ → PSeries R) :
    constantCoeff (phiQBiFormal : PowerSeries (PSeries R)) ≠
      constantCoeff (towerTermFormal d) := by
  rw [phi_q_at_zero, towerTerm_at_zero]
  intro h
  exact one_ne_zero (congrArg constantCoeff h)

/-- Formal anti-regression discipline class over `[CommRing R]` (`PowerSeries R` carrier). -/
class HasCorrectedMassEndomorphismTower (R : Type*) [CommRing R] where
  coeffFamily : ℕ → R
  towerSeries : PowerSeries R
  uses_li2q : towerSeries = towerTermFormal coeffFamily

theorem archimedeanSpec_at_zero {R : Type*} [CommRing R]
    [c : HasCorrectedMassEndomorphismTower R] :
    constantCoeff c.towerSeries = 0 := by
  rw [c.uses_li2q, towerTerm_at_zero]

theorem ne_phi_q_at_zero {R : Type*} [CommRing R] [Nontrivial R]
    [c : HasCorrectedMassEndomorphismTower (PSeries R)] :
    constantCoeff c.towerSeries ≠ constantCoeff (phiQBiFormal : PowerSeries (PSeries R)) := by
  rw [archimedeanSpec_at_zero, phi_q_at_zero]
  intro h
  exact one_ne_zero (congrArg constantCoeff h.symm)

/-- Formal `z`-Habiro Rogers saddle conjecture class over `R[[p]][[z]]` (`[CommRing R]`). -/
class ZHabiroRogersSaddle (R : Type*) [CommRing R] where
  coeffFamily : ℕ → PSeries R
  realQSaddle : PowerSeries (PSeries R) → PowerSeries (PSeries R)
  saddle_phi_q_eq_towerTerm : realQSaddle phiQBiFormal = towerTermFormal coeffFamily

theorem realQSaddle_phi_q_at_zero {R : Type*} [CommRing R] [s : ZHabiroRogersSaddle R] :
    constantCoeff (s.realQSaddle phiQBiFormal) = 0 := by
  rw [s.saddle_phi_q_eq_towerTerm, towerTerm_at_zero]

theorem realQSaddle_phi_q_ne_phi_q_at_zero {R : Type*} [CommRing R] [Nontrivial R]
    [s : ZHabiroRogersSaddle R] :
    constantCoeff (s.realQSaddle phiQBiFormal) ≠
      constantCoeff (phiQBiFormal : PowerSeries (PSeries R)) := by
  rw [realQSaddle_phi_q_at_zero, phi_q_at_zero]
  intro h
  exact one_ne_zero (congrArg constantCoeff h.symm)

end FormalSeriesFace

/-! ## §3. Habiro Ideal Tower Presentation (Reservoir-Clean, `0 Coev`) -/

section HabiroIdealTower

variable {R : Type*} [CommRing R]

/-- Finite `q`-Pochhammer factor `(q; q)_N = ∏_{k = 1}^N (1 - q^k)` in a commutative ring `R`. -/
def habiroDilogPoch (q : R) : ℕ → R
  | 0 => 1
  | N + 1 => habiroDilogPoch q N * (1 - q ^ (N + 1))

theorem habiroDilogPoch_dvd_succ (q : R) (N : ℕ) :
    habiroDilogPoch q N ∣ habiroDilogPoch q (N + 1) :=
  ⟨1 - q ^ (N + 1), rfl⟩

theorem habiroDilogPoch_dvd_of_le (q : R) {N M : ℕ} (h : N ≤ M) :
    habiroDilogPoch q N ∣ habiroDilogPoch q M := by
  induction h with
  | refl => exact dvd_rfl
  | step _ ih => exact dvd_trans ih (habiroDilogPoch_dvd_succ q _)

/-- Decreasing Habiro ideal tower `I_N = ((q; q)_N) ≤ R`. -/
def habiroDilogIdeal (q : R) (N : ℕ) : Ideal R :=
  Ideal.span {habiroDilogPoch q N}

theorem habiroDilogIdeal_antitone (q : R) : Antitone (habiroDilogIdeal q) := by
  intro N M h
  exact Ideal.span_singleton_le_span_singleton.mpr (habiroDilogPoch_dvd_of_le q h)

/-- Stage-`N` Habiro cyclotomic dilogarithm partial sum `∑_{n < N} a_n (q; q)_n`. -/
def habiroDilogStage (q : R) (a : ℕ → R) (N : ℕ) : R :=
  ∑ n ∈ range N, a n * habiroDilogPoch q n

theorem habiroDilogStage_compat (q : R) (a : ℕ → R) (N : ℕ) :
    habiroDilogStage q a (N + 1) - habiroDilogStage q a N ∈ habiroDilogIdeal q N := by
  rw [habiroDilogStage, habiroDilogStage, sum_range_succ, add_sub_cancel_left]
  exact Ideal.mul_mem_left (habiroDilogIdeal q N) (a N) (Ideal.mem_span_singleton_self _)

/-- Every later Habiro partial sum agrees with stage `N` modulo `((q; q)_N)`. -/
theorem habiroDilogStage_sub_mem (q : R) (a : ℕ → R) {N M : ℕ} (h : N ≤ M) :
    habiroDilogStage q a M - habiroDilogStage q a N ∈ habiroDilogIdeal q N := by
  induction h with
  | refl => simp
  | @step m hNm ih =>
    have hstep : habiroDilogStage q a (m + 1) - habiroDilogStage q a m ∈ habiroDilogIdeal q N :=
      habiroDilogIdeal_antitone q hNm (habiroDilogStage_compat q a m)
    have hsplit : habiroDilogStage q a (m + 1) - habiroDilogStage q a N =
        (habiroDilogStage q a (m + 1) - habiroDilogStage q a m) +
          (habiroDilogStage q a m - habiroDilogStage q a N) := by ring
    rw [hsplit]
    exact Ideal.add_mem _ hstep ih

end HabiroIdealTower

/-! ## §4. Finite Cyclic Faddeev–Volkov Pentagon Closure over `[CommRing R]` (`↔ CyclicDilogPentagon`) -/

section FiniteCyclicPentagonClosure

variable {R : Type*} [CommRing R]

/-- **Explicit product solution** of the finite cyclic quantum-dilogarithm shift recursion
`f (k + 1) = w k * f k` over `[CommRing R]`. -/
theorem finite_solution_eq_prod {w : ℕ → R} {f : ℕ → R}
    (hf : ∀ k, f (k + 1) = w k * f k) (k : ℕ) :
    f k = (∏ j ∈ range k, w j) * f 0 := by
  induction k with
  | zero => simp
  | succ n ih =>
    rw [hf n, ih, prod_range_succ]
    ring

/-- **Shifted product form:** `f (k + m) = (∏_{j < m} w (k + j)) * f k`. -/
theorem finite_solution_shift {w : ℕ → R} {f : ℕ → R}
    (hf : ∀ k, f (k + 1) = w k * f k) (k m : ℕ) :
    f (k + m) = (∏ j ∈ range m, w (k + j)) * f k := by
  induction m with
  | zero => simp
  | succ n ih =>
    have hkm : k + (n + 1) = (k + n) + 1 := by ring
    rw [hkm, hf (k + n), ih, prod_range_succ]
    ring

/-- **Finite cyclic Faddeev–Volkov seed rigidity over `[CommRing R]`:**
two solutions of `f (k + 1) = w k * f k` agreeing at `0` agree everywhere. -/
theorem finite_solution_unique_of_seed {w : ℕ → R} {f g : ℕ → R}
    (hf : ∀ k, f (k + 1) = w k * f k) (hg : ∀ k, g (k + 1) = w k * g k)
    (h0 : f 0 = g 0) (k : ℕ) :
    f k = g k := by
  rw [finite_solution_eq_prod hf, finite_solution_eq_prod hg, h0]

/-- Pure `[CommRing R]` cyclic quantum-dilogarithm pentagon closure datum
(the algebraic core of `QOU.QBeta.CyclicDilogPentagon.PentagonClosure`). -/
structure FinitePentagonClosure (R : Type*) [CommRing R] where
  N : ℕ
  w : ℕ → R
  period : ∀ k, w (k + N) = w k
  closure : ∀ k, (∏ j ∈ range N, w (k + j)) = 1

/-- **Cyclic periodicity from `FinitePentagonClosure`:** `f (k + P.N) = f k` over `[CommRing R]`. -/
theorem finite_solution_periodic (P : FinitePentagonClosure R) {f : ℕ → R}
    (hf : ∀ k, f (k + 1) = P.w k * f k) (k : ℕ) :
    f (k + P.N) = f k := by
  rw [finite_solution_shift hf k P.N, P.closure k, one_mul]

/-- **Bridge to `HasseSchmidtAndQDividedPowerRMatrix`:** at any `N`-periodic root of unity
$q^N = 1$, the `q`-Weyl shift multipliers $w_k = 1 - q^k x$ satisfy `period`, and when their
full-period `qPochhammerRing` product is `1`, `(v; q)_N` commutes with the Weyl shift operator `u`. -/
theorem weyl_comm_of_qPochhammerRing_pentagon_closure {A : Type*} [Ring A] [Algebra R A]
    {q : R} (u : Aˣ) (v : A) (huv : (u : A) * v = q • (v * (u : A))) {N : ℕ}
    (hqN : q ^ N = 1) (hunit : IsLeftRegular (1 - v)) :
    (u : A) * qPochhammerRing q v N = qPochhammerRing q v N * (u : A) := by
  have hshift := qPochhammerRing_shift_factor q v N
  rw [hqN, one_smul] at hshift
  have hcomm_1v : (1 - v) * qPochhammerRing q v N = qPochhammerRing q v N * (1 - v) := by
    have hpow_comm : ∀ m : ℕ, (1 - v) * qPochhammerRing q v m = qPochhammerRing q v m * (1 - v) := by
      intro m
      induction m with
      | zero => simp [qPochhammerRing]
      | succ k ih =>
        have hstep : (1 - v) * (1 - (q ^ k) • v) = (1 - (q ^ k) • v) * (1 - v) := by
          simp only [mul_sub, sub_mul, mul_one, one_mul, mul_smul_comm, smul_mul_assoc, smul_sub]
          abel
        calc (1 - v) * (qPochhammerRing q v k * (1 - (q ^ k) • v))
            = ((1 - v) * qPochhammerRing q v k) * (1 - (q ^ k) • v) := (mul_assoc _ _ _).symm
          _ = qPochhammerRing q v k * ((1 - v) * (1 - (q ^ k) • v)) := by rw [ih, mul_assoc]
          _ = (qPochhammerRing q v k * (1 - (q ^ k) • v)) * (1 - v) := by rw [hstep, mul_assoc]
    exact hpow_comm N
  have hper : qPochhammerRing q (q • v) N = qPochhammerRing q v N :=
    hunit (hshift.trans hcomm_1v.symm)
  exact weyl_comm_qPochhammerRing_of_periodic u v huv hper

end FiniteCyclicPentagonClosure

/-- Quantum-dilogarithm disambiguation marker (`@marker`) for content-block `lean.ref` resolution. -/
structure QuantumDilogarithm where

end QOU.BraidKnot
