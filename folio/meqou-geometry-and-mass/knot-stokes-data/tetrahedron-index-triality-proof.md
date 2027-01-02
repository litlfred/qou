Work with
$$
  F(m,e) = t^{em} I(m,e) = \sum_n T_n(m,e), \qquad
  T_n(m,e) = (-1)^n\,\frac{q^{\,n(n+1)/2 - nm}}{(q)_n (q)_{n+e}},
$$
where $T_n = 0$ unless $n \ge 0$ and $n + e \ge 0$. The exponent is quadratic in $n$, so each power of $q$ receives finitely many terms.

*(a)* In terms of $F$ the two recursions are
$$
  F(m,e) = F(m+1,e) + q^{-m} F(m,e+1), \qquad F(m,e) = q^{e} F(m-1,e) + F(m,e-1).
$$
The second holds term by term, because $1/(q)_{k} = q^{k}/(q)_{k} + 1/(q)_{k-1}$ for $k = n + e \ge 0$, with $1/(q)_{-1} = 0$. For the first, put
$$
  g_n = (-1)^{n+1}\,\frac{q^{\,n(n+1)/2 - nm - n}}{(q)_{n-1} (q)_{n+e}} \quad (n \ge 1,\ n + e \ge 0), \qquad g_n = 0 \text{ otherwise.}
$$
Then $T_n(m+1,e) - T_n(m,e) = -g_n$ and $q^{-m} T_n(m,e+1) = g_{n+1}$. So
$$
  T_n(m+1,e) + q^{-m} T_n(m,e+1) - T_n(m,e) = g_{n+1} - g_n .
$$
The exponent of $g_n$ is quadratic in $n$, so $g_n$ tends to $0$ in each degree. Since also $g_0 = 0$, the sum over $n$ telescopes to $0$.

*(b)* Combine the first recursion at $(-1,e)$ with the second at $(0,e)$ and at $(0,e+1)$. This eliminates $f(-1,\cdot)$ and gives
$$
  f(0,e+1) = (2 - q^{e}) f(0,e) - f(0,e-1).
$$
So $f(0,0) = f(0,1) = 0$ implies $f(0,e) = 0$ for all $e$, upwards and downwards. The first recursion then expresses $f(m+1,\cdot)$ through $f(m,\cdot)$, and the second expresses $q^{e} f(m-1,e)$ through $f(m,\cdot)$. So $f(m,\cdot) = 0$ for all $m$.

*(c)* For a family $f$ put
$$
  (Sf)(m,e) = (-1)^e\, q^{\,e(e-1)/2 + em}\, f(e, -e-m).
$$
If $f$ satisfies both recursions, so does $Sf$. For the first recursion of $Sf$ at $(m,e)$ one needs
$$
  f(e,-e-m) = q^{e} f(e,-e-m-1) - q^{e} f(e+1,-e-m-1),
$$
which is the first recursion of $f$ at $(e, -e-m-1)$. In the same way the second recursion of $Sf$ follows from the second recursion of $f$.

One compares $SF$ and $F$ at the two base points. First, $(SF)(0,0) = F(0,0)$. Next, $(SF)(0,1) = -F(1,-1)$. The first recursion at $(0,0)$ reads $F(0,0) = F(1,0) + F(0,1)$, and the second at $(1,0)$ reads $F(1,0) = F(0,0) + F(1,-1)$. So $F(1,-1) = -F(0,1)$ and $(SF)(0,1) = F(0,1)$. By (b), applied to $SF - F$, one gets $SF = F$.

Finally $I(m,e) = t^{-em} F(m,e)$ and $F(e,-e-m) = t^{-e(e+m)} I(e,-e-m)$. The powers of $t$ add up to $-em + e(e-1) + 2em - e(e+m) = -e$, which is (c). $\square$
