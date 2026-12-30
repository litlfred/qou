Characters turn the restriction into an identity between functions, and the Frobenius formula turns that identity into the product of two Schur polynomials. So the proof has two halves: the Littlewood–Richardson rule for $s_\mu s_\nu$, which is combinatorics, and the passage from characters to Schur polynomials, which uses the Hecke algebra only through the values of its characters on a few words.

**Hypothesis.** For $q$ not a root of unity, and at $q = 1$, where it is the group algebra $\mathbb{C}S_n$, $\mathbf{H}_n(q)$ is semisimple by [the semisimplicity criterion](#meqou-foundations:prop:hecke-semisimple-criterion). Steps 1 to 4 treat $q$ not a root of unity, and Step 5 treats $q = 1$. At roots of unity of small order the restriction is no longer a direct sum of irreducibles, and the statement has to be read in a Grothendieck group.

Write $n = n_1 + n_2$, and write $m^\lambda_{\mu\nu}$ for the multiplicity of $V_\mu \boxtimes V_\nu$ in the restriction of $V_\lambda$. This is the dimension of a space of homomorphisms, so it is a non-negative integer. Write $c^\lambda_{\mu\nu}$ for the number of Littlewood–Richardson tableaux of shape $\lambda/\mu$ and content $\nu$. The claim is that $m^\lambda_{\mu\nu} = c^\lambda_{\mu\nu}$.

**Step 1: the multiplicities are determined by characters on words.** Taking traces on the restriction gives, for $a \in \mathbf{H}_{n_1}(q)$ on the first $n_1$ strands and $b \in \mathbf{H}_{n_2}(q)$ on the last $n_2$,

$$
  \chi^\lambda(a \otimes b) \;=\; \sum_{\mu, \nu} m^\lambda_{\mu\nu}\, \chi^\mu(a)\,\chi^\nu(b).
$$

For $\alpha \vdash n$ let $w_\alpha$ be the product, in increasing order, of the generators inside consecutive blocks of $\alpha_1, \alpha_2, \dots$ strands. The table $(\chi^\lambda(w_\alpha))_{\lambda, \alpha}$ is an invertible square matrix: by the formula in Step 2 it expresses the products $\prod_i \tilde q_{\alpha_i}$ in the Schur polynomials, and these products span the symmetric polynomials of degree $n$, because $q$ and the $1 - q^m$ are invertible. Apply this once in $a$ and once in $b$: the numbers $m^\lambda_{\mu\nu}$ are the only solution of the identity above for $a = w_\alpha$ and $b = w_\beta$. So it is enough to show that the $c^\lambda_{\mu\nu}$ solve it.

**Step 2: characters become Schur polynomials.** Ram's Frobenius formula \cite{ram1991} says that in $N$ variables

$$
  \sum_{\lambda \vdash n} \chi^\lambda(w_\alpha)\, s_\lambda(x) \;=\; \prod_i \tilde q_{\alpha_i}(x),
  \qquad
  \tilde q_r(x) = \sum_{|\kappa| = r} q^{\,r - |\mathrm{supp}\,\kappa|}\,(q - q^{-1})^{|\mathrm{supp}\,\kappa| - 1}\, x^\kappa .
$$

The right side has one factor for each block. The word $w_\alpha \otimes w_\beta$ is the word whose blocks are those of $\alpha$ followed by those of $\beta$, since the generator $\sigma_{n_1}$ between the two groups of strands does not occur in it. So its product splits in two, and

$$
  \sum_{\lambda \vdash n} \chi^\lambda(w_\alpha \otimes w_\beta)\, s_\lambda
  \;=\; \Bigl(\sum_{\mu \vdash n_1} \chi^\mu(w_\alpha)\, s_\mu\Bigr)\Bigl(\sum_{\nu \vdash n_2} \chi^\nu(w_\beta)\, s_\nu\Bigr).
$$

Take $N = n$ variables. The Schur polynomials $s_\lambda$, $\lambda \vdash n$, are then linearly independent, and comparing their coefficients reduces the claim to $s_\mu s_\nu = \sum_\lambda c^\lambda_{\mu\nu}\, s_\lambda$.

**Step 3: the product of two Schur polynomials.** Let $h_r$ be the complete symmetric polynomial of degree $r$, with $h_r = 0$ for $r < 0$, and let $\delta = (N-1, \dots, 1, 0)$. Three facts are used.

- *Jacobi–Trudi:* $s_\mu = \sum_{w \in S_N} \mathrm{sgn}(w) \prod_i h_{(\mu + \delta)_{w(i)} - \delta_i}$. It follows from the expansion $x_i^{a} = \sum_j e^{(i)}_j h_{a - j}$, in which $e^{(i)}_j$ is $\pm$ an elementary symmetric polynomial in the other variables. The expansion factors the alternant $\det(x_i^{(\mu+\delta)_j})$ as the determinant $\det(e^{(i)}_j)$, which does not depend on $\mu$, times $\det(h_{(\mu + \delta)_i - j})$. The case $\mu = \varnothing$ identifies the first factor with the Vandermonde determinant.
- *Cauchy, one coefficient at a time:* $h_{\rho_1} h_{\rho_2} \cdots = \sum_\lambda K_{\lambda\rho}\, s_\lambda$, where $K_{\lambda\rho}$ is the number of semistandard tableaux of shape $\lambda$ and weight $\rho$. To see it, compare $\sum_\rho h_\rho(x)\, y^\rho$ with $\sum_\lambda s_\lambda(x) s_\lambda(y)$. After multiplication by the Vandermonde determinant in $y$, both have $\det(h_{\beta_i - j}(x))$ as the coefficient of $y^\beta$: for the first this is the expansion of the determinant, and for the second it is Jacobi–Trudi, up to the sign that sorts $\beta$.
- *Stembridge's cancellation:* the signed count $\sum_T \sum_{w} \mathrm{sgn}(w)\,[\mathrm{wt}(T) + \delta = (\nu + \delta) \circ w]$ over semistandard tableaux $T$ of shape $\lambda/\kappa$ is the number of those $T$ of weight $\nu$ whose reverse reading word is a lattice word. The tableaux that fail the lattice condition cancel in pairs: look at the first place where the word fails, and apply a Bender–Knuth switch to the entries $i$, $i + 1$ after that place.

Write $s_\mu$ and $s_\nu$ by Jacobi–Trudi, each as a signed sum of products of $N$ factors $h_r$, and expand each product of $2N$ factors by the second fact. The coefficient of $s_\lambda$ in $s_\mu s_\nu$ is then a signed count of semistandard tableaux of shape $\lambda$ with entries in two copies of $\{1, \dots, N\}$, the second copy larger than the first. The entries in the first copy fill a diagram $\kappa \subseteq \lambda$, and the entries in the second copy fill $\lambda/\kappa$. By Stembridge's cancellation, the first part contributes the number of lattice tableaux of shape $\kappa$ and content $\mu$, which is $1$ if $\kappa = \mu$ and $0$ otherwise. The second part then contributes the number of lattice tableaux of shape $\lambda/\mu$ and content $\nu$, which is $c^\lambda_{\mu\nu}$.

**Step 4: conclusion for $q$ not a root of unity.** By Steps 2 and 3 the numbers $c^\lambda_{\mu\nu}$ satisfy the identity of Step 1 on all words $w_\alpha \otimes w_\beta$. By Step 1 they are the multiplicities. In particular the multiplicities do not depend on $q$.

**Step 5: the value at $q = 1$.** The formula of Step 2 shows that each $\chi^\lambda(w_\alpha)$ is a Laurent polynomial in $q$. At $q = 1$ the polynomial $\tilde q_r$ becomes the power sum $p_r$, so the values become those of the characters of $S_n$ on the permutations of cycle type $\alpha$, by Frobenius's own formula \cite[§I.7]{macdonald1995}. The identity $\chi^\lambda(w_\alpha \otimes w_\beta) = \sum c^\lambda_{\mu\nu}\, \chi^\mu(w_\alpha) \chi^\nu(w_\beta)$ holds for all $q$ that are not roots of unity, so it holds at $q = 1$ as an identity between values of Laurent polynomials. Every element of $S_{n_1} \times S_{n_2}$ is conjugate to some $w_\alpha \otimes w_\beta$, and the irreducible characters of this group are linearly independent. So again $m^\lambda_{\mu\nu} = c^\lambda_{\mu\nu}$.

**Vanishing.** If $|\lambda| \neq |\mu| + |\nu|$, then $V_\mu \boxtimes V_\nu$ is a module for a different algebra and $c^\lambda_{\mu\nu} = 0$ by convention; no filling of $\lambda/\mu$ has content $\nu$ either. If $\mu \not\subseteq \lambda$, there is no skew shape $\lambda/\mu$ and so no tableau to count. When $\nu$ is empty, the only tableau is the empty filling of $\mu/\mu$, and $c^\mu_{\mu\varnothing} = 1$. ∎
