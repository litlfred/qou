# Preregistration: face-lettered Tait word and the edge-share exponent (A <= 8), scope (a)

Written and committed before any trace was computed. mpf only (30 dps). Nothing wired, no fit.

## Literature first
Corpus only (corpus-search CLI unavailable, platform not mounted): nuclear operator dictionary (crossing = Tait edge), Potts star-triangle audit (Y-Delta), PR 12245 (the corpus word has no per-face letters), PR 12242 (exponent n_t/n_e not derived; one-step-per-triangle assumed). Disclosed limitation.

## Construction (a choice, declared, not derived)
Strands = the A vertices of the PR 12115 evaluator complex (complex_for_a(A), Z = A//2), in index order. Algebra: Temperley-Lieb TL_A(delta), delta = q + 1/q, q = proton pin. Hecke generator sigma_i = q - e_i (satisfies (s-q)(s+1/q)=0); sigma_i^{-1} = 1/q - e_i. Markov trace tau(diagram) = delta^(loops(closure) - A), so tau(sigma) = q^3/(q^2+1) = z_D exactly (checked in the probe).
A one-crossing letter bridging strands i<k: C(i,k) = s_{k-1}...s_{i+1} s_i s_{i+1}^{-1}...s_{k-1}^{-1}, with s = sigma, so it contains exactly one net crossing between the two strand positions (conjugation).
- Edge word W_e: one letter C(u,v) per edge (u<v), ordered by (v,u).
- Face-lettered word W_ef: W_e with, after the edges whose larger endpoint is k, one letter C(i,k) for every triangle (i,j,k) (i<j<k), the face letter bridging its outer vertices. So crossings = n_e + n_t by construction.
- Order check: the same words with the letter order reversed.

## Quantities
t_e = tau(W_e), t_ef = tau(W_ef) (absolute values and signs reported). R(A) = ln|t_ef| / ln|t_e|. Reference candidates for R: c1 = (n_e+n_t)/n_e (one Markov step per crossing, face included), c0 = 1. Also rho(A) = t_ef/t_e against z_D^(n_t).

## Predictions declared now
P1: tau(sigma)=z_D to 1e-25.
P2: |R - c1| / c1 > 0.10 for at least one A in 4..8 (I expect the exponent NOT to come out as the letter-count ratio, because the letters share strands and Markov's property applies to a fresh strand only).
P3: rho differs from z_D^(n_t) by more than 10% for at least one A.
P4: R changes by more than 10% under letter-order reversal for at least one A (order dependence would make any exponent reading non-canonical).
## Verdict rules
Supports "one Markov step per face" only if |R-c1|/c1 <= 0.10 for all A in 4..8 in BOTH orders. Otherwise report what the numbers do. The conjugated-letter choice is a free design choice; a pass would not derive the exponent, a fail excludes only this letter choice (scope (a)).
