An *exchange* of strands, its *loops*, its *cost* in crossings and its *neutral* bonds are as in [the fewest crossings](#prop:neutral-bonds-least-action). Two nucleons are *bonded* by an exchange when it carries at least one strand from one to the other. The exchange that moves nothing costs nothing, so bonds form only if something is gained. Three ways to count a gain are compared, with values in a linearly ordered commutative ring that contains $\tfrac12$.

1. *For each strand that changes its nucleon.* Let each such strand gain $b/2$ crossings. If $b \le 1$, no exchange is cheaper than none. If $b > 1$, cost minus gain is at least $(1-b)/2$ for each strand present, with equality exactly when every strand swaps with a strand of another nucleon. At equality every bond is neutral, and a nucleon with at most three strands has at most three bonds.
2. *For each bond, whatever it carries.* Let each bond gain $c$. On three nucleons, one loop that takes one strand from each to the next has cost $2$ and three bonds, and they are not neutral. If $2 - 3c < 0$, so that this loop gains, then its cost minus gain is less than that of every exchange made of swaps.
3. *For each crossing.* If each crossing gains more than it costs, the exchanges with the most crossings are cheapest. An exchange of $n \ge 1$ strands costs at most $n - 1$. On seven nucleons with three strands each there is an exchange of cost $20$, the most possible, in which every nucleon is bonded to each of the six others.

Now take strands with two isospin states at $q = 1$, and let $e_{st} = 1 - P_{st}$, where $P_{st}$ exchanges the states of the strands $s$ and $t$. This is the value at $q = 1$ of the bond $q - \sigma$, and it is $2$ on a pair of isospin $0$. Let a set $E$ of pairs of strands be given, and give a real state $\psi$ the energy
$$
  \sum_{\{s,t\} \in E} \bigl( k\,\langle \psi, \psi\rangle - g\,\langle \psi, e_{st}\,\psi\rangle \bigr).
$$

4. *Bonds that share a strand.* If $n$ pairs of $E$ contain the strand $s$, the values of their $e$ add up to at most $(n+1)\,\langle\psi,\psi\rangle$.
5. *One bond on each strand.* If $g \ge 0$ and $g \le k \le 2g$, the energy is at least $\tfrac12(k - 2g)\,\langle\psi,\psi\rangle$ for each strand present, for every $E$ and $\psi$. A complete pairing of the strands into pairs of isospin $0$ reaches this. If $g < k < 2g$ and a state $\psi \neq 0$ reaches it for $E$, then every strand lies in exactly one pair of $E$.
6. *The lower end.* If $k < g$, four strands in a ring, each in two pairs, have a state whose energy is below that bound.

The logarithm of the trace is a gain of the third kind. [Each crossing of one sign that joins a fresh strand](#prop:bond-factor-tree-vs-cycle) multiplies the trace by the same $z$, whichever strand it joins, so $-\log z$ is gained for each crossing. Among exchanges that move the same even number of strands, the weight $z^{m-c}$ with $z < 1$ prefers swaps, but $-\log z$ read as a [binding energy](#prop:binding-functional-is-the-log) is a gain that prefers long loops. The two readings cannot be used together as a reason for neutral bonds.

So for $g < k < 2g$, when the bound is reached, it need not be assumed that a strand has one bond only. It follows, and a nucleon with three strands is then joined to at most three others.

What is not claimed:

- That a nuclear bond has this energy. The sign and the size of $g$, a cost $k$ between $g$ and $2g$, strands that are free to pair outside their nucleon, and no bonds inside a nucleon are premises.
- That the bound in item 5 is always reached. For $g < k < 2g$ a state that reaches it has total isospin $0$, so it needs as many protons as neutrons.
- That two neutrons are unbound. If the strands are free to pair outside their nucleon, two pairs of isospin $0$ between two neutrons have energy $2(k - 2g)$, which is negative for $k < 2g$.
- That two nucleons share at most one pair of strands, or that the strands are divided evenly among more than three neighbours.

The bound in item 4 is known for the Heisenberg antiferromagnet as the star bound, which [@parekh-thompson2021, Theorem 8] states and credits to Anshu, Gosset and Morenz, using a result of Lieb and Mattis.
