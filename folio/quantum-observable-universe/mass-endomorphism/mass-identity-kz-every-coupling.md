Let $V = \mathbb{C}^2$, let $n \geq 1$ be a number of strands, and let $\kappa, c \in \mathbb{C}$. Put $q = e^{2\pi i \kappa}$ and assume $1 + q^2 \neq 0$, so that the Jones--Markov trace of the [mass identity](#def:mass-identity) is defined. Let $\nabla$ be the [Knizhnik--Zamolodchikov connection](#def:kz-connection-sl2) on $V^{\otimes n}$ with connection form $\omega = \kappa \sum_{a \neq b} (P_{ab} - c)\, d\log(z_a - z_b)$, where $P_{ab}$ swaps the tensor factors $a$ and $b$. For $c = \tfrac12$ the operator $P_{ab} - \tfrac12$ is the Casimir $\Omega_{ab}$ of $\mathfrak{sl}_2$ on $V \otimes V$, so $\nabla$ is that connection with its coupling rescaled by a constant. Multiply the holonomy along each crossing by the scalar $s = e^{2\pi i \kappa c}$, so that each braid generator $\sigma_j$ satisfies the Hecke relation $(\sigma_j - q)(\sigma_j + q^{-1}) = 0$.

For a signed word $\ell = \sigma_{j_1}^{\pm 1} \cdots \sigma_{j_k}^{\pm 1}$ and $N \geq 1$, let $M_N(\ell)$ be the ordered product, over the letters of $\ell$, of the $N$-step multiplicative integrals
$$
  \prod_{r=1}^{N} \Bigl( 1 + \int_{(r-1)/N}^{r/N} X_j \Bigr)
$$
of $\nabla$ along the half-turn exchanging the strands $j$ and $j+1$, each multiplied by $s$ and by the swap $P_{j,j+1}$, and inverted for a negative letter. Let $K = \mathrm{diag}(1, q^2)$ and let $w(\beta)$ be the writhe of the braid $\beta$ spelled by $\ell$.

Then, for **every** $\kappa \in \mathbb{C}$ with $1 + q^2 \neq 0$, including every $\kappa$ for which $q$ is a root of unity, the framing-corrected Jones--Markov trace of $\beta$ is the limit
$$
  (1 + q^2)^{n} \, q^{-n - 2 w(\beta)} \textstyle\int_A \rho(\beta) \;=\; \displaystyle\lim_{N \to \infty} \, q^{-n - 2 w(\beta)} \, \mathrm{Tr}\bigl( K^{\otimes n} \, M_N(\ell) \bigr),
$$
and every braid is spelled by some signed word, so every braid class is covered. The [mass](#def:mass-identity) of the braid class of $\beta$ is this limit divided by the loop value $[2] = (1 + q^2)\, q^{-1}$ once for each of the $c(\hat\beta)$ components of the closure $\hat\beta$:
$$
  \mathfrak{m}([\beta]) \;=\; [2]^{-c(\hat\beta)} \lim_{N \to \infty} \, q^{-n - 2 w(\beta)} \, \mathrm{Tr}\bigl( K^{\otimes n} \, M_N(\ell) \bigr).
$$
Before the framing correction, the same argument gives, for every $\kappa \in \mathbb{C}$ and every diagonal $D$ that acts by a scalar on each weight space of $V^{\otimes n}$, $\mathrm{Tr}(D \cdot \rho_{\mathrm{KZ}}(h)) = \mathrm{Tr}(D \cdot \rho_{\mathrm{Jimbo}}(h))$ for every $h$ in the Hecke algebra $H_n(q)$.
