Both coefficient sequences are a simple numerator over the same product of two $q$-Pochhammer symbols. Passing from $k$ to $k+1$ adds one factor to each Pochhammer symbol and changes the numerator by an explicit monomial, so the ratio $A_{k+1}/A_k$ (or $B_{k+1}/B_k$) is a rational function of $q^k$; clearing denominators gives the recurrences, and the converse is the elementary fact that a first-order recurrence is solved by a product of its ratios.

Throughout, $q$ and $a = q^{\nu}$ are formal parameters in a field $K$; no archimedean structure is used. Write $(x;q)_k = \prod_{j=0}^{k-1}(1 - x q^j)$ for the finite $q$-Pochhammer symbol, with $(x;q)_0 = 1$.

**Step 1 (consecutive ratios in the summation index $k$).** Separating the final factor of the product gives

$$
(q;q)_{k+1} \;=\; (q;q)_k\,\bigl(1 - q^{k+1}\bigr),
\qquad
(a q;q)_{k+1} \;=\; (a q;q)_k\,\bigl(1 - a q^{k+1}\bigr)
$$

for every $k \ge 0$. For the first-kind coefficient $A_k = (-1)^k / \bigl[(q;q)_k\,(a q;q)_k\bigr]$, the numerator shifts by $(-1)^{k+1} = -(-1)^k$; multiplying $A_{k+1}$ by the non-zero denominator factor $\bigl(1 - q^{k+1}\bigr)\bigl(1 - a q^{k+1}\bigr)$ cancels the two new $q$-Pochhammer factors and yields

$$
A_{k+1}\bigl(1 - q^{k+1}\bigr)\bigl(1 - a q^{k+1}\bigr) \;=\; -\,A_k.
\qquad (\star_1)
$$

For the second-kind coefficient $B_k = (-1)^k a^k q^{k^2} / \bigl[(q;q)_k\,(a q;q)_k\bigr]$, the quadratic exponent shifts by $(k+1)^2 = k^2 + 2k + 1$, so the numerator satisfies

$$
(-1)^{k+1} a^{k+1} q^{(k+1)^2}
\;=\; -\,\bigl(a q^{2k+1}\bigr)\,\bigl((-1)^k a^k q^{k^2}\bigr).
$$

Multiplying $B_{k+1}$ by $\bigl(1 - q^{k+1}\bigr)\bigl(1 - a q^{k+1}\bigr)$ again cancels the two new $q$-Pochhammer factors and yields

$$
B_{k+1}\bigl(1 - q^{k+1}\bigr)\bigl(1 - a q^{k+1}\bigr) \;=\; -\,a q^{2k+1}\,B_k.
\qquad (\star_2)
$$

**Step 2 (the converse: integration to a $q$-hypergeometric product).** Assume $D_j := \bigl(1 - q^{j+1}\bigr)\bigl(1 - a q^{j+1}\bigr) \neq 0$ for every $j \ge 0$. Dividing $(\star_1)$ and $(\star_2)$ by $D_k$ writes each relation in the first-order linear form $c_{k+1} = r_k\,c_k$ with

$$
r_k^{(1)} \;=\; \frac{-1}{\bigl(1 - q^{k+1}\bigr)\bigl(1 - a q^{k+1}\bigr)},
\qquad
r_k^{(2)} \;=\; \frac{-\,a q^{2k+1}}{\bigl(1 - q^{k+1}\bigr)\bigl(1 - a q^{k+1}\bigr)}.
$$

By induction on $k$, any sequence satisfying $c_{k+1} = r_k\,c_k$ satisfies $c_k = c_0 \prod_{j=0}^{k-1} r_j$ (the empty product at $k = 0$ giving $c_0$, and the induction step reading $c_{k+1} = r_k c_k = c_0 \prod_{j=0}^{k} r_j$). Applying this with $r_j^{(1)}$ and $r_j^{(2)}$, and noting $A_0 = B_0 = 1$, the sequences $(A_k)$ and $(B_k)$ are the unique normalized solutions of $(\star_1)$ and $(\star_2)$.

Both ratios depend on $k$ only through $q^k$, which is what makes the recurrences first-order $q$-holonomic. The two kinds differ only in the numerator of the ratio: $-1$ for the first kind, and $-a q^{2k+1}$ for the second, the latter coming from the extra weight $a^k q^{k^2}$. $\blacksquare$
