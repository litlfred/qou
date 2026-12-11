**Proof.** Every item comes down to moving a morphism on one tensor factor past a morphism on the other. Morphisms on different factors commute, by the interchange law $(1 \otimes f) \circ (h \otimes 1) = (h \otimes 1) \circ (1 \otimes f)$.

**Item 1.** Since whiskering is additive and $j \circ \eta = 0$, we get $(j \otimes 1) \circ (\eta \otimes 1) = (j \circ \eta) \otimes 1 = 0$. So subtracting $(\eta \otimes 1) \circ \lambda_X^{-1}$ from $\delta_X$ before applying $j \otimes 1$ changes nothing.

**Item 2.** Apply $\varepsilon \otimes 1_Y$ to both terms of $\mathrm{Def}(f)$. In the first term, interchange moves $\varepsilon \otimes 1$ past $1_A \otimes f$, and the counit axiom for $X$ turns $(\varepsilon \otimes 1) \circ \delta_X$ into $\lambda_X^{-1}$. This leaves $(1_{\mathbf{1}} \otimes f) \circ \lambda_X^{-1}$. In the second term, the counit axiom for $Y$ gives $\lambda_Y^{-1} \circ f$. The two agree by naturality of the unitor, so the difference is $0$. In words, both terms of the defect have the same zeroth-order part, namely $f$ itself, so the defect has none.

**Item 3.** In $(1_L \otimes f) \circ (j \otimes 1) \circ \delta_X$, interchange moves $j \otimes 1$ to the left of $1 \otimes f$, which gives $(j \otimes 1) \circ (1_A \otimes f) \circ \delta_X$. The second term is $(j \otimes 1) \circ \delta_Y \circ f$ as it stands. Since composition is bilinear, the difference is $(j \otimes 1) \circ \mathrm{Def}(f)$. If $f$ is colinear, its defect is $0$, and so is the connection defect.

**Item 4.** The connection defect is the coaction defect for the object $L$ and the family $\nabla$ in place of $A$ and $\delta$. The [composition rule](#lem:coaction-defect-composition) uses no property of that family, so it applies as stated. $\square$
