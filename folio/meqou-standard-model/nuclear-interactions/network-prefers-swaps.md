Read nucleons as the nodes of an electrical network and each strand that an [exchange](#prop:neutral-bonds-least-action) takes from one nucleon to another as a conductor between them. All conductances are nonnegative elements of a linearly ordered commutative ring.

Let $Z$ be the set of edges of a cycle through $\ell \ge 3$ nucleons. Two exchanges along $Z$ have the same cost of $\ell - 1$ crossings:

- *the loop* takes one strand from each nucleon to the next, and puts one conductor $c$ on each of the $\ell$ edges;
- *the swaps without $e$*, for an edge $e$ of $Z$, exchange two strands along every other edge of $Z$, and put two conductors, together $2c$, on each of these $\ell - 1$ edges.

Let the rest of the network, with conductance $b_f$ on the edge $f$, be the same for both, and write $w_f$ for the total conductance on $f$. For a finite family $F$ of finite sets of edges put $S_F(w) = \sum_{T \in F} \prod_{f \in T} w_f$.

1. *On the average.* Suppose no member of $F$ contains all of $Z$. Then
$$
  \frac1\ell \sum_{e \in Z} S_F(\text{swaps without } e) \;\ge\; S_F(\text{loop}),
$$
   where the inequality is read after multiplication by $\ell$.
2. *Trees and forests.* If every member of $F$ is the edge set of a graph without cycles, then for some edge $e$ of $Z$ the swaps without $e$ have $S_F$ at least as large as the loop.
3. *Energy.* Let $L$ be nondecreasing on the positive elements, for example a logarithm, and give the network the energy $-\kappa\,L(S_F(w))$ with $\kappa \ge 0$. In the setting of item 2, if $S_F$ is positive for the loop, some choice of swaps has no more energy than the loop, at the same cost in crossings.

The two families that matter are the spanning trees, whose sum is the determinant of the network Laplacian with the row and column of one node removed, and the spanning trees of the network with one more node, the ground, whose sum is the determinant of the Laplacian plus the conductances to ground. This is the matrix-tree theorem [@chaiken1982]. So the logarithm of either determinant is a gain that never prefers a one-way loop to every choice of swaps. Swaps make neutral bonds, and the loop does not. This sets the network apart from [an equal gain for each bond](#prop:gain-for-neutral-bonds), for which a loop through three nucleons beats all swaps.

Nothing is asked of $q$ except that the conductances are not negative.

What is not claimed:

- That a nuclear bond has this energy, or how many crossings one unit of it is worth. So it is not shown that a bond forms.
- That the swaps are always available. Inside the chain a nucleon gives two strands to the swaps and only one to the loop. If its strands are used elsewhere, the comparison does not apply.
- That the best exchange of all is made of swaps. The comparison replaces one loop, with the rest of the network fixed.
- That two neutrons are unbound. With the same conductance for every strand, two neutrons and a proton with a neutron have the same energy.
