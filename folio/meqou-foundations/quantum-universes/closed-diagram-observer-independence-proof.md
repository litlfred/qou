The only part of a monoidal natural transformation that sees the unit object is its unit axiom, $\eta_{\mathbf{1}} \circ \varepsilon_F = \varepsilon_G$: the transformation must carry $F$'s identification of the unit to $G$'s. Everything follows from this together with naturality.

*Item 1.* For $G = F$ the unit axiom reads $\gamma_{\mathbf{1}} \circ \varepsilon_F = \varepsilon_F$, and $\varepsilon_F$ is invertible, so $\gamma_{\mathbf{1}} = \mathrm{id}$.

*Item 2.* $\hat F$ conjugates $F(s)$ by a fixed isomorphism, and $F$ preserves identities and composition, so $\hat F$ does too.

*Item 3.* Solving the unit axiom for $\varepsilon_G^{-1}$ gives $\varepsilon_G^{-1} \circ \eta_{\mathbf{1}} = \varepsilon_F^{-1}$. Naturality of $\eta$ at $s$ is $\eta_{\mathbf{1}} \circ F(s) = G(s) \circ \eta_{\mathbf{1}}$. Hence
$$
  \hat G(s) = \varepsilon_G^{-1}\, G(s)\, \varepsilon_G = \varepsilon_G^{-1}\, G(s)\, \eta_{\mathbf{1}}\, \varepsilon_F = \varepsilon_G^{-1}\, \eta_{\mathbf{1}}\, F(s)\, \varepsilon_F = \varepsilon_F^{-1}\, F(s)\, \varepsilon_F = \hat F(s).
$$
The same naturality square at an open $f \colon X \to X$ is the intertwining relation; there is no unit axiom at $X$, so nothing removes $\eta_X$ from it.
