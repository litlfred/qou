*Let $V_j$ be the $\mathfrak{su}_2$ irreducible of dimension $n = 2j+1$, with generators $J_a$ and Casimir $C = j(j+1)$. On the self-square $\mathrm{End}(V_j) = V_j \otimes V_j^{*}$, let $A_a$ be left multiplication by $J_a$ and $B_a$ the right action. Put $L_a = A_a + B_a$ and $M_a = A_a - B_a$. Then*

$$
  L \cdot M \;=\; 0, \qquad L^2 + M^2 + 1 \;=\; 4C + 1 \;=\; n^2 .
$$

*Let $\tau, \kappa > 0$ and, for a scale $s > 0$, let $\mathcal{E}(s) = K/s^{2} - \kappa/s$ with $K = \tau\,(L^2 + M^2 + 1)$. The minimum of $\mathcal{E}$ over $s$ is*

$$
  E_n \;=\; -\frac{\kappa^{2}}{4\tau\, n^{2}},
$$

*attained at $s = 2K/\kappa$. This holds for every $n \ge 1$, even $n$ included.*

**Proof.** Left and right multiplication commute by associativity, and both have Casimir $C$. Expanding $\sum_a (A_a + B_a)(A_a - B_a)$ leaves $\sum_a A_a^2 - \sum_a B_a^2 = C - C = 0$. Expanding the squares gives $L^2 + M^2 = 2(C + C) = 4C$. These are Pauli's two constraints on the angular momentum $L$ and the Runge–Lenz partner $M$. Here they are identities of the self-square, so no second $\mathrm{SU}(2)$ is assumed.

For the minimum, clearing denominators gives

$$
  \frac{K}{s^{2}} - \frac{\kappa}{s} + \frac{\kappa^{2}}{4K} \;=\; \frac{(2K - \kappa s)^{2}}{4K s^{2}} \;\ge\; 0,
$$

with equality exactly at $s = 2K/\kappa$. With $K = \tau n^2$, where $n^2 = 4C + 1$ is the [full-twist exponent](#prop:rydberg-content-ladder), the minimum is $-\kappa^2/(4\tau n^2)$. This is Pauli's relation $E\,(4C+1) = -\kappa^2/(4\tau)$, and the reciprocal comes out of the two degrees rather than being assumed. $\square$

**What is still an input.** Two things are not derived from the Hecke algebra here. One is that the level energy is a balance of a degree $-2$ term against a degree $-1$ term. The other is that the degree $-2$ coefficient is $\tau\,(L^2 + M^2 + 1)$. The ladder $1/n^2$ is therefore derived from these two inputs, with no identification between $n$ and the diagram chosen to match it.

**The Fock reading of the same square.** Read $L^2 + M^2 + 1$ as $-\Delta_{S^3} + 1$ on the block $\mathrm{End}(V_j)$ of $L^2(S^3)$. Fock's Coulomb operator $(-\Delta + 1)^{-1/2}$ is then the positive $\omega$ with $\omega^2 n^2 = 1$, so $\omega = 1/n$, and Fock's energy $-\kappa\,\omega^2$ is $-\kappa/n^2$. That last identification is Fock's and is an input. The Laplacian here is the undeformed one built from the full-twist exponent. With the $q$-Casimir $[j][j+1]$ of the corpus's quantum Peter–Weyl theorem in its place, the ladder deforms, as in [the quantum-dimension no-go](#prop:rydberg-qdim-ladder-not-rydberg).
