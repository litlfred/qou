In order to sketch how skewed-Poisson structures naturally arise, let us turn to a brief consideration in characteristic zero of the Lie algebra $\mathfrak{g}$ with Lie bracket $[\ ,\ ]_{\mathfrak{g}}$. Then $S\mathfrak{g}$ carries the Kostant–Kirillov–Souriau (KKS) Poisson bracket $\{\ ,\ \}_{\mathfrak{g}} \colon S\mathfrak{g}\otimes S\mathfrak{g} \to S\mathfrak{g}$, which is defined according to the bi-derivation law and

$$
\{x, y\}_{\mathfrak{g}} := [x, y]_{\mathfrak{g}} \quad \text{for } x, y \in \mathfrak{g} \hookrightarrow S\mathfrak{g}. \tag{1.0.3}
$$

Let us denote by $\mathfrak{g}_a$ the affine variety $\mathfrak{g}$ together with the (additive) vector space structure obtained via the diagonal map. As above, we denote by $k[[\hat{\mathfrak{g}}_a]]$ the ring of formal functions of $\hat{\mathfrak{g}}_a$, the completion at $0$ of $\mathfrak{g}_a$. We may identify $k[[\hat{\mathfrak{g}}_a]] = \widehat{S(\mathfrak{g}^*)}$ as the completion of the symmetric algebra $S(\mathfrak{g}^*)$ with respect to the ideal $\mathfrak{g}^* \subseteq S(\mathfrak{g}^*)$. Then one has the canonical identification $\mathrm{Dist}(\hat{\mathfrak{g}}_a) = \mathrm{Hom}_c(k[[\hat{\mathfrak{g}}_a]], k) = \mathrm{Hom}_c(\widehat{S(\mathfrak{g}^*)}, k) = S\mathfrak{g}$.

To describe the skewed-Poisson structure $\pi_<$, we recall the deformation theory which relates $U\mathfrak{g}$ with $S\mathfrak{g}$ (c.f. \cite{gerstenhaber1964}, \cite{gerstenhaberschack1988}, \cite{gerstenhaberschack1992}, \cite{gerstenhaber1963}) in the zero characteristic setting. The Poincaré–Birkhoff–Witt (PBW) Theorem says that $U\mathfrak{g}$ and $S\mathfrak{g}$ are isomorphic as $k$-modules, although the isomorphism it provides is non-canonical. One method of obtaining an isomorphism is to consider the symmetrization map (c.f. \cite{cannasdasilvaweinstein1999} 1.2, \cite{cortinas2000}) from $S\mathfrak{g}$ into the tensor (free associative) algebra $T\mathfrak{g}$:

$$
S\mathfrak{g} \to T\mathfrak{g}, \qquad a_1 a_2 \cdots a_n \mapsto \frac{1}{n!}\sum_{\sigma\in\Sigma_n} a_{\sigma(1)}\cdots a_{\sigma(n)}.
$$

Here $\Sigma_n$ denotes the symmetric group on $\{1,\dots,n\}$. For a parameter $\lambda$, we obtain a family of algebras $U\mathfrak{g}_\lambda := T\mathfrak{g}/(xy - yx - \lambda[x,y])$. Denoting by $\cdot$ the multiplication in $S\mathfrak{g}$ and $\star_\lambda$ the multiplication in $U\mathfrak{g}_\lambda$ we have the first-order deformation

$$
f \star_\lambda g \equiv f\cdot g + \lambda\,\tfrac12\{f, g\} \pmod{\lambda^2}
$$

under the $k$-module isomorphism between $U\mathfrak{g}$ and $S\mathfrak{g}$ given by the symmetrization map. One says that $U\mathfrak{g}_\lambda$, with this choice of a PBW-basis, integrates $\tfrac12\{\ ,\ \}$.

The presence of the $\frac{1}{n!}$'s in the symmetrization map should cause concern in any attempt to generalize the use of $\frac12\{\ ,\ \}$ to the positive characteristic situation. To this end, we recall a second method for proving the PBW Theorem (c.f. \cite{serre1965} LA.4.3, \cite{mora1994} 8.2, \cite{degraaf2000} 6.2). This involves the choice of a basis $\mathfrak{g} = k\langle x\rangle = k\langle x_1,\dots,x_n\rangle$ ordered by $x_i < x_{i+1}$ from which we obtain the deformation

$$
f \star_\lambda g \equiv f\cdot g + \lambda\,\pi_<(f, g) \pmod{\lambda^2}.
$$

Here $\pi_<$ is the bi-derivation on $S\mathfrak{g}$ obtained from

```tex
\[
\pi_<(x_i, x_j) := \begin{cases} [x_i, x_j] & i > j,\\ 0 & i \le j, \end{cases}
\qquad x_i, x_j \in \mathfrak{g} \hookrightarrow S\mathfrak{g},
\]
```

so that, for multi-indices $I = (I_1,\dots,I_n)$ and $J = (J_1,\dots,J_n)$, and $\epsilon_k$ the multi-index with $0$s everywhere except a $1$ in the $k$-th slot,

$$
\pi_<(x^I, x^J) = \sum_{i>j} I_i J_j\, x^{I-\epsilon_i}\cdot x^{J-\epsilon_j}\cdot [x_i, x_j].
$$

We will refer to $\pi_<$ as the skewed version of $\frac12\{\ ,\ \}$ with respect to the ordered basis $x$. For comparison, $\frac12\{x^I, x^J\} = \frac12\sum_{i,j} I_i J_j\, x^{I-\epsilon_i}\cdot x^{J-\epsilon_j}\cdot [x_i, x_j]$. In the zero characteristic setting, one can check directly (Ch. 2) that $\pi_<$ and $\frac12\{\ ,\ \}$ are co-homologous in the sense of Hochschild cohomology ([Proposition 2.2.5](#prop:cohomologous)), and thus may be thought of as equivalent. Here $\pi_<$ and $\frac12\{\ ,\ \}$ measure the non-commutativity of the generators $\mathfrak{g}$ of $U\mathfrak{g}$. In the positive characteristic setting, there will be an analogous measurement $\pi_<$ of the non-commutativity.

> **Erratum E1.4.** Typographical: the thesis writes the tensor algebra as "$TG$" in the symmetrization map; it is $T\mathfrak{g}$.
