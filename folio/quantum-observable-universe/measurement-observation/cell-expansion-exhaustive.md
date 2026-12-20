*Let $O$ be an observable on the finite clusters of a set of sites, with values in an abelian group.*

1. *Every cluster is the sum of its cell terms: $O(X) = \sum_{S \subseteq X} \varphi_O(S)$ for every finite $X$.*
2. *No other expansion exists: if a family $\psi$ satisfies $O(X) = \sum_{S \subseteq X} \psi(S)$ for every $X$, then $\psi = \varphi_O$.*
3. *A model that sums weights $w$ over a family $\mathcal{P}$ of cells has cell terms $w$ on $\mathcal{P}$ and $0$ off $\mathcal{P}$. So on every cluster outside $\mathcal{P}$ the cell term of the observable equals the cell term of the residual $O - \text{model}$: the residual's expansion names the missing cells, one cluster at a time.*

The first two parts are Möbius inversion on the lattice of finite subsets. The third follows from the second, and it is what turns "is anything missing?" into a finite computation. One evaluates the observable on the sub-clusters, inverts, and compares with the model cluster by cluster.
