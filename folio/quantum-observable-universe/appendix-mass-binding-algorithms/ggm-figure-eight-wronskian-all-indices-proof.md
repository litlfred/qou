The proof has two layers. The first is a fact about any recurrence $y_{m+1} - a_m y_m + y_{m-1} = 0$ over a commutative ring: two solutions have a constant Casoratian, and every two-index Casoratian is a fixed polynomial in the coefficients times the one at $m = 0$. The second is a set of identities between the terms $t_{m,n}(s)$, which show that $G^{0}$ and $G^{1}$ solve the recurrence and fix the value $2$ of their Casoratian. Nothing is divided except by the units $1 - s^{j}$.

*Convergence and telescoping.* Since $\binom{n+1}{2} + mn \ge n - (2m^2 + 1)$, every term $t_{m,n}(q)$, and every product of it with a power series, is $q^{\,n - (2m^2+1)}$ times a power series. So each power of $q$ receives contributions from finitely many $n$, and the sums are coefficientwise finite. For such sequences one may shift the summation index: if $E_0 = 0$ and $E_{n+1} = c\, g_n$ for all $n$, then $\sum_n E_n = c \sum_n g_n$. Every recurrence below comes from this one move.

*The terms.* Two identities between the terms hold for any unit $s$ for which every $1 - s^{j}$ is a unit. Raising the index multiplies by $s^n$: $t_{m+1,n} = t_{m,n}\, s^{n}$. And moving one step in $n$ gives
$$
  t_{m-1,n+1}\,(1 - s^{n+1})^{2} = -\,s^{m}\, t_{m,n},
$$
because the exponent grows by $(n+1) + (m-1)(n+1) - mn = m$ while $(s;s)_{n+1}^2 = (s;s)_n^2 (1 - s^{n+1})^2$ and the sign flips.

*Part 1 for $G^{0}$ at $s = q$.* By the first identity, $t_{m+1,n} - 2t_{m,n} + t_{m-1,n} = t_{m-1,n}(s^{2n} - 2s^{n} + 1) = t_{m-1,n}(1 - s^{n})^{2} =: E_n$. Here $E_0 = 0$, and by the second identity $E_{n+1} = -s^{m} t_{m,n}$. Telescoping gives $G^{0}_{m+1} - 2G^{0}_{m} + G^{0}_{m-1} = -s^{m} G^{0}_{m}$, which is the recurrence.

*Part 1 for $G^{1}$.* Write $G^{1}_{m} = (2m + e)\, G^{0}_{m} + L_m$ with $L_m = \sum_n t_{m,n} \cdot 2H_n$. The same telescoping, with
$$
  E_n = t_{m-1,n}\,(1 - s^{n})\bigl((1 - s^{n})\, 2H_n - 2(1 + s^{n})\bigr),
$$
gives $L_{m+1} - (2 - s^{m}) L_m + L_{m-1} + 2(G^{0}_{m+1} - G^{0}_{m-1}) = 0$. Indeed $E_0 = 0$; since $H_{n+1} = H_n + (1 + s^{n+1})/(1 - s^{n+1})$, the bracket at $n + 1$ is $(1 - s^{n+1})\,2H_n$, so $E_{n+1} = t_{m-1,n+1}(1 - s^{n+1})^2\, 2H_n = -s^{m}\, t_{m,n}\, 2H_n$; and the $n$-th term of $L_{m+1} - 2L_m + L_{m-1} + 2(G^{0}_{m+1} - G^{0}_{m-1})$ is $t_{m-1,n}\bigl((1 - s^{n})^{2}\, 2H_n + 2(s^{2n} - 1)\bigr) = E_n$. Adding $(2m + e)$ times the recurrence for $G^{0}$ to this, the terms $2G^{0}_{m+1}$ and $-2G^{0}_{m-1}$ are exactly what the coefficients $2(m+1) + e$ and $2(m-1) + e$ contribute beyond $2m + e$, and the recurrence for $G^{1}$ follows. The constant $e$ enters only through the solution $e\,G^{0}$, which is why it is arbitrary.

*Part 4, the symmetry.* Since $s^{-j}$ is a unit, $1/(1 - s^{-j}) = -s^{j}/(1 - s^{j})$. Taking the product over $j \le n$ gives $1/(s^{-1}; s^{-1})_n = (-1)^n s^{n(n+1)/2}/(s;s)_n$, and squaring it,
$$
  t_{m,n}(s^{-1}) = \frac{(-1)^n s^{-n(n+1)/2 - mn}\, s^{\,n(n+1)}}{(s;s)_n^{2}} = t_{-m,n}(s).
