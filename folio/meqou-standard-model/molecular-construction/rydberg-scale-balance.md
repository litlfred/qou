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

**Both degrees from one Laplacian.** The first input can be traded for a named hypothesis about the aether: the degree $-2$ term is the [discrete quantum pressure](#meqou-geometry-and-mass:prop:discrete-quantum-pressure), and charge couples linearly to a field whose energy is its total quantum pressure. The Coulomb term is then the Green function of the same graph Laplacian. The total pressure of an amplitude is its Dirichlet energy, by part (c) of that proposition, so a field $\varphi$ with a source $J$ has energy $\varphi^{\top} L \varphi - 2 J^{\top}\varphi$. Completing the square gives $(\varphi - GJ)^{\top} L (\varphi - GJ) - J^{\top} G J$ with $G = L^{-1}$, so the field settles at $GJ$ and two sources interact through $G$. The pressure is linear in the edge weights, so on a lattice of spacing $h$ with weights $h^{-2}$ it carries the factor $h^{-2}$. The Green function of weights $h^{-2}$ carries $h^{2}$, and a unit charge spread over $h^{d}$ sites carries $h^{-d}$, so the potential has degree $2 - d$. The kinetic degree is then twice the potential degree, the ratio that Pauli's reciprocal law forces, exactly when $d = 3$. Three is the dimension of $\mathfrak{su}_2$, and of the group manifold $S^3$ that carries the self-square in Fock's reading. On the tetrahedral lattice, the face-centred cubic lattice whose twelve neighbour vectors are the roots of $A_3$, the neighbour vectors have no drift and second moment $8 I_3$, so its Laplacian is isotropic in three dimensions; giving every edge the same power of $q$ only rescales $G$. Why the aether is this lattice is pending. The Green function of a lattice Laplacian itself decays with the power $n^{2-d}$, for every finite-range symmetric walk in dimension $d \geq 3$, and on this lattice with unit weights it is asymptotic to $1/(8\pi |X|)$ ([decay of the lattice Green function](#prop:lattice-green-function-decay)). The coefficient $\tau$ is not supplied by this hypothesis: the categorical Madelung value $2 - [2]_q$ is a uniform shift that cancels in every difference ([Madelung factor](#meqou-geometry-and-mass:rem:discrete-quantum-pressure-madelung-factor)).

**Nuclear charge $Z$.** The same hypothesis fixes how the Coulomb coefficient depends on the nucleus, so the $Z^2$ of hydrogen-like ions is not a further input. By the [Coulomb charge](#meqou-foundations:def:writhe-character) assignment, three times the charge of an up strand is $2$ and of a down strand is $-1$, so a three-strand block with $a$ up strands has three times its charge equal to $3(a - 1)$: $3$ for the proton and $0$ for the neutron. Charges add, so a nucleus of $Z$ protons and $N$ neutrons has charge $Z$. The field energy above is quadratic in $\varphi$ and linear in the source, so the electron–nucleus term $(GJ_e)^{\top} J$ is linear in the nuclear source $J$. For a point nucleus every proton has the same source $J_p$ and the neutrons have none, so $J = Z J_p$ and the coefficient of the degree $-1$ term is $Z\kappa$. The minimum is then

$$
  E_n(Z) \;=\; -\frac{(Z\kappa)^{2}}{4\tau\, n^{2}} \;=\; Z^{2}\, E_n ,
$$

the Bohr scaling of hydrogen-like ions. The point nucleus is an approximation, and its finite-size correction is omitted here, as is the reduced mass. The charge assignment carries the inputs of the Coulomb charge definition.

**The Fock reading of the same square.** Read $L^2 + M^2 + 1$ as $-\Delta_{S^3} + 1$ on the block $\mathrm{End}(V_j)$ of $L^2(S^3)$. Fock's Coulomb operator $(-\Delta + 1)^{-1/2}$ is then the positive $\omega$ with $\omega^2 n^2 = 1$, so $\omega = 1/n$, and Fock's energy $-\kappa\,\omega^2$ is $-\kappa/n^2$. That last identification is Fock's and is an input. The Laplacian here is the undeformed one built from the full-twist exponent. With the $q$-Casimir $[j][j+1]$ of the corpus's quantum Peter–Weyl theorem in its place, the ladder deforms, as in [the quantum-dimension no-go](#prop:rydberg-qdim-ladder-not-rydberg).

**No magnetic field.** The graph Laplacian above is untwisted. A magnetic field twists it by a unit on every edge, and the pressure changes only through holonomies different from $1$ ([twisted discrete quantum pressure](#meqou-geometry-and-mass:prop:twisted-discrete-quantum-pressure)), so the ladder above is the zero-field case.
