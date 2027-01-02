*A basis.* By the relations every product of generators is a linear combination of products in the order of the pairs $(i, c)$, without repetition. These $2^{nm}$ products are a basis of $\Lambda_q(n, m)$ over every ring: the rewriting rules are confluent, which is a check on products of three generators.

*The operators are well defined.* For a relation $\sum a b = 0$ of degree $2$, the formula for $X(ab)$ gives an expression of degree $2$ that is zero by the relations. For $z_{i+1,c}^2$ and $E_i$, for example, it is $z_{i+1,c} z_{ic} + q^{-1} z_{ic} z_{i+1,c} = 0$. The relations do not change if the two indices of all generators are exchanged, so the second action is the first one for $\Lambda_q(m, n)$. The two actions commute on generators, and by the formula for products on all of the algebra.

*Part 1.* At $q = 1$ the relations say that the generators anticommute and have square zero. This is the exterior algebra of the free module on the $z_{ic}$. The maps $K_i$ become the identity, and the formula for $X(ab)$ becomes the product rule.

*Part 4.* By the basis, in the order of columns, the product map is an isomorphism of modules. An $X = E_i$ or $F_i$ acts on a product $a_1 \cdots a_m$ of elements of the columns by $\sum_c a_1 \cdots a_{c-1}\,X(a_c)\,K_i(a_{c+1}) \cdots K_i(a_m)$, which is the action on the tensor product. The element $L_c$ acts on the product of homogeneous $a_1, \dots, a_m$ by $q^{\deg a_c}$. Since $q$ is not a root of unity, the degrees can be read from these values.

*Part 3.* Let $C = (R^n)^{\otimes k}$ and $F = (R^m)^{\otimes k}$. The Hecke algebra $H = H_k$ acts on both by [the R-matrix](#prop:quantum-schur-weyl-duality) with $q^{-1}$ in place of $q$. This is the one that commutes with the action of the quantum groups on tensor products defined here. The eigenvalues of $\sigma_a$ are then $q^{-1}$ and $-q$. The map
$$
  C \otimes F \to \Lambda^k , \qquad (v_{i_1} \otimes \cdots) \otimes (w_{c_1} \otimes \cdots) \mapsto z_{i_1 c_1} \cdots z_{i_k c_k}
$$
is surjective and commutes with both quantum groups. The relations of $\Lambda_q(n, m)$ say that its kernel is the sum of the images of the operators $\sigma_a \otimes 1 + 1 \otimes \sigma_a^{-1}$, where $\sigma_a$ is the crossing on the factors $a$, $a+1$. Here $q + q^{-1} \ne 0$ is used. So $\Lambda^k = C \otimes_H F$, where $H$ acts on $F$ through the automorphism $\sigma_a \mapsto -\sigma_a^{-1}$.

Since $q$ is not a root of unity, $H$ is a product of matrix algebras, [one for each $\lambda \vdash k$](#prop:hecke-semisimple-criterion). The image of $\mathcal{U}_q(\mathfrak{gl}_d)$ in the endomorphisms of a tensor power is the commutant of $H$. Over every field this is known for the integral form with divided powers \cite{du1995weyl}, and here all quantum integers are units, so that form acts through the same operators. Hence
$$
  C \cong \bigoplus_{\lambda} V_n(\lambda) \otimes S^\lambda , \qquad F \cong \bigoplus_\mu V_m(\mu) \otimes S^\mu .
$$
where $V_n(\lambda) = \mathrm{Hom}_H(S^\lambda, C)$ is simple or zero, and the same for $V_m(\mu)$. The vectors of weight $\alpha$ in the tensor power form the module of $H$ that is induced from the one-dimensional module $\sigma_a \mapsto q^{-1}$ of the Young subalgebra of $\alpha$. By Young's rule it contains $S^\mu$ as often as there are semistandard tableaux of shape $\mu$ and content $\alpha$. This is the coefficient of $x^\alpha$ in $s_\mu$. So the character is $s_\mu$, and it has no terms exactly when $\mu$ has more than $d$ rows.

The automorphism exchanges $S^\mu$ and $S^{\mu'}$. Indeed it maps the Jucys–Murphy elements, which are products of the $\sigma_a$, to their inverses. So it changes the sign of all contents. Since $q$ is not a root of unity, the contents of a standard tableau are determined by the eigenvalues, and they determine the shape. In $C \otimes_H F$ the modules $S^\lambda$ and $S^{\mu'}$ give a space of dimension $1$ if $\lambda = \mu'$, and $0$ otherwise. This is the formula in part 3.

*Part 2.* For $k = 0$ both images are $R$. Let $k \ge 1$. By part 3, $\Lambda^k$ is the direct sum of the $V_n(\lambda) \otimes V_m(\lambda')$ over the $\lambda \vdash k$ with at most $n$ rows and $m$ columns. As we saw, the image of $\mathcal{U}_q(\mathfrak{gl}_n)$ in the endomorphisms of $C$ is the product of all $\mathrm{End}(V_n(\lambda))$. The image of $\mathcal{U}_q(\mathfrak{sl}_n)$ is the same: the missing torus element acts on $C$, and so on $\Lambda^k$, in a way that is determined by the degree $k$ and the values of the $K_i$. In fact the weights of degree $k$ are separated by the $K_i$, because two weights with the same differences $a_i - a_{i+1}$ and the same sum $k$ are equal. So both images are the full products
$$
  \prod_\lambda \mathrm{End}(V_n(\lambda)) \otimes 1 \quad \text{and} \quad \prod_\lambda 1 \otimes \mathrm{End}(V_m(\lambda')) ,
$$
and each is the commutant of the other. $\blacksquare$
