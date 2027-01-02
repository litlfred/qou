Fix $d \in \mathbb{N}^n$, and take the submodule that the $x^a \otimes x^b$ with $a + b = d$ span. The column $l$ of such a monomial has the exponents $a_l$ and $b_l$ with $a_l + b_l = d_l$. Let $S^m$ be the weight module with the basis $x^a y^b$, $a + b = m$, and $E (x^a y^b) = [b]\,x^{a+1} y^{b-1}$, $F (x^a y^b) = [a]\,x^{a-1} y^{b+1}$, where $x^a y^b$ has the weight $a - b$. By the formulas for $E$ and $F$ and the coproduct, the map
$$
  x^a \otimes x^b \;\mapsto\; x^{a_1} y^{b_1} \otimes \dots \otimes x^{a_n} y^{b_n}
$$
is an isomorphism of weight modules from the submodule to $S^{d_1} \otimes \dots \otimes S^{d_n}$. It commutes with $T$.

On this product we use [the formula for several factors](#prop:coproduct-of-the-quantum-weyl-element):
$$
  T = (T_{S^{d_1}} \otimes \dots \otimes T_{S^{d_n}}) \cdot \prod_{j=2}^{n}\, \prod_{i=1}^{j-1}\, \sum_{k \ge 0} c_k\,X_{i j}^{\,k} .
$$
The operator $X_{i j}$ acts as $E$ on the column $i$, as $K$ on the columns between $i$ and $j$, and as $F$ on the column $j$. So
$$
  X_{i j}\,(x^a \otimes x^b) = [b_i]\,[a_j]\; q^{\,\sum_{i < l < j} (a_l - b_l)}\; x^{a + \epsilon_i - \epsilon_j} \otimes x^{b - \epsilon_i + \epsilon_j} .
$$
This is $(E_{i j} \otimes E_{j i})(x^a \otimes x^b)$.

On one column $T (x^a y^b) = (-q)^a\,q^{a b}\,x^b y^a$; this is step 1 in the proof of the coproduct formula. So the first factor acts by
$$
  x^a \otimes x^b \;\mapsto\; (-q)^{|a|}\,q^{\,\sum_l a_l b_l}\; x^b \otimes x^a = \tau\,q^{\,\sum_l D_l \otimes D_l}\,(-q)^{|a|}\,(x^a \otimes x^b) .
$$
The operators $E_{i j} \otimes E_{j i}$ do not change $|a|$. So we can take the factor $(-q)^{|a|}$ out, and the rest is $\tau\,\mathcal{R}$. $\blacksquare$
