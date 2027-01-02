Write $a_n := a_D^{(n)}$ and
$H_n = a_{n+1}^2 - \tau\,a_{n+1}a_n + a_n^2$. For the single step, substitute the
recurrence $a_{n+2} = \tau a_{n+1} - a_n$
([Symplectic prolongation (det B = 1) gives a one-parameter recurrence](#prop:sl2-prolongation-recurrence)) into
$H_{n+1}$:

$$
\begin{aligned}
H_{n+1}
&= a_{n+2}^2 - \tau\,a_{n+2}a_{n+1} + a_{n+1}^2 \\
&= (\tau a_{n+1} - a_n)^2 - \tau(\tau a_{n+1} - a_n)a_{n+1} + a_{n+1}^2 \\
&= \bigl(\tau^2 a_{n+1}^2 - 2\tau a_{n+1}a_n + a_n^2\bigr)
   - \bigl(\tau^2 a_{n+1}^2 - \tau a_{n+1}a_n\bigr) + a_{n+1}^2 \\
&= a_{n+1}^2 - \tau\,a_{n+1}a_n + a_n^2 \;=\; H_n .
\end{aligned}
$$

This is the one-step invariance $H_{n+1} = H_n$: after substituting the
recurrence, it is the polynomial identity above. A straightforward induction on
$n$ (base $H_0 = H_0$, step $H_{k+1} = H_k = H_0$) then gives $H_n = H_0$ for
all $n$.

The first integral is exactly the quadratic form preserved by
$B \in \mathrm{Sp}(2) = \mathrm{SL}_2$: in the basis $(a_n, a_{n+1})$ the map
$(a_n, a_{n+1}) \mapsto (a_{n+1}, \tau a_{n+1} - a_n)$ is $B$, and
$\det B = 1$ is precisely the statement that $B$ fixes the area form, of which
$H_n$ is the associated symmetric invariant.

**Fork reading.** A sequence obeying the recurrence grows at most geometrically: with $v_n = (a_n, a_{n+1})$ one has $v_{n+1} = B v_n$, so $\lVert v_n\rVert \leq \lVert B\rVert^n \lVert v_0\rVert$ and $\limsup_n |a_n|^{1/n} \leq \lVert B\rVert$. Hence a sequence with $\limsup_n |a_n|^{1/n} = \infty$, in particular a factorially growing one, satisfies no recurrence of this form for any fixed $\tau$; and if $\tau = 2\cosh\theta > 2$ and $H_n = H_0$ with $a_n$ eventually of one sign, the ratio $a_{n+1}/a_n$ tends to the root $e^{\theta}$ or $e^{-\theta}$ of $x^2 - \tau x + 1$. The factorial growth of the residue-sum period $a_D^{(n)} = \sum_\lambda \dim_q$ ([The Seiberg–Witten period is an algebraic residue sum](#meqou-geometry-and-mass:prop:sw-period-residue-sum)), on which the remaining assertions of the fork consequence rest, is the hypothesis of the fork consequence; under it, the depth-$2$ $\tau$ is only an effective germ for $n \le 4$, and the prolongation kernel is the $q$-difference operator of [The binding generating function's q-difference equation gives a depth-d recurrence](#prop:binding-genfun-qdifference).
$\qquad\blacksquare$
