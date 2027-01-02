**Alexander polynomial.**
For even $N = 2m$ the torus link $T(2,2m)$ is the closure of the braid $\sigma_1^{2m}$ on two strands. It has two components and Conway-normalised Alexander polynomial

$$
  \Delta_{T(2,2m)}(t)
  = 
  \bigl(t^{1/2} - t^{-1/2}\bigr) \, \frac{t^m - t^{-m}}{t - t^{-1}}.
$$

This is [the Alexander polynomial of $T(2, 2m)$](#meqou-foundations:prop:one-variable-alexander-torus), $(1 - t)(1 + t^2 + \cdots + t^{2m-2})$, times $-t^{1/2 - m}$. Like every link with two or more components, it vanishes at $t = 1$.

**Reduced Alexander polynomial.**
The Alexander polynomial of a link with two components is divisible by $t^{1/2} - t^{-1/2}$. The quotient is the reduced polynomial $\tilde\Delta$. For $T(2,2m)$ it is

$$
  \tilde\Delta_{T(2,2m)}(t)
  = 
  \frac{t^m - t^{-m}}{t - t^{-1}}
  = 
  [m]_t .
$$

For a two-component link, $\tilde\Delta(1)$ is the linking number $\mathrm{lk}$ of the two components \cite{lickorish1997}. Here $\tilde\Delta_{T(2,2m)}(1) = m = N/2$.

*Proof of the statement on $\tilde\Delta(1)$.* Let $z = t^{1/2} - t^{-1/2}$. The polynomial $\Delta$ of closed braids is determined by the skein relation $\Delta(L_+) - \Delta(L_-) = z\,\Delta(L_0)$, the value $1$ at the unknot, and the value $0$ if the braid has at least two strands and its last strand has no crossings. Let $D(L)$ be $1$ for a knot, $\mathrm{lk}(L)\,z$ for a link with two components, and $0$ for a link with more components. Then $D$ satisfies these three conditions modulo $z^2$. To see this for the skein relation, look at the two strands at the crossing. If they lie in one component, then $L_+$ and $L_-$ have the same linking number, and $L_0$ has one component more. If they lie in different components, then $L_0$ has one component less, and for two components $\mathrm{lk}(L_+) - \mathrm{lk}(L_-) = 1$. So $\Delta \equiv D$ modulo $z^2$. For two components this gives $\tilde\Delta \equiv \mathrm{lk}$ modulo $z$, and $z = 0$ at $t^{1/2} = 1$. It also shows that $\Delta(1) = 1$ for a knot and $\Delta(1) = 0$ for a link with two or more components.

Evaluated at the :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $t = q$:

| Threading | $m$ | $\tilde\Delta(q)$ | $\tilde\Delta(1) = \mathrm{lk}$ |
|-----------|:---:|-------------|:---:|
| $T(2,2)$ (Hopf) | 1 | $1$ | 1 |
| $T(2,4)$ | 2 | $q + q^{-1}$ | 2 |
| $T(2,6)$ | 3 | $q^2 + 1 + q^{-2}$ | 3 |
| $T(2,8)$ | 4 | $q^3 + q + q^{-1} + q^{-3}$ | 4 |
