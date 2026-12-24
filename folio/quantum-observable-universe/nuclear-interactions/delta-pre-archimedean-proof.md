The two halves of the proposition contrast an additive map with a non-additive one. Subtraction is built from addition and negation, so an additive map passes through it. A map that passes through every subtraction is forced to be additive, so a non-additive map must fail on some difference. That is the whole argument; the steps below make each direction precise.

**A fold commutes with subtraction.** A fibre fold $f$ is additive: $f(x + y) = f(x) + f(y)$. Taking $x = y = 0$ gives $f(0) = 2f(0)$, so $f(0) = 0$. Taking $y = -x$ gives $f(x) + f(-x) = f(0) = 0$, so $f(-x) = -f(x)$. Therefore

$$
  f(x_{\mathfrak n} - x_{\mathfrak p}) = f(x_{\mathfrak n}) + f(-x_{\mathfrak p}) = f(x_{\mathfrak n}) - f(x_{\mathfrak p}).
$$

The fold may be applied before or after forming the difference $x_{\mathfrak n} - x_{\mathfrak p}$, with the same result.

**A non-additive realisation does not.** Suppose a map $\tau$ satisfied $\tau(a - b) = \tau(a) - \tau(b)$ for all $a, b$. With $a = b$ this gives $\tau(0) = 0$; with $a = 0$ it gives $\tau(-b) = -\tau(b)$; and then $\tau(a + b) = \tau(a - (-b)) = \tau(a) - \tau(-b) = \tau(a) + \tau(b)$. So commuting with every subtraction is equivalent to additivity. The [archimedean realisation](#def:archimedean-realization-functor) is a nonlinear tower and is not additive, so there are fibre quantities on which $\tau(x_{\mathfrak n}) - \tau(x_{\mathfrak p}) \neq \tau(x_{\mathfrak n} - x_{\mathfrak p})$. Squaring is a simple example of the phenomenon: $2^2 - 1^2 = 3$ while $(2 - 1)^2 = 1$.

**Consequence for difference observables.** For a difference such as the [neutron $Q$-value](#prop:neutron-qvalue-symbolic), the two orders of operation give different numbers once $\tau$ is applied. Forming the difference in the fibre first keeps every fold available, because folds commute with that step; applying $\tau$ first and then subtracting interleaves a non-additive map with the subtraction, and the fold identity no longer applies to the result.
