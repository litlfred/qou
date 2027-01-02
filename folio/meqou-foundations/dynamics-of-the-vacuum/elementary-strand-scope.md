**Three conditions on one turn.** Let $Y$ be a strand with only scalar endomorphisms, a trivial determinant and a carrier. Then

$$
  M \text{ has infinite order} \;\Longrightarrow\; \text{the force of } Y \text{ on itself is not zero} \;\Longrightarrow\; M \neq \mathrm{id} .
$$

The last condition is axiom W3 (Chirality), one of the conditions on a [fundamental strand](#def:fundamental-object). Neither arrow can be turned around.

Take one strand with the Kauffman crossing, whose eigenvalues are $A$ and $-A^{-3}$.

- *$M \neq \mathrm{id}$ without a force.* For $A = i$ in the complex numbers both eigenvalues of $M$ are $-1$, and $M = -\mathrm{id}$. A turn is a sign, two turns undo it, and the strand exerts no force on itself. The doublet in [the existence result](#prop:quantum-observable-universe-exists) at $q^2 = -1$ also has $M = -\mathrm{id}$, though it has more endomorphisms than the scalars.
- *A force without infinite order.* For $A$ a root of unity of order $5$, finitely many full turns are the identity by item 5 of [the proposition](#prop:elementary-strand-force). The eigenvalues $A^2$ and $A^{-6}$ of $M$ are different, so one turn is not a phase.

**What infinite order leaves out.** By items 4 and 5 of [the proposition](#prop:elementary-strand-force) it excludes every finite model, such as a model over a finite ring, as well as crossings over an integral domain whose two eigenvalues are distinct roots of unity. Axiom W3 allows these whenever one full turn is not the identity: the existence result asks only that $q^2 \neq 1$. So being elementary is a condition on particular strands here, and not a part of the definition of a fundamental strand.

**Not the same as idempotent.** The turn $M$ is invertible, so $M \circ M = M$ holds only when $M = \mathrm{id}$. To say that $M$ is not idempotent is to say $M \neq \mathrm{id}$.
