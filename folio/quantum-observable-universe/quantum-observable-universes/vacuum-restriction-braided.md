*Let $\mathbf{C}$ be a braided monoidal category with braiding $\beta$, let $X, Y$ be objects, and suppose $Y$ has a split vacuum: morphisms $\eta \colon \mathbb{1} \to Y$ and $\varepsilon \colon Y \to \mathbb{1}$ with $\varepsilon \circ \eta = \mathrm{id}_{\mathbb{1}}$. Write $\iota = (X \otimes \eta) \circ \rho_X^{-1} \colon X \to X \otimes Y$ and $\pi = \rho_X \circ (X \otimes \varepsilon) \colon X \otimes Y \to X$, and define the* vacuum restriction

$$
  r \colon \mathrm{End}(X \otimes Y) \to \mathrm{End}(X), \qquad r(F) = \pi \circ F \circ \iota .
$$

*Then:*

1. *$r$ retracts whiskering: $r(f \otimes Y) = f$ for every $f \in \mathrm{End}(X)$.*
2. *$r$ is an $\mathrm{End}(X)$-bimodule map: $r\bigl((g \otimes Y) \circ F \circ (f \otimes Y)\bigr) = g \circ r(F) \circ f$.*
3. *$r$ is multiplicative on the vacuum stabiliser: if $F \circ \iota = \iota \circ h$ for some $h \in \mathrm{End}(X)$, then $r(G \circ F) = r(G) \circ r(F)$ for every $G$.*
4. *The double braiding restricts to the identity: $r(\beta_{Y,X} \circ \beta_{X,Y}) = \mathrm{id}_X$, for all $X$ and $Y$.*

No transparency hypothesis and no linear structure is used. This is the general form of the restriction maps of the causal presheaf: restriction is the expectation onto the vacuum sector, as in the algebraic approach of Haag and Kastler, and it exists in every braided monoidal category with a split vacuum.
