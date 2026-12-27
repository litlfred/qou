A one-dimensional character is a ring map, so it is enough to know it on the generators and multiply. The two one-dimensional characters of $H_3(q)$ send each $\sigma_i$ to an eigenvalue of the Hecke relation $(\sigma_i - q)(\sigma_i + q^{-1}) = 0$: $\chi_{(3)}(\sigma_i) = q$ and $\chi_{(1^3)}(\sigma_i) = -q^{-1}$.

*The confinement word.* $\chi_{(3)}(\sigma_0\sigma_1^{-1}) = q \cdot q^{-1} = 1$ and $\chi_{(1^3)}(\sigma_0\sigma_1^{-1}) = (-q^{-1})(-q) = 1$, so both characters send $\mathcal{B}_3$ to $1$.

*The letters.* Under $\chi_{(3)}$: $\sigma_i \mapsto q$, $\sigma_i - h \mapsto q^{-1}$, $2\sigma_i - h \mapsto q + q^{-1}$. Under $\chi_{(1^3)}$: $\sigma_i \mapsto -q^{-1}$, $\sigma_i - h \mapsto -q$, $2\sigma_i - h \mapsto -(q + q^{-1})$.

*The products.* For the proton, $\chi_{(3)}$ gives $q (q+q^{-1})^2$ and $\chi_{(1^3)}$ gives $(-q^{-1})(q+q^{-1})^2$. For the neutron, $\chi_{(3)}$ gives $q^{-1}(q+q^{-1})^2$ and $\chi_{(1^3)}$ gives $(-q)(q+q^{-1})^2$. Reading off the four values proves the two equalities and the two sign relations, and $q^2 \cdot q^{-1} = q$ gives the ratio.

The Lean theorem `four_term_pair_nucleon` checks each step over any commutative ring, with $q^{-1}$ a second element satisfying $q q^{-1} = 1$.
