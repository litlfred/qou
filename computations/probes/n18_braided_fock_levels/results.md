# Results: the braided Fock space of slot levels (N18)

Preregistration: `PREREGISTRATION.md`, commit 8083f4be85, pushed before the first run.
Raw output: `n18-braided-fock-levels.raw.json`. Exact rationals; runs in about 3 s.

| ℓ (levels = ℓ + 1) | dim Λ^k_σ V_ℓ, k = 0, 1, … | classical C(ℓ+1, k) | K-character = ∏(1 + x K_m)? |
|---|---|---|---|
| 0 | 1, 1 | 1, 1 | yes |
| 1 | 1, 2, 1 | 1, 2, 1 | yes |
| 2 | 1, 3, 3, 1 | 1, 3, 3, 1 | yes |
| 3 | 1, 4, 6, 0, 0 | 1, 4, 6, 4, 1 | no |
| 4 | 1, 5, 10, 3, 0, 0 | 1, 5, 10, 10, 5, 1 | no |

Identical at q = 2 and q = 3.

| Prediction | Outcome |
|---|---|
| P1. ℓ ≤ 2: Hilbert series (1 + t)^{ℓ+1}, character = joint factor | **holds** |
| P2. ℓ = 3, 4: Λ⁴_σ = 0, character differs from the joint factor from degree 4 | **holds, and earlier than predicted:** Λ³_σ V₃ = 0, and Λ³_σ V₄ has dimension 3 (K-weights −2, 0, 2) instead of 10 |
| P3. dim Λ²_σ = C(ℓ+1, 2) for every ℓ | **holds** (with the classical K-weights) |
| P4. same at q = 2 and q = 3 | **holds** |

## What this says about N18

`MathlibExt/SlotFockTrace.lean` proves that the exclusion Fock trace Σ_{S ⊆ levels} ∏_{m∈S} x K_m equals
the joint factor ∏_m (1 + x K_m) and is multiplicative over every splitting of the levels. So once the
slot cost is a logarithmic function of that trace, additivity over levels is a theorem. That sum over all
subsets of levels is the character of the exclusion algebra in which every set of distinct levels is a
basis state. This probe shows that this is not automatic. When the levels are the weight lines of one
simple U_q(sl2)-module and they exchange by that module's own braiding, the exclusion algebra
Λ_σ = T(V)/⟨S²_σ⟩ has the subset basis only for at most three levels. From four levels on, states with
three or more occupied levels are missing, and the braided Fock character is no longer ∏ (1 + x K_m).

So the slot clause of N18 contains a definite algebraic premise. The levels must be independent in
the sense that distinct levels exchange by a scalar flip: a diagonal braiding between them, which gives
the subset basis. This is what "the cost of a set of levels is one function of their joint factor" uses.
The premise is not supplied by the braiding of the module the levels belong to.

## Scope

- Simple finite modules V_ℓ only. The slot levels of the paper are the weights K_m = q^{−(2m+1)} of a
  Verma module, which is infinite. The probe does not decide the Verma case; it shows that the
  factorisation cannot come from the module braiding in general.
- Λ_σ is the quadratic exclusion algebra of Berenstein and Zwicknagl. Its vanishing in degree ≥ 4 for
  ℓ ≥ 3 is their Main Theorem 2.34 (arXiv:math/0504155). The degree-3 dimensions (0 and 3) are new
  here as computed numbers, not claimed as new mathematics.
- No measured value enters. Nothing is wired.
