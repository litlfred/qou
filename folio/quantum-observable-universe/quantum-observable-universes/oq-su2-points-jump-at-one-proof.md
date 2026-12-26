*For $q \neq \pm 1$.* In a field, $q^2 - 1 = (q - 1)(q + 1)$ is a product of two non-zero elements, hence a unit, and so is $q - 1$. Let $\chi$ be a character and write $a, b, c, d$ for its values on $\alpha, \beta, \gamma, \delta$. Since $K$ is commutative, the relations of $\mathcal{O}_q(\mathrm{SU}(2))$ become scalar equations.

- The two determinant relations give $ad - qbc = 1 = ad - q^{-1}bc$. Subtracting, $(q - q^{-1})bc = 0$. Multiplying by $q$ gives $(q^2 - 1)bc = 0$, so $bc = 0$, and then $ad = 1$.
- The relation $\alpha\beta = q\beta\alpha$ gives $ab = qab$, that is $(q - 1)ab = 0$, so $ab = 0$.
- Hence $b = (ad)b = d(ab) = 0$.

The same argument with $\alpha\gamma = q\gamma\alpha$ gives $c = 0$, so $\chi$ is diagonal. This is the classification behind [the maximal torus](#prop:quantum-gauge-group-maximal-torus).

*For $q = 1$.* The relations become those of the commutative coordinate ring of $\mathrm{SL}_2$: the generators commute and $\alpha\delta - \beta\gamma = 1$. The values $(1, 1, 0, 1)$ satisfy them, since $1 \cdot 1 - 1 \cdot 0 = 1$. So they define a character with $\chi(\beta) = 1 \neq 0$.
