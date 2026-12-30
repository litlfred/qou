Let $L = K_1 \cup K_2 \subset S^3$ be a two-component link with a chosen orientation. For $\varepsilon \in \{+1, -1\}$ let $L_\varepsilon$ be the oriented link obtained by keeping the orientation of $K_1$ and multiplying the orientation of $K_2$ by $\varepsilon$. The oriented link $L_\varepsilon$ *bounds an annulus* if there is an embedded annulus $A \subset S^3$ whose oriented boundary is $L_\varepsilon$.

The :defterm[orientation-annulus index]{#orientation-annulus-index} of $L$ is

$$
  \operatorname{gen}(L) \;=\; \#\bigl\{\, \varepsilon \in \{+1,-1\} \;:\; L_\varepsilon \text{ does not bound an annulus} \,\bigr\} \;\in\; \{0, 1, 2\}.
$$

Reversing the orientation of $K_2$ exchanges $L_{+1}$ and $L_{-1}$, and reversing both components carries the boundary of an annulus to the boundary of the same annulus with the opposite orientation. So $\operatorname{gen}(L)$ depends only on the unoriented link.

An annulus is a connected surface of genus $0$ with two boundary circles. When $L$ is non-split, every minimal Seifert surface of $L_\varepsilon$ is connected, so $L_\varepsilon$ bounds an annulus exactly when its Seifert genus $g(L_\varepsilon)$ is $0$. The index therefore counts the orientations of $L$ of positive Seifert genus:

$$
  \operatorname{gen}(L) \;=\; \#\bigl\{\, \varepsilon : g(L_\varepsilon) > 0 \,\bigr\}.
$$
