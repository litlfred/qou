On the :refterm[thermal circle]{#meqou-foundations:reeb-thermal-circle} the Haar state of $\mathcal{O}_q(\mathrm{SU}(2))$ is [reflection positive](#meqou-geometry-and-mass:prop:haar-state-thermal-reflection-positivity). That circle carries Euclidean time only, and it is not the loop of the Hopf fibre. The conjecture is that it is the time direction of a Euclidean field theory with space.

**Conjecture.** *Let $q > 1$ be real, let $\beta = 2\ln q$, and let $L^2(h)$ be the completion of $\mathcal{O}_q(\mathrm{SU}(2))$ for $\langle x, y\rangle = h(x^* y)$. There are Schwinger functions $S_n$ on $(\mathbb{R}/\beta\mathbb{Z}) \times \mathbb{R}^3$, $n \ge 0$, and a linear map $J$ with dense image from finite sequences of test functions with support in the half circle $0 < \tau < \beta/2$ to $L^2(h)$, such that*

1. *the $S_n$ are symmetric and invariant under the rotations of the circle and the Euclidean motions of $\mathbb{R}^3$, and $S_2$ is not the product of two one-point functions;*
2. *$\sum_{m,n} S_{m+n}(\Theta f_m \otimes g_n) = \langle J f, J g \rangle$, with $\Theta$ the reflection $\tau \mapsto -\tau$ combined with complex conjugation and the reversal of the arguments;*
3. *$J$ takes a translation of $f$ in $\tau$ by $\sigma$ that stays in the half circle to the Reeb step $\varphi_u$ with $u = e^{-\sigma}$, on the domain of that step.*

Condition 2 makes the $S_n$ reflection positive. So the inequality is not what is missing. What is missing is $J$: the positions in space, their covariance, and the symmetry, which is the Euclidean form of locality.

**Why a circle and not a line.** For $u \ne 1$ no Reeb step $\varphi_u$ is a contraction for $h$. On a line, reflection positivity with bounded two-point functions makes the translations contractions \cite{osterwalder1973,osterwalder1975,glimm1981}. So at a fixed $q$ the Reeb parameter cannot be the Euclidean time variable of a theory on $\mathbb{R}^4$. It is the time of a state of finite temperature, with inverse temperature $\beta$. A theory on $\mathbb{R}^4$ would need a limit in which the circle grows without bound against the unit of length, and the Osterwalder–Schrader theorem would then ask for the other axioms as well: temperedness, covariance under all Euclidean motions, symmetry and clustering. No such limit is stated here.

Formal statements: [the reduction to $J$ and the failure of the contraction property](../../quantum-observable-universe/lean/QOU/Core/ThermalCircleNotLine.lean).
