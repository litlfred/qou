[The exactness proposition](#prop:sw-classical-jet-exactness) shows that classical jets of order $n \geq 1$ have no periods, so a prolongation with periods must be of another kind. A $q$-difference prolongation is the natural candidate. It has not been constructed. Two facts narrow the search.

*Rescaling does not fix the colour curve.* The scalar gauge of $q$-difference modules acts on a cubic $X^3 + a_2X^2 + a_1X + a_0$ by $(a_2, a_1, a_0) \mapsto (t a_2, t^2 a_1, t^3 a_0)$. Over an ordered commutative ring with $t > 1$ the only cubic it fixes is $X^3$, and for $z \geq 0$ it moves [the colour cubic](#prop:color-elliptic), because $a_2 = z + 1$ is positive (`dvrsz_twisted_gauge_cubic_nonstability`). So the colour curve is not invariant under this gauge, and a construction has to use it as data and not as a fixed point.

*The premise and its first consequence.* The Lean class `QDifferenceJetBundleProlongationPremise` concerns two sequences $c_n$ and $b_n$ in a commutative ring and asks for $b_0 \neq 0$ and

$$
  c_{m+2}\, b_{m+2} = b_{m+1} + b_m \qquad (m \geq 0),
$$

where $c_n$ is meant to be the quantum integer $[n]$ and $b_n$ the period at vertical degree $n$. Classical jets give $b_n = 0$ for $n \geq 1$. The equation at $m = 0$ then forces $b_0 = 0$, so they fail the premise. The Lean theorem checks this for the zero sequence. The class says nothing about differentials or curves: that the $b_n$ are periods on the colour curve is the intended reading and not a field of the class. No instance is given.
