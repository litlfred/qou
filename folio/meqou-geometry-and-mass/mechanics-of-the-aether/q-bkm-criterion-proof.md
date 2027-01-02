In finite dimension a solution can only stop by becoming unbounded. The vorticity integral controls the growth of the energy, so if it is finite the solution stays bounded and can be continued.

*If $v$ extends,* then $t \mapsto \lVert Dv(t) \rVert$ is continuous on the compact interval $[0, T]$, so its integral is finite.

*If the integral $I$ is finite,* take the inner product of the equation with $v$. The term $-\nu \langle Lv, v\rangle$ is at most zero, and $\langle \beta(Dv, v), v\rangle \le \lVert\beta\rVert\, \lVert Dv\rVert\, \lVert v\rVert^2$. Hence
$$
  \frac{d}{dt} \lVert v \rVert^2 \le 2 \lVert\beta\rVert\, \lVert Dv \rVert\, \lVert v \rVert^2 .
$$
This inequality is linear in $\lVert v\rVert^2$, with a coefficient whose integral is at most $2\lVert\beta\rVert I$. Gronwall's inequality gives $\lVert v(t)\rVert^2 \le e^{2\lVert\beta\rVert I}\,\lVert v(0)\rVert^2$ on $[0, T)$. So $v$ stays in a fixed ball.

The right side of the equation is a polynomial in $v$, so it is smooth and bounded on that ball. By the local existence theorem there is a time $\delta \in (0, T]$ such that a solution starting anywhere in the ball exists for at least the time $\delta$. Start at $T - \delta/2$ from the value of $v$. By uniqueness the new solution agrees with $v$ before $T$, and it exists beyond $T$. $\square$
