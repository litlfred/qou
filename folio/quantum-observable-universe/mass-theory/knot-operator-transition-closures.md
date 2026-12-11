For each addition operator of [the knot-operator transition](#prop:knot-operator-transition), the **knot type** of $x$ is the link type of the closure of the positive braid word $T_w$, taken in $B_2$ when $x$ involves only $\sigma_0$ and in $B_3$ otherwise.

| Transition | Dominant NF | Knot type |
|:---:|:---:|:---:|
| $p \to D$ | $\sigma_0$ | unknot (one crossing, closure in $B_2$) |
| $D \to {}^3\!H$, $D \to {}^3\!\mathrm{He}$ | $L_-$ | unknot (closure in $B_3$) |
| ${}^3\!H \to {}^4\!\mathrm{He}$, ${}^3\!\mathrm{He} \to {}^4\!\mathrm{He}$ | $e^-$ | Hopf link $T(2,2)$ (closure in $B_3$) |

*The closures.* The knot type depends only on the dominant term, so it remains to close three positive permutation braids. Conjugation and stabilisation $\gamma \mapsto \gamma\,\sigma^{\pm1}$ change a closure only by an isotopy, which is the easy direction of [Markov's theorem](#prop:markov-theorem) \cite{markov1936,birman1974}.

- $\sigma_0 \in B_2$ is the stabilisation of the trivial braid in $B_1$, so its closure is the unknot, drawn with one crossing.
- $L_- = \sigma_1\sigma_0 \in B_3$ is conjugate to $\sigma_0\sigma_1$, the stabilisation of $\sigma_0 \in B_2$. Its closure is therefore that of $\sigma_0 \in B_2$, the unknot. This matches the count of components: the permutation $s_1 s_0$ is a $3$-cycle, so the closure has one component.
- $e^- = \sigma_0\sigma_1\sigma_0 \in B_3$ is conjugate by $\sigma_0$ to $\sigma_0^2\,\sigma_1$, the stabilisation of $\sigma_0^2 \in B_2$. The closure of $\sigma_0^2$ is the torus link $T(2,2)$, the Hopf link: two components, since $s_0 s_1 s_0$ is a transposition fixing one strand, with linking number $1$ from its two positive crossings between them.

The operators' own braid words, with the shifts dropped, close to the same links: $\sigma_1^{-1}\sigma_0$ is conjugate to $\sigma_0\sigma_1^{-1}$, a stabilisation of $\sigma_0$, and $\sigma_0\sigma_1^{-1}\sigma_0$ is conjugate to $\sigma_0^2\sigma_1^{-1}$, a stabilisation of $\sigma_0^2$. So the knot types do not depend on reading the operator through its dominant term rather than its word.

*The progression.* Reading the table down the rows, the closures are the unknot for the second and third nucleons and the Hopf link for the fourth. So the fourth nucleon is the first whose addition operator closes to a link that is not the unknot, and its dominant term is the word $\sigma_0\sigma_1\sigma_0$.

The knot types progress from the one-crossing unknot (second nucleon) through the unknot closure of a $3$-cycle (third nucleon) to the Hopf link (fourth nucleon): the fourth nucleon is the first whose addition operator closes to a link that is not the unknot. Its dominant term $e^- = \sigma_0\sigma_1\sigma_0$ is the electron word of the [knot–particle dictionary](#rem:knot-particle-dictionary).

The appearance of the first non-trivial closure at the fourth nucleon is read as the topological counterpart of the strong binding per nucleon of ${}^4\!\mathrm{He}$ among light nuclei; that reading is not derived here.

At the aether value of $q$ the same dominance is visible numerically, with margins of $4.7\times$ to $9.6\times$ across all eight dominance inequalities against a relative perturbation of $\delta/2 \approx 6.9 \times 10^{-4}$ on the p-n shift.
