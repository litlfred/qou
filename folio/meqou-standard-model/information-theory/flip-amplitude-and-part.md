Three strands carry types $k_1, k_2, k_3 \in \{0, 1\}$, with $1$ for a :refterm[proton]{#categorical-proton} and $0$ for a :refterm[neutron]{#categorical-neutron}. Let $T$ be the braid element of the [three-strand transfer operator](#prop:toffoli-transfer-matrix), with $\hbar_\times = q - q^{-1}$ and Markov parameter $z$. Write $P(k_1, k_2)$ for the target-flip amplitude from neutron to proton on strand $3$, with controls $k_1$ and $k_2$.

1. **(The part that needs both controls.)** For all $z$ and $\hbar_\times$,
$$
  P(k_1, k_2) \;=\; P(0,0) \;-\; \tfrac{\hbar_\times^2}{8}\bigl(6z - 5\hbar_\times\bigr)(k_1 + k_2) \;-\; \tfrac{\hbar_\times^3}{4}\,k_1 k_2 .
$$
So the part of the flip that needs two protons at once is $-\hbar_\times^3/4$, and it does not depend on $z$. For the flip from proton to neutron it is $+\hbar_\times^3/4$. Both values are the same when the target is strand $1$ or strand $2$.

2. **(The controls do not switch the flip.)** At $z = q^3/(q^2+1)$, for every $q > 0$ with $q \neq 1$, all four amplitudes $P(k_1, k_2)$ are non-zero. In particular
$$
  P(0,0) \;=\; -\,\frac{(q^2 - 1)(q^6 + q^4 + q^2 + 2)}{2q^3(q^2+1)^2} .
$$
Modulo $\hbar_\times^2$ the four amplitudes agree: each is $-\tfrac{\hbar_\times}{2}(z^2 + 1)$.

3. **(The value $q = 1$.)** At $q = 1$, for all eight choices of types, $T = \sigma_1$, the exchange of strands $2$ and $3$.

4. **(No braid of types is a Toffoli gate.)** Let the crossings act on the types of $n$ strands in the standard way: two equal types are multiplied by $q$, and two different types are exchanged, plus $\hbar_\times$ times the same state when the first of the two is a neutron. Then every sum of products of crossings conserves the number of protons, for every $q \neq 0$. Hence no such sum is a non-zero multiple of a Toffoli gate, or of a NOT gate, on the types of $n$ strands. This includes gates that use further strands and return them unchanged.
