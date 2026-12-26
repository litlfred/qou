Replace the term $I(I+1) - Y^2/4$ of the first-order decuplet mass formula by four polynomials $d^c_\Delta, d^c_{\Sigma^*}, d^c_{\Xi^*}, d^c_\Omega$ in $q$, cleared by $q^2(q+1)^2$:
$d^c_\Delta = q^6 + 2q^5 + 3q^4 + 2q^3 + 3q^2 + 2q + 1$, $d^c_{\Sigma^*} = q(q^2+1)(q+1)^2$, $d^c_{\Xi^*} = q^2(q^2+1)$ and $d^c_\Omega = -q^2(q+1)^2$. Take the cleared mass $q^2(q+1)^2(M_0 + aY) + c\,d^c$ at $Y = 1, 0, -1, -2$. Over every commutative ring, `qCasimir_decuplet_second_differences_and_ratio` proves:

1. At $q = 1$ the four polynomials take the values $14, 8, 2, -4$, which are $4$ times the classical values $I(I+1) - Y^2/4 = \tfrac72, 2, \tfrac12, -1$.
2. The lower second difference is $M_{\Xi^*} - 2M_{\Sigma^*} + M_\Delta = c\,(q-1)^2(q^2+q+1)^2$.
3. The upper second difference is $M_\Omega - 2M_{\Xi^*} + M_{\Sigma^*} = c\,q\,(q-1)^2(q^2+q+1)$.
4. So $(q^2+q+1)\,(M_\Omega - 2M_{\Xi^*} + M_{\Sigma^*}) = q\,(M_{\Xi^*} - 2M_{\Sigma^*} + M_\Delta)$, whatever $M_0$, $a$ and $c$ are.

Both second differences vanish at $q = 1$, as [the equal-spacing remark](#rem:decuplet-equal-spacing) requires, and away from $q = 1$, where the common factor in the module's closed forms is nonzero, the deformation makes them unequal with a ratio fixed by $q$ alone. The same module proves the first-order octet cancellation and equal spacing in the cleared form (`firstOrder_baryon_gmo_and_decuplet_equal_spacing`).

> **Scope.** The four polynomials are defined in the Lean module as cleared quantum Casimir values; their derivation from the Casimir of $U_q(\mathfrak{sl}_3)$ is not part of the Lean. The mass ansatz $q^2(q+1)^2(M_0 + aY) + c\,d^c$ is an input. [The second-order proposition](#prop:octet-mass-formula-second-order) shows that the general quadratic decuplet ansatz keeps the two second differences equal, so the unequal ratio here comes from the chosen polynomials, not from the $(I, Y)$ ansatz. No measured mass enters.
