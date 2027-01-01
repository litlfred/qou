*Filter $H_3(R, q)$ over a commutative ring $R$ by Coxeter length, $F_k = \mathrm{span}_R\{T_w : \ell(w) \le k\}$, and pass to the cocenter $HH_0(H_3) = H_3/[H_3, H_3]$, through which every cyclic trace factors ([cocenter factorisation](#prop:hochschild-cocenter-cyclic-trace-factorisation)). Write the quadratic relation as $\sigma_i^2 = a\,\sigma_i + b$ (with $a = q - q^{-1}$ and $b = 1$). Then the filtration pages are explicit:*

| length $k$ | $E_1$ basis | killed by $d$ | $E_\infty$ basis |
|:--:|--|--|--|
| $0$ | $\mathbf{1}$ | none | $[\mathbf{1}]$ |
| $1$ | $\sigma_1,\ \sigma_2$ | $\sigma_1 - \sigma_2$ | $[\sigma_1]$ |
| $2$ | $\sigma_1\sigma_2,\ \sigma_2\sigma_1$ | $\sigma_1\sigma_2 - \sigma_2\sigma_1$ | $[\sigma_1\sigma_2]$ |
| $3$ | $\sigma_1\sigma_2\sigma_1$ | $\sigma_1\sigma_2\sigma_1 - a\,\sigma_1\sigma_2 - b\,\sigma_2$ | none |

*The kills are explicit commutator identities:*

$$
  b\,(\sigma_1 - \sigma_2) = [\sigma_1, \sigma_2\sigma_1] - [\sigma_2, \sigma_1\sigma_2] - a\,[\sigma_1, \sigma_2],
  \qquad
  \sigma_1\sigma_2\sigma_1 \equiv a\,\sigma_1\sigma_2 + b\,\sigma_2 \pmod{[H_3, H_3]}.
$$

*Consequently, every cyclic $R$-linear functional $\tau \colon H_3 \to R$ satisfies $\tau(\sigma_2) = \tau(\sigma_1)$, $\tau(\sigma_2\sigma_1) = \tau(\sigma_1\sigma_2)$, and $\tau(\sigma_1\sigma_2\sigma_1) = a\,\tau(\sigma_1\sigma_2) + \tau(\sigma_1)$ (for $b = 1$). The three surviving classes are separated by the trivial, sign, and reflection characters with determinant $(Q + 1)(Q^2 + Q + 1)$ ($Q = q^2$), so $HH_0(H_3)$ has rank $3$ whenever $[2]_Q[3]_Q$ is not a zero divisor.*

Every identity holds over a generic commutative ring $R$ subject to the Hecke and braid relations. Thus a cyclic trace $\tau$ is determined by $t_0 = \tau(\mathbf{1})$, $t_1 = \tau(\sigma_1)$, and $t_2 = \tau(\sigma_1\sigma_2)$, taking the values $t_0, t_1, t_1, t_2, t_2, a t_2 + t_1$ on the six standard basis words (with $b = 1$).
