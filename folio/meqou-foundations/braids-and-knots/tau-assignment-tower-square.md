Let $\iota_{34}$ denote the inclusion of the $H_3$ normal-form module
into the $H_4$ normal-form module by extension with zero, the
$24$-element basis being ordered with the $H_3$ basis as its prefix. At
the monodromy point $q = i$ write $N_n = \sigma - i$ for the Jordan
nilpotent of the generator action on the rank-$n$ module. Then the
tower data commute at every level:

1. **action**: $\iota_{34}$ intertwines the generator actions on the
   two modules;
2. **nilpotent**: $\iota_{34} \circ N_3 = N_4 \circ \iota_{34}$;
3. **trace**: the rank-4 Markov trace restricts along $\iota_{34}$ to
   the rank-3 Markov trace;
4. **assignment**: the rank-4 $\tau$-assignment onto the genus-4
   $H^{1,0}$ model restricts along $\iota_{34}$ to the rank-3
   assignment, and likewise for the conjugate $H^{0,1}$ partner;
5. **surjectivity**: the image of either assignment is the full
   three-dimensional isotypic slot of $H^{1,0}$, with witnesses at
   rank 4 obtained by pushing rank-3 witnesses forward along
   $\iota_{34}$.

The commuting square extends to arbitrary Coxeter systems. For any generator subset $J$, extension by zero along the parabolic coset decomposition intertwines both the generator actions and the $q = i$ nilpotents. Whenever a marked pair $(s_i, s_j)$ satisfies $m_{ij} = 3$ and $s_i \neq s_j$, an assignment obeying all four laws exists on the full group and on every parabolic subgroup containing the pair; it factors through the base-rung assignment via restriction to the six-element cell, and the resulting restriction square commutes. Kernel exactness (the isomorphism between the semisimple quotient and the isotypic slot) holds at the base rung $n = 3$, whereas at higher rungs the assignment factors through a larger semisimple quotient without being injective on it.

Pair-independence fails already at the $A_3$ rung: the two braid pairs define distinct assignments, because the indicator state of the longest cell element of one pair maps into the isotypic slot under that pair's assignment and maps to zero under the other's. Instead, distinct pairs are linked by two proved classes of coherence morphisms: symmetries of the Coxeter matrix and conjugations carrying one marked pair onto another. Each induces a group endomorphism along which the target pair's assignment equals the pullback of the source pair's. By contrast, the orientation-reversing swap $(s_i, s_j) \mapsto (s_j, s_i)$ permutes the six-element cell by an index involution, and no map on the isotypic target (linear or otherwise) completes its square.

On the category of marked pairs and marking-preserving group homomorphisms, the assignments therefore form a natural transformation from the contravariant state functor to the constant isotypic functor. Because both proved edge classes are invertible, this natural transformation restricts to the core groupoid of marked pairs, replacing a single pair-independent map by a groupoid-equivariant family. Groupoid edges inside a common parabolic subgroup paste compatibly with parabolic restriction squares, and every edge intertwines the Markov trace of the cell restriction, making trace values invariant across marked-pair orbits.
