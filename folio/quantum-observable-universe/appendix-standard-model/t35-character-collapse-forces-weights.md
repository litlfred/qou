*Let $K$ be a commutative ring and $q \in K$ a unit. Put*
$$
S_1 = \begin{pmatrix} q & 1 \\ 0 & -q^{-1} \end{pmatrix}, \qquad S_2 = \begin{pmatrix} -q^{-1} & 0 \\ 1 & q \end{pmatrix}.
$$

1. *(A representation of $H_3(q)$.) $S_i^2 = (q - q^{-1})S_i + 1$ for $i = 1, 2$, and $S_1S_2S_1 = S_2S_1S_2$.*
2. *(Hook character.) $\operatorname{tr}\bigl((S_1S_2)^5\bigr) = -1$ for every unit $q$.*
3. *(Weights.) For $a, b, c \in \mathbb Q$:*
$$
a\,q^{10} + b\,(-1) + c\,q^{-10} \;=\; q^{10} - q^{-10} \ \text{ for every } q \in \mathbb Q^\times \iff (a, b, c) = (1, 0, -1).
$$

The one-dimensional representations $\sigma_i \mapsto q$ and $\sigma_i \mapsto -q^{-1}$ of $H_3(q)$ give $(\sigma_1\sigma_2)^5$ the characters $q^{10}$ and $q^{-10}$, and part 2 gives the hook $-1$, so part 3 is a statement about the actual three block characters of the torus word $T(3, 5) = (\sigma_1\sigma_2)^5$. It shows that the collapse to $q^{10} - q^{-10} = (q - q^{-1})[10]_q$ used in the [zero-mode conjecture](#conj:em-coupling-bring-zero-mode) requires the weights symmetric minus antisymmetric with the hook dropped. It does not show that the photon coupling carries those weights; that half stays open.
