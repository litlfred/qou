The argument has two inputs: the Chern class turns line bundles on a surface into integers, and Poincaré--Hopf says which integer the tangent bundle is.

The exponential sequence $0 \to \mathbb{Z} \to \mathcal{C} \to \mathbb{G}_m \to 1$, with $\mathcal{C}$ the sheaf of smooth complex functions, has $\mathcal{C}$ fine, so $H^k(\mathcal{S}, \mathbb{G}_m) \cong H^{k+1}(\mathcal{S}, \mathbb{Z})$ for $k \geq 1$; for $k = 1$ the isomorphism is the first Chern class. Because $\mathcal{S}$ is a connected closed oriented surface, evaluation on the fundamental class gives $H^2(\mathcal{S}, \mathbb{Z}) \cong \mathbb{Z}$, and $H^3(\mathcal{S}, \mathbb{Z}) = 0$.

The Kummer sequence is exact as a sequence of sheaves, since a nowhere-vanishing function has local $n$-th roots. Its long exact sequence contains

$$
  H^1(\mathcal{S}, \mathbb{G}_m)
  \xrightarrow{\cdot n}
  H^1(\mathcal{S}, \mathbb{G}_m)
  \xrightarrow{\partial_n}
  H^2(\mathcal{S}, \mu_n)
  \to H^2(\mathcal{S}, \mathbb{G}_m) = 0.
$$

Under $L \mapsto c_1(L)[\mathcal{S}]$ the first map is multiplication by $n$ on $\mathbb{Z}$. So $\partial_n$ is surjective with kernel $n\mathbb{Z}$: it identifies $H^2(\mathcal{S}, \mu_n)$ with $\mathbb{Z}/n$ and sends a line bundle $L$ to $c_1(L)[\mathcal{S}] \bmod n$, and $\partial_n[L] = 0$ exactly when $L$ is an $n$-th power.

For $L = \xi$ the integer is the Euler number of the tangent bundle, $c_1(\xi)[\mathcal{S}] = e(T\mathcal{S})[\mathcal{S}] = \chi_{\mathrm{eu}}(\mathcal{S})$ \cite[Cor.~11.12]{milnor-stasheff1974}. This gives (1) and (2).

For (3), a positive divisor of a nonzero integer is at most its absolute value, so no $n > \lvert\chi_{\mathrm{eu}}(\mathcal{S})\rvert$ divides $\chi_{\mathrm{eu}}(\mathcal{S})$, and (2) applies. For genus $4$, $\chi_{\mathrm{eu}} = 2 - 2 \cdot 4 = -6$, whose positive divisors are $1, 2, 3, 6$. $\square$
