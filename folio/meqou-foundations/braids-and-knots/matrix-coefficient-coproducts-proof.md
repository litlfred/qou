*Uniqueness.* Two algebra maps out of $A$ that agree on a generating set are equal. The condition $\Delta(M_{ij}) = \sum_k M_{ik} \otimes M_{kj}$ fixes $\Delta$ on every entry of $M$, so when the entries generate $A$ it fixes $\Delta$.

*The three cases.* In each case the entries of $M$ are the generators together with $0$ and $1$, so they generate. It remains to expand $\sum_k M_{ik} \otimes M_{kj}$ entry by entry and compare it with the given coproduct.

1. For $\mathcal{O}_q(SU(2))$, the four entries give $\alpha \otimes \alpha + \beta \otimes \gamma$, $\alpha \otimes \beta + \beta \otimes \delta$, $\gamma \otimes \alpha + \delta \otimes \gamma$ and $\gamma \otimes \beta + \delta \otimes \delta$. These are the defining formulas.
2. For $H_4$, the entry $(1,1)$ gives $G \otimes G$ and the entry $(1,2)$ gives $G \otimes X + X \otimes 1$. The entries $(2,1)$ and $(2,2)$ give $0 = \Delta(0)$ and $1 \otimes 1 = \Delta(1)$. The counit sends $G$ and $1$ to $1$ and sends $X$ and $0$ to $0$, which is $\delta_{ij}$ on the entries.
3. For $R[X]$, the entry $(1,2)$ gives $1 \otimes X + X \otimes 1$, and the other entries are $0$ and $1$.

In each case the free algebra on symbols $u_{ij}$, with $\Delta(u_{ij}) = \sum_k u_{ik} \otimes u_{kj}$, is a bialgebra, and the map $u_{ij} \mapsto M_{ij}$ is onto $A$. So the statement says that this surjection carries the free coproduct to the given one.
