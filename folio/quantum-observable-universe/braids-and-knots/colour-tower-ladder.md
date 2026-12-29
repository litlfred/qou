Let $J_0, J_1, J_2, \dots$ satisfy a three-term recurrence $J_{k+2} = A_k J_{k+1} - B_k J_k$ with $J_k \neq 0$. The ratios $r_k = J_{k+1}/J_k$ then obey the continued-fraction step

$$
r_{k+1} = A_k - \frac{B_k}{r_k}.
$$

This is the recursion for the input resistance of a ladder network, whose Lean is described in Chapter 8 (ladders and reactance) of the companion volume on electrical networks. One rung adds a series resistance $s$ and a shunt resistance $p$ to ground, and the input resistance changes as $R \mapsto s + pR/(p+R)$. The rung is a single star–mesh (Kron) elimination of its internal vertex, the step that also underlies the Kennelly transform. In the variable $r = p + R$ the rung is the Möbius map $r \mapsto (s + 2p) - p^2/r$, so $A = s + 2p$ and $B = p^2$.

The Jones–Wenzl traces give the basic example. The quantum dimensions $\Delta_k = [k+1]$ satisfy $[k+2] = [2]\,[k+1] - [k]$, the recurrence of the Wenzl projector recursion. Their ladder has $p = 1$ and $s = [2] - 2 = (q-1)^2/q \ge 0$ for $q > 0$. It is therefore a passive network, and $q$ is a fixed point of its step, the limit of $[k+1]/[k]$ for $q > 1$.

Coloured Jones values of a link satisfy a linear recurrence in the colour $k$ (they are $q$-holonomic). Whenever that recurrence has order two, the ratio along the colour tower is the input resistance of a ladder whose rungs are read off from the recurrence coefficients. Three-term recurrences of this kind are those of orthogonal polynomials. The constant-coefficient case above is the Chebyshev member $[k+1] = U_k([2]/2)$ of the $q$-Askey scheme.
