*(a)* By the [degree bound](#prop:tetrahedron-index-degree) the $(a,b)$ term of $J(m,e)$ starts at $t$-degree
$$
  D_m(e,a,b) = -b + d(b-m,e-a) + d(b,2a-e-b) + d(b+m,-a)
$$
or later. Each $d$ is one quadratic on each of three cones. On each of the $27$ products of cones one checks
$$
  12\,D_m(e,a,b) + 36 \ge a^2 + b^2 + e^2 \qquad (m = 0, 1, 2).
$$
The identity $D_{-m}(e,a,b) = D_m(-e,\,a-e,\,b)$ gives the same bound for $m = -1, -2$ with $(a-e)^2$ in place of $a^2$. So $J(m,e)$ is a finite sum in each degree. A term of $N_{m,s}$ at degree $n$ has $e^2 \le 12(n - se) + 36$ and $|s| \le 2$, so $e$ is bounded too. With $s^2 \le 4$ this inequality becomes $(e + 6s)^2 \le 12n + 36 + 36s^2 \le 12n + 180$, which is impossible for $n < -15$.

*(b)* By (a) and the inequality above, only finitely many triples $(e,a,b)$ reach the degrees needed here. The search is over an explicit box. For $N_{0,0}$ up to $t^0$ only $(0,0,0)$ remains. For $N_{1,1}$ up to $t^2$ seven triples remain, for $N_{2,2}$ up to $t^0$ four, for $N_{-1,1}$ up to $t^0$ six, and for $N_{-2,2}$ up to $t^{-10}$ three. Adding their contributions gives
$$
\begin{aligned}
  N_{0,0} &= 1 + O(t), & N_{1,1} &= 1 + O(t^3), & N_{2,2} &= t^{-2} - 3 + O(t), \\
  N_{-1,1} &= -t^{-2} + 3 + O(t), & N_{-2,2} &= t^{-12} - 2t^{-10} + O(t^{-9}) .
\end{aligned}
$$
The rational functions begin
$$
\begin{aligned}
  R_{12} &= 2 + O(q), & R_{22} &= -1 + q + O(q^2), & R_{32} &= -q^4 + O(q^6), \\
  L_{31} &= -1 + O(q), & q\,L_{32} &= 1 - q + O(q^2), & L_{33} &= -q + O(q^3) .
\end{aligned}
$$
In the first combination the constant term is
$$
  1\cdot 2 \;-\; [t^2]\bigl(N_{1,1}R_{22}\bigr) + [t^8]\bigl(N_{2,2}R_{32}\bigr) = 2 - 1 + 3 = 4 .
$$
In the second it is
$$
  -1 \;-\; [t^0]\bigl(q\,L_{32}\,N_{-1,1}\bigr) + [t^{-8}]\bigl(L_{33}\,N_{-2,2}\bigr) = -1 - (3 + 1) + 2 = -3 .
$$
In the last coefficient $L_{33}$ has no terms in $q^0$ and $q^2$, so only $(-q)\cdot(-2t^{-10})$ contributes. $\square$
