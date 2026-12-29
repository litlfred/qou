The idea is that the crossing sorts the strands. A long product of $L$, $V$, $W$ and their duals can be reordered until all the $L$ stand together, then all the $V$, then all the $W$. After that each sector can be studied alone, and in each sector the determinant stops the ladder.

*Item 1.* Call an object *spread* when it is a direct summand of a finite sum of products $A \otimes B \otimes E$ as in the statement. The unit and the strands are spread, because two of the three factors may be $\mathbf{1}$. A summand of a finite sum of spread objects is spread. For a tensor product, the braiding moves the middle factors past each other,
$$
  (A \otimes B \otimes E) \otimes (A' \otimes B' \otimes E') \;\cong\; (A \otimes A') \otimes (B \otimes B') \otimes (E \otimes E'),
$$
and each bracket on the right lies in its own sector. The tensor product distributes over sums, so the product of two spread objects is spread. Everything built from the strands is reached by these steps. For the second claim, the objects transparent to a fixed $Z$ contain $\mathbf{1}$ and are closed under duals, tensor products and summands, as in [the proof for a single sector](#prop:sector-independence). If they contain $L$, $V$ and $W$, they contain all that is built from them.

*Item 2.* [The force of a strand on an object is zero exactly when they meet by a phase](#prop:phase-or-force). By assumption $V$ does not meet itself by a phase, and neither does $W$. Between different sectors the double braiding is the identity, which is a phase, so [there is no force](#prop:sector-independence).

*Item 3.* By the definition of degree, every antisymmetric morphism on $V^{\otimes 3}$ and on $W^{\otimes 4}$ is zero. Bending one factor to the target turns an antisymmetric morphism on one more factor into one on these, so it is zero as well, and so on for every higher level.

*Items 4 to 6* are finite checks. There are twelve positions. The sum $i + j$ is even at the six listed, with $1 + 1 + 6 + 3 + 3 + 2 = 16$ states and hypercharges $0, 1, \tfrac16, -\tfrac23, \tfrac13, -\tfrac12$, all different. The sum $(3 - i) + (2 - j) = 5 - (i + j)$ has the opposite parity, and $-\tfrac{3-i}{3} + \tfrac{2-j}{2} = \tfrac{i}{3} - \tfrac{j}{2}$. For the masses, the doublets have $i = 1$ and $i = 3$. The partner of $i = 1$ needs $i' = 2$, and the partner of $i = 3$ needs $i' = 0$, since $i' = 3$ occurs in matter only with a doublet. In both cases $j'$ is $0$ or $2$. $\square$
