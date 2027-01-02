On the :refterm[thermal circle]{#meqou-foundations:reeb-thermal-circle} the Haar state of $\mathcal{O}_q(\mathrm{SU}(2))$ is [reflection positive](#meqou-geometry-and-mass:prop:haar-state-thermal-reflection-positivity). That circle carries Euclidean time only, and it is not the loop of the Hopf fibre. The conjecture is that it is the time direction of a Euclidean field theory with space.

**Conjecture.** *Let $q > 1$ be real, let $\beta = 2\ln q$, and let $L^2(h)$ be the completion of $\mathcal{O}_q(\mathrm{SU}(2))$ for $\langle x, y\rangle = h(x^* y)$. There are Schwinger functions $S_n$ on $(\mathbb{R}/\beta\mathbb{Z}) \times \mathbb{R}^3$, $n \ge 0$, and a linear map $J$ with dense image from finite sequences of test functions with support in the half circle $0 < \tau < \beta/2$ to $L^2(h)$, such that*

1. *the $S_n$ are symmetric and invariant under the rotations of the circle and the Euclidean motions of $\mathbb{R}^3$, and $S_2$ is not the product of two one-point functions;*
2. *$\sum_{m,n} S_{m+n}(\Theta f_m \otimes g_n) = \langle J f, J g \rangle$, with $\Theta$ the reflection $\tau \mapsto -\tau$ combined with complex conjugation and the reversal of the arguments;*
3. *$J$ takes a translation of $f$ in $\tau$ by $\sigma$ that stays in the half circle to the Reeb step $\varphi_u$ with $u = e^{-\sigma}$, on the domain of that step;*
4. *the product of the algebra is used: for $f$ and $g$ with times of $f$ before those of $g$, the vector $J(f \otimes g)$ depends on the product of $\mathcal{O}_q(\mathrm{SU}(2))$ and not only on the weights of the Reeb flow.*

Condition 2 makes the $S_n$ reflection positive, so the inequality is not what is missing.

**Conditions 1 to 3 alone are met by a free field.** Let $K$ be a Gaussian in the distance on $\mathbb{R}^3$, or another continuous, non-constant positive definite kernel invariant under Euclidean motions. Let $S_2(\tau,x;\tau',x') = \cosh\bigl(\tfrac{\beta}{2} - |\tau-\tau'|\bigr)\,K(x-x')$ for $|\tau - \tau'| \le \beta$, let the odd functions vanish, and let the higher ones be sums over pairings. For $0 < \tau, \tau' < \beta/2$ the reflected two-point function is
$$
  \cosh\bigl(\tfrac{\beta}{2}-\tau-\tau'\bigr)\,K = \tfrac12\bigl(e^{\beta/4-\tau}e^{\beta/4-\tau'} + e^{\tau-\beta/4}e^{\tau'-\beta/4}\bigr)\,K ,
$$
a sum of two positive terms, on which translation by $\sigma$ acts by $e^{-\sigma}$ and $e^{\sigma}$. The Hilbert space is the Fock space of two copies of one infinite-dimensional space, of weights $1$ and $-1$. In it every integer weight has infinite multiplicity, as in $L^2(h)$ under the Reeb flow, so a unitary map matches the two. This uses the weights of the flow and nothing else of the quantum group. Condition 4 is therefore the content of the conjecture. It still has to be made precise: which part of the product a field at a point of space should see.

**Why a circle and not a line.** For $u \ne 1$ no Reeb step $\varphi_u$ is a contraction for $h$. On a line, reflection positivity with bounded two-point functions makes the translations contractions \cite{osterwalder1973,osterwalder1975,glimm1981}. So at a fixed $q$ the Reeb parameter cannot be the time coordinate of a theory on $\mathbb{R}^4$. It is the time of a state of finite temperature, with inverse temperature $\beta$. A theory on $\mathbb{R}^4$ would need a limit in which the circle grows without bound against the unit of length, and the Osterwalder–Schrader theorem would then ask for the other axioms as well: temperedness, covariance under all Euclidean motions, symmetry and clustering. No such limit is stated here.

Formal statements: [the reduction to $J$ and the failure of the contraction property](../../quantum-observable-universe/lean/QOU/Core/ThermalCircleNotLine.lean).
