Koide's relation expresses block equipartition on three strands. For $u = (u_0, u_1, u_2)$ write $\lVert u \rVert^2 = u_0^2 + u_1^2 + u_2^2$ and $S = u_0 + u_1 + u_2$; the Koide quotient is $Q(u) = \lVert u \rVert^2 / S^2$, and its cleared form $3\lVert u \rVert^2 = 2S^2$ says $Q(u) = 2/3$ without dividing. The singlet projection of $u$ is $3P_{\mathbf{1}}u = S\,(1, 1, 1)$ and the doublet projection is $3P_{\mathrm{std}}u = 3u - S\,(1, 1, 1)$. Inter-generation operators act after transcription $\tau : \mathbf{C} \to \mathbf{Mod}_R$, on the full endomorphism algebra $\operatorname{End}_R(\tau(V)^{\otimes 3})$, where the canonical trace is the module trace $\operatorname{tr}_R$.

**Proposition.** *Let $R$ be a commutative ring and $u \in R^3$. Let $f$ be a cyclic $R$-linear functional, $f(AB) = f(BA)$, on the full matrix algebra $\operatorname{End}_R(\tau(V)^{\otimes 3})$; fix a diagonal matrix unit $E$ and put $c = f(E)$. Assume:*

- *(nondegenerate weight) $12c$ is a unit of $R$; in particular $2$ and $3$ are units, and $f \neq 0$ unless $R = 0$;*
- *(rank) $n = \dim \tau(V)$ satisfies the classical exterior-rank condition $\operatorname{rank}\Lambda^2\tau(V) = \binom{n}{2} = 1$ of [the quantum observable universe](#meqou-foundations:def:quantum-observable-universe);*
- *(dimension weights) the singlet and doublet sector weights are the dimension weights $w_{\mathrm{s}} = c\,(n^3 - 2n)$ and $w_{\mathrm{m}} = c \cdot 2n$;*
- *(sector balance) $\lVert 3P_{\mathrm{std}}u \rVert^2\, w_{\mathrm{s}} = \lVert 3P_{\mathbf{1}}u \rVert^2\, w_{\mathrm{m}}$.*

*Then $f = c\,\operatorname{tr}_R$, $n = 2$ ([spin labels](#meqou-foundations:prop:spin-labels)), and $3\lVert u \rVert^2 = 2S^2$, the cleared form of $Q(u) = 2/3$.*

*Proof.* The idea is that the balance condition is one linear equation between $\lVert u \rVert^2$ and $S^2$ whose coefficients are the two sector weights, and rank two makes those weights equal, which forces the ratio $2/3$.

*The functional.* Let $E_{ij}$ be the matrix units. For $i \neq j$, $E_{ij} = E_{ii}E_{ij}$ and $E_{ij}E_{ii} = 0$, so cyclicity gives $f(E_{ij}) = f(E_{ij}E_{ii}) = 0$. For any $i$, $E_{ii} = E_{ij}E_{ji}$ and $E_{jj} = E_{ji}E_{ij}$, so $f(E_{ii}) = f(E_{jj})$, and all diagonal units take the value $c$. By linearity $f(A) = \sum_i c\,A_{ii} = c\,\operatorname{tr}_R A$.

*Rank two.* $\binom{n}{2} = 1$ means $n(n-1) = 2$. For $n \le 1$ the left side is $0$ and for $n \ge 3$ it is at least $6$, so $n = 2$.

*The balance.* From the two projections, $\lVert 3P_{\mathbf{1}}u \rVert^2 = 3S^2$ and $\lVert 3P_{\mathrm{std}}u \rVert^2 = \sum_i (3u_i - S)^2 = 9\lVert u \rVert^2 - 6S^2 + 3S^2 = 9\lVert u \rVert^2 - 3S^2$. So the balance reads $(9\lVert u \rVert^2 - 3S^2)\,w_{\mathrm{s}} = 3S^2 w_{\mathrm{m}}$, that is
$$
  9\lVert u \rVert^2\, w_{\mathrm{s}} = 3S^2\,(w_{\mathrm{s}} + w_{\mathrm{m}}).
$$
At $n = 2$ the dimension weights are $w_{\mathrm{s}} = c(8 - 4) = 4c$ and $w_{\mathrm{m}} = 4c$, so the equation becomes $36c\,\lVert u \rVert^2 = 24c\,S^2$, which is $12c \cdot 3\lVert u \rVert^2 = 12c \cdot 2S^2$. Cancelling the unit $12c$ gives $3\lVert u \rVert^2 = 2S^2$.

The unit hypothesis cannot be dropped: if $c = 0$, both weights vanish, the balance holds for every $u$, and the conclusion fails, for example at $u = (1, 0, 0)$ over any nonzero $R$. $\square$

How the dimension weights arise from the Schur–Weyl decomposition, the general-rank quotient, the pre-transcription Markov curve and other readings are in the [readings remark](#rem:koide-fibre-generation-weight-readings); the comparison with measured lepton masses is in the [comparison remark](#rem:koide-fibre-generation-weight-comparison).
