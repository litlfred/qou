Pauling's count multiplies the freedom of the hydrogens by the probability that a molecule's local constraint holds, and treats the constraints of different molecules as independent. The value $W_1 = \tfrac32$ is the result of that counting rule, derived below step by step.

**The unconstrained count.** Take $N$ molecules. Each molecule has four hydrogen bonds, and each bond joins two molecules, so there are $4N/2 = 2N$ bonds. With one hydrogen per bond, each hydrogen sits near one end of its bond or the other, which gives $2^{2N} = 4^N$ arrangements before any condition on the molecules is imposed.

**The local constraint.** A molecule is intact when exactly two of its four bonds have the hydrogen at its own end, its two donor bonds; the other two are its acceptor bonds, along the directions of the lone pairs of [the H$_2$O braid](#def:h2o-molecular-braid). Of the $2^4 = 16$ ways the four nearby positions can be filled, exactly $\binom{4}{2} = 6$ have two hydrogens near the molecule. So a randomly chosen arrangement satisfies the constraint at a given molecule with probability $\tfrac{6}{16} = \tfrac38$.

**The independence step.** Assume the $N$ constraints hold independently. The number of arrangements satisfying all of them is then
$$
  W \;=\; 4^N \Bigl(\tfrac{3}{8}\Bigr)^{N} \;=\; \Bigl(\tfrac{3}{2}\Bigr)^{N},
$$
so the multiplicity per molecule is $W_1 = 4 \cdot \tfrac38 = \tfrac32$. The same number arises when orientations are counted first. Each molecule chooses its two donor bonds in $\binom42 = 6$ ways, giving $6^N$ choices, and each of the $2N$ bonds then carries exactly one hydrogen with probability $\tfrac12$, so $W = 6^N(\tfrac12)^{2N} = (\tfrac32)^N$. There are two bonds per molecule, which is the factor $(\tfrac12)^2$ in the statement's $\binom42(\tfrac12)^2$. The entropy follows from Boltzmann's relation, $S = k\ln W = Nk\ln\tfrac32$, which is $R\ln\tfrac32$ per mole.

**Status of the independence step.** Neighbouring molecules share a bond, so their constraints are correlated, and the independence assumption is an approximation. The argument therefore proves the identities $\binom42 = 6$ and $\binom42(\tfrac12)^2 = \tfrac32$ exactly and establishes $\tfrac32$ as Pauling's independent-constraint multiplicity. The exact number of ice-rule configurations of the lattice per molecule is a different quantity, which this counting does not compute. The comparison with calorimetry after the statement is a comparison with measurement and is not part of the proof. $\qquad\blacksquare$
