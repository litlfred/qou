Restricted to the parabolic subalgebra, $V_\nu$ is a module over a product of matrix algebras, so its character only records how often each product of simple modules occurs. Matrix units make this explicit: they can be moved around the trace, one factor at a time.

*Setting.* The factor $H_{n_i}(q)$ acts on the $i$-th block of consecutive strands. Generators on two different blocks are far apart, so the images of two factors commute. Since $q$ is not a root of unity, the [seminormal representations](#prop:hoefsmit-seminormal-form) give $H_{n_i}(q) \cong \prod_{\lambda \vdash n_i} \operatorname{End}(V_\lambda)$. Let $E^\lambda_{kl}$ be the matrix units, indexed by the standard tableaux of shape $\lambda$, and fix one tableau $b$ of each shape. An element $\beta$ is the sum of its entries times matrix units, and $\chi^\lambda(\beta)$ is the sum of its diagonal entries in block $\lambda$.

*One factor.* Let $z \in H_n(q)$ commute with the image of $H_{n_i}(q)$. Write $E^\lambda_{kl} = E^\lambda_{kb} E^\lambda_{bl}$, move $E^\lambda_{kb}$ to the other end of the trace, and then past $z$:

$$
  \chi^\nu(E^\lambda_{kl}\, z) = \chi^\nu(E^\lambda_{bl}\, z\, E^\lambda_{kb})
  = \chi^\nu(E^\lambda_{bl} E^\lambda_{kb}\, z) = \delta_{kl}\, \chi^\nu(E^\lambda_{bb}\, z).
$$

So only the diagonal entries of $\beta$ contribute, and all those of one block with the same weight: $\chi^\nu(\beta z) = \sum_{\lambda \vdash n_i} \chi^\lambda(\beta)\, \chi^\nu(E^\lambda_{bb}\, z)$.

*All factors.* Apply this to $\beta_1$, with $z$ the product of the other factors, then to $\beta_2$, with $z$ the product of $E^{\lambda_1}_{bb}$ and $\beta_3, \dots, \beta_k$, and so on. Each step replaces one $\beta_i$ by a diagonal matrix unit, and at the end

$$
  \chi^\nu(\beta_1 \otimes \cdots \otimes \beta_k)
  = \sum_{(\lambda_1, \ldots, \lambda_k)} \chi^\nu(e_{\lambda_1 \cdots \lambda_k}) \prod_{i=1}^k \chi^{\lambda_i}(\beta_i),
  \qquad e_{\lambda_1 \cdots \lambda_k} = E^{\lambda_1}_{bb} \otimes \cdots \otimes E^{\lambda_k}_{bb}.
$$

*The coefficients are multiplicities.* The element $e_{\lambda_1 \cdots \lambda_k}$ is a product of commuting idempotents, so it is an idempotent, and its trace on $V_\nu$ is the dimension of its image. The restriction of $V_\nu$ is a direct sum of modules $V_{\mu_1} \otimes \cdots \otimes V_{\mu_k}$. On such a summand $e_{\lambda_1 \cdots \lambda_k}$ is zero unless $\mu_i = \lambda_i$ for every $i$, and then its image is a line. So the dimension of its image in $V_\nu$ is the number of copies of $V_{\lambda_1} \otimes \cdots \otimes V_{\lambda_k}$, which is $c^\nu_{\lambda_1, \ldots, \lambda_k}$. $\square$
