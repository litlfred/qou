Let $V$ be a finite set, $K$ a field, $\kappa : V \times V \to K$ a family of edge weights, and $a : V \to K$ an amplitude with $a_A \neq 0$. Write $(\Delta a)_A = \sum_{B} \kappa_{AB}\,(a_B - a_A)$ for the graph Laplacian. The **discrete quantum pressure** is

$$
  Q_A(a) := -\frac{(\Delta a)_A}{a_A} = -\sum_{B} \kappa_{AB}\left(\frac{a_B}{a_A} - 1\right),
$$

and its gradient is the edge cochain $Q_B - Q_A$. No volume, density per unit volume or metric enters: $Q$ depends only on the weights $\kappa_{AB}$ and the ratios $a_B/a_A$. On a lattice of spacing $h$ with $\kappa = h^{-2}$ it is the discretisation of $-\Delta\sqrt{\rho}/\sqrt{\rho}$, the shape of the [Madelung pressure term](#rem:madelung-fluid) of Madelung \cite{madelung1927} and the quantum potential of Bohm \cite{bohm1952}. It is a different object from the [thermodynamic quantum pressure](#def:quantum-pressure).

**Proposition.**

*(a)* $Q(c\,a) = Q(a)$ for every $c \neq 0$.

*(b)* On the Cartesian product graph $G \,\square\, H$, with weight $\kappa_{AB}$ on $(A,A') \to (B,A')$ and $\mu_{A'B'}$ on $(A,A') \to (A,B')$, the product amplitude $a \otimes b$ has $Q_{(A,A')}(a \otimes b) = Q_A(a) + Q_{A'}(b)$.

*(c)* If $\kappa$ is symmetric, then $2\sum_A a_A^2\, Q_A(a) = \sum_{A,B} \kappa_{AB}\,(a_A - a_B)^2$.

*(d)* If $-(\Delta a)_A + U_A\, a_A = E\, a_A$, then $Q_A(a) = E - U_A$.

*(e)* Let $\kappa_{AB} = N_{AB}$ be the multiplicities of $- \otimes X$ on the simple objects of a tensor category, and let $a_A = d_A$ be quantum dimensions, so that $\sum_B N_{AB}\, d_B = d_X\, d_A$. Then $Q_A(d) = \deg(A) - d_X$ with $\deg(A) = \sum_B N_{AB}$.

*(f)* For the simple objects $V_0, V_1, \dots$ of $\mathrm{Rep}\,U_q(\mathfrak{sl}_2)$ and $X = V_1$, whose fusion graph and quantum dimensions are given by the Clebsch–Gordan rule, every $V_n$ with $n \geq 1$ has $Q_n = 2 - [2]_q = -(q^{1/2} - q^{-1/2})^2$, and $Q_0 = 1 - [2]_q$. The gradient vanishes between bulk vertices and is nonzero only at $V_0$.

*(g)* Let $\kappa_{vv} = 0$, $D_v = \sum_C \kappa_{vC} \neq 0$ and $(\Delta a)_v = 0$. Eliminate $v$ by the star–mesh step of [the reduction proposition](#meqou-foundations:prop:kron-reduction), with new weights $\kappa'_{AB} = \kappa_{AB} + \kappa_{Av}\kappa_{vB}/D_v$ on $V \setminus \{v\}$. Then $Q'_A(a) = Q_A(a)$ for every $A \neq v$.

**Proof.** Part (a): $\Delta$ is linear, so $(\Delta(ca))_A/(ca_A) = (\Delta a)_A/a_A$. Part (b): the neighbours of $(A,A')$ are the $(B,A')$ and the $(A,B')$, and $a_B b_{A'}/(a_A b_{A'}) = a_B/a_A$, $a_A b_{B'}/(a_A b_{A'}) = b_{B'}/b_{A'}$, so the sum splits. Part (c): $a_A^2 Q_A = -a_A(\Delta a)_A$, and summing $\kappa_{AB}\,a_A(a_B - a_A)$ once as written and once with $A, B$ exchanged gives $-\sum \kappa_{AB}(a_A - a_B)^2$. Part (d) is the hypothesis divided by $a_A$. Part (e): $-(\Delta d)_A = \deg(A)\,d_A - \sum_B N_{AB} d_B = (\deg(A) - d_X)\,d_A$. Part (f): the Clebsch–Gordan rule $V_1 \otimes V_n \cong V_{n-1} \oplus V_{n+1}$ (with $V_1 \otimes V_0 \cong V_1$) makes the fusion graph of $V_1$ the half-line $V_0 - V_1 - V_2 - \cdots$ with unit weights, and the quantum dimensions satisfy $d_1 = [2]_q\, d_0$ and $d_{n-1} + d_{n+1} = [2]_q\, d_n$. So $\deg(V_n) = 2$ for $n \geq 1$ and $\deg(V_0) = 1$, and (e) with $d_X = [2]_q = q + q^{-1}$ gives $Q_n = 2 - [2]_q$ and $Q_0 = 1 - [2]_q$. Writing $q = s^2$, $2 - s^2 - s^{-2} = -(s - s^{-1})^2$ because $s \cdot s^{-1} = 1$. The bulk values agree, so $Q_{n+1} - Q_n = 0$ for $n \geq 1$, while the step at $V_0$ is $Q_1 - Q_0 = 1$. Part (g): for $B \neq v$ the new weights add $(\kappa_{Av}/D_v)\sum_{B \neq v} \kappa_{vB}(a_B - a_A)$, and $(\Delta a)_v = 0$ makes this sum $D_v(a_v - a_A)$, so the added term is $\kappa_{Av}(a_v - a_A)$, the term of the removed edge. $\square$

In (c) the right side is a Dirichlet energy, so over an ordered field with $\kappa \geq 0$ the weighted pressure $\sum_A a_A^2 Q_A$ is non-negative and vanishes exactly when $a$ is constant on each connected component. The identity needs a finite graph: for $\mathrm{Rep}\,U_q(\mathfrak{sl}_2)$ at real $q$ the graph is infinite and $\sum_A d_A^2$ diverges. Part (d) is Bohm's balance: the quantum force $-(Q_B - Q_A)$ cancels the force $-(U_B - U_A)$ of the potential. In (e) the balance holds with $E = d_X$ and $U = \deg$, so the vector of quantum dimensions is the stationary amplitude of the fusion graph. In the language of electrical networks, $-(\Delta a)_A = \sum_B \kappa_{AB}(a_A - a_B)$ is the current leaving $A$ at potentials $a$, so $Q_A$ is the conductance to ground that makes $a$ satisfy Kirchhoff's law at $A$; (c) is Tellegen's power balance, and (g) says that hiding a vertex that draws no current leaves the pressure at the visible vertices unchanged.
