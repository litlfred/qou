/-
# A value-reading carrier for `Vol(4₁)/ħ²` from the Kashaev invariant: conjecture and no-go

Thread "Drive the mass tower formula milestone" (2026-12-05), bean `qou-ku91`, PR #11765.
Pre-registration and probe: `computations/probes/kashaev_value_carrier/`.

`def:mass-identity` compares masses by a value `|φ(m)|`. The proton pin's slope carries
`Vol(4₁)/ħ²`. With the volume-conjecture dictionary `ħ = 2π/N`, a value reading of the
Kashaev family `K N = ⟨4₁⟩_N` that equals `C·Vol(4₁)/ħ²` grows like `N²`.

* `KashaevValueCarrier K` is that conjecture, stated in its weakest (upper-bound) form:
  the value `K N` is at most `C·N²` for large `N`. It has **no instance** here.
* `not_kashaevValueCarrier_of_expGrowth`: if `K` grows at least like `exp (a·N)` with
  `a > 0`, the class fails. The growth hypothesis is the Andersen–Hansen asymptotic
  `⟨4₁⟩_N ~ 3^{-1/4} N^{3/2} exp(N·Vol(4₁)/2π)` (cited, not formalised here), which gives
  it with any `a < Vol(4₁)/2π`.

So a value reading of the Kashaev family itself cannot carry `Vol(4₁)/ħ²`; only its
log-derivative (the energy reading, PR #9692) has that order. No measured value enters.
-/
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.SpecialFunctions.Exp

namespace QOU.Transcendental.MassTheory.KashaevCarrier

/-- **Conjecture (no instance).** The value reading of the family `K` has the order of
`Vol/ħ² = Vol·N²/(4π²)`: it is bounded by `C·N²` for all large `N`. -/
class KashaevValueCarrier (K : ℕ → ℝ) : Prop where
  carrier : ∃ C : ℝ, ∃ N₁ : ℕ, ∀ N : ℕ, N₁ ≤ N → K N ≤ C * (N : ℝ) ^ 2

/-- **No-go.** Exponential growth of the value excludes the `N²` carrier. -/
theorem not_kashaevValueCarrier_of_expGrowth (K : ℕ → ℝ) (a : ℝ) (ha : 0 < a) (N₀ : ℕ)
    (hlow : ∀ N : ℕ, N₀ ≤ N → Real.exp (a * N) ≤ K N) : ¬ KashaevValueCarrier K := by
  rintro ⟨C, N₁, hC⟩
  set N : ℕ := max (max N₀ N₁) 1 + Nat.ceil (6 * C / a ^ 3) + 1 with hNdef
  have hN0 : N₀ ≤ N := by omega
  have hN1 : N₁ ≤ N := by omega
  have hNpos : (1 : ℝ) ≤ N := by
    have : 1 ≤ N := by omega
    exact_mod_cast this
  have hNbig : 6 * C / a ^ 3 < N := by
    have h1 : 6 * C / a ^ 3 ≤ (Nat.ceil (6 * C / a ^ 3) : ℝ) := Nat.le_ceil _
    have h2 : (Nat.ceil (6 * C / a ^ 3) : ℝ) + 1 ≤ N := by
      have : Nat.ceil (6 * C / a ^ 3) + 1 ≤ N := by omega
      exact_mod_cast this
    linarith
  have ha3 : 0 < a ^ 3 := pow_pos ha 3
  have hx : 0 ≤ a * N := by positivity
  -- `(aN)³/3! ≤ exp(aN) ≤ K N ≤ C N²`
  have hexp : (a * N) ^ 3 / (Nat.factorial 3 : ℝ) ≤ Real.exp (a * N) :=
    Real.pow_div_factorial_le_exp (a * N) hx 3
  have hchain : (a * N) ^ 3 / 6 ≤ C * (N : ℝ) ^ 2 := by
    have := (hexp.trans (hlow N hN0)).trans (hC N hN1)
    simpa [Nat.factorial] using this
  -- so `a³N/6 ≤ C`, contradicting `N > 6C/a³`
  have hN2 : 0 < (N : ℝ) ^ 2 := by positivity
  have key : a ^ 3 * N / 6 ≤ C := by
    have e : (a * N) ^ 3 / 6 = (a ^ 3 * N / 6) * (N : ℝ) ^ 2 := by ring
    rw [e] at hchain
    exact le_of_mul_le_mul_right hchain hN2
  have : 6 * C < a ^ 3 * N := by
    have := (div_lt_iff₀ ha3).mp hNbig
    linarith
  linarith

end QOU.Transcendental.MassTheory.KashaevCarrier
