**Proof.** The catalogue is a statement about one explicit rational function, so its proof is a power-series division; what deserves explanation is why the leading coefficients vanish and why the first three orders do not depend on the ordering frame.

*The division.* Put $q = 1 + w$. The numerator $N(1+w)$ and the denominator $D(1+w) = 4(1+w)^8\bigl((1+w)^2 + (1+w) + 1\bigr)$ are polynomials in $w$ with integer coefficients, and $D(1) = 4 \cdot 3 = 12 \ne 0$. So $N/D$ is a power series in $w$, and its coefficients are found order by order from $c_k = \bigl(N_k - \sum_{j<k} c_j D_{k-j}\bigr)/D_0$, where $N_k$, $D_k$ are the coefficients of $w^k$. Carried out in exact rational arithmetic to $k = 7$, this gives the eight values in the table, and the same division applied to the grouped-frame closed form gives the second list.

*Why $c_0 = 0$.* The coefficients of $N$ sum to zero, so $N(1) = 0$ and $c_0 = N(1)/D(1) = 0$. This matches the vanishing at the classical point of the conjectured per-block closed forms, each of which carries the factor $q^2 - 1$ ([per-block closed forms](#conj:qbeta-per-block-chi-closed-forms)); the computation here does not depend on them. The next coefficient is $c_1 = N'(1)/D(1) = -10/12 = -5/6$.

*Why orders $0$, $1$ and $2$ are frame-independent.* The two frames differ only in the two-dimensional block: by the per-block closed forms, $\chi^{\mathrm{bor}}_{(2,1)} = -P(q)\,q^{-6}\,\chi^{\mathrm{grp}}_{(2,1)}$, and the weights do not depend on the frame. The difference of the two surrogates is therefore a weight times

$$
  \chi^{\mathrm{bor}}_{(2,1)} - \chi^{\mathrm{grp}}_{(2,1)} \;=\; \chi^{\mathrm{grp}}_{(2,1)} \cdot \bigl(-P(q)\,q^{-6} - 1\bigr).
$$

The first factor carries $q^2 - 1$, so it is $O(w)$. In the second, $P(1) = -1$ makes the value at $q = 1$ zero, and its derivative there is $-\bigl(P'(1) - 6P(1)\bigr) = -(-6 + 6) = 0$, so it is $O(w^2)$. The product is $O(w^3)$, and the two expansions agree through $w^2$. From order $3$ on they differ, as the table shows. $\square$
