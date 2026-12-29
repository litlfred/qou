The coordinates do not interact, so the argument of [rank one](#prop:q-gl-rank-one) works in each of them. The new point is that the operators $D_i$ together act through a polynomial ring.

**Item 1.** The $D_i$ commute, so $s_i \mapsto D_i$ makes a module over the $q$-difference operators into a module over $R[s_i : i \in I]$. The formula
$$
  p(D)\,x_j = x_j\,\sigma_j(p)(D)
$$
holds for $p = s_i$ by the relations, both for $i = j$ and for $i \neq j$. It passes to sums and products, so it holds for all polynomials $p$. It says that $x_j$ is an automorphism over $\sigma_j$, which is what a sheaf on the quotient requires, and the $x_j$ commute. A linear map commutes with all $D_i$ and $x_j$ exactly when it commutes with the polynomials in the $s_i$ and with the $x_j$. So the functor is fully faithful. From a sheaf on the quotient one gets the operators back by letting $D_i$ act as $s_i$, and the relations are the formula for $p = s_i$. So the functor is an equivalence.

**Item 2.** Because $q_i$ is a unit, $\sigma_i$ is invertible. The $\sigma_i^{-1}$ commute, so $\mathcal{O}(a)$ is a sheaf on the quotient. Let $f \colon \mathcal{O}(a) \to N$ be a map and $n = f(1)$. In $\mathcal{O}(a)$ we have $x_i\,1 = a_i$, so $x_i\,n = a_i\,n$, and $f(p) = p\,n$. Conversely, let $x_i\,n = a_i\,n$ for all $i$. Then $p \mapsto p\,n$ commutes with $x_i$, because
$$
  x_i\,(p\,n) = \sigma_i^{-1}(p)\,x_i\,n = a_i\,\sigma_i^{-1}(p)\,n .
$$
On the other side, maps from $\delta_a$ to a module $M$ are the elements $m \in M$ with $x_i\,m = a_i\,m$. The transform does not change the elements or the $x_i$. So it sends $\delta_a$ to the object that represents the same functor, and this is $\mathcal{O}(a)$.

**Item 3.** Translation by $b$ replaces $x_i$ by $b_i\,x_i$ and keeps $D_i$. So does the tensor product with $\mathcal{O}(b)$, by the computation in rank one. $\square$
