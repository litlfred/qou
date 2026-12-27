The class does not depend on choices because every choice that can be changed is changed either by a section of the central kernel or by conjugation. The first changes the cocycle $c$ by a Čech coboundary, and the second does not change it at all.

*Item 1.* Let $\xi$ and $\xi'$ be two choices of lifts on the same cover. Both lie over the same $g_{\alpha\beta}$, so on each double overlap $\beta_{\alpha\beta} = \xi'_{\alpha\beta}\,\xi_{\alpha\beta}^{-1}$ maps to the identity and is a section of $\mathcal{B}$. Write $\xi' = \beta\,\xi$ and move the central factors $\beta$ to the front:
$$
  c'_{\alpha\beta\gamma} = \beta_{\alpha\beta}\,\beta_{\beta\gamma}\,\beta_{\alpha\gamma}^{-1}\; c_{\alpha\beta\gamma} = (\delta\beta)_{\alpha\beta\gamma}\; c_{\alpha\beta\gamma} .
$$
So the two cocycles are cohomologous.

*Item 3.* Pass to the common refinement $\{V_j\}$. Restricting $g$ and $\xi$ to it restricts $c$, so we may write $g$, $g'$, $\xi$, $\xi'$ for the restrictions. An isomorphism between the objects is a family of sections $h_j$ of $\mathcal{G}$ over $V_j$ with $h_j\, g_{jk} = g'_{jk}\, h_k$. By hypothesis $h_j$ is the image of a section $\tilde h_j$ of $\mathcal{E}$. Put $\xi''_{jk} = \tilde h_j\, \xi_{jk}\, \tilde h_k^{-1}$. This is a lift of $h_j\, g_{jk}\, h_k^{-1} = g'_{jk}$, and in its cocycle the inner factors cancel:
$$
  \xi''_{jk}\,\xi''_{kl}\,(\xi''_{jl})^{-1} = \tilde h_j\,\bigl(\xi_{jk}\,\xi_{kl}\,\xi_{jl}^{-1}\bigr)\,\tilde h_j^{-1} = c_{jkl},
$$
because $c_{jkl}$ is central. So $\xi''$ and $\xi'$ are two lifts of the same cocycle $g'$, with cocycles $c$ and $c'$, and item 1 applies.

*Item 2.* Let the refinement $V_j \subseteq U_{\rho(j)} \cap U_{\rho'(j)}$ be given by two maps $\rho$ and $\rho'$. The cocycle identity for $g$ gives
$$
  g_{\rho'(j)\rho(j)}\; g_{\rho(j)\rho(k)} = g_{\rho'(j)\rho(k)} = g_{\rho'(j)\rho'(k)}\; g_{\rho'(k)\rho(k)} ,
$$
so $h_j = g_{\rho'(j)\rho(j)}$ is an isomorphism between the two restrictions of $g$. It lifts to $\tilde h_j = \xi_{\rho'(j)\rho(j)}$, and item 3 applies.

*The class.* By items 1 to 3 the cocycles attached to one object agree up to coboundaries on a common refinement, so they define one element of the Čech group, the direct limit of the groups of the covers. Its image in $H^2(\mathcal{S}, \mathcal{B})$ is $\kappa_n$ \cite{yekutieli2010}. $\square$
