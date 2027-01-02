**Reading the knot as the box of $\gamma\gamma \to \nu\nu^{\sigma}$.**
Suppose the process $\gamma\gamma \to \nu\nu^{\sigma}$ requires the $T_{3,5}$ torus knot topology. The braid $(\sigma_0\sigma_1)^5$ has $10$ crossings, and no diagram of $T_{3,5}$ has fewer ([box-braid minimality](#meqou-foundations:prop:positive-full-twist-braid-minimality)). The reading would then give:

1. The process cannot occur before Planck step $10$.
2. No simpler mediator exists.
3. The box is the minimum-crossing topology for any $\gamma$–$\nu$ interaction.

These three statements are not derived. Each adds one identification to the crossing number.

- Claim 1 uses two: that the process is realised by a diagram of $T_{3,5}$, and that each crossing of the diagram takes one Planck step. Given both, the process needs at least as many steps as $T_{3,5}$ has crossings, which is $10$ by part 2 of the proposition.
- Claim 2 uses the classification of the torus-knot generators on Bring's surface in the [unmapped torus knots](#rem:unmapped-torus-knots) remark: it asks that no other admissible knot can connect the photon sector to the neutrino sector. The crossing numbers of the alternatives are then compared with $10$.
- Claim 3 uses the further identification that every $\gamma$–$\nu$ interaction passes through charged intermediaries, and hence through the mediator of claim 2. The photon $1 + \varphi_0\sigma_0 + \varphi_1\sigma_1 + \varphi_{01}\,\sigma_0\sigma_1^{-1}$ couples through the antisymmetric part of the crossing energy, which vanishes on objects of charge $0$ such as the neutrino. Under this identification the cheapest route is the one through $T_{3,5}$, and its cost is the crossing number above.

The weak-mediator reading of $T_{3,5}$ also differs from the [unmapped torus knots](#rem:unmapped-torus-knots) remark, which reads $T_{3,5}$ as the $gg \to c\bar{c}$ vertex.

**The box braid: crossing-by-crossing.**

The process $\gamma\gamma \to \nu\nu^{\sigma}$ has no single-vertex realisation. The minimal topology is a box braid with four vertices at :refterm[brane]{#meqou-annexes:brane} tower level $A_1$.

**Vertex structure.**
- **EM vertices** ($\gamma \leftrightarrow e^-e^+$): The :refterm[photon]{#photon}'s $\dagger$-involution couples to the antisymmetric :refterm[crossing energy]{#crossing-energy} of the :refterm[electron]{#electron-knot} word $\sigma_0\sigma_1\sigma_0$ (closure: the Hopf link). The two photons produce an electron and a :refterm[positron]{#positron-knot} by paired two-photon conversion; no virtual intermediate state enters.
- **Weak vertices** ($e \to \nu$ via $T_{3,5}$): The skein relation converts the charged electron word to the neutral unknot.

**Corollary: suppression of :refterm[neutrino]{#neutrino-knot} decay.**
Within this model, every neutrino decay channel is suppressed:
1. **No :refterm[beta decay]{#beta-decay-skein}.** The neutrino is an elementary knot (the unknot) with no internal constituents.
2. **Suppressed scattering decay.** Any decay channel passes through the $T_{3,5}$ topology. The topological obstruction barrier scales with the invariant crossing number and suppresses the channel.
3. **No simpler process in the model.** $T_{3,5}$ is the only cross-family mediator in this model.

The model therefore predicts strong suppression of neutrino decay. It does not prove that the neutrino cannot decay.

**Generic-$(N_g, N_H)$ Yukawa parameter exhaustion, single-doublet zero-FCNC lock, and the Jarlskog determinant.** Exhausting the entire flavor quotient space for arbitrary generation count $N_g$ and Higgs-doublet count $N_H$ fixes the single-doublet ($N_H = 1$) parameter counts to $N_g^2 + 1$ for quarks ($10$ at $N_g = 3$), $N_g^2 + 1$ for Dirac leptons ($20$ total), and $N_g^2 + N_g$ for Majorana Weinberg leptons ($22$ total), with a unique minimal single $CP$-violating phase at $N_g = 3$ ($N_{\mathrm{CP}} = 1 \iff N_g = 3$). For $N_H = 1$, diagonalizing $M = v Y$ forces $v Y_{\mathrm{phys},ij} = 0$ for every $i \neq j$ (zero tree-level neutral-Higgs flavor-changing currents), whereas every added doublet injects $+4 N_g^2$ quark and $+8 N_g^2$ total Dirac parameters ($+72$ at $N_g = 3$, jumping $20 \to 92$) and opens the exact commutator FCNC obstruction $(m_i - m_j)(Y_\perp)_{ij} = (v_1^2 + v_2^2)[Y_1, Y_2]_{ij}$, forcing multi-TeV to $1.6 \times 10^4\;\mathrm{TeV}$ scalar masses unless an ad-hoc discrete symmetry is added. On three generations, the exact $3 \times 3$ Jarlskog determinant $\det([\mathrm{diag}(u_1, u_2, u_3), H_d]) = (u_1 - u_2)(u_2 - u_3)(u_3 - u_1)(h_{12}h_{23}h_{31} - h_{13}h_{32}h_{21})$ vanishes under any mass degeneracy or real symmetric $H_d$ and reverses sign under $C \mapsto -C^T$ ($CP$-odd for $N_g = 3$, $CP$-even for $N_g = 2$).