$$
Similarly $(1 + s^{-j})/(1 - s^{-j}) = -(1 + s^{j})/(1 - s^{j})$, so $H_n(s^{-1}) = -H_n(s)$. Summing, $G^{0}_{m}(q^{-1}) = G^{0}_{-m}(q)$, and
$$
  G^{1}_{m}(q^{-1}; -e) = \sum_n t_{-m,n}(q)\bigl(2m - e - 2H_n(q)\bigr) = -\,G^{1}_{-m}(q; e).
$$
The rows of $W_m(q^{-1}; -e)$ are therefore $\bigl(G^{0}_{-m}, -G^{1}_{-m}\bigr)$ and $\bigl(G^{0}_{-m-1}, -G^{1}_{-m-1}\bigr)$ at $q$: the two rows of $W_{-m-1}(q; e)$ in the opposite order, with the second column negated. This is the matrix law. The recurrence at $q^{-1}$ in part 1 is the recurrence at $q$ for the index $-m$, read through these identities, since $2 - q^{-m} = 2 - (q^{-1})^{m}$.

*Part 2.* For any recurrence $y_{m+1} - a_m y_m + y_{m-1} = 0$ and two solutions $y, z$, the Casoratian $y_m z_{m+1} - z_m y_{m+1}$ is constant in $m$: subtracting $y_{m+1}$ times the equation for $z$ from $z_{m+1}$ times the equation for $y$ at index $m+1$ gives $y_{m+1} z_{m+2} - z_{m+1} y_{m+2} = y_m z_{m+1} - z_m y_{m+1}$, and the same works downwards. So it suffices to compute at $m = 0$, where $G^{0}_{0}, G^{0}_{1}, G^{1}_{0}, G^{1}_{1}$ are power series. For $m \ge 0$ these are the series of Proposition \ref{prop:figure-eight-stokes-leading}, up to the choice of $e$: the term-by-term sums agree coefficientwise. Write $D_m = G^{0}_{m} G^{1}_{m+1} - G^{1}_{m} G^{0}_{m+1}$ for $m \ge 0$. Expanding $G^{1} = (2m + e) G^{0} + L$, the $e$-terms cancel and
$$
  D_m = 2\, G^{0}_{m} G^{0}_{m+1} + G^{0}_{m} L_{m+1} - L_m G^{0}_{m+1}.
$$
For $n \ge 1$ the term $t_{m,n}(q)$ has order $\binom{n+1}{2} + mn \ge m + 1$, so $G^{0}_{m} \equiv 1$ and $L_m \equiv 0$ modulo $q^{m+1}$, and hence $D_m \equiv 2$ modulo $q^{m+1}$. Since $D_m = D_0$ for every $m$, the series $D_0 - 2$ is divisible by every power of $q$, so it is $0$. This gives part 2 at $s = q$. At $s = q^{-1}$, part 4 turns the Casoratian at $m$ into the one at $q$ for the index $-m-1$, so it is again $2$. Finally, for a $2 \times 2$ matrix $W$ with determinant $d$ one has $W J W^{\mathsf T} = d\, J$, which is the matrix form.

*Part 3.* A solution of a three-term recurrence is determined by two consecutive values, because both $y_{m+1}$ and $y_{m-1}$ are given polynomially by the other two. So with $u, v$ the solutions starting $(1, 0)$ and $(0, 1)$, every solution is $y_m = u_m y_0 + v_m y_1$. Expanding bilinearly,
$$
  y_m z_\ell - z_m y_\ell = \bigl(u_m v_\ell - v_m u_\ell\bigr)\,\bigl(y_0 z_1 - z_0 y_1\bigr).
$$
Take $u, v$ over $\mathbb{Z}[T^{\pm 1}]$ with coefficients $a_k = 2 - T^{k}$. The ring map $T \mapsto s$ carries them to solutions of the recurrence at $s$ with the same starting values, hence to the corresponding $u, v$ there. Applying the identity with $y = G^{0}$, $z = G^{1}$ and the Casoratian $2$ from part 2 gives the entries $2(P_{m,\ell})_{ij}(s)$, with the same $P_{m,\ell}$ for $s = q$ and $s = q^{-1}$, for every $R$ and every $e$. The determinant of $P_{m,\ell}$ is $1$ because $P_{m,\ell} = A J B^{\mathsf T}$, where $A$ and $B$ have rows $(u_m, v_m), (u_{m+1}, v_{m+1})$ and $(u_\ell, v_\ell), (u_{\ell+1}, v_{\ell+1})$. Both $\det A$ and $\det B$ are Casoratians of $u$ and $v$, hence equal $u_0 v_1 - v_0 u_1 = 1$, and $\det J = 1$.

*Part 5.* Write $z$, $G^{0}$ and $G^{1}$ each as $u_m(\cdot)_0 + v_m(\cdot)_1$. The right-hand side then becomes $u_m z_0 + v_m z_1$ times $G^{0}_{0} G^{1}_{1} - G^{1}_{0} G^{0}_{1}$, which is $2$ by part 2.
