# Preregistration: a feasible set where q² + 1 separates (issue #21641, bean qou-0fgy)

Written 2026-12-29. Committed before the producer `phi4_separation_probe.py` first runs.
Owner card 2026-12-29, "Both" (test 2 of 2).

## Why a constructed family

On every feasible set tested so far, the place Φ₄ = q² + 1 is "cone undetermined", which means its
initial coefficients are not rational. So it has never been a test of the conjecture. This probe
searches a family of positive feasible sets for one where Φ₄ is both

- separating (at least two different actions occur), and
- non-cancelling (every initial coefficient is rational and of one sign, up to the unit −1).

The family is constructed for this test. It is not one of the corpus's selection rules, but it uses
the same rule, fewest crossings.

## Feasible sets (fixed now)

S(n, c) is the set of all positive words in σ₁, …, σ_{n−1} with length 1..L_n whose braid closure has
exactly c components (the number of cycles of the permutation of the word). The parameters are:

- n = 3 with L₃ = 7, and n = 4 with L₄ = 5;
- c = 1, …, n, keeping only the non-empty sets.

The selection is the fewest-crossings words in S(n, c). Actions are computed as in
`adelic_least_action_probe.py`, in exact integers.

## Hypothesis (fixed now)

T2. On every S(n, c) where Φ₄ is separating and non-cancelling, the selected words minimise a_{Φ₄}.

Each set is reported with its Φ₄ status: separating or not, and non-cancelling, cancelling, or cone
undetermined. Each is also reported with its verdict at every other place Φ₁..Φ₁₂ and ∞.

If no set is both separating and non-cancelling at Φ₄, the result is "no test available in this
family", and it will be reported as that. It is not a pass.
