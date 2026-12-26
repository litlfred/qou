*Let $F = V \oplus W^*$ have five lines with charges $y_1, \dots, y_5$ summing to $0$ (the trivialised $\Lambda^5 F$), and give a basis state $S \subseteq \{1, \dots, 5\}$ of $\Lambda F$ the charge $y_S = \sum_{i \in S} y_i$.*

1. *The complement, which is the Hodge star on basis states, negates the charge, $y_{S^c} = -y_S$, and swaps $\Lambda^{\mathrm{even}}$ and $\Lambda^{\mathrm{odd}}$ ($16$ states each). The charge multiset of $\Lambda^{\mathrm{odd}}$ at $y$ is that of $\Lambda^{\mathrm{even}}$ at $-y$.*
2. *A pair move $S \mapsto S \,\triangle\, P$ with $|P| = 2$ keeps $|S| \bmod 2$, and two states are joined by pair moves iff they have the same parity.*
3. *Of the four unions of these blocks ($\emptyset$, the two halves, everything), exactly the two halves are nonempty and contain no state together with its complement.*
4. *The even half contains the vacuum $\emptyset$ and is closed under disjoint union; the odd half is not.*

So once one generation is a fermionic Fock space acted on by fermion bilinears, the matter content must be one half. Which half is the sign convention of electric charge (part 1), and the even half is the one that is a subalgebra (part 4). This is input 1 of [the determinant proposition](#prop:quark-hypercharge-from-determinant), reduced to the Fock-space hypothesis that the octonionic and spinor constructions also take as given [@baez-huerta2010; @furey2016].

> **Scope.** That one generation is the Fock space $\Lambda(V \oplus W^*)$ and that interactions act by bilinears is assumed, not derived from the axioms. Part 2 is the combinatorial shadow of the two half-spin modules of $\mathrm{Spin}(10)$, which are not constructed here.
