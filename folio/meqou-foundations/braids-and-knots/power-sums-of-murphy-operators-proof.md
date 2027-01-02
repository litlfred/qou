*In the annulus.* Let $\mathcal{A}$ be the commutative algebra of the annulus with an arc, $a$ the turn, and $l, r \colon \mathcal{C} \to \mathcal{A}$ the homomorphisms that put an element below or above the radial arc. In the proof on the basis of Hadji and Morton there are elements $y_n \in \mathcal{A}$, $y_0 = 1$, with
$$
  l(h_n) = y_n - s^{-1} a\,y_{n-1} , \qquad r(h_n) = y_n - s\,a\,y_{n-1} .
$$
Let $H(t) = \sum_{n \ge 0} h_n t^n$, $P(t) = \sum_{m \ge 1} P_m t^m$ and $Y(t) = \sum_{n \ge 0} y_n t^n$. Then $l(H) = (1 - s^{-1} a t)\,Y$ and $r(H) = (1 - s a t)\,Y$. Newton's identities say that $t H'(t) = P(t) H(t)$. The logarithmic derivative $f \mapsto t f'/f$ turns products of power series with constant term $1$ into sums. So
$$
  l(P) = \frac{t Y'}{Y} - \frac{s^{-1} a t}{1 - s^{-1} a t} , \qquad r(P) = \frac{t Y'}{Y} - \frac{s\,a t}{1 - s\,a t} ,
$$
and comparing the coefficients of $t^m$ we get
$$
  l(P_m) - r(P_m) = (s^m - s^{-m})\,a^m . \tag{1}
$$

*From the annulus to the strands.* Fix $j$ with $1 \le j \le n$. We put the annulus around the strands $1, \dots, j-1$, which go through the hole, and let the arc be a part of strand $j$: above the annulus strand $j$ is outside, and below it is inside, next to the other $j - 1$ strands. This defines a linear map from $\mathcal{A}$ to the skein of $n$ strands. Below the arc, $l(x)$ goes around the strands $1, \dots, j$. Above the arc, $r(x)$ goes around the strands $1, \dots, j-1$ only. So the two sides of (1) give
$$
  \psi_j(P_m) - \psi_{j-1}(P_m) = (s^m - s^{-m})\,v^{-m}\,T(j)^m ,
$$
where the remaining strands are added without a change. On the right, $a^m$ lets strand $j$ go $m$ times around the strands before it. In comparison with $T(j)^m$ each turn has one more curl, which gives the factor $v^{-1}$.

We add these equations for $j = 1, \dots, n$. The sum on the left is $\psi_n(P_m) - \psi_0(P_m)$, and $\psi_0(P_m)$ is $P_m$ beside the strands.
