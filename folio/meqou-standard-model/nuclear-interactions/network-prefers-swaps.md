Read nucleons as the nodes of an electrical network and each strand that an [exchange](#prop:neutral-bonds-least-action) takes from one nucleon to another as a conductor between them. A conductor has no direction, so the network does not see which way a strand runs. All conductances are nonnegative elements of a linearly ordered commutative ring.

Let $Z$ be the set of edges of a cycle through $\ell \ge 3$ nucleons. Compare two exchanges along $Z$:

- *the loop* takes one strand from each nucleon to the next, and puts one conductor $c$ on each of the $\ell$ edges;
- *the swaps without $e$*, for an edge $e$ of $Z$, exchange two strands along every other edge of $Z$, and put two conductors, together $2c$, on each of these $\ell - 1$ edges.

The loop moves $\ell$ strands in one loop. The swaps move $2(\ell - 1)$ strands in $\ell - 1$ loops. The cost is the number of moved strands minus the number of loops, so it is $\ell - 1$ crossings for both.

Let the rest of the network, with conductance $b_f$ on the edge $f$, be the same for both, and write $w_f$ for the total conductance on $f$. For a finite family $F$ of finite sets of edges put $S_F(w) = \sum_{T \in F} \prod_{f \in T} w_f$.

1. *On the average.* Suppose no member of $F$ contains all of $Z$. Then
$$
  \frac1\ell \sum_{e \in Z} S_F(\text{swaps without } e) \;\ge\; S_F(\text{loop}),
$$
   where the inequality is read after multiplication by $\ell$.
2. *Trees and forests.* If every member of $F$ is the edge set of a graph without cycles, then for some edge $e$ of $Z$ the swaps without $e$ have $S_F$ at least as large as the loop.
3. *Energy.* Let $L$ be a function with values in the same ring that is nondecreasing on the positive elements, for example the logarithm over the real numbers, and give the network the energy $-\kappa\,L(S_F(w))$ with $\kappa \ge 0$. In the setting of item 2, if $S_F$ is positive for the loop, some choice of swaps has no more energy than the loop.

The two families that matter are the spanning trees of the complete graph on the nodes, where an edge without a conductor has $w_f = 0$, whose sum is the determinant of the network Laplacian with the row and column of one node removed, and the spanning trees of the complete graph with one more node, the ground, whose sum is the determinant of the Laplacian plus the conductances to ground. This is the matrix-tree theorem [@chaiken1982]. So the logarithm of either determinant, when it is positive for the loop, is a gain that never prefers a one-way loop to every choice of swaps. Swaps make neutral bonds, because one strand goes each way. The loop does not, because each of its bonds carries one strand one way and none back. This sets the network apart from [an equal gain for each bond](#prop:gain-for-neutral-bonds), for which a loop through three nucleons, as soon as it gains anything, beats every exchange made of swaps.

The conductances may depend on the parameter $q$ of the model. Only their being nonnegative is used.

What is not claimed:

- That a nuclear bond has this energy, or how many crossings one unit of it is worth. So it is not shown that a bond forms.
- That the swaps are always available. A nucleon between two swaps gives two strands, and it gives only one to the loop. If its strands are used elsewhere, the comparison does not apply.
- That the best exchange of all is made of swaps. The comparison replaces one loop, with the rest of the network fixed.
- That two neutrons are unbound. With the same conductance for every strand, the same exchange gives two neutrons the energy that it gives a proton and a neutron.
