All five parts read off coefficients of powers of $\varepsilon$, so no size of $\varepsilon$ and no order on $R$ is needed.

*Part 1.* A quadratic term with two fields of dimension $x$ and $k$ derivatives has dimension $2x + k$, since each derivative counts one. It is free of $\varepsilon$ exactly when $2x + k = 4$, which gives $x = 1$ for $k = 2$ and $x = \tfrac32$ for $k = 1$.

*Part 3.* Multiplication by $\varepsilon^{D-4}$ shifts every coefficient by $D - 4$ places. So the coefficients of $f\,\varepsilon^{D-4}$ below $\varepsilon^n$ are the coefficients of $f$ below $\varepsilon^{n+4-D}$, and one set vanishes exactly when the other does.

*Part 2.* A coupling in $R$ is a constant: its only coefficient sits at $\varepsilon^0$. By part 3 with $n = 2$, the term $c\,\varepsilon^{D-4}$ has order at least two exactly when $6 - D \le 0$ or $c = 0$. Apply this to the difference $c_i - c'_i$. For $D_i \ge 6$ nothing is required. For $D_i \le 4$ the difference must vanish. For $D_i = 5$ it must vanish too, and there $c'_i = 0$ because the second action is cut at four, so $c_i = 0$. This is where the choice of couplings in $R$ matters: a constant cannot compensate the factor $\varepsilon^{D-4}$.

*Part 4.* The product $\varepsilon^{4-D}\,\varepsilon^{D-4}$ is $1$, whose coefficient at $\varepsilon^0$ is non-zero in a non-zero ring. So the term is not of order one, whatever $D$ is. Part 2 therefore fails as soon as a coupling may grow with the wavelength in this way.

*Part 5.* If $f$ has order at least $m$ and $g$ has order at least $n$, a coefficient of $fg$ below $\varepsilon^{m+n}$ is a sum of products in which one factor lies below its own order, so it vanishes. Orders therefore add at least, and induction on the number of factors gives $0 + 2s$.
