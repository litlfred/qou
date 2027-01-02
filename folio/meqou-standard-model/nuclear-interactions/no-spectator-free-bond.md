A nucleus is more than a row of neighbours, so a bond has to be defined for two nucleons with others between them. One would like the bond of two nucleons to be the same whatever stands between them. At $q = 1$ this is possible. The proposition says that it is not possible at any other $q > 0$, if the energies are real, the symmetry of the spins is the one at $q$, and neighbours have their usual bond. Four neutrons are enough to see it.

Let $R$ be a linearly ordered commutative ring, let $q, p, \beta \in R$ with $qp = 1$, $q > 0$ and $\beta \neq 0$, and write $[2] = q + p$. A *self-adjoint operator on a plane* with complex coordinates is $t + x\sigma_1 + y\sigma_2 + z\sigma_3$ with $t, x, y, z \in R$ and the three Pauli matrices. It has two values. Their sum is $2t$ and their product is $t^2 - x^2 - y^2 - z^2$. Say that two such operators have *the same values* if both numbers agree.

A *bond rule without spectators* gives a self-adjoint operator $B_{ij}$ on one plane for every pair $1 \le i < j \le 4$, such that:

- *(one bond)* every $B_{ij}$ has the values $\beta[2]$ and $0$;
- *(two bonds)* for $i < j < k$ the values of $B_{ij} + B_{jk}$ do not depend on the three numbers, and the same holds for $B_{ij} + B_{ik}$ and for $B_{ik} + B_{jk}$;
- *(ends)* $B_{12} = B_{34}$;
- *(neighbours)* the values of $B_{12} + B_{23}$ have the product $\beta^2([2]^2 - 1)$.

1. *If there is a bond rule without spectators, then $q = 1$.*
2. *If $3$ is a square in $R$, then for $q = 1$ and $\beta = 2$ there is one.*
3. *Let $U_1, U_2$ act on a plane with basis $a, b$ by $U_1 a = [2]\,a$, $U_1 b = a$, $U_2 a = b$ and $U_2 b = [2]\,b$. Then $U_1U_2U_1 = U_1$ and $U_2U_1U_2 = U_2$, and $S = U_1 + U_2$ satisfies $S^2 - 2[2]\,S + ([2]^2 - 1) = 0$.*

**Where the conditions come from.** Take four neutrons in a row. Their isospin is fixed, so a bond acts on the spins. Suppose the spins are doublets of $U_q(\mathfrak{sl}_2)$ and every bond commutes with it. Then every bond acts on the states of total spin zero. These form a plane, with a basis given by the two ways to join four strands in pairs: $a$ joins $12$ and $34$, and $b$ joins $14$ and $23$. The usual bond of neighbours is $\beta$ times a cap followed by a cup. This is the operator $e$ that [isospin](#meqou-annexes:prop:sm-isospin-from-strands) has for two nucleons, here for two spins and without a constant term. On the plane it is $\beta U_1$ for $12$ and $\beta U_2$ for $23$. For $34$ it is again $\beta U_1$, because with total spin zero one pair has spin zero exactly when the other has. This is *(ends)*, and item 3 gives *(neighbours)*. For real energies we ask that all bonds are self-adjoint for one positive inner product. Then every sum of bonds has real values, and orthonormal coordinates turn the bonds into the operators above.

**What a spectator is.** The conditions on one and on two bonds say that the other nucleons do not matter. In the states of total spin zero, three nucleons with two bonds placed in the same way have the same energies, whichever three they are. Since the sum of the two values is fixed by the first condition, it is enough to ask this of the largest value.

**What it means for a nuclear bond.** At a real $q > 0$ other than $1$ a bond rule that keeps the usual bond of neighbours must give up something. It can hold between neighbours only. It can have bonds that are not self-adjoint. If the other conditions hold, the three bonds $12$, $23$ and $13$ together then have energies that are not real, because the formula in the proof makes the square of their vector negative. It can let the nucleons in between change the bond, which is a force between three nucleons. Or the nucleons can be exchanged with the symmetry at $q = 1$, while $q$ acts elsewhere.

What is not claimed:

- That one of these ways is the right one, or that a bond forms.
- Anything for $q$ that is not real. On the unit circle $[2]^2 \le 4$, and the argument does not apply. For negative $q$ it gives $q = -1$.
- That bonds must connect every pair. The proposition is about rules that do.
