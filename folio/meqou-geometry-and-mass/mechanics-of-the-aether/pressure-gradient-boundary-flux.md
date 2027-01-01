*Let $K$ be a commutative ring, $V$ a finite set, $\kappa\colon V\times V \to K$ symmetric weights, $\Phi\colon V \to K$ and $U \subseteq V$. Then*
$$
  \sum_{A,B\in U}\kappa_{AB}(\Phi_B - \Phi_A) = 0, \qquad
  \sum_{A\in U}\sum_{B\in V}\kappa_{AB}(\Phi_B - \Phi_A) = \sum_{A\in U}\sum_{B\notin U}\kappa_{AB}(\Phi_B - \Phi_A) .
$$
*In particular this holds for the [quantum-pressure gradient](#prop:relational-quantum-pressure-gradient) $\Phi_B - \Phi_A = Q_B - Q_A$ of any amplitude $V \to K^\times$.*

This is the divergence theorem on a graph \cite{lyons-peres2016}. The forces between two vertices of $U$ cancel in pairs, so the total weighted pressure force on a region is read off its boundary. It is linear in $\Phi$, unlike the [boundary pairing](#prop:quantum-pressure-boundary-pairing), which is quadratic.
