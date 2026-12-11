**6.2.8.1.** Let us adopt the assumptions and notations in [Lemma 6.2.6](#lem:commutator-lemma). Let $f = f_1\cdots f_m$ and $g = g_1\cdots g_{m'}$ be words in $X$ so that $\min(f)\ge\max(g)$. Repeated application of the bi-derivation rule shows that $\tilde\pi_<(f, g)$ may be expressed as a sum of terms of the form $u\,\pi_<(f_i, g_j)\,v$, $1\le i\le m$, $1\le j\le m'$, for $u, v\in TX$.

**6.2.8.2.** We recall from (Rmk. 1) the S-polynomials $S_1$, $S_2$, and $S_2'$ which are guaranteed to vanish. We recall also that $S_1$ is a linear combination of terms of the form $u\,\pi_<(\gamma,\omega)\,v$ for $\gamma,\omega\in X$ and $u, v\in TX$. Choosing a 1-geometric coordinate system for $G$, we have for $j > i$ that

$$
\min\bigl(\text{each term of } R_<(\delta_{x_j^{p^s}})\bigr) > \delta_{x_i^{p^r}}, \qquad \delta_{x_j^{p^s}} > \max\bigl(\text{each term of } R_<(\delta_{x_i^{p^r}})\bigr).
$$

Applying [Lemma 6.2.6](#lem:commutator-lemma) we may thus write the S-polynomials for $\zeta = \delta_{x_i^{p^r}}$ and $\eta = \delta_{x_j^{p^s}}$ for $j > i$ as

```tex
\[
\begin{aligned}
S_2(\zeta,\eta) &= \tilde\pi_<(\eta, R_<(\zeta)) - \bigl(\zeta^{p-1}\pi_<(\eta,\zeta) + \zeta^{p-2}\pi_<(\eta,\zeta)\zeta + \dots + \pi_<(\eta,\zeta)\zeta^{p-1}\bigr),\\
S_2'(\zeta,\eta) &= \tilde\pi_<(R_<(\eta),\zeta) - \bigl(\eta^{p-1}\pi_<(\eta,\zeta) + \eta^{p-2}\pi_<(\eta,\zeta)\eta + \dots + \pi_<(\eta,\zeta)\eta^{p-1}\bigr).
\end{aligned}
\]
```

We also note that if $i = j$ then we have $S_2(\zeta,\eta) = S_2'(\zeta,\eta) = 0$.

> **Erratum E6.17.** "(Rmk. 1)" is [Remark 5.2.3](#rem:s-polynomials), 5.2.3.1. The two expressions agree with the last lines of $S_2$ (as corrected there) and $S_2'$ in Remark 5.2.3 after $\eta R_<(\zeta) - R_<(\zeta)\eta\equiv\tilde\pi_<(\eta, R_<(\zeta))$ and $R_<(\eta)\zeta - \zeta R_<(\eta)\equiv\tilde\pi_<(R_<(\eta),\zeta)$ by Lemma 6.2.6; the equalities are modulo $I$. For $i = j$ the vanishing is also modulo $I$ ($\pi_<$ vanishes on $X_i\times X_i$ and the letters of $X_i$ commute modulo $I$).
