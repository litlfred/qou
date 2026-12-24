# Preregistration: odd-L channels beyond s-wave contact and the |D|-linear symmetry piece (bean qou-w1dk, route 1)

Written and committed BEFORE any run. `selected = "none"`; nothing is scored against AME or wired. Same branch as route 2 (related work, one PR).

## Literature first
Wigner supermultiplet theory (Wigner 1937; Franzini & Radicati 1963; Hecht & Pang 1969): a two-body force diagonal in (S,T) channels sums over all pairs to an operator in the span of {n, S(S+1), T(T+1), C₄(SU(4))}. The symmetry-energy shapes available are therefore T(T+1), and via C₄ the T(T+4)-type (Wigner) shape; no other T-dependence can arise. Odd-L pairs are the spin-isospin channels (S,T) = (0,0) and (1,1) (spatially antisymmetric); the s-wave contact work of #13407/#13413 used (1,0) and (0,1) only. Prior in repo: `SpinIsospinEdgeChannelSplit.lean`, `WignerCoefficientFromChannelSplit.lean`, `ClassPairSpinIsospinContent.lean`.

## Structural claim to test first (formalize-first, exact, no data)
**Claim S.** Adding weights w₀₀, w₁₁ for the two odd-L channels to the four-channel pair operator changes only coefficients of the span {n, S(S+1), T(T+1), C₄}, never the set of shapes. Hence the odd-L extension can change κ_W and the T(T+1)/T(T+4) mix but cannot by itself select D(D+4) = 4T(T+2).
Test: exact rational check on n = 2..4 nucleons (4ⁿ ≤ 256 dimensions, Fraction matrices): write each channel projector P_ST as a polynomial in σ·σ and τ·τ, form the pair sums, and verify the identity pair-sum = a·n + b·S(S+1) + c·T(T+1) + d·C₄ for rational (a,b,c,d) obtained by solving on a basis of states, with zero residual. Refutation: a nonzero residual, i.e. a fifth operator.

## Coefficient step (only if Claim S holds)
Given (a,b,c,d) as exact linear functions of (w₀₀,w₀₁,w₁₀,w₁₁), compute the T(T+1) and T(T+4) coefficients on the lowest supermultiplet and ask: for which odd-L weight ratios w₀₀/w₀₁, w₁₁/w₁₀ does the T(T+1) coefficient vanish so that the kink is pure T(T+4)? This is a map from weights to shape, not a prediction: no weight values are chosen here.

## Inputs, and the stop rule
The odd-L weights themselves need a derived interaction (range and exchange of the corpus pair weight). The corpus pair weights w_pn, w_like (`compute_k2_slot1_invariants`) cover s-wave only. If the coefficient step needs w₀₀, w₁₁ as numbers, **stop and ask the owner**: no fit and no AME input.

## Decision rule
- Claim S holds and the coefficient map is non-degenerate: report the exact map and say what the odd-L weights would have to be. Open item: derive them.
- Claim S fails: report the extra operator exactly. Either outcome is scope (a) about this operator class, not about nuclei.
- No convergence question; runtime seconds. Exact arithmetic only.
