*Item 1.* On $H_3(q)$, the three irreducible characters take values $\chi(1) = (1, 2, 1)$ at the identity and $\chi(\sigma_i) = (q,\; q - q^{-1},\; -q^{-1})$ at a Coxeter--Hecke generator ($q$ on the one-dimensional $(3)$ module, $-q^{-1}$ on the one-dimensional $(1^3)$ module, and $q - q^{-1}$ on the two-dimensional $(2,1)$ module). Evaluating $\mathrm{tr}_M = y_{(3)}\chi^{(3)} + y_{(2,1)}\chi^{(2,1)} + y_{(1^3)}\chi^{(1^3)}$ at $1$ and $\sigma_i$ yields the linear system
$$
  y_{(3)} + 2y_{(2,1)} + y_{(1^3)} = 1,
  \qquad
  q\,y_{(3)} + (q - q^{-1})\,y_{(2,1)} - q^{-1}\,y_{(1^3)} = z.
$$
Adding $q^{-1}$ times the first equation to the second eliminates $y_{(1^3)}$:
$$
  z + q^{-1} = (q + q^{-1})y_{(3)} + (q - q^{-1} + 2q^{-1})y_{(2,1)} = (q + q^{-1})\bigl(y_{(3)} + y_{(2,1)}\bigr).
$$
Subtracting the second equation from $q$ times the first eliminates $y_{(3)}$:
$$
  q - z = (2q - q + q^{-1})y_{(2,1)} + (q + q^{-1})y_{(1^3)} = (q + q^{-1})\bigl(y_{(2,1)} + y_{(1^3)}\bigr).
$$
Multiplying by $(q + q^{-1})^{-1}$ gives $\mu_+ = y_{(3)} + y_{(2,1)}$ and $\mu_- = y_{(2,1)} + y_{(1^3)}$, whose sum is $y_{(3)} + 2y_{(2,1)} + y_{(1^3)} = 1$.

*Item 2.* On $w_0 = \sigma_0\sigma_1\sigma_0$, the irreducible characters take values $(q^3, 0, -q^{-3})$ (since $\det\rho_{(2,1)}(\sigma_i) = -1$ and $w_0$ acts on $(2,1)$ with trace $0$), giving the third equation $q^3 y_{(3)} - q^{-3} y_{(1^3)} = (q - q^{-1})z^2 + z$ independent of $y_{(2,1)}$. Subtracting the two branching identities of item 1 eliminates $y_{(2,1)}$ in the form $(q + q^{-1})(y_{(3)} - y_{(1^3)}) = 2z - (q - q^{-1})$. Multiplying the $w_0$ equation by $q^4(q + q^{-1})$, substituting $(q + q^{-1})y_{(3)} = (q + q^{-1})y_{(1^3)} + 2z - (q - q^{-1})$, and factoring $(q^6 - 1)q(q + q^{-1}) = (q^2 - 1)(q^2 + 1)(q^4 + q^2 + 1)$ gives $(q^2 - 1)(q^2 + 1)(q^4 + q^2 + 1)y_{(1^3)} = q^2(q^2 - 1)(z - q)(z(q^2 + 1) - q^3)$; cancelling the non-zero factor $q^2 - 1$ yields
$$
  y_{(1^3)}\,(q^2 + 1)(q^4 + q^2 + 1) = q^2(z - q)\bigl(z(q^2 + 1) - q^3\bigr).
$$
When $z(q^2 + 1) = q^3$, the right-hand side vanishes; cancelling $(q^2 + 1)(q^4 + q^2 + 1)$ gives $y_{(1^3)} = 0$, whence $\mu_- = y_{(2,1)}$ by item 1. $\square$
