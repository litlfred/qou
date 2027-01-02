The idea is that an identity between left-invariant fields on $\mathcal{O}_q(\mathrm{SU}(2))$ holds on every comodule. So it is enough to prove the relations once, on the algebra itself, and there they follow from the product rule and four values.

*From fields to comodules.* A functional $\varphi$ has the left-invariant field $\hat\varphi(x) = x_{(1)}\,\varphi(x_{(2)})$, and $\varphi = \varepsilon \circ \hat\varphi$. By coassociativity of the coaction, acting on $V$ by $\psi$ and then by $\varphi$ gives

$$
  v_{(0)}\,\varphi(v_{(1)})\,\psi(v_{(2)}) = v_{(0)}\,\varphi\bigl(\hat\psi(v_{(1)})\bigr) = v_{(0)}\,\varepsilon\bigl(\hat\varphi\,\hat\psi(v_{(1)})\bigr) .
$$

The product of two operators on $V$ is therefore the action of the functional $\varepsilon \circ \hat\varphi\,\hat\psi$, and the identity operator is the action of $\varepsilon$. A linear identity between products of two fields gives the same identity between the operators on $V$.

*The relations of the fields.* Write $k, X_+, X_-$ also for the fields of $\chi, \varphi_+, \varphi_-$. On $(\alpha, \beta, \gamma, \delta)$ they are

$$
  k = (q^{-1}\alpha,\ q\beta,\ q^{-1}\gamma,\ q\delta), \qquad X_+ = (0, \alpha, 0, \gamma), \qquad X_- = (\beta, 0, \delta, 0),
$$

where $k$ is an algebra map and $X_\pm(xy) = X_\pm(x)\,k(y) + x\,X_\pm(y)$. The field $X_+$ turns a letter of weight $q$ into one of weight $q^{-1}$, and $X_-$ does the opposite, so

$$
  k X_+ = q^{-2}\, X_+ k, \qquad k X_- = q^2\, X_- k .
$$

Let $C = X_+ X_- - q^2 X_- X_+$. Expand $C(xy)$ with the product rule. The mixed terms contain $X_-(x)\,X_+(k(y))$ and $q^2 X_-(x)\,k(X_+(y))$, which cancel by the first weight relation, and $X_+(x)\,k(X_-(y))$ and $q^2 X_+(x)\,X_-(k(y))$, which cancel by the second. What is left is

$$
  C(xy) = C(x)\,k^2(y) + x\,C(y) .
$$

The operator $1 - k^2$ obeys the same rule, because $k$ is multiplicative. An operator with this rule is determined by its values on the generators. On $\alpha$ and $\gamma$ the operator $C$ is $1$ and $1 - k^2$ is $1 - q^{-2}$. On $\beta$ and $\delta$ the operator $C$ is $-q^2$ and $1 - k^2$ is $1 - q^2 = -q^2 (1 - q^{-2})$. Hence

$$
  (1 - q^{-2})\,(X_+ X_- - q^2 X_- X_+) = 1 - k^2 .
$$

*The calculus on $V$.* By the first step these three relations hold for the operators on $V$. The weight of $\partial$ is $1 - (q - q^{-1})\,\partial = k$. The first law of the calculus is $\partial e = q^{-1} e + q^{-2} e\,\partial$. After multiplication by $q - q^{-1}$ its left side is $e - ke$ and its right side is $(1 - q^{-2})\,e + q^{-2}(e - ek) = e - q^{-2} ek$. These agree by the weight relation of $X_+$, and multiplication by $q - q^{-1}$ is injective. The second law follows in the same way from $X_-$.

For the third relation, multiply its left side by $q - q^{-1}$ and use $e = 2X_+$, $f = 2X_-$:

$$
  4\,(q - q^{-1})\,(q^{-1} X_+ X_- - q\, X_- X_+) = 4\,(1 - q^{-2})\,(X_+ X_- - q^2 X_- X_+) = 4\,(1 - k^2) .
$$

The right side gives $4\,(q - q^{-1})\,\partial\,(1 + k) = 4\,(1 - k)(1 + k) = 4\,(1 - k^2)$ as well. Cancelling $q - q^{-1}$ proves the relation.
