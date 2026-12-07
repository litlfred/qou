*Let $R = \mathbb{Z}[\tfrac12, \delta][q^{\pm 1}]$ and $h = q - q^{-1}$, and let $\{T_w : w \in S_3\}$ be the basis of $H_3(R, q)$ given by the :refterm[Hecke normal form]{#hecke-normal-form}: $\mathbf{1}, \sigma_0, \sigma_1, L_+ = \sigma_0\sigma_1, L_- = \sigma_1\sigma_0, e^- = \sigma_0\sigma_1\sigma_0$. An element $x = \sum_w x_w T_w$ has **dominant normal-form term** $T_w$ if $x_w \equiv 1$ and $x_v \equiv 0$ for every $v \neq w$, modulo $h$. Equivalently, as $q \to 1$ the coefficient of $T_w$ tends to $1$ and every other coefficient tends to $0$. The **knot type** of $x$ is the link type of the closure of the positive braid word $T_w$, taken in $B_2$ when $x$ involves only $\sigma_0$ and in $B_3$ otherwise.*

*The operator that adds the $(A{+}1)$-th nucleon to a :refterm[nucleus]{#stable-nucleus} of mass number $A \le 3$ has a dominant normal-form term, and hence a knot type, as follows:*

| Transition | Operator | Dominant NF | Knot type |
|:----------:|:--------:|:-----------:|:---------:|
| $p \to D$ | $\sigma_0 - h/2$ | $\sigma_0$ | unknot (one crossing, closure in $B_2$) |
| $D \to {}^3\!H$ | $\sigma_1^{-1}(\sigma_0{-}h/2)$ | $L_-$ | unknot (closure in $B_3$) |
| $D \to {}^3\!\mathrm{He}$ | $(\sigma_1{-}h/2)\sigma_0$ | $L_-$ | unknot (closure in $B_3$) |
| ${}^3\!H \to {}^4\!\mathrm{He}$ | $(\sigma_0{-}h/2)(\sigma_1{-}h/2)\sigma_0$ | $e^-$ | Hopf link $T(2,2)$ (closure in $B_3$) |
| ${}^3\!\mathrm{He} \to {}^4\!\mathrm{He}$ | $(\sigma_0{-}h/2)\sigma_1^{-1}(\sigma_0{-}h/2)$ | $e^-$ | Hopf link $T(2,2)$ (closure in $B_3$) |

*In each row the coefficient of the dominant term is exactly $1$ and every other coefficient is divisible by $h$. The same holds, with the same dominant terms and knot types, when each p-n factor $\sigma - h/2$ is replaced by $\sigma - h(1/2 - \delta/4)$.*

The p-n factors are written $\sigma - h/2$, the $\delta = 0$ convention; the
canonical colour-tube-weighted form is $\sigma - h(1/2 - \delta/4)$, with
$\delta$ the :refterm[aether]{#aether} flavour split of
[the aether flavor split conjecture](#conj:flavor-split-aether-mass). The Dominant NF
and Knot type columns do not depend on $\delta$: the shift is a multiple of $h$ for every $\delta$, and the dominant term is read off modulo $h$. At the aether value of $q$ the same dominance is visible numerically, with margins of $4.7\times$ to $9.6\times$ across all eight dominance inequalities against a relative perturbation of $\delta/2 \approx 6.9 \times 10^{-4}$ on the p-n shift. The convention is recorded because the operators are written in
it, not because the conclusion depends on it.

*The knot types progress from the one-crossing unknot (second nucleon) through the unknot closure of a $3$-cycle (third nucleon) to the Hopf link (fourth nucleon): the fourth nucleon is the first whose addition operator closes to a link that is not the unknot. Its dominant term $e^- = \sigma_0\sigma_1\sigma_0$ is the electron word of the [knot–particle dictionary](#rem:knot-particle-dictionary).*

The appearance of the first non-trivial closure at the fourth nucleon is read as the topological counterpart of the strong binding per nucleon of ${}^4\!\mathrm{He}$ among light nuclei; that reading is not derived here.
