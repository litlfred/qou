*Let $Y$ be a strand with a [dual](#def:rigid-monoidal-category) whose [exterior powers](#def:strand-degree) at levels $i$, $i+1$, and $i+2$ exist for the scalar $c \in R$.*

1. *There is a unique [raising map](#def:exterior-states) $m_i \colon Y \otimes \Lambda^i Y \to \Lambda^{i+1} Y$ satisfying $m_i \circ (\mathrm{id}_Y \otimes \pi_i) = \pi_{i+1}$.*
2. *Crossing the two added strands multiplies the composite raising map by $c$:*
   $$
     m_{i+1} \circ (\mathrm{id}_Y \otimes m_i) \circ (\beta_{Y,Y} \otimes \mathrm{id}_{\Lambda^i Y}) \;=\; c\; m_{i+1} \circ (\mathrm{id}_Y \otimes m_i) .
   $$
3. *If $Y$ has :refterm[degree]{#strand-degree} $i$, then $m_i = 0$.*
4. *Let $\varphi$ be a natural endomorphism family that is multiplicative along $\otimes$ and equals the identity on $\emptystrand$. If $\varphi_Y = r \cdot \mathrm{id}_Y$, then $\varphi$ acts on $\Lambda^i Y$ by $r^i$.*

Thus the exterior level $i$ behaves as an additive charge under every multiplicative natural family $\varphi$. For a symmetric crossing with $c = -1$, item 2 states that consecutive raising maps anticommute.
