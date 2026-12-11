*For $j \in \tfrac12\mathbb{Z}_{\ge 0}$ let $V_j$ be the irreducible representation of $\mathrm{SU}(2)$ of spin $j$, of dimension $2j + 1$ (equivalently, of $\mathfrak{sl}_2\mathbb{C}$). For spins $j$ and $j'$,*

$$
  V_j \otimes V_{j'} \;\cong\; \bigoplus_{k = |j - j'|}^{j + j'} V_k ,
$$

*with $k$ running in integer steps and each summand occurring once. For $j = j'$ the summand $V_k$, $0 \le k \le 2j$, lies in $\mathrm{Sym}^2(V_j)$ when $k \equiv 2j \pmod 2$ and in $\Lambda^2(V_j)$ otherwise.*

**Proof.** See \cite{fulton-harris1991}. Both sides have the same character, as the weights $-j - j', \dots, j + j'$ are counted with multiplicity on each side. For the placement, the characters of $\mathrm{Sym}^2(V_j)$ and $\Lambda^2(V_j)$ are computed from the weights of $V_j$ and compared with those of the $V_k$, which splits the summands by the parity of $2j - k$. $\square$
