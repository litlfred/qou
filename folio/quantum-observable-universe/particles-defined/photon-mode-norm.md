*Let $A$ be an algebra over a commutative ring $R$, let $i \in R$ with $i^2 = -1$, and let $Q, P \in A$ satisfy $QP - PQ = i$. For $\omega \in R$ put $a = \omega Q + iP$ and $a^* = \omega Q - iP$. Call an $R$-linear map $\varphi : A \to R$ a* vacuum *if $\varphi(1) = 1$, $\varphi(x a) = 0$ and $\varphi(a^* x) = 0$ for every $x \in A$. Then:*

1. *$a a^* - a^* a = 2\omega$.*
2. *For every vacuum $\varphi$,*
$$
  4\omega^2\,\varphi(Q^2) = 2\omega, \qquad 4\,\varphi(P^2) = 2\omega, \qquad 4\,\varphi(P^2 + \omega^2 Q^2) = 4\omega,
$$
*and if $2\omega$ is not a zero divisor, $2\omega\,\varphi(Q^2) = 1$.*
3. *If $e^2 = 4\pi\alpha$, $3T = 2$, $2\omega N = 1$ and $2\pi^2\rho = \omega^2$ in $R$ (with $\pi, \alpha \in R$ arbitrary), then $4\pi\omega\bigl(3\pi\, e^2 T \rho N - 2\alpha\omega\bigr) = 0$, so $3\pi\, e^2 T\rho N = 2\alpha\omega$ when $4\pi\omega$ is not a zero divisor.*

Over $\mathbb{C}$ with $\omega > 0$, item 2 says $\langle 0|Q^2|0\rangle = 1/(2\omega)$ for the oscillator $H = \tfrac12(P^2 + \omega^2 Q^2)$: here $a$ and $a^*$ are the usual ladder operators multiplied by $\sqrt{2\omega}$, which keeps the statement free of square roots and of division \cite{dirac1958}.

**Proof.** Everything follows from one fact: the vacuum sees only the constant term of an element once that element is written with $a$ on the right or $a^*$ on the left. For item 1, expand both products. The terms $\omega^2 Q^2$ and $-i^2 P^2$ appear in both and cancel, and what remains is $-2\omega i\,(QP - PQ) = -2\omega i^2 = 2\omega$. For item 2, note that $a + a^* = 2\omega Q$. Squaring, $4\omega^2 Q^2 = a^2 + a a^* + a^* a + (a^*)^2$. Item 1 lets us replace $a a^*$ by $a^* a + 2\omega$, so
$$
  4\omega^2 Q^2 = (a + 2a^*)\,a + a^* a^* + 2\omega .
$$
The first term ends in $a$ and the second starts with $a^*$, so the vacuum kills both, and $\varphi(1) = 1$ leaves $4\omega^2\varphi(Q^2) = 2\omega$. The momentum works the same way from $a - a^* = 2iP$: here $(a - 2a^*)\,a + a^* a^* = 2\omega - 4P^2$, which gives $4\varphi(P^2) = 2\omega$. By linearity $4\varphi(P^2 + \omega^2 Q^2) = 4\varphi(P^2) + 4\omega^2\varphi(Q^2)$, so adding the first two identities gives the third. If $2\omega$ is not a zero divisor, cancel it from $2\omega\,(2\omega\varphi(Q^2) - 1) = 0$. Item 3 is a polynomial identity: substitute $e^2 = 4\pi\alpha$, then use $3T = 2$, $2\pi^2\rho = \omega^2$ and $2\omega N = 1$ one after another. Each step removes one factor, and $48\pi^3\alpha\omega\, T\rho N$ becomes $8\pi\alpha\omega^2$. $\square$

Item 3 is the shape of Bethe's prefactor $2\alpha/(3\pi)$ \cite{bethe1947}. It is the product of the charge $e^2 = 4\pi\alpha$, the transverse trace $T = 2/3$, the shell density $\rho = 4\pi\omega^2/(2\pi)^3$ and the mode norm $N = 1/(2\omega)$, and item 2 proves the last of these. Given the cubic symmetry of the shell average, the factor $2/3$ is itself a theorem: the $z$-dipole sees $2/3$ of the scalar mode density, for any polarisation sum of trace two and any additive, $R$-homogeneous shell average (Lean `three_avg_zz`, used in `bethe_prefactor_of_cubic_shell`). The density $\rho$ has heat transform $\int_0^\infty \rho(\omega)\, e^{-t\omega^2}\, d\omega = (4\pi t)^{-3/2}$ for $t > 0$ (Lean `heat_transform_mode_density`). This is the leading term of the return kernel of the walk on $\mathbb{Z}^3$: $t^{3/2}$ times their difference tends to $0$ as $t \to \infty$ (Lean `lattice_return_matches_mode_density`). Over $\mathbb{C}$ the inputs together give $G_0 = (2\alpha/(3\pi))\,\omega$ (Lean `bethe_prefactor_of_bridge`). The proposition does not say that the photon's modes have density $\rho$. That converse needs a Tauberian step and the identification of the photon modes with the characters of $\mathbb{Z}^3$, so it remains a separate premise.
