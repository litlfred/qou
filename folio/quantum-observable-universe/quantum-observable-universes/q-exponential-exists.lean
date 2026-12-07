import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

namespace QOU.QExponentialExists

/-! Ring-first q-exponential: `u = q`, `v = q⁻¹` (only `u * v = 1` where needed),
symmetric Jackson integers `[n]_q`, no fractions. -/

variable {R : Type*} [CommRing R]

/-- Symmetric Jackson integer `[n]_q = q^{n-1} + q^{n-3} + ⋯ + q^{1-n}`. -/
def qint (u v : R) : ℕ → R
  | 0 => 0
  | k + 1 => u ^ k + v * qint u v k

/-- `[a+b] = q^b [a] + q^{-a} [b]`. -/
theorem qint_add (u v : R) (a b : ℕ) :
    qint u v (a + b) = u ^ b * qint u v a + v ^ a * qint u v b := by
  induction a with
  | zero => simp [qint]
  | succ a ih =>
    rw [show a + 1 + b = (a + b) + 1 by omega, qint, ih, qint]
    ring

/-- Jackson factorial `[n]_q!`. -/
def qfac (u v : R) : ℕ → R
  | 0 => 1
  | n + 1 => qint u v (n + 1) * qfac u v n

/-- q-binomial `[a+b choose a]_q`, by the q-Pascal rule. -/
def qbinom (u v : R) : ℕ → ℕ → R
  | 0, _ => 1
  | _ + 1, 0 => 1
  | a + 1, b + 1 => u ^ (a + 1) * qbinom u v (a + 1) b + v ^ (b + 1) * qbinom u v a (b + 1)

/-- `[a+b choose a]_q [a]_q! [b]_q! = [a+b]_q!`. -/
theorem qbinom_mul_fac (u v : R) (a b : ℕ) :
    qbinom u v a b * qfac u v a * qfac u v b = qfac u v (a + b) := by
  induction a generalizing b with
  | zero => simp [qbinom, qfac]
  | succ a iha =>
    induction b with
    | zero => simp [qbinom, qfac]
    | succ b ihb =>
      have h1 := iha (b + 1)
      have hq := qint_add u v (b + 1) (a + 1)
      have e1 : a + 1 + (b + 1) = (a + 1 + b) + 1 := by omega
      have e2 : a + (b + 1) = a + 1 + b := by omega
      rw [e2] at h1
      have hq' : qint u v (a + 1 + b + 1)
          = u ^ (a + 1) * qint u v (b + 1) + v ^ (b + 1) * qint u v (a + 1) := by
        rw [show a + 1 + b + 1 = b + 1 + (a + 1) by omega]; exact hq
      rw [e1, show qfac u v (a + 1 + b + 1) = qint u v (a + 1 + b + 1) * qfac u v (a + 1 + b) from rfl,
        qbinom, show qfac u v (b + 1) = qint u v (b + 1) * qfac u v b from rfl]
      rw [show qfac u v (b + 1) = qint u v (b + 1) * qfac u v b from rfl] at h1
      rw [show qfac u v (a + 1) = qint u v (a + 1) * qfac u v a from rfl] at ihb ⊢
      linear_combination (u ^ (a + 1) * qint u v (b + 1)) * ihb
        + (v ^ (b + 1) * qint u v (a + 1)) * h1 - qfac u v (a + 1 + b) * hq'

/-- Coefficients of `exp_q`, given chosen inverses `w n = [n+1]_q⁻¹`. -/
def coef (w : ℕ → R) : ℕ → R
  | 0 => 1
  | n + 1 => w n * coef w n

theorem coef_mul_fac (u v : R) (w : ℕ → R) (hw : ∀ n, w n * qint u v (n + 1) = 1) (n : ℕ) :
    coef w n * qfac u v n = 1 := by
  induction n with
  | zero => simp [coef, qfac]
  | succ n ih =>
    simp only [coef, qfac]
    linear_combination (coef w n * qfac u v n) * hw n + ih

/-- The Jackson derivative on `R⟦x⟧`: `D_q x^{n+1} = [n+1]_q x^n`. -/
noncomputable def Dq (u v : R) (f : PowerSeries R) : PowerSeries R :=
  PowerSeries.mk fun n => qint u v (n + 1) * PowerSeries.coeff (R := R) (n + 1) f

/-- `exp_q = Σ x^n / [n]_q!`. -/
noncomputable def expq (w : ℕ → R) : PowerSeries R := PowerSeries.mk (coef w)

/-- **Existence of the q-exponential.** With every `[n]_q` (`n ≥ 1`) invertible,
`exp_q` satisfies `D_q exp_q = exp_q`, `ε(exp_q) = 1`, and is grouplike for the
q-shuffle coproduct `Δ(x^n) = Σ [n choose k]_q x^k ⊗ x^{n-k}`: the coefficient of
`x^a ⊗ x^b` in `Δ exp_q`, `a_{a+b} [a+b choose a]_q`, equals that in
`exp_q ⊗ exp_q`, `a_a a_b`. Uniqueness: any `f` with `D_q f = f` and `ε f = 1`
is `exp_q`. -/
theorem q_exponential_exists (u v : R) (w : ℕ → R) (hw : ∀ n, w n * qint u v (n + 1) = 1) :
    Dq u v (expq w) = expq w ∧ PowerSeries.constantCoeff (expq w) = 1 ∧
    (∀ a b, coef w (a + b) * qbinom u v a b = coef w a * coef w b) ∧
    (∀ f : PowerSeries R, Dq u v f = f → PowerSeries.constantCoeff f = 1 → f = expq w) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · ext n
    simp only [Dq, expq, PowerSeries.coeff_mk, coef]
    linear_combination (coef w n) * hw n
  · simp [expq, coef]
  · intro a b
    have h1 := qbinom_mul_fac u v a b
    have ha := coef_mul_fac u v w hw a
    have hb := coef_mul_fac u v w hw b
    have hab := coef_mul_fac u v w hw (a + b)
    linear_combination (-(coef w (a + b) * qbinom u v a b * (coef w b * qfac u v b))) * ha
      - (coef w (a + b) * qbinom u v a b) * hb
      + (coef w a * coef w b * coef w (a + b)) * h1 + (coef w a * coef w b) * hab
  · intro f hD h0
    ext n
    simp only [expq, PowerSeries.coeff_mk]
    induction n with
    | zero => simpa [coef] using h0
    | succ n ih =>
      have hc := congrArg (PowerSeries.coeff (R := R) n) hD
      simp only [Dq, PowerSeries.coeff_mk] at hc
      simp only [coef, ← ih, ← hc]
      linear_combination (-(PowerSeries.coeff (R := R) (n + 1) f)) * hw n

end QOU.QExponentialExists
