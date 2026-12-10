Let $K$ be a field of characteristic zero and let $q \in K$ be nonzero and not a root of unity. For $n \ge 1$ let $H_n(q)$ be the Hecke algebra of type $A_{n-1}$ with generators $\sigma_0, \dots, \sigma_{n-2}$, and let $\Delta^2 = (\sigma_0\sigma_1\cdots\sigma_{n-2})^{n}$ be the image of the full twist of the braid group $B_n$. For a Young diagram $\lambda$ write $c(\lambda) = \sum_{(i,j) \in \lambda} (j - i)$ for its content sum and
$$
  C(\lambda) = \langle \lambda, \lambda + 2\rho \rangle_{\mathfrak{gl}_4} = 4\,|\lambda| + 2\,c(\lambda)
$$
for the classical $\mathfrak{gl}_4$ Casimir eigenvalue of the shape. Call a function $C' \colon \{\text{Young diagrams}\} \to \mathbb{Z}$ a *full-twist Casimir* if, for every $n$ and every partition $\lambda \vdash n$ with at most four rows, $\Delta^2$ acts on the Wedderburn block of $\lambda$ in $H_n(q)$ by the scalar $q^{C'(\lambda) - 4n}$.

1. *Under the Wedderburn isomorphism $H_n(q) \cong \prod_{\lambda \vdash n} M_{d_\lambda}(K)$ the full twist $\Delta^2$ is the scalar $q^{2c(\lambda)}$ on the block of every $\lambda \vdash n$.*
2. *The classical Casimir $C$ is a full-twist Casimir.*
3. *It is the only one: every full-twist Casimir $C'$ satisfies $C'(\lambda) = C(\lambda)$ for every shape $\lambda$ with at most four rows. In particular $C + k$ is not a full-twist Casimir for any integer $k \ne 0$.*
4. *On shapes with the same number of boxes, $C(\lambda) - C(\mu) = 2\,(c(\lambda) - c(\mu))$.*

Item 4 is the content form the Wigner supermultiplet energy takes [@wigner1937]. Items 1–3 replace an earlier premise that asked only for item 4's difference law, which any function of the content sum plus a function of the size satisfies, so that premise said nothing about $U_q(\mathfrak{su}_4)$. Here the Casimir is fixed by an operator.

In a ribbon category the full twist on $V^{\otimes n}$ acts on the $\lambda$-isotypic part by $\theta_\lambda\,\theta_V^{-n}$, and for $U_q(\mathfrak{gl}_4)$ the ribbon element acts on the irreducible of highest weight $\lambda$ by $q^{\langle\lambda,\lambda+2\rho\rangle}$, with $\langle\varepsilon_1, \varepsilon_1 + 2\rho\rangle = 4$ [@drinfeld1990; @reshetikhin-turaev1990]. Through Jimbo's Schur–Weyl duality between $U_q(\mathfrak{gl}_4)$ and $H_n(q)$ on $V^{\otimes n}$, $V = K^4$ [@jimbo1986], the full twist $\Delta^2$ is the ribbon full twist, and $q^{C(\lambda) - 4n} = q^{2c(\lambda)}$ is the value item 1 gives. That identification is cited, not proved here; items 1–4 are proved.
