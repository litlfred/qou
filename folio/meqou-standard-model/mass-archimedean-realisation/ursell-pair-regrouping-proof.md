*Regrouping.* Expanding $u^g_{ij}$ gives $\sum_{i<j} u^g_{ij} = \sum_{i<j} g(V_iV_j) - \sum_{i<j}\bigl(g(V_i) + g(V_j)\bigr)$. Each index $i$ lies in exactly $N-1$ pairs, so the last sum is $(N-1)\sum_i g(V_i)$, which is the identity.

*The identity slot.* Put $g = f - f(1)$, so $g(1) = 0$. Prepending a slot $1$ leaves the product unchanged, adds $g(1) = 0$ to the single-slot sum, and adds the pair terms $u^g_{1,V_i} = g(V_i) - g(1) - g(V_i) = 0$. So $T^{\mathrm{c}}_f$ is unchanged.

*The constant shift.* Replacing $f$ by $f - c$ leaves the product unchanged, lowers the single-slot sum by $Nc$ and lowers the pair sum by $\binom{N}{2}c$, since there are $\binom N2$ pairs. So $T_{f-c}(V) = T_f(V) - c\bigl(N + w\binom N2\bigr)$. The correction depends on the list only through its length $N$, so it cancels in the difference of two towers of equal length. No division is needed: $\binom N2$ is the integer $0 + 1 + \cdots + (N-1)$.

*The Möbius coefficient.* For any $G$ on subsets of $\{i, j\}$, the sum $G\emptyset + (G\{i\} - G\emptyset) + (G\{j\} - G\emptyset) + 1\cdot(G\{i,j\} - G\{i\} - G\{j\} + G\emptyset)$ telescopes to $G\{i,j\}$, so the connected pair term enters with coefficient $1$. $\square$
