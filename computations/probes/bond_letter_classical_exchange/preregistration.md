# Preregistration: the isospin sign of a bond letter is fixed at q = 1

Date: 2026-12-03. Thread "Close the open binding gaps". Written and committed before the probe runs.

## Question

Gaps G5 (which isospin block), the ¹⁴C T(T+1) term and the deuteron size all depend on the bond
letter on the interface edge. On the ruled chain (PR #11063, H-add + H-var) the letter's channel
logs w₀, w₁ decide the isospin of every isobar: w₀ > w₁ forces T = |T_z| (Lieb–Mattis), w₁ > w₀
forces T = A/2. The ruled letter V(2)³ has w₁ > w₀ (PR #10965). Why?

## Hypothesis (to be tested, not assumed)

At q = 1 a braid letter is a permutation, the Jimbo operator is the strand swap, and a strand swap
across the interface is 1/2 + 2 s_a·s_b. With both nucleon blocks projected to isospin 1/2 and the
free word F → 1 at q = 1, the projection theorem gives s_a → T_A/3, s_b → T_B/3, so the classical
channel ratio is r_T = 1/2 + (2/9)⟨T_A·T_B⟩_T, with ⟨T_A·T_B⟩ = −3/4 (T = 0), +1/4 (T = 1).
The sign of w₀ − w₁ is then the classical exchange sign, and V(s)³ → identity at q = 1 has none.

## Predictions

- C1. σ₂ as q → 1: r₀ = 1/3, r₁ = 5/9 (w₀ > w₁, physical sign).
- C2. e = q − σ₂ as q → 1: r₀ = 2/3, r₁ = 4/9 (w₁ > w₀).
- C3. V(2)³ as q → 1: r₀ = r₁ = 1. Its sign at q₀ is the sign of the h² coefficient a_T = w_T/h²;
  expect a₁ > a₀ (the wrong sign, as at q₀).
- C4. For σ₂, e, T, B10, B10 reverse, sign(w₀ − w₁) at q₀ equals the sign as q → 1.
- C5. V(2) and V(2)² (one and two γγ vertices; a 3-cycle at q = 1): no expectation; recorded.

Comparison only, after computing, never an input: E₀·w₀ per letter against the deuteron
(E₀ tower 4.22748 MeV, AME B(²H) 2.2246 MeV).

q → 1 is evaluated at q = 1 + 10⁻²⁵ at 90 digits (the Casimir carries 1/h²). Scope (a) for any
negative. No Lean, no row, nothing wired.
