Let $\mathcal{P}$ be the category with the generators $S$, $T$, $C$, $D$ and the relations (1)–(5), and write $\delta = (t - t^{-1})/z$.

*From $\mathcal{P}$ to diagrams.* The diagrams of $S$, $T$, $C$, $D$ satisfy the relations. (1) is the skein relation multiplied by the positive crossing. (2) is the third Reidemeister move and (3) is planar isotopy. In (4) the right side is $S$ turned by a quarter, which is the crossing of $\uparrow \downarrow$ that undoes $T$. In (5) $T$ is a negative crossing, so $D\,T\,C$ is a circle with one negative curl, and its value is $t^{-1} \delta$. So there is a monoidal functor $H \colon \mathcal{P} \to \mathcal{OS}(z, t)$.

For the inverse we show that $\mathcal{P}$ is a ribbon category. In the following a strand of $X$ passes over a strand of $Y$ in $c_{X,Y} \colon X \otimes Y \to Y \otimes X$.

*Strands over $E$.* Put $c_{E,E} = S$ and $c_{F,E} = T$, and define $c_{X,E}$ for a word $X$ by moving its letters over $E$ one after the other. These maps are invertible, by (1) and (4). They are natural in $X$. For $S$ this is (2). For $C$ and $D$ it says
$$
  (T \otimes 1_E)(1_F \otimes S)(C \otimes 1_E) = 1_E \otimes C , \qquad (1_E \otimes D)(S \otimes 1_F)(1_E \otimes T) = D \otimes 1_E ,
$$
and both follow from (4) with (3). By (4) $T^{-1}$ is composed of $C$, $S$ and $D$, so the naturality for $T^{-1}$, and then for $T$, follows.

*Strands over $F$.* Let
$$
  c_{X,F} = (1_F \otimes 1_X \otimes D)(1_F \otimes c_{X,E}^{-1} \otimes 1_F)(C \otimes 1_X \otimes 1_F) .
$$
This is natural in $X$ and compatible with products of words, because $c_{X,E}$ is. It is invertible. For this it is enough to take $X = E$ and $X = F$. Since $S^{-1} = S - z$, we have by (4)
$$
  c_{E,F} = T^{-1} - z\,C D ,
$$
and its inverse is $T + z\,t^2\,T C D T$: in
$$
  (T^{-1} - z\,C D)(T + z\,t^2\,T C D T) = 1 + (z t^2 - z - z^2 t^2\,(D T C))\,C D T
$$
the coefficient is zero, because $z^2 t^2\,(D T C) = z^2 t\,\delta = z t^2 - z$ by (5). The product in the other order is $1$ in the same way. For $X = F$, $c_{F,F}$ is $S$ turned by a half turn. A half turn by $C$ and $D$ is an antiautomorphism from the endomorphisms of $E \otimes E$ to those of $F \otimes F$, by (3). So $c_{F,F}$ is invertible like $S$.

*The braiding.* Define $c_{X,Y}$ for a word $Y$ by moving $X$ over its letters one after the other. It is natural in $X$. It is also natural in $Y$: for $C$ and $D$ this is the definition of $c_{X,F}$ together with (3). For $S$ we have to compare the two families $c_{X, E \otimes E}$ and $(S^{-1} \otimes 1_X)\,c_{X, E \otimes E}\,(1_X \otimes S)$. Both are natural in $X$ and compatible with products of words. They agree for $X = E$ by (2). A family of this kind is determined on $F$ by its value on $E$, by its naturality for $C$ and $D$. So they agree for all $X$. Then naturality for $T^{-1}$ and $T$ follows as above. So $c$ is a braiding.

*The twist.* Let $\theta_E = t$, $\theta_F = t$, $\theta_{\emptystrand} = 1$ and $\theta_{X \otimes Y} = c_{Y,X}\,c_{X,Y}\,(\theta_X \otimes \theta_Y)$. This is well defined, and natural for $S$ and $T$, because $c$ is a braiding. For the cup,
$$
  \theta_{F \otimes E}\,C = t^2\,c_{E,F}\,T\,C = t^2\,(1 - z\,D T C)\,C = t^2\,(1 - z t^{-1} \delta)\,C = C ,
$$
since $z \delta = t - t^{-1}$, and in the same way $D\,\theta_{E \otimes F} = t^2\,D\,T\,c_{E,F} = D$. So $\theta$ is natural. By (3) $F$ is a dual of $E$, and $\theta_F = t$ is the dual of $\theta_E = t$. So $\mathcal{P}$ is a ribbon category.

*From diagrams to $\mathcal{P}$.* By the theorem of Reshetikhin and Turaev \cite{reshetikhin-turaev1990}, \cite{turaev1994} there is exactly one monoidal functor from the category of framed oriented tangles to the ribbon category $\mathcal{P}$ that sends $\uparrow$ to $E$, $\downarrow$ to $F$, the cup and the cap above to $C$ and $D$, crossings to the braiding and a curl to the twist. We extend it linearly. It respects the three local relations. By (1) $S - S^{-1} = z$. A positive curl goes to $\theta_E = t$. The cap $F \otimes E \to \emptystrand$ goes to $D\,c_{F,E}\,(\theta_F \otimes 1_E) = t\,D T$, so a circle goes to $t\,D\,T\,C = \delta$. This gives $G \colon \mathcal{OS}(z, t) \to \mathcal{P}$.

*They are inverse.* $G H$ fixes $S$, $T$, $C$ and $D$, so it is the identity. $H$ respects the braiding, the twist and the duality, because this can be checked on $E$ and $F$. So $H G$ is a functor on tangles to $\mathcal{OS}(z, t)$ of the kind in the theorem of Reshetikhin and Turaev: it fixes $\uparrow$, $\downarrow$, the cup and the cap, and respects crossings and curls. The projection from tangles to $\mathcal{OS}(z, t)$ is another one, and by uniqueness $H G$ is the identity. $\blacksquare$
