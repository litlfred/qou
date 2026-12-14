The components of a closed braid are the cycles of the permutation it induces
on the strands, and a crossing $\sigma_g^{\pm 1}$ induces the transposition of
positions $g$ and $g+1$ whatever its sign. So the permutation forgets the signs
and the averaged letters altogether. Proton and neutron blocks have the same
generators, so every branch of every flavour sequence of length $A$ has the
same permutation, and it is enough to compute it once.

**One block.** In $S_3$ write $s_0, s_1$ for the two adjacent transpositions.
The block's generator sequence gives $(s_0 s_1)^3 \cdot s_0 s_0 \cdot s_1
\cdot s_0 s_0$. The first factor is the identity, because $s_0 s_1$ is a
$3$-cycle, and each $s_0 s_0$ is the identity. What is left is $s_1$: a block
fixes its first strand and exchanges the other two. This is where the live word
differs from the older grouped word, whose block $s_0^7 s_1^4 = s_0$ exchanges
the first two strands instead.

**The chain.** Block $k$ acts only on strands $3k, 3k+1, 3k+2$, and the
interface between blocks $k$ and $k+1$ exchanges strands $3k+2$ and $3k+3$. A
strand at $3k+1$ is moved by block $k$ to $3k+2$, then by the interface to
$3k+3$, and nothing later touches it. In the same way $3k+2 \mapsto 3k+1$ and
$3k+3 \mapsto 3k+2$. So $3k+1 \to 3k+3 \to 3k+2 \to 3k+1$ is a $3$-cycle for
each $k \le A-2$. Strand $0$ is fixed, and the last block, with no interface
after it, exchanges $3A-2$ and $3A-1$. Induction on $A$ gives this closed form:
adding a nucleon appends one interface letter and one block, and changes the
permutation only on the last two old strands and the three new ones.

**Counting.** The index $\lfloor (p+2)/3 \rfloor$ is $0$ on strand $0$, $k+1$
on the three strands $3k+1, 3k+2, 3k+3$, and $A$ on the last pair. It is
constant along each cycle, and any two strands with the same index are at most
two steps apart along the cycle. So the cycles are exactly its level sets, and
it takes the $A + 1$ values $0, 1, \dots, A$.

The Lean proves this for every $A$. It builds the signed word from the block
and interface data and shows its generators are those above (`signedWord_gens`).
It computes the permutation in closed form by the induction just described
(`run_wordGens`), proves that two strands share a cycle exactly when they share
the index (`sameOrbit_iff`, and for the signed word of any flavour sequence
`signedWord_sameOrbit_iff`), and counts the cycles: the quotient of the $3A$
strands by "same cycle" has $A + 1$ elements (`orbit_count`).
