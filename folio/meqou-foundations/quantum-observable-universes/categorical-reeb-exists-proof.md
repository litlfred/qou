The idea is that a left-invariant form is determined by its value at the unit of the group, so its contraction with a left-invariant vector field is a constant, and that constant can be computed at the unit.

*The contraction is a constant.* By definition $\iota_\xi \varTheta_y = \sum S(y_{(1)})\,\xi(y_{(2)})$. Left invariance of $\xi$ says that $\sum y_{(1)} \otimes \xi(y_{(2)})$ is the coproduct of the single element $\xi(y)$. So the sum is $\sum S(x_{(1)})\,x_{(2)}$ for $x = \xi(y)$, and the antipode axiom makes this $\varepsilon(x) \cdot 1$. This is item 1, and only the invariance of $\xi$ was used, not a Leibniz rule.

*The form is left-invariant.* The left coaction sends $\varTheta_y$ to $\sum S(y_{(2)})\,y_{(3)} \otimes S(y_{(1)})\,dy_{(4)}$. The first factor collapses by the antipode axiom, and what remains is $1 \otimes \varTheta_y$.

*Existence.* Item 2 is the case $\varepsilon(\xi(y)) = 1$. Left invariance also gives $\xi(y) = \sum y_{(1)}\,\varepsilon(\xi(y_{(2)}))$, so $\xi \neq 0$ means that $\varepsilon \circ \xi \neq 0$. Over a field some $y$ can then be scaled to give the value $1$. On $\mathcal{O}(\mathrm{SU}(2))$ with $\xi(\alpha) = \alpha$, the value at $y = \alpha$ is $\varepsilon(\alpha) = 1$, and $\varTheta_\alpha = S(\alpha)\,d\alpha + S(\beta)\,d\gamma = \delta\,d\alpha - \beta\,d\gamma$.

*No form without a torus direction.* If $\xi = 0$ then $\iota_\xi(a\,db) = a\,\xi(b) = 0$ for all $a$ and $b$, so every one-form contracts to $0$, which differs from $1$ because $A \neq 0$. $\square$
