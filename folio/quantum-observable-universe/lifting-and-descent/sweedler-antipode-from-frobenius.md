Let $k$ be a commutative ring, $H_4$ [Sweedler's Hopf algebra](#prop:sweedler-hopf-algebra) with comultiplication $\Delta$, counit $\varepsilon$ and antipode $S$, and $\lambda$ its [Frobenius form](#prop:sweedler-frobenius-nakayama). Let $\Lambda = X + GX$.

1. $G\Lambda = \varepsilon(G)\,\Lambda$ and $X\Lambda = \varepsilon(X)\,\Lambda$, and $\lambda(\Lambda) = 1$.
2. $\Delta\Lambda = X \otimes 1 + G \otimes X + GX \otimes G + 1 \otimes GX$.
3. For every $a \in H_4$,
$$
  S(a) = \lambda(a)\,X + \lambda(aX)\,G + \lambda(aG)\,GX + \lambda(aGX)\,1,
$$
which is $\sum \Lambda_{(1)}\, \lambda\bigl(a\,\Lambda_{(2)}\bigr)$ read off part 2.
4. $S(S(a)) = G a G$ for every $a$; in particular $S(S(X)) = -X$.

So the antipode of Sweedler's algebra is the composite of its two Frobenius dualities, the integral $\Lambda$ and the form $\lambda$ normalised by $\lambda(\Lambda) = 1$, as Collins and Duncan show for every finite-dimensional Hopf algebra over a field. Here the statement holds over any commutative ring, and since $S^2$ is conjugation by $G$ rather than the identity, the formula does more than repeat the group-algebra case.
