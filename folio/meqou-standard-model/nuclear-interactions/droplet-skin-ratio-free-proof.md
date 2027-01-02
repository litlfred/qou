Two springs in series share an extension in inverse proportion to their stiffness. The volume and the surface share the asymmetry in the same way, and completing the square shows it.

*Item 1.* Multiply the cost by $A = n^3$, which gives $a_{\mathrm v}x^2 + n a_{\mathrm s}y^2$. Expanding both sides confirms
$$
  (a_{\mathrm v} + n a_{\mathrm s})(a_{\mathrm v}x^2 + n a_{\mathrm s}y^2)
  = n a_{\mathrm v}a_{\mathrm s}(x+y)^2 + (a_{\mathrm v}x - n a_{\mathrm s}y)^2 .
$$
The first term on the right depends only on $D = x + y$. The second is a square, so it is at least $0$, and it is $0$ exactly when $a_{\mathrm v}x = n a_{\mathrm s}y$. Such a split exists for every $D$, namely $x = n a_{\mathrm s}D/(a_{\mathrm v} + n a_{\mathrm s})$. Hence
$$
  A\,E_{\min} = \frac{n a_{\mathrm v}a_{\mathrm s}D^2}{a_{\mathrm v} + n a_{\mathrm s}}
  = \frac{a_{\mathrm v}D^2}{1 + \kappa/n},
$$
on dividing above and below by $n a_{\mathrm s}$. Since $1/n = A^{-1/3}$, this is the stated form.

*Item 2.* If $\kappa > 0$ and $a_{\mathrm s} > 0$, then $\kappa a_{\mathrm s} > 0$ is an admissible volume coefficient with ratio $\kappa$. For the last claim write the least cost as $(\kappa + n)\,A E_{\min} = n a_{\mathrm v}D^2$. The right side does not involve $\kappa$ and is positive when $D \ne 0$. So when $\kappa$ grows, the factor $\kappa + n$ grows and $E_{\min}$ must fall.
