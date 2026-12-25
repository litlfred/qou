An element of the completion $\hat M$ is a compatible family
$(x_n)_n$ with $x_n \in M/J^nM$.

*Part (1).* First, a complete and separated module is its own completion.
Choose lifts $m_n \in M$ of a compatible family. They form a Cauchy sequence,
which converges by completeness, so the map $M \to \hat M$ is onto. An element
that maps to zero lies in every $J^nM$, so it is zero by separatedness, and
the map is one-to-one. Next, the completion of $\varphi$ acts level by level,
by the maps $F/J^nF \to M/J^nM$. When each level is a bijection, it has an
inverse at each level. These inverses carry a compatible family to a
compatible family, because each level is one-to-one and the transition maps
commute with $\varphi$. So $\hat F \to \hat M \cong M$ is a bijection.

*Part (2).* Being onto modulo $J$ passes up the filtration. An element of
$J^nM$ is a sum of terms $r y$ with $r \in J^n$. Writing
$y = \varphi(x) + j$ with $j \in JM$ gives $r y = \varphi(r x) + r j$ with
$r j \in J^{n+1}M$. Starting from $x_0 = 0$, correct step by step: if
$m - \varphi(x_n) \in J^nM$, choose $\delta_n \in J^nF$ with
$m - \varphi(x_n + \delta_n) \in J^{n+1}M$. The $x_n$ form a Cauchy sequence,
and its class in $\hat F$ maps to the class of $m$ at every level.

*Part (3).* By induction on $n$, $\varphi$ is bijective modulo $h^n$. Onto:
correct by $h^n$ times a lift, as in (2). One-to-one: suppose
$\varphi(x) = h^{n+1} m$. By induction $x = h^n y$. Then
$h^n\bigl(\varphi(y) - h m\bigr) = 0$, and $h$ is a non-zero-divisor on $M$,
so $\varphi(y) = h m$. Being one-to-one modulo $h$ then gives $y \in hF$, so
$x \in h^{n+1}F$. Now apply (1).
