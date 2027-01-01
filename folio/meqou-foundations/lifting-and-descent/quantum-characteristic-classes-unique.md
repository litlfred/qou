Let $\mathcal{S}$ be a site with a final object $X$, for instance the open sets of a space $X$, let $1 \to \mathcal{B} \to \mathfrak{G}' \xrightarrow{\pi} \mathfrak{G} \to 1$ be a central extension of gerbes on $\mathcal{S}$ as in the definition of the [quantum characteristic classes](#def:quantum-characteristic-classes), and let $x$ be an object of $\mathfrak{G}$ over $X$. On a cover $\{U_\alpha\}$ of $X$ choose

- *local lifts*: objects $y_\alpha$ of $\mathfrak{G}'$ over $U_\alpha$ with isomorphisms $\theta_\alpha \colon \pi(y_\alpha) \to x|_{U_\alpha}$;
- *isomorphisms on overlaps*: $\xi_{\alpha\beta} \colon y_\alpha \to y_\beta$ over $U_\alpha \cap U_\beta$ with $\pi(\xi_{\alpha\beta}) = \theta_\beta^{-1}\theta_\alpha$, compatible with restriction.

Then:

1. There is exactly one Čech $2$-cocycle $c$ of $\mathcal{B}$ on the cover with $\xi_{\beta\gamma}\,\xi_{\alpha\beta} = c_{\alpha\beta\gamma}\;\xi_{\alpha\gamma}$ on triple overlaps.
2. On one cover with fixed local lifts, two choices of the isomorphisms $\xi_{\alpha\beta}$ give cohomologous cocycles on that cover.
3. The class of $c$ in $\check{H}^2(X, \mathcal{B})$, the direct limit over the covers of $X$, depends only on $x$: any two covers, with any local lifts and any isomorphisms on their overlaps, give the same class.

So if $x_n$ has such data on some cover, its quantum characteristic class $\kappa_n$ is uniquely determined: it is the image of the class of $c$ in $H^2(\mathcal{S}, \mathcal{B}_n)$. Local lifts always exist after a refinement of the cover. The isomorphisms $\xi_{\alpha\beta}$ exist locally on each overlap, but not always on a whole overlap of some cover; that they do is the assumption.
