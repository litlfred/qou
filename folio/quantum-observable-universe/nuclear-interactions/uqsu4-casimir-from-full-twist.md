Let $R$ be a commutative ring and $q \in R^\times$ a unit. For a Young diagram $\lambda$ write $|\lambda|$ for its number of boxes, $c(\lambda) = \sum_{(i,j) \in \lambda} (j - i)$ for its content sum, and
$$
  C(\lambda) = \langle \lambda, \lambda + 2\rho \rangle_{\mathfrak{gl}_4} = 4\,|\lambda| + 2\,c(\lambda)
$$
for the classical $\mathfrak{gl}_4$ Casimir eigenvalue of the shape. The unit $q^{2c(\lambda)}$ is the eigenvalue of the full twist on the block of $\lambda$: over a field of characteristic zero, with $q$ not a root of unity, the full twist $\Delta^2$ of the braid group $B_n$ acts on the seminormal module of every $\lambda \vdash n$ (these modules are the Wedderburn blocks of the Hecke algebra $H_n(q)$) by the scalar $q^{2c(\lambda)}$, and by no other power of $q$ (see [the torus-knot full-twist bound](#prop:alpha-shift-torus-knot) and the proof below) [@ram1997].

Call a function $C' \colon \{\text{Young diagrams}\} \to \mathbb{Z}$ a *full-twist Casimir* if $q^{C'(\lambda) - 4|\lambda|} = q^{2c(\lambda)}$ for every Young diagram $\lambda$ with at most four rows: the Casimir, shifted by $4|\lambda|$, is the exponent of the full-twist eigenvalue.

1. *The classical Casimir $C$ is a full-twist Casimir.*
2. *If no positive power of $q$ equals $1$, it is the only one: every full-twist Casimir $C'$ satisfies $C'(\lambda) = C(\lambda)$ for every diagram with at most four rows. In particular, $C + k$ is not a full-twist Casimir for any integer $k \ne 0$.*
3. *On diagrams with the same number of boxes, $C(\lambda) - C(\mu) = 2\,(c(\lambda) - c(\mu))$.*

Item 3 is the content form that the Wigner supermultiplet energy takes [@wigner1937]. Items 1 and 2 replace an earlier premise that asked only for item 3's difference law. Any function $2c(\lambda) + f(|\lambda|)$ satisfies that law, so the earlier premise said nothing about $U_q(\mathfrak{su}_4)$. Here the Casimir is fixed by the full twist's eigenvalue.

In a ribbon category the full twist on $V^{\otimes n}$ acts on the $\lambda$-isotypic part by $\theta_\lambda\,\theta_V^{-n}$. For $U_q(\mathfrak{gl}_4)$ the ribbon element acts on the irreducible of highest weight $\lambda$ by $q^{\langle\lambda,\lambda+2\rho\rangle}$, and $\langle\varepsilon_1, \varepsilon_1 + 2\rho\rangle = 4$ [@drinfeld1990; @reshetikhin-turaev1990]. Through Jimbo's Schur–Weyl duality between $U_q(\mathfrak{gl}_4)$ and $H_n(q)$ on $V^{\otimes n}$, $V = K^4$ [@jimbo1986], the Hecke full twist is the ribbon full twist, and $q^{C(\lambda) - 4n} = q^{2c(\lambda)}$ is the Hecke-side eigenvalue. This paper cites that identification and does not prove it. It proves items 1–3 and the full-twist eigenvalue.
