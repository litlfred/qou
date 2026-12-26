import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
/-!
# Kink identity and `z_N = q^N / [N]` (twist over dimension)

For the quantum group on the vector representation, `V⊗V = Sym² ⊕ Alt²` with Hecke
eigenvalues `q`, `−q⁻¹`.  The quantum partial trace of `σ` is a scalar (the twist),
and `[N]` is the loop value.  The Markov stabilisation factor is twist ÷ dimension:
`z_N = q^N/[N]`, and `z_N − (q − q⁻¹) = q^{−N}/[N]` (the opposite kink).
Proved here over any commutative ring in which `q·qi = 1`: the algebra only.
Hypothesis, not proved here: `V⊗V = Sym² ⊕ Alt²` with the standard quantum dimensions
`[N][N±1]/[2]` (representation theory of `sl_N`).  No measured value enters.
-/
namespace QOU.PreTranscription
section Kink
variable {R : Type*} [CommRing R] (q qi : R)

/-- Quantum integers: `[0]=0`, `[1]=1`, `[n+2] = (q+q⁻¹)[n+1] − [n]`. -/
def qn : ℕ → R
  | 0 => 0
  | 1 => 1
  | (n + 2) => (q + qi) * qn (n + 1) - qn n

/-- `(q − q⁻¹)[n] = qⁿ − q⁻ⁿ`. -/
theorem qn_mul_h (hq : q * qi = 1) : ∀ n : ℕ, (q - qi) * qn q qi n = q ^ n - qi ^ n := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n, ih with
    | 0, _ => simp [qn]
    | 1, _ => simp [qn]
    | (k + 2), ih =>
      have h1 := ih (k + 1) (by omega)
      have h0 := ih k (by omega)
      have e : q ^ (k + 2) - qi ^ (k + 2)
          = (q + qi) * (q ^ (k + 1) - qi ^ (k + 1)) - (q ^ k - qi ^ k) := by
        linear_combination (qi ^ k - q ^ k) * hq
      simp only [qn]
      linear_combination (q + qi) * h1 - h0 - e

/-- Kink identity: the quantum partial trace of `σ = q P_sym − q⁻¹ P_alt` on `V^{⊗2}`,
`q [N+1] − q⁻¹ [N−1] = q^N [2]`, with `N = k + 1`. -/
theorem kink_identity (hq : q * qi = 1) : ∀ k : ℕ,
    q * qn q qi (k + 2) - qi * qn q qi k = q ^ (k + 1) * (q + qi) := by
  intro k
  induction k with
  | zero => simp [qn]
  | succ k ih =>
    simp only [qn] at ih ⊢
    linear_combination q * ih + (q + qi) * qn q qi (k + 1) * hq

/-- If `z·[N] = qᴺ` (stabilisation factor = twist ÷ dimension) then
`[N]·(z − (q − q⁻¹)) = q⁻ᴺ`: the opposite kink. -/
theorem opposite_kink (hq : q * qi = 1) (N : ℕ) (z : R)
    (hz : qn q qi N * z = q ^ N) :
    qn q qi N * (z - (q - qi)) = qi ^ N := by
  have := qn_mul_h q qi hq N
  linear_combination hz - this
end Kink
end QOU.PreTranscription
