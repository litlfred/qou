Each nucleon holds some quark strands. An *exchange* is a permutation of all the strands: the strand that starts at $s$ ends where $\sigma(s)$ started. A strand *moves* when $\sigma(s) \ne s$, and the moved strands fall into loops. Write $m$ for the number of moved strands and $c$ for the number of loops. A braid whose strands close up in these loops needs at least $m - c$ crossings, and a positive braid attains this number when the strands may be placed in any order. Crossings inside a nucleon that move no strand are not counted. Call $m - c$ the *cost* of the exchange. Say that a bond is neutral when the numbers of strands it takes out of and brings into each of its nucleons differ by a multiple of three, as in [the port budget](#prop:port-budget-neutral-nucleons).

1. *Least cost.* The cost is at least $m/2$, with equality exactly when the strands move in swaps: every loop has two strands.
2. *Neutral bonds.* At equality every bond carries as many strands one way as the other, so every bond is neutral. At equality, a nucleon with at most three strands also has at most three bonds. An exchange with a bond that is not neutral costs strictly more than $m/2$.
3. *The circle.* On the circle of seven nucleons, where each sends one strand to each of the next three, all $21$ strands move, and every such exchange costs at least $14$. Ten swaps move $20$ strands and cost $10$.
4. *Weights.* Give an exchange the weight $z^{m-c}$, one factor $z > 0$ for each crossing. Among exchanges that move the same even number of strands, the ones made of swaps weigh most when $z < 1$ and least when $z > 1$; every other exchange weighs strictly less, or strictly more. With the Markov value $z = q^3/(q^2+1)$, $q > 0$, the condition $z < 1$ is $q^3 < q^2 + 1$.

For positive braids the number of crossings is the action of [the least-action principle](#meqou-foundations:prop:least-action-principle). So among exchanges that move a given even number of strands, each realised by a positive braid with its strands freely placed, those of least action are the ones made of swaps, and none of their bonds fails to be neutral. For an odd number a loop of three strands is left over, and its bonds need not be neutral.

What is not claimed:

- Exchanges that move different numbers of strands are not compared. The one that moves none costs nothing, so least action does not by itself bind two nucleons.
- A swap inside one nucleon costs the same as a swap between two, so least action does not prefer a bond even when $m$ is fixed.
- This is not a statement about [the $q$-ILP with a fixed number of strands](#meqou-foundations:def:fixed-strand-q-ilp). That problem asks the strands of each particle to close on themselves, which excludes every exchange between nucleons, swaps included.
- The three bonds of item 2 are a limit. Nothing here divides the strands of a nucleon evenly among more than three neighbours.
