Let $\mathfrak{S}_q$ be the :refterm[categorical action]{#categorical-action}, and assume that the pairing $(x, y) \mapsto \int_A (x^* \cdot y)$ is non-degenerate and that, through the [positive definite dagger](#prop:positive-definite-dagger), the variations $(\delta\psi)^*$ range over all covectors. Two of the variational equations of $\mathfrak{S}_q$ are then the following.

1. **Vary $\psi$ (matter reading).** Varying $\psi$ and $\psi^*$ independently, $\delta\mathfrak{S}_q / \delta\psi^* = 0$ in every direction yields the *:refterm[categorical transport equation]{#categorical-transport}*:
   $$
     D_\nabla\psi =  0.
   $$

2. **Vary $\nabla$, abelian finite case (gauge reading).** On a finite cochain complex with coboundary $d_1$ from $1$-cochains to $2$-cochains and the standard pairing, twice the abelian gauge action is $S(A) = \lVert d_1 A \rVert^2 - 2\langle A, J\rangle$ for a potential $A$ and current $J$. Its change under $A \mapsto A + t\,a$ is
   $$
     S(A + t\,a) = S(A) + 2t\,\bigl\langle d_1^{\mathsf T} d_1 A - J,\, a\bigr\rangle + t^{2} \lVert d_1 a \rVert^{2},
   $$
   so the first variation vanishes in every direction exactly when $d_1^{\mathsf T} d_1 A = J$, the discrete Ampère law ($d \star F = \star J$ at $q = 1$).

The Einstein equation from varying $\int_A$ and the Yang–Mills equation from varying $\nabla$ in the general categorical setting are [a conjecture](#conj:variational-einstein-yang-mills).
