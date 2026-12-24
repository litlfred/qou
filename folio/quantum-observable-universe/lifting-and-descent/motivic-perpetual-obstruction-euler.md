One expects the Kummer-tower perpetuity result ([Kummer tower](#rem:kummer-tower)) to lift to a single algebraic statement at the level of the [motivic Galois character](#def:motivic-galois-character). The [motivic perpetual obstruction theorem](#thm:motivic-perpetual-obstruction) proves the almost-everywhere form under a trace-growth hypothesis; the form below, with the exceptional places identified as the divisors of $\chi(A)$, is conjectural.

**Conjecture (motivic perpetual obstruction, Euler form).**
Let $A$ be a Frobenius–Hopf :refterm[aether]{#aether} with motivic class $[A] \in \widehat{\mathcal{M}}$ and motivic Galois character $\chi^{\mathrm{mot}}_A$. If $\chi(A) \neq 0$, then $\chi^{\mathrm{mot}}_A$ is non-trivial at every finite place $p$ of $\mathbb{Q}$ with $p \nmid \chi(A)$. Equivalently, the local Frobenius character $\chi^{\mathrm{mot}}_{A, p}$ has a non-trivial element in
$$
  H^1_{\mathrm{Gal}}\!\bigl(\mathrm{Gal}(\bar{\mathbb{Q}}_p/\mathbb{Q}_p),\, \mu_n(1)\bigr)
$$
for every $n$ coprime to $p\,\chi(A)$. The obstruction $\kappa_0$ projects to a non-trivial Frobenius character at every such place.

**Heuristic.**
One applies the [structural properties of a QOU](#thm:qu-to-qou) to identify $\kappa_0$ with the Euler class $e(\xi)$ of the :refterm[Reeb bundle]{#reeb-bundle}, satisfying, when $\xi$ is the unit tangent bundle of $M_0$, $\langle e(\xi), [M_0] \rangle = \chi_{\mathrm{eu}}(M_0)$ (Poincaré–Hopf). Under the realization $\rho_p \colon \widehat{\mathcal{M}} \to \mathbb{Z}[q]/\Phi_{p^k}(q)$ ([motivic base ring](#def:motivic-base-ring)), the Euler class projects to a Frobenius character whose trace equals $\chi_{\mathrm{eu}}(M_0) \bmod p$. Because $p \nmid \chi(A)$, this trace is non-zero modulo $p$. The character is non-trivial. The class $\kappa_0$ retains a non-trivial Galois-cohomological component at every such place. By [Hochschild–Kummer](#rem:hochschild-kummer-connection), gerbe non-vanishing in $H^2(\mathcal{S}, \mathbb{G}_m)$ and Galois non-vanishing in $H^1_{\mathrm{Gal}}(\dots, \mu_n(1))$ are HKR-equivalent.
The step that is not derived is the identification of the trace of the Frobenius character with $\chi_{\mathrm{eu}}(M_0) \bmod p$.

**Arguments it would subsume.**
This conjecture would subsume the arguments listed below for the non-vanishing of $\kappa_n$ at the Kummer levels $n \nmid \chi(A)$; it does not give non-vanishing at every level, and at $n \mid \chi(A)$ the obstruction vanishes (item 3 of the [structural properties of a QOU](#thm:qu-to-qou)). They are:
- [The Kummer tower and persistence of the obstruction](#rem:kummer-tower) summary item 6
- [The Hochschild--Kummer connection](#rem:hochschild-kummer-connection) "Motivic-Galois interpretation"
These would all reduce to corollaries of it.
