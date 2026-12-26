*Call integers $N \ge 1$, $h \ge 0$ and a list $m_1, \dots, m_k$ with $m_i \ge 2$ and $m_i \mid N$ branching data in genus $g$ if*

$$
  2g + 2N \;=\; 2Nh + 2 + \sum_{i=1}^{k} \bigl(N - N/m_i\bigr),
$$

*the equation that [the Hurwitz bound](#prop:hurwitz-bound-combinatorial-surface) derives from a group action. Then:*

*(i) every branching data in genus $4$ with $N \ge 120$ has $h = 0$ and $k = 3$, and $(N, \{m_1, m_2, m_3\})$ is one of $(252, \{2,3,7\})$, $(144, \{2,3,8\})$ and $(120, \{2,4,5\})$;*

*(ii) Bring's regular map, with $120$ darts, has genus $4$; the group $S_5$ has order $120 = 40\,(4-1)$ and is a quotient of the triangle group $\Delta^+(2,4,5) = \langle a, b \mid a^2 = b^4 = (ab)^5 = 1 \rangle$, with $a$ and $b$ sent to the edge reversal and the vertex rotation of the map; and $(N, h, m) = (120, 0, (2,4,5))$ is branching data in genus $4$;*

*(iii) every homomorphism from $\Delta^+(2,3,7) = \langle a, b \mid a^2 = b^3 = (ab)^7 = 1 \rangle$ to an abelian group is trivial.*

Part (i) only solves the equation; it does not decide which solutions come from actual actions. The first two are excluded by group theory: by Kimura's classification of group actions in genus $4$ [@kimura2003] no group acts with signature $(0; 2,3,7)$ or $(0; 2,3,8)$, so $S_5$ of order $120$ is the largest automorphism group in genus $4$. That step is cited, not proved here. Part (iii) is the perfectness half of Macbeath's observation that a group attaining Hurwitz's bound is a perfect quotient of $\Delta^+(2,3,7)$ [@macbeath1961]. Bring's surface realises the third case.
