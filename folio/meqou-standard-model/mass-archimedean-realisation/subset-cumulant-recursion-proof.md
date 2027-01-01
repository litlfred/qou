**Idea.** All three items are statements about one recursion on the Boolean lattice of subsets, and each is proved by reading that recursion in the right way. Item 1 is the recursion rearranged. Item 2 holds because, when $L$ sees only cardinality, the recursion for a set $S$ involves its proper subsets only through how many there are of each size, and that count is a binomial coefficient. Item 3 sorts the subsets of $S$ into three kinds (inside $\mathcal{A}$, inside $\mathcal{B}$, meeting both) and applies item 1 to each kind. The argument uses only addition and subtraction, so it holds for a set function with values in any commutative ring.

**Item 1 (reconstruction).** The defining recursion says $\mathrm{cum}(S) = L(S) - \sum_{T \subsetneq S} \mathrm{cum}(T)$. Moving the sum to the left and adding the term $T = S$ to it gives

$$
\sum_{T \subseteq S} \mathrm{cum}(T) = L(S).
$$

The recursion is well founded because every $T$ on the right is strictly smaller than $S$. Item 1 holds for every set $S$, and the other two items apply it to sets other than $S$.

**Item 2 (the $c_k$-only recursion).** Suppose $L(S) = f(|S|)$, and define $c_k$ by $c_k = f(k) - \sum_{j<k}\binom{k}{j} c_j$. The claim $\mathrm{cum}(S) = c_{|S|}$ follows by strong induction on $S$. Let $|S| = k$ and assume the claim for every proper subset of $S$. Then

$$
\mathrm{cum}(S) = f(k) - \sum_{T \subsetneq S} c_{|T|} = f(k) - \sum_{j<k} \binom{k}{j}\, c_j = c_k .
$$

The first equality uses the hypothesis on $L$ and the induction hypothesis. The second groups the proper subsets of $S$ by size: there are $\binom{k}{j}$ subsets of size $j$, and the sizes $j < k$ are exactly the proper ones. This is why an exchangeable system needs one input $f(k)$ per size rather than one per subset.

**Item 3 (mixed cumulants vanish across an additive split).** Assume $L(\varnothing) = 0$ and $L(S) = L(S \cap \mathcal{A}) + L(S \cap \mathcal{B})$ for every $S$. Strong induction on $S$ shows that $\mathrm{cum}(S) = 0$ whenever $S$ meets both $\mathcal{A}$ and $\mathcal{B}$. Fix such an $S$ and assume the claim for its proper subsets. Since $\mathcal{A}$ and $\mathcal{B}$ are disjoint and cover the nucleons, each $T \subseteq S$ is of exactly one of three kinds.

- *$T \subseteq \mathcal{A}$.* These are the subsets of $S \cap \mathcal{A}$, so by item 1 their cumulants add up to $L(S \cap \mathcal{A})$.
- *$T \subseteq \mathcal{B}$ and $T \not\subseteq \mathcal{A}$.* These are the nonempty subsets of $S \cap \mathcal{B}$, the empty set having been counted in the first kind. By item 1 their cumulants add up to $L(S \cap \mathcal{B}) - \mathrm{cum}(\varnothing) = L(S \cap \mathcal{B}) - L(\varnothing) = L(S \cap \mathcal{B})$.
- *$T$ meets both $\mathcal{A}$ and $\mathcal{B}$.* For $T \ne S$ the induction hypothesis gives $\mathrm{cum}(T) = 0$, so this kind contributes only $\mathrm{cum}(S)$.

Adding the three contributions and applying item 1 to $S$ itself,

$$
L(S) = L(S \cap \mathcal{A}) + L(S \cap \mathcal{B}) + \mathrm{cum}(S).
$$

By the additivity hypothesis the left side equals the first two terms on the right, so $\mathrm{cum}(S) = 0$.

The base of the induction is built in: the smallest sets meeting both sides are pairs $\{a, b\}$ with $a \in \mathcal{A}$ and $b \in \mathcal{B}$, whose only proper subsets $\varnothing, \{a\}, \{b\}$ each lie on one side, so the third kind contains $S$ alone. This is the same mechanism by which independent random variables have vanishing joint cumulants: additivity across the split leaves nothing for the mixed terms to account for. ∎
