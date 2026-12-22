# Preregistration: sl_N path weights (committed before running)

Scope (a), Conditional, nothing wired. Question: is the Ocneanu weight y_λ(z_N)
(from ../tetra_stokes_pairing) the sl_N quantum dimension of λ, so that a z_3
analogue of production's markov_fn(j)=[j+1]_q (an sl_2 weight) is dim_q^{sl_3}(λ)?

Hypothesis H: for every λ ⊢ n, n ≤ 6, N in {2,3}, at the proton-pin q0:
  y_λ(z_N) = c_n · dim_q^{sl_N}(λ) / [N]^n, with c_n independent of λ and N
  (dim_q by the q-hook-content formula, zero iff λ has more than N rows).

Predictions
- P1: ratio y_λ(z_N)·[N]^n / dim_q^{sl_N}(λ) is constant over λ ⊢ n (rel spread < 1e-30 at 60 dps), for N=2,3.
- P2: at N=2 and two-row λ, dim_q^{sl_2}(λ)=[λ1-λ2+1], matching production markov_fn(j) with j=λ1-λ2.
- P3: at N=3, three-row shapes have strictly positive weight (the colour singlet (k,k,k) included).
Failure of P1 means the sl_N path weight is not the Ocneanu weight and the z_3 column needs a different definition; report as a negative.
