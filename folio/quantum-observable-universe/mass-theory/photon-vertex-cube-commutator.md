*In any group in which $a, b$ satisfy $aba = bab$,*

$$
  (ab^{-1})^3 = a^2\,b^2\,a^{-2}\,b^{-2} .
$$

*With $a = \sigma_0$, $b = \sigma_1$ this says that the cube of the photon vertex $V = \sigma_0\sigma_1^{-1}$ is the commutator $[A_{01}, A_{12}]$ of the pure-braid generators $A_{01} = \sigma_0^2$ and $A_{12} = \sigma_1^2$ of $P_3$.*

**Proof.** Put $D = aba = bab$. Then $Da = bD$ and $Db = aD$, so $D^{-1}$ moves past a letter by exchanging $a$ and $b$; also $b^{-1} = aD^{-1}a$ and $a^{-1} = bD^{-1}b$. Substituting and moving every $D^{-1}$ to the right gives $(ab^{-1})^3 = a^2b^3a^3b\,D^{-3}$ and $a^2b^2a^{-2}b^{-2} = a^2b^3a^2baba\,D^{-4}$ after cancelling. The two agree because $bab\cdot ba = aba \cdot ba = ab\,D$. $\square$

The word $V^3 = (\sigma_0\sigma_1^{-1})^3$ is the Borromean core of the proton ([photon factorisations](#prop:borromean-photon-factorisations)). Its image in the abelianisation $P_3^{\mathrm{ab}} \cong \mathbb{Z}^3$, whose coordinates are the pairwise linking numbers of the closure, is zero, and it lies in the commutator subgroup $[P_3, P_3]$. By Kohno's theorem the associated graded of the lower central series of $P_3$, tensored with $\mathbb{Q}$, is the enveloping algebra of the Drinfeld–Kohno Lie algebra $\mathfrak{t}_3$, so the leading term of $V^3$ is the bracket $[t_{01}, t_{12}]$ in degree two. That bracket is nonzero, since $\mathfrak{t}_3$ is the direct sum of the central line spanned by $t_{01} + t_{02} + t_{12}$ and the free Lie algebra on $t_{01}, t_{12}$. A pure word is linking-neutral exactly when it lies in $[P_n, P_n]$, that is, in Lie degree at least two.
