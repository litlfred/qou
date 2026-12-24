Let $q$ and $a = q^{\nu}$ be formal parameters in a field $K$, and write $(x;q)_k = \prod_{j=0}^{k-1}(1 - x q^j)$ for the finite $q$-Pochhammer symbol. Up to a $k$-independent prefactor, Jackson's first- and second-kind $q$-Bessel functions $J_\nu^{(1)}(x;q)$ and $J_\nu^{(2)}(x;q)$ \cite{jackson1905} have power-series coefficients

$$
A_k \;=\; \frac{(-1)^k}{(q;q)_k\,(a q;q)_k},
\qquad
B_k \;=\; \frac{(-1)^k\,a^k q^{k^2}}{(q;q)_k\,(a q;q)_k},
\qquad k \ge 0.
$$

Whenever $(1 - q^{k+1})(1 - a q^{k+1}) \neq 0$, these sequences satisfy the exact first-order $q$-holonomic recurrences in the summation index $k$ (at fixed order parameter $a = q^\nu$):

$$
A_{k+1}\bigl(1 - q^{k+1}\bigr)\bigl(1 - a q^{k+1}\bigr) \;=\; -\,A_k,
\qquad
B_{k+1}\bigl(1 - q^{k+1}\bigr)\bigl(1 - a q^{k+1}\bigr) \;=\; -\,a q^{2k+1}\,B_k.
$$

Conversely, if $(1 - q^{j+1})(1 - a q^{j+1}) \neq 0$ for all $j \ge 0$, every sequence $(c_k)_{k \ge 0}$ in $K$ satisfying either recurrence is uniquely determined from $c_0$ by the corresponding $q$-hypergeometric product $c_k = c_0 \prod_{j=0}^{k-1} r_j$, with $r_j^{(1)} = -1/\bigl[(1 - q^{j+1})(1 - a q^{j+1})\bigr]$ and $r_j^{(2)} = -a q^{2j+1}/\bigl[(1 - q^{j+1})(1 - a q^{j+1})\bigr]$. These $\mathrm{SU}_q(1,1)$-adapted fibre-level identities fix the radial coefficient algebra in the formal variable $q$ without fixing an archimedean binding scale.
