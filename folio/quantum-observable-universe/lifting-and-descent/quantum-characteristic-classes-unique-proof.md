Two morphisms of $\mathfrak{G}'$ with the same source, the same target and the same image in $\mathfrak{G}$ differ by a unique section of $\mathcal{B}$, because $\mathcal{B}$ is the kernel of $\pi$ on automorphisms. This section is central: it commutes with every morphism of $\mathfrak{G}'$. Every choice in the construction is compared by such a section, and centrality turns the comparison into a coboundary.

*Item 1.* On a triple overlap both $\xi_{\beta\gamma}\,\xi_{\alpha\beta}$ and $\xi_{\alpha\gamma}$ are morphisms $y_\alpha \to y_\gamma$ with image $\theta_\gamma^{-1}\theta_\alpha$, so they differ by a unique section $c_{\alpha\beta\gamma}$ of $\mathcal{B}$. Since the $\xi$ are compatible with restriction and $c$ is unique, $c$ is compatible with restriction as well. On a quadruple overlap compute $\xi_{\gamma\delta}\,\xi_{\beta\gamma}\,\xi_{\alpha\beta}$ in two ways, and move the central sections to the front:
$$
  c_{\alpha\beta\gamma}\,c_{\alpha\gamma\delta}\;\xi_{\alpha\delta} \;=\; \xi_{\gamma\delta}\,\xi_{\beta\gamma}\,\xi_{\alpha\beta} \;=\; c_{\beta\gamma\delta}\,c_{\alpha\beta\delta}\;\xi_{\alpha\delta} .
$$
This is the cocycle identity.

*Item 2, for one family of local lifts.* Let $\xi$ and $\xi'$ be two choices of isomorphisms between the same $y_\alpha$. They have the same images, so $\xi'_{\alpha\beta} = \beta_{\alpha\beta}\,\xi_{\alpha\beta}$ for sections $\beta_{\alpha\beta}$ of $\mathcal{B}$, and
$$
  c'_{\alpha\beta\gamma} = c_{\alpha\beta\gamma}\;\beta_{\alpha\beta}\,\beta_{\beta\gamma}\,\beta_{\alpha\gamma}^{-1} .
$$
So $c$ and $c'$ are cohomologous.

*Item 2, for a refinement.* Let $V_j \to U_{\rho(j)}$ be a refinement with local lifts $z_j$ over $V_j$, and let $p_j \colon z_j \to y_{\rho(j)}|_{V_j}$ be isomorphisms compatible with the maps to $x$. Then $p_k^{-1}\,\xi_{\rho(j)\rho(k)}\,p_j$ are isomorphisms on the overlaps for the $z_j$. In the product of two of them the inner $p$ cancel, and a central section passes through the outer ones, so their cocycle is the restriction of $c$.

*Item 2, in general.* Take two covers with local lifts $y_\alpha$ and $y'_\mu$. Where both are defined, $\pi(y_\alpha)$ and $\pi(y'_\mu)$ are isomorphic, through $x$. Isomorphisms lift locally from $\mathfrak{G}$ to $\mathfrak{G}'$, so there is a common refinement $\{V_j\}$ on which $y_{\rho(j)}$ and $y'_{\rho'(j)}$ are both isomorphic to one object $z_j$, compatibly with the maps to $x$. By the preceding step the restrictions of $c$ and $c'$ to $\{V_j\}$ are cocycles of isomorphisms between the same local lifts $z_j$, and by the step before it they are cohomologous. So $c$ and $c'$ have the same class in the direct limit. This is the argument of \cite[Lemma 4.12]{yekutieli2010}. $\square$
