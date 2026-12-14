The two formulas of the statement, the Weitzenböck formula with its curvature endomorphism and the scalar curvature $r$, are taken from Mesland and Rennie \cite{mesland-rennie2024}. Everything after that is algebra in $q$ and $q^{-1}$, and it explains why the trace survives the deformation while the scalar form does not.

**Why the trace is classical.** The two diagonal entries of $c(R^{S})$ are $q^2$ and $q^{-2}$, each divided by their sum $s = q^2 + q^{-2}$. So they add up to $s/s = 1$ whatever $q$ is. The deformation moves weight from one spinor component to the other, $q^2/s$ grows and $q^{-2}/s$ shrinks as $q$ grows, but it does not change the total. On the round sphere both entries are $\tfrac12 = \tfrac14 r$, and their sum is the same $1$.

**Why the curvature term is not scalar.** A diagonal matrix is a multiple of the identity exactly when its two entries agree. Here $q^2/s = q^{-2}/s$ means $q^2 = q^{-2}$, that is $q^4 = 1$. For a positive real $q$ this happens only at $q = 1$. So for every other $q$ no scalar, $\tfrac14 r$ or any other, can stand in for $c(R^{S})$: the two spinor components feel different curvature.

**The defect from $\tfrac14 r$.** To compare the entry $q^2/s$ with $\tfrac14 r$, clear the denominators $q^7$ and $s$. Writing $r = (q + q^{-1})(q^6 + q^{-6})/s$, the product $q^7 s\,(r - 4q^2/s)$ is $q^7 (q + q^{-1})(q^6 + q^{-6}) - 4q^9$. Expanding the first product gives $q^{14} + q^{12} + q^2 + 1$, so the whole is the polynomial $P(q) = q^{14} + q^{12} - 4q^9 + q^2 + 1$. It is not the zero polynomial, its value at $q = 2$ is not zero, and its coefficients add up to $0$, so $P(1) = 0$: at $q = 1$ the entry and $\tfrac14 r$ agree.

**The classical limit.** At $q = 1$ both entries are $\tfrac12$ and $r = 2 \cdot 2/2 = 2$, so $c(R^{S}) = \tfrac12\,\mathrm{Id} = \tfrac14 r\,\mathrm{Id}$, the curvature term of the Lichnerowicz formula on the round sphere.

The Lean theorem `QOU.PodlesSpinorCurvature.podles_spinor_curvature_trace` proves the algebraic claims, items 1 to 4 of the statement, over any commutative ring, with $q^{-1}$ and $s^{-1}$ carried as named inverses rather than fractions. $\square$
