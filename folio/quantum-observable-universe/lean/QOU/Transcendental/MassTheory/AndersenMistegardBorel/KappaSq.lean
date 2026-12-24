import QOU.Transcendental.MassTheory.AndersenMistegardBorel.BorelConstantMismatch

/-!
# `AndersenMistegardBorel`, step 16 of 17: `SeifertWRTData.κ_sq`

Split from `QOU.Transcendental.MassTheory.AndersenMistegardBorel` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AndersenMistegardBorel.lean`.

Archimedean step: T1 SeifertWRTData.κ_sq
-/

namespace QOU.Mass.AndersenMistegard
open Complex Filter Asymptotics Finset
open scoped Real

/-! ## The setting and the theorem -/

/-- **Data of a Seifert fibered integral homology sphere `X = Σ(p₁,…,pₙ)` and its quantum
invariants.** Mathlib has no Witten–Reshetikhin–Turaev invariants and no moduli space of flat
`SL₂ℂ` connections; this structure carries them as data, and `AndersenMistegardThm2` is stated
relative to any instance.

* `p` — the Seifert invariants, `n ≥ 3`, `p_j ≥ 2`, pairwise coprime (this pins `X`);
* `wrt k` — the normalised invariant `Z̃_k(X) = ς q_k^{φ/4} τ_k(X)/τ_k(S² × S¹)`,
  `q_k = e^{2πi/k}`;
* `csStar` — representatives in `ℂ` of `CS*_ℂ(X) = CS_ℂ(X) ∖ {[0]} ⊂ ℂ/ℤ`, the non-zero
  Chern–Simons values of flat `SL₂ℂ` connections: none is an integer, and no two are
  congruent mod `ℤ`. -/
structure SeifertWRTData where
  n : ℕ
  three_le : 3 ≤ n
  p : Fin n → ℕ
  two_le : ∀ j, 2 ≤ p j
  coprime : Pairwise fun i j => Nat.Coprime (p i) (p j)
  wrt : ℕ → ℂ
  csStar : Finset ℂ
  csStar_not_int : ∀ θ ∈ csStar, ∀ k : ℤ, θ ≠ k
  csStar_distinct : ∀ θ ∈ csStar, ∀ θ' ∈ csStar, (∃ k : ℤ, θ - θ' = k) → θ = θ'

namespace SeifertWRTData

variable (X : SeifertWRTData)

/-- `P = ∏ p_j`. -/
def P : ℕ := ∏ j, X.p j

/-- `κ = √(2πiP)`, principal branch. -/
noncomputable def κ : ℂ := (2 * π * I * X.P : ℂ) ^ (1 / 2 : ℂ)

/-- The Poincaré asymptotic expansion
`Z̃_k(X) − Σ_{θ ∈ CS*} e^{2πikθ} Z_θ(k) = Σ_{l<N} c_l k^{−l−½} + O(k^{−N−½})` for every `N`,
with `Z₀ = Σ_l c_l x^{−l−½}` the `θ = 0` term. -/
def HasAsymptoticExpansion (Z : X.csStar → Polynomial ℂ) (c : ℕ → ℂ) : Prop :=
  ∀ N : ℕ,
    (fun k : ℕ => X.wrt k - ∑ θ : X.csStar, exp (2 * π * I * k * θ) * (Z θ).eval (k : ℂ)
        - ∑ l ∈ range N, c l * (k : ℂ) ^ (-((l : ℂ) + 1 / 2)))
      =O[atTop] fun k : ℕ => (k : ℝ) ^ (-((N : ℝ) + 1 / 2))

-- Erratum (a): constant `κ/(4πi)`, not the printed `iκ/(4π)` of eq. (4).
/-- Clause 2 for coefficients `c`: near `0`, with `s = √ζ`,
`s · B(Z₀)(ζ) = Σ_l c_l s^{2l}/Γ(l+½) = (κ/(4πi)) ∏ sinh(κs/p_j) / sinh(κs)^{n−2}`
(constant corrected as in the module docstring). -/
def BorelClause (c : ℕ → ℂ) : Prop :=
  ∃ r > 0, ∀ s : ℂ, s ≠ 0 → ‖s‖ < r →
    HasSum (fun l : ℕ => c l * s ^ (2 * l) / Gamma (l + 1 / 2))
      (X.κ / (4 * π * I) * (∏ j, sinh (X.κ * s / X.p j)) / sinh (X.κ * s) ^ (X.n - 2))

-- Erratum (c): equality modulo `2πiℤ`, not of subsets of `ℂ`.
/-- Clause 3: the pole set `Ω` of the Borel transform, computed in `w = κ√ζ`, is
`−2πi CS*_ℂ(X)` modulo `2πiℤ`: the two sets have the same translates by `2πiℤ`. -/
def PoleClause : Prop :=
  {ζ : ℂ | ∃ w ≠ 0, meromorphicOrderAt (borelCore X.p) w < 0 ∧ ∃ k : ℤ, ζ = (w / X.κ) ^ 2 + 2 * π * I * k} =
    {ζ : ℂ | ∃ θ ∈ X.csStar, ∃ k : ℤ, ζ = -2 * π * I * θ + 2 * π * I * k}

/-- No irreducible flat connection has integral Chern–Simons value: `m²/(4P) ∉ ℤ` for every
`m ≠ 0` divisible by at most `n − 3` of the `p_j`. It fails for `Σ(9, 25, 49)` (`m = 210`,
`4P = 210²`), and holds whenever every `p_j` is square-free. -/
def NoIntegralCS : Prop :=
  ∀ m : ℤ, m ≠ 0 → divCount X.p m + 3 ≤ X.n → ¬ (4 * (X.P : ℤ)) ∣ m ^ 2

end SeifertWRTData

open SeifertWRTData in
-- Erratum (a) applies to clause 2 (`BorelClause`); erratum (b) adds `NoIntegralCS`; erratum (c) applies to
-- clause 3 (`PoleClause`).
/-- **Andersen–Mistegård, Theorem 2**, relative to the data `X`: unique `Z_θ` of degree
`≤ n − 3` and a unique `Z₀` give the full asymptotic expansion of `Z̃_k(X)`; the Borel
transform of `Z₀` is the explicit function of eq. (4) (corrected constant); its pole set is
`−2πi CS*_ℂ(X)` modulo `2πiℤ`. Stated under `NoIntegralCS`: without it `CS*_ℂ(X)`, which omits `[0]`,
misses a pole.

Cited result: arxiv-1811.05376v4#theorem:2 -/
def AndersenMistegardThm2 (X : SeifertWRTData) : Prop :=
  X.NoIntegralCS → ∃! Zc : (X.csStar → Polynomial ℂ) × (ℕ → ℂ),
    ((∀ θ, (Zc.1 θ).natDegree ≤ X.n - 3) ∧ X.HasAsymptoticExpansion Zc.1 Zc.2) ∧
      X.BorelClause Zc.2 ∧ X.PoleClause

lemma SeifertWRTData.κ_sq (X : SeifertWRTData) : X.κ ^ 2 = 2 * π * I * X.P := by
  unfold κ
  rw [show (1 / 2 : ℂ) = ((2 : ℕ) : ℂ)⁻¹ by norm_num]
  exact cpow_nat_inv_pow _ two_ne_zero

end QOU.Mass.AndersenMistegard
