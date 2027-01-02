*(a)* Since $\varphi \circ X = 0$, $0 = \varphi(X(u^2)) = \varphi(Xu \cdot \theta u) + \varphi(u \cdot Xu)$. Adding $\varphi(Xu \cdot u) - \varphi(Xu \cdot \theta u)$ to both sides gives the claim.

*(b)* From $\theta(fg) = \theta(f)\theta(g)$, $\theta(fg) - fg = (\theta f - f)\,\theta g + f\,(\theta g - g)$, which is the twisted rule. Invariance gives $\varphi(Du) = c^{-1}(\varphi(\theta u) - \varphi(u)) = 0$. In (a), $u - \theta u = -c\,Du$.

*(c)* $\varphi(\theta u \cdot u) = \varphi\bigl(\theta^{-1}(\theta u \cdot u)\bigr) = \varphi(u \cdot \theta^{-1}u)$, and in the same way $\varphi(u \cdot \theta u) = \varphi(\theta^{-1}u \cdot u)$. So the four terms of $c\,\mathcal{E}_C(u)$ cancel in pairs.

*(d)* The Haar functional is invariant under every $\theta_{u,v}$, so (b) applies with $-c$ in place of $c$. For $u^* = u$ the element $Xu$ satisfies $h(Xu \cdot Xu) = -h(y^*y)$ for a torus translate $y$ of $Xu$, because the star inverts torus weights, and $h(y^*y) \ge 0$ by [positivity](#meqou-foundations:prop:oq-su2-haar-positive). $\square$
