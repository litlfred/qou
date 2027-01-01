*Let $K$ be a commutative ring, $\mathcal{A}$ an associative $K$-algebra and $\varphi : \mathcal{A} \to K$ a linear functional. For a linear map $X$ call*
$$
  \mathcal{E}_X(u) = \varphi(X u \cdot u) + \varphi(u \cdot X u)
$$
*the energy rate of the flow $\dot u = Xu$, the derivative of $\varphi(u^2)$ along it.*

*(a) If $X(fg) = X(f)\,\theta(g) + f\,X(g)$ for a linear map $\theta$ and $\varphi \circ X = 0$, then $\mathcal{E}_X(u) = \varphi\bigl(X u \cdot (u - \theta u)\bigr)$ for every $u$.*

*(b) Let $\theta$ be an algebra endomorphism with $\varphi \circ \theta = \varphi$ and $c \in K^\times$. Then $D = c^{-1}(\theta - \mathrm{id})$ satisfies the hypotheses of (a), and $\mathcal{E}_D(u) = -c\,\varphi(Du \cdot Du)$.*

*(c) If $\theta$ is an automorphism with $\varphi \circ \theta = \varphi$, then $C = c^{-1}(\theta - \theta^{-1})$ has $\mathcal{E}_C(u) = 0$ for every $u$ and every $c \in K^\times$.*

*(d) Let $K$ be an ordered field, $0 < q \neq 1$, $\mathcal{A} = \mathcal{O}_q(\mathrm{SU}(2))$ and $\varphi = h$ [the Haar functional](#meqou-foundations:prop:oq-su2-haar-functional). For $s \in K^\times$ and $c > 0$ the field $X = c^{-1}(\mathrm{id} - \theta_{s^2, s^{-2}})$ has $h \circ X = 0$ and $\mathcal{E}_X(u) = c\,h(Xu \cdot Xu)$, and $\mathcal{E}_X(u) \le 0$ when $u^* = u$.*

The vector fields of a covariant calculus on $\mathcal{O}_q(\mathrm{SU}(2))$ obey a twisted Leibniz rule \cite{woronowicz1987-twisted-su2}, so their transport does not conserve $\varphi(u^2)$ by itself. Part (b) says how much is lost for a one-sided $q$-difference: an exact identity, first order in the step $c$. The sign belongs to the direction of the difference and not to the algebra, since replacing $c$ by $-c$ replaces $D$ by $-D$; this is the difference between upwind and downwind schemes. Part (c) says that the balanced difference, the one behind the balanced $q$-integers, loses nothing. The [$q$-Navier–Stokes equation](#def:q-navier-stokes) is written with a $q$-connection that has not been computed on $\mathcal{O}_q(\mathrm{SU}(2))$, so these are budgets of the named fields and not yet of its advection term.
