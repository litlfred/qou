*Let $q > 1$ in an archimedean ordered commutative ring in which $q$ is a unit, and $h = q - q^{-1}$. If $g : \mathbb Z \to R$ is bounded and solves the massive chain equation*
$$
[2]\,g(x) - g(x-1) - g(x+1) = \delta_0(x) \qquad (x \in \mathbb Z),
$$
*then $h\,g(x) = q^{-|x|}$ for every $x$. So $g(x) = q^{-|x|}/h$ of item 1 of :ref[prop:colour-ladder-massive-kenyon-chain] is the only bounded Green function on $\mathbb Z$, in particular the only decaying one.*

**Proof.** Two Green functions differ by a solution of the homogeneous equation, and the point is that no bounded homogeneous solution is nonzero.

*The known solution.* The function $e(x) = q^{-|x|}$ satisfies $[2]e(x) - e(x-1) - e(x+1) = h\,\delta_0(x)$: at $x = 0$ the left side is $q + q^{-1} - 2q^{-1} = h$, and away from $0$ the three powers of $q^{-1}$ satisfy the recurrence because $q \cdot q^{-1} = 1$. So $d = h\,g - e$ solves the homogeneous equation $d(x+1) + d(x-1) = [2]\,d(x)$ on all of $\mathbb Z$, and $d$ is bounded because $g$ is and $0 < q^{-1} < 1$.

*Homogeneous solutions.* The characteristic roots of the recurrence are $q$ and $q^{-1}$. With $\alpha = d(1) - q^{-1}d(0)$ and $\beta = d(1) - q\,d(0)$, induction gives, for $n \ge 0$,
$$
h\,d(n) = q^{n}\alpha - q^{-n}\beta, \qquad h\,d(-n) = q^{-n}\alpha - q^{n}\beta ,
$$
since both sides agree at $n = 0, 1$ and obey the same recurrence. No division is needed; this holds over any commutative ring in which $q$ is a unit.

*Boundedness kills both coefficients.* On the right half-line, $q^{n}\alpha = h\,d(n) + q^{-n}\beta$ is bounded. But $q^{n} \ge 1 + n(q - 1)$ (Bernoulli), so if $\alpha \ne 0$ then $q^{n}|\alpha| \ge n\,(q-1)|\alpha|$, which by the archimedean property exceeds every bound. Hence $\alpha = 0$; the left half-line gives $\beta = 0$ in the same way. Then $h\,d(n) = h\,d(-n) = 0$, and $h > 0$, so $d = 0$ and $h\,g(x) = q^{-|x|}$. $\square$
