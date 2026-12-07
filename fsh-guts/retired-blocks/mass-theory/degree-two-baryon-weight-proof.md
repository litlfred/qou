**Proof sketch.** This is a motivation for the value $\beta_2 = -2[3]_q$,
not a derivation: a derivation would compute the coefficient of $\Phi_2$
from the [Wedderburn mass formula](#thm:wedderburn-mass-formula) itself,
and that computation is not given here. The sketch accounts for the two
factors of $-2[3]_q$ separately.

*The factor $[3]_q$.* The baryon has three colour channels, the three
roots $c_1, c_2, c_3$ of the colour-tube cubic. A degree-2 term in the
mass formula is built from the second elementary symmetric function
$\sigma_2 = \sum_{i<j} c_i c_j$, which has one term for each pair of
channels, $\binom{3}{2} = 3$ in all. Replacing this count by its
$q$-analogue gives $[3]_q = (q^3 - q^{-3})/(q - q^{-1})$, which tends to $3$
as $q \to 1$. The replacement of $3$ by $[3]_q$ is the step a derivation
would have to justify.

*The factor $-2$.* Each $\mathfrak{p}\mathfrak{n}$ crossing is assigned
$c = 2$ so that coefficients stay integral, and $\beta_2$ carries the
compensating factor $2$. The negative sign is likewise fixed by the
normalisation. Both are conventions of the formula's normalisation,
not consequences of the argument above.

Multiplying the two factors gives $\beta_2 = -2[3]_q$. $\square$
