Let $\mathfrak{S}_q$ be the :refterm[categorical action]{#categorical-action} and let $K$ be a field. Two of its variational equations hold in the following form.

1. **Vary the connection, abelian finite case (gauge reading).** Let $d_1$ be the coboundary of a finite cochain complex over $K$, from $1$-cochains $K^E$ to $2$-cochains $K^F$, let $J \in K^E$ be a current, and let
   $$
     S(A) \;=\; \langle d_1 A, d_1 A\rangle - 2\,\langle A, J\rangle
   $$
   be the abelian gauge action, with $\langle\cdot,\cdot\rangle$ the standard pairing. Then for every direction $a \in K^E$ and every $t \in K$,
   $$
     S(A + t a) \;=\; S(A) + 2t\,\langle d_1^{\mathsf T} d_1 A - J,\, a\rangle + t^2 \langle d_1 a, d_1 a\rangle ,
   $$
   so the first variation of $S$ in direction $a$ is $2\langle d_1^{\mathsf T} d_1 A - J, a\rangle$. It vanishes in every direction if and only if
   $$
     d_1^{\mathsf T} d_1 A \;=\; J ,
   $$
   the discrete Ampère law, the abelian finite form of the Yang--Mills equation $d \star F = \star J$.

2. **Vary $\psi$ (matter reading).** Let the pairing induced by $\int_A$ on the matter space be non-degenerate, and suppose the first variation $\delta \mapsto \int_A(\delta^* \cdot D_\nabla\psi)$ of the matter term $\int_A(\psi^* \cdot D_\nabla\psi)$ vanishes for every $\delta$. Then $\psi$ satisfies the *:refterm[categorical transport equation]{#categorical-transport}*:
   $$
     D_\nabla\psi =  0.
   $$

The gravity reading (varying $\int_A$, the categorical Einstein equation) and the gauge reading for a general categorical connection (the categorical Yang--Mills equation) are conjectured in the block that follows this proof, on the Einstein and Yang--Mills equations of the categorical action.
