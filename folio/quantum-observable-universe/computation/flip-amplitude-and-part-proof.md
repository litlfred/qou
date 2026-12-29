**Item 1.** The strand types enter $T$ only through the numbers $d_{ij}$, and these are of first degree in the types: $d_{ij} = \hbar_\times\bigl(\tfrac{k_i + k_j}{2} - 1\bigr)$ gives $0$, $-\hbar_\times/2$ and $-\hbar_\times$ when two, one and none of the types are $1$. The trace of $T$ is the product of the traced volumes
$$
  \hat V_0 = z(\hbar_\times + d_{12} + d_{13}) + 1 + d_{12}d_{13}, \qquad \hat V_1 = z + d_{23} .
$$
It is a polynomial in the types, and since $k_i^2 = k_i$ it is of degree at most one in each. A part of the flip of strand $3$ that needs both $k_1$ and $k_2$ can come only from the term $k_1k_2k_3$ of this polynomial.

This term has one source. The type of strand $1$ occurs only in $\hat V_0$. In the part of $\hat V_0$ that carries $z$ it occurs in no product with $k_2$ or $k_3$, and $\hat V_1$ supplies only one of $k_2$, $k_3$ at a time. So the product $d_{12}d_{13}$ is needed. It contains $\tfrac{\hbar_\times^2}{4}(k_1k_2 + k_1k_3)$, and $\hat V_1$ contains $\tfrac{\hbar_\times}{2}(k_2 + k_3)$. The term is therefore
$$
  \tfrac{\hbar_\times^2}{4}\cdot\tfrac{\hbar_\times}{2}\,\bigl(k_1k_2\cdot k_3 + k_1k_3\cdot k_2\bigr) \;=\; \tfrac{\hbar_\times^3}{4}\,k_1k_2k_3 .
$$
No $z$ is left, because the only factor used from $\hat V_1$ is $d_{23}$.

The flip amplitude is the trace at the starting types minus the trace at the final types, plus the product $\Delta_0\Delta_1$ of the changes of $\hat V_0$ and $\hat V_1$, because the first-order formula leaves this product out. When strand $3$ goes from type $0$ to type $1$, $\Delta_1 = -\hbar_\times/2$ and $\Delta_0 = -\tfrac{\hbar_\times}{2}(z + d_{12})$. Their product is of first degree in $k_1$ and $k_2$, so it adds nothing to the part that needs both. That part is $-\hbar_\times^3/4$. For the opposite flip the difference of traces changes sign, and the part is $+\hbar_\times^3/4$. The term $k_1k_2k_3$ treats the three strands alike, and for a target on strand $1$ or $2$ the product $\Delta_0\Delta_1$ is again of first degree in the two controls. So the value is the same for every target.

The other coefficients follow from the three amplitudes of [the transfer matrix](#prop:toffoli-transfer-matrix), item 2. The difference of the mixed amplitude and the amplitude for controls $00$ is $-\tfrac{1}{8}\hbar_\times^2(6z - 5\hbar_\times)$, and it is the same for both mixed orders.

**Item 2.** Put $z = q^3/(q^2+1)$ and $\hbar_\times = (q^2-1)/q$ in the three amplitudes. Over the common denominator $8q^3(q^2+1)^2$ the numerators are

- for no control of type $1$: $-4(q^2-1)(q^6+q^4+q^2+2)$;
- for one control of type $1$: $-(q^2-1)(q^8+4q^6+8q^4+4q^2+3)$;
- for two controls of type $1$: $-4(q^2-1)\,q^2(q^6+q^4+2q^2+1)$.

The last factors have only positive coefficients, so they are positive for $q > 0$. The factor $q^2 - 1$ vanishes for $q > 0$ only at $q = 1$. The statement modulo $\hbar_\times^2$ is read off item 1 together with $P(0,0) = -\tfrac{\hbar_\times}{2}(2\hbar_\times^2 - 3\hbar_\times z + z^2 + 1)$.

**Item 3.** At $q = 1$ the parameter $\hbar_\times$ is $0$, so every $d_{ij}$ is $0$ and $\sigma_0^2 = 1$. Then $T = \sigma_0^2\sigma_1 = \sigma_1$ for all types. In the action of item 4 at $q = 1$, equal types are fixed and different types are exchanged, so $\sigma_1$ exchanges strands $2$ and $3$.

**Item 4.** A crossing sends a state to combinations of the same state and the state with two types exchanged. Both have the same number of strands of type $1$. Sums and scalar multiples keep this property, and so do products, since each factor preserves the number. A Toffoli gate sends the state in which only the target has type $0$ to the state in which all strands have type $1$, and a NOT gate sends the state without a $1$ to a state with one. Each raises the number by one, so the entry between these two states is $0$ for every sum of products of crossings, and it is non-zero for a non-zero multiple of the gate. Further strands that are returned unchanged do not alter this difference. $\square$
