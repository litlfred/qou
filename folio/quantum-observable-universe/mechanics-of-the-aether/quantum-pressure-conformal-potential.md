*Let $K$ be a commutative ring, $V$ a finite set, $\kappa \colon V\times V \to K$ edge weights, $(\Delta f)_A = \sum_B\kappa_{AB}(f_B - f_A)$, and let $Q_A = -a_A^{-1}(\Delta a)_A$ be the [discrete quantum pressure](#prop:discrete-quantum-pressure) of an amplitude $a\colon V \to K^\times$. Put $w_{AB} = \kappa_{AB}\,a_B\,a_A^{-1}$ and let $\Delta_w$ be the Laplacian with weights $w$. For every $f\colon V \to K$:*

*(a) $a_A^{-1}\,(\Delta(af))_A = (\Delta_wf)_A - Q_A\,f_A$ for every $A \in V$. In particular $Q_A = 0$ if and only if $(\Delta a)_A = 0$.*

*(b) If $\kappa_{AB} = \kappa_{BA}$ for all $A$ and $B$, then*
$$
  \sum_{A,B}\kappa_{AB}\,(a_Af_A - a_Bf_B)^2 \;=\; \sum_{A,B}\kappa_{AB}\,a_Aa_B\,(f_A - f_B)^2 \;+\; 2\sum_A a_A^2\,Q_A\,f_A^2 .
$$

So the quantum pressure is the zero-order term that appears when the Laplacian is conjugated by the amplitude. The case $f = 1$ of (a) is the definition $\Delta a = -Q\,a$, and part (c) of [the discrete quantum pressure](#prop:discrete-quantum-pressure) is the case $f = 1$ of (b).

Part (b) has the shape of Lichnerowicz's formula $D^2 = \nabla^*\nabla + \tfrac14R$ \cite{lichnerowicz1963}. The left side is the form of $D^*D$ for $D = d\circ a$, the first sum on the right is the form of a connection Laplacian for the measure $a^2$, and $Q$ stands where the scalar curvature stands. The analogy concerns the shape only: $D$ acts on functions and not on spinors, and $Q$ is not shown to be the curvature of anything.
