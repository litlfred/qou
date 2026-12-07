**Proof.** The genus is read off from the Euler characteristic, and the automorphism bound is then Hurwitz's theorem at that genus. Everything rests on the identification of the categorical Euler characteristic $\mathrm{tr}(\mathrm{id}_A)=-6$ with the topological Euler characteristic of the base curve, which the statement takes as a hypothesis; the argument does not derive it.

Granted that identification, $M_0$ is a compact connected Riemann surface with $\chi_{\mathrm{eu}}(M_0)=-6$. As a closed orientable surface of genus $g$ it has a cell structure with one vertex, $2g$ edges and one face, so $\chi_{\mathrm{eu}}(M_0)=2-2g=2(1-g)$, the same value Gauss--Bonnet gives for any metric on it. Setting $2(1-g)=-6$ gives $g=4$. Since $g\ge2$, Hurwitz's theorem \cite{hurwitz1892} bounds the automorphism group of a compact Riemann surface of genus $g$ by $84(g-1)$, here $252$.

The bound does not select the genus: it holds for every $g\ge2$ and grows with $g$, so the genus is fixed by the Euler characteristic alone, and the bound only constrains which genus-$4$ curves can occur. Bring's curve, with automorphism group $S_5$ of order $120$, satisfies it.

The Lean declaration takes the relation $\chi=2(1-g)$, the value $\chi=-6$ and Hurwitz's inequality as hypotheses, and derives $g=4$ and the bound $252$ from them. $\square$
