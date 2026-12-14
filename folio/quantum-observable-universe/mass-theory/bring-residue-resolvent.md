**Conjecture.** For $n \ge 1$ write
$$
  F_n(q) = \frac{1}{1 - h_q \cdot q^n}, \qquad h_q = q - q^{-1}.
$$
The :refterm[aether]{#aether} evaluation of a residue of $\sigma$ on :refterm[Bring's surface]{#brings-surface} at the simple pole attached to the torus knot $T(p, k)$ with $\alpha_{\text{shift}}(p, k) = n$ is $F_n(q)$, so that $F_n$ is the one closed form shared by the specialisations of the $\alpha_{\text{shift}}$ chain.

$F_n$ is a well-defined rational function of $q$ wherever $h_q q^n \ne 1$. The residue it is claimed to equal is not yet defined: neither the Schwarz integral on Bring's surface nor the pole of $\sigma$ has a construction in the corpus, so the statement is a conjecture and its Lean carrier states it rather than proving it.

The open math, the conditional closure, and the downstream consequence are collected in
[the Bring-residue resolvent context](#rem:bring-residue-resolvent-context).
