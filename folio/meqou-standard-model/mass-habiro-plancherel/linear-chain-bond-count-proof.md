**Scope.** The linear-chain shape of the nucleon blocks, with consecutive blocks joined by a single inter-nucleon crossing, is taken from the construction of the [atomic braid](#def:atomic-braid) and is the premise of the argument. What is proved here is the counting: the number of sub-chains, their bond counts, and the closed form of the aggregate measure. Taking the bond count as the body-order multiplicity $M_n$ in the jet-filtration binding series is the definition of $M_n$ used there; the series itself, and the volumes it multiplies, are not part of this proof.

The idea is that in a chain the only inter-nucleon bonds are the links between neighbours, so every count reduces to counting intervals. The aggregate measure counts pairs (sub-chain, bond inside it), and such a pair is the same thing as a choice of three cut points in a row of $A+1$ slots, which is why a binomial coefficient $\binom{A+1}{3}$ appears.

**Step 1: sub-chains and their bonds.** Number the nucleon blocks $1, \dots, A$ along the chain, so the inter-nucleon bonds are the $A-1$ crossings between blocks $b$ and $b+1$, $1 \le b \le A-1$. A consecutive $n$-nucleon sub-cluster is an interval $\{i, i+1, \dots, i+n-1\}$ with $1 \le i$ and $i + n - 1 \le A$, so there are $A - n + 1$ of them. Inside such an interval the bonds are those between $b$ and $b+1$ for $i \le b \le i+n-2$, which is $n-1$ bonds. No other crossing joins two blocks of the interval, because in a chain a block is bonded only to its neighbours. Hence $M_n = n-1$, independent of where the sub-chain sits.

**Step 2: the aggregate measure counts (sub-chain, bond) pairs.** Summing Step 1 over all body orders $n = 2, \dots, A$,
$$
  \sum_{n=2}^{A} (A-n+1)(n-1)
$$
is the number of pairs $(I, b)$ with $I$ a sub-chain of at least two blocks and $b$ a bond inside $I$. (Sub-chains of one block contain no bond, so including $n=1$ would add $0$.)

**Step 3: those pairs are triples of cut points.** Place $A+1$ cut points $0, 1, \dots, A$ so that block $m$ lies between cut points $m-1$ and $m$, and bond $b$ sits at cut point $b$. A sub-chain $I = \{i, \dots, j\}$ with $i < j$ is the stretch between cut points $i-1$ and $j$, and a bond $b$ lies inside it exactly when $i \le b \le j-1$. So the pair $(I, b)$ determines the three cut points
$$
  i - 1 \;<\; b \;<\; j ,
$$
and conversely any three cut points $a < b < c$ in $\{0, \dots, A\}$ come from exactly one pair, namely $I = \{a+1, \dots, c\}$ with bond $b$ (here $a + 1 \le b < c$, so $I$ has at least two blocks and contains the bond). This bijection gives
$$
  \sum_{n=2}^{A} (A-n+1)(n-1) \;=\; \binom{A+1}{3} \;=\; \frac{(A-1)A(A+1)}{6}.
$$

**Check by induction.** Reindex by $k = n-1$, so the sum is $S(A) = \sum_{k=0}^{A-1} (A-k)k$. Passing from $A$ to $A+1$ adds $1$ to each factor $(A-k)$ and one new term with factor $0$, so $S(A+1) = S(A) + \sum_{k=0}^{A} k = S(A) + \tfrac{A(A+1)}{2}$. With $S(0) = 0$ and $\tfrac{(A-1)A(A+1)}{6} + \tfrac{A(A+1)}{2} = \tfrac{A(A+1)(A+2)}{6}$, the closed form follows. For $A = 4$ the terms are $0 + 3 + 4 + 3 = 10 = \binom{5}{3}$. ∎
