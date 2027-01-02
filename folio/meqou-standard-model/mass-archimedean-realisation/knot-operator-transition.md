*Let $R = \mathbb{Z}[\tfrac12, \delta][q^{\pm 1}]$ and $h = q - q^{-1}$, and let $\{T_w : w \in S_3\}$ be the basis of $H_3(R, q)$ given by the :refterm[Hecke normal form]{#meqou-foundations:hecke-normal-form}: $\mathbf{1}, \sigma_0, \sigma_1, L_+ = \sigma_0\sigma_1, L_- = \sigma_1\sigma_0, e^- = \sigma_0\sigma_1\sigma_0$. An element $x = \sum_w x_w T_w$ has **dominant normal-form term** $T_w$ if $x_w \equiv 1$ and $x_v \equiv 0$ for every $v \neq w$, modulo $h$. Equivalently, as $q \to 1$ the coefficient of $T_w$ tends to $1$ and every other coefficient tends to $0$.*

*The operator that adds the $(A{+}1)$-th nucleon to a :refterm[nucleus]{#stable-nucleus} of mass number $A \le 3$ has a dominant normal-form term as follows:*

| Transition | Operator | Dominant NF |
|:----------:|:--------:|:-----------:|
| $p \to D$ | $\sigma_0 - h/2$ | $\sigma_0$ |
| $D \to {}^3\!H$ | $\sigma_1^{-1}(\sigma_0{-}h/2)$ | $L_-$ |
| $D \to {}^3\!\mathrm{He}$ | $(\sigma_1{-}h/2)\sigma_0$ | $L_-$ |
| ${}^3\!H \to {}^4\!\mathrm{He}$ | $(\sigma_0{-}h/2)(\sigma_1{-}h/2)\sigma_0$ | $e^-$ |
| ${}^3\!\mathrm{He} \to {}^4\!\mathrm{He}$ | $(\sigma_0{-}h/2)\sigma_1^{-1}(\sigma_0{-}h/2)$ | $e^-$ |

*In each row the coefficient of the dominant term is exactly $1$ and every other coefficient is divisible by $h$. The same holds, with the same dominant terms, when each p-n factor $\sigma - h/2$ is replaced by $\sigma - h(1/2 - \delta/4)$.*

The p-n factors are written $\sigma - h/2$, the $\delta = 0$ convention; the
canonical colour-tube-weighted form is $\sigma - h(1/2 - \delta/4)$, with
$\delta$ the :refterm[aether]{#meqou-annexes:aether} flavour split of
[the aether flavor split identification](#ident:flavor-split-aether-mass). The dominant
terms do not depend on $\delta$: the shift is a multiple of $h$ for every $\delta$, and the dominant term is read off modulo $h$. The convention is recorded because the operators are written in
it, not because the conclusion depends on it.

The closures of the dominant terms, and the knot types they give, are in [the closures of the addition operators](#rem:knot-operator-transition-closures).
