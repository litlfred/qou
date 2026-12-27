*Part 1* (`topMonomial_perm`, `topMonomial_even`, `topMonomial_swap`). The exterior product is alternating, so permuting its arguments multiplies it by the sign of the permutation; a transposition has sign $-1$.

*Part 2* (`J_sq`, `reorder_J`, `CliffordPair.swap`). $(e_1e_2)(e_1e_2) = -e_1e_1e_2e_2 = -1$ by anticommutation, and $e_2e_1 = -e_1e_2$ is the anticommutation relation itself.

*Part 3* (`gamma_sq`, `gamma_anticomm_e₁`, `gamma_anticomm_e₂`, `gamma_anticomm_dirac`, `neg_gamma_sq`, `neg_gamma_anticomm_dirac`). $\gamma^2 = \iota^2 (e_1e_2)^2 = (-1)(-1) = 1$ since $\iota$ is central. $e_1e_2$ anticommutes with $e_1$ and with $e_2$, and $\iota$ commutes with both; the coefficients $a, b$ commute with everything involved, so $\gamma D = -D\gamma$. Negating $\gamma$ changes neither identity.

*Part 4* (`gamma_reorder`, `gamma_conj`, `gamma_reorder_conj`, `CentralI.neg`). By part 2 and linearity in $\iota$; $-\iota$ is again a central square root of $-1$.

*Part 5* (`equivariant_sign_eq`, `two_bits_bijective`). A unit of $\mathbb Z$ is $\pm 1$: $s(-1) = -s(1)$. Each $s_i$ is a bijection of $\{\pm1\}$, so the product map is one too.

*Part 6* (`word_neg`, `even_word_blind`, `odd_word_flips`, `meson_electron_separated`, `stabilised_meson_flips`). Induction on the word: each negated letter contributes a factor $-1$.
