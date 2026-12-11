# Is the q^2 per closing triangle a writhe/framing correction? (scope a, nothing wired, nothing Derived)
Preregistration first: `computations/probes/edge_share_writhe_framing/PREREGISTRATION.md`; exact sympy probe and witness in the same directory. Builds on PR 12337 (z_D = q^2 tau(e)) and PR 12293 (mixed-handed Tait star, letters used unchanged; 12293 not yet merged, its audit read from its branch).

## Exact results (zero residuals)
1. **q^2 is one kink.** With sigma = q - e, ptr(sigma) = q delta - 1 = q^2 and ptr(sigma^-1) = q^-2. A single positive kink costs exactly q^2, so z_D = q^2 tau(e) = tau(e) times one positive kink.
2. **The two admissible mixed Y-Delta patterns give the two weights.** With the 12293 unit-corrected scalar S = -q/W: ex1 star (s,s,s^-1) -> triangle (s,s^-1,s^-1): W = -(q^2+1)/q^2, **S = z_D**. ex2 star (s,s^-1,s^-1) -> triangle (s,s,s^-1): W = -(q^2+1), **S = tau(e) = 1/delta**. Both close the Potts condition identically. S(ex1)/S(ex2) = q^2 exactly. Writhe change of the replacement is -2 (ex1) and +2 (ex2).
So the writhe does produce q^2, and it is exactly the difference between the two mixed patterns.

## Verdict against the preregistered bar
The bar (12293 letters fix ONE closing weight) **fails**, as predicted. The letters admit both z_D and tau(e); production z_D is the ex1 pattern (replacing the star by a triangle with net writhe -1 while the star had +1), tau(e) the mirror. Nothing in the letters selects ex1 over ex2, and the two weights score 3.43 % (z_D) versus 13.68 % (tau(e)) mean error (PR 12337), so picking ex1 because it scores is selection against the target. What is gained: the production per-triangle weight is now pinned to one explicit choice of crossing chirality in the Y-Delta move, equivalently a net +1 framing of the 2-cell boundary; and the earlier suspicion that a framing unit is missing is answered: it is exactly q^2 per kink and exactly the ex1/ex2 gap.
## Not done
Which chirality the 2-cell boundary has (positive crossing sigma is the corpus convention for the photon/positive letters; a derived link between that convention and ex1 is not established and would be the next step); the exponent n_t/n_e and shared edges are untouched; the star's own value is still not a Markov step (12293).
