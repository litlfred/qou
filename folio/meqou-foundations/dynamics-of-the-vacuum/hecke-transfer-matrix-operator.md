Let $R$ be a commutative ring, let $h \in R$ be a Hecke amplitude (in particular $h = q - q^{-1}$ for a unit $q \in R^{\times}$), and let $\sigma$ generate the quadratic quotient $R[\sigma]/(\sigma^2 - h\sigma - 1)$ of the [Hecke relation from the braiding](#prop:hecke-relations-from-braiding).

For any crossing coefficients $(c, d) \in R^2$, the **:defterm[Hecke transfer matrix operator]{#hecke-transfer-matrix-operator}** attached to the transfer element $c\sigma + d$ is the $2 \times 2$ matrix of left multiplication by $c\sigma + d$ in the ordered basis $(\sigma, 1)$ of $R[\sigma]/(\sigma^2 - h\sigma - 1)$:

$$
  T(h; c, d)
  \;=\;
  \begin{pmatrix}
    c h + d & c \\
    c & d
  \end{pmatrix}
  \in \mathrm{M}_2(R).
$$

Equivalently, acting on a two-component normal-form state $a\sigma + b \leftrightarrow (a, b)^{\mathsf{T}} \in R^2$, left multiplication followed by reduction via $\sigma^2 = h\sigma + 1$ sends $(a, b)$ to

$$
  \begin{pmatrix} a' \\ b' \end{pmatrix}
  \;=\;
  T(h; c, d) \begin{pmatrix} a \\ b \end{pmatrix}
  \;=\;
  \begin{pmatrix} a(ch + d) + bc \\ ac + bd \end{pmatrix}.
$$

Three canonical ring-first crossing operators generate the single-strand calculus over any commutative ring $R$ without naming any physical species:

| Crossing generator | $(c, d)$ | Matrix $T(h; c, d)$ | Hecke element | Writhe character |
|---|---|---|---|---|
| Positive crossing $T_+$ | $(1, 0)$ | $\begin{pmatrix} h & 1 \\ 1 & 0 \end{pmatrix}$ | $\sigma$ | $+1$ |
| Negative crossing $T_-$ | $(1, -h)$ | $\begin{pmatrix} 0 & 1 \\ 1 & -h \end{pmatrix}$ | $\sigma^{-1} = \sigma - h$ | $-1$ |
| Cleared symmetric crossing $2T_0$ | $(2, -h)$ | $\begin{pmatrix} h & 2 \\ 2 & -h \end{pmatrix}$ | $2\sigma - h = \sigma + \sigma^{-1}$ | $0$ |

Whenever $2$ is invertible in $R$ (with $2\iota = 1$), the unscaled symmetric crossing is $T_0 := T(h; 1, -h\iota) = \begin{pmatrix} h\iota & 1 \\ 1 & -h\iota \end{pmatrix}$, representing $\iota(\sigma + \sigma^{-1})$.

Because $c\sigma + d \mapsto T(h; c, d)$ is the regular representation of the commutative algebra $R[\sigma]/(\sigma^2 - h\sigma - 1)$, every $T(h; c, d)$ satisfies the same quadratic recurrence and characteristic-root identities as the [transfer-matrix difference equation](#prop:transfer-matrix-difference-equation): $\operatorname{tr} T(h; c, d) = ch + 2d$, $\det T(h; c, d) = d^2 + cdh - c^2$, and any two transfer matrices at the same generator commute, $T(h; c_1, d_1)\,T(h; c_2, d_2) = T(h; c_2, d_2)\,T(h; c_1, d_1)$.
