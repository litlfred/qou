*The coproduct of the coend.* Let $M$ and $N$ be matrices over algebras $B$ and $B'$ that intertwine $D$. The tensor power of the matrix $P_{ij} = \sum_k M_{ik} \otimes N_{kj}$ over $B \otimes B'$ factors as the tensor power of $M$ times that of $N$, taken in separate tensor factors. So $P$ intertwines $D$ as well. Applied to two copies of the universal matrix $u$, this says that $u_{ij} \mapsto \sum_k u_{ik} \otimes u_{kj}$ kills the relations, so it descends to $\mathrm{Coend}(D)$. Coassociativity and the counit $u_{ij} \mapsto \delta_{ij}$ hold on the generators, so they hold on the whole algebra.

*The relations.* Let $\omega = \bigl(\begin{smallmatrix} 0 & 1 \\ -q & 0 \end{smallmatrix}\bigr)$. The cup and the cap both have matrix $\omega$. A $2 \times 2$ matrix $M$ over an algebra intertwines the cup exactly when $M_{a0}M_{b1} - q\,M_{a1}M_{b0} = \omega_{ab}$ for all $a, b$, and it intertwines the cap exactly when $M_{0a}M_{1b} - q\,M_{1a}M_{0b} = \omega_{ab}$. For $M = \bigl(\begin{smallmatrix} \alpha & \beta \\ \gamma & \delta \end{smallmatrix}\bigr)$ these eight equations read:

- cup, $(a,b) = (0,0)$ and $(1,1)$: $\alpha\beta = q\beta\alpha$ and $\gamma\delta = q\delta\gamma$;
- cap, $(0,0)$ and $(1,1)$: $\alpha\gamma = q\gamma\alpha$ and $\beta\delta = q\delta\beta$;
- cup, $(0,1)$: $\alpha\delta - q\beta\gamma = 1$;
- cap, $(0,1)$: $\alpha\delta - q\gamma\beta = 1$;
- cup, $(1,0)$: $\gamma\beta - q\delta\alpha = -q$;
- cap, $(1,0)$: $\beta\gamma - q\delta\alpha = -q$.

The two equations for $(0,1)$ together say $\alpha\delta - q\beta\gamma = 1$ and $\beta\gamma = \gamma\beta$. Given $\beta\gamma = \gamma\beta$, the two equations for $(1,0)$ both say $\delta\alpha - q^{-1}\beta\gamma = 1$. So the eight equations are equivalent to the seven defining relations of $\mathcal{O}_q(SU(2))$.

*Part 1.* By the previous step, $u \mapsto \bigl(\begin{smallmatrix} \alpha & \beta \\ \gamma & \delta \end{smallmatrix}\bigr)$ respects the relations of the coend, and $(\alpha, \beta, \gamma, \delta) \mapsto (u_{00}, u_{01}, u_{10}, u_{11})$ respects those of $\mathcal{O}_q(SU(2))$. The two maps are inverse on generators, so they are inverse algebra isomorphisms.

*Part 2.* Both coproducts are matrix-coefficient coproducts for the generating matrix: the coend's by construction, and that of $\mathcal{O}_q(SU(2))$ by [part 1 of the matrix-coefficient coproducts](#prop:matrix-coefficient-coproducts). Two algebra maps that agree on generators are equal.
