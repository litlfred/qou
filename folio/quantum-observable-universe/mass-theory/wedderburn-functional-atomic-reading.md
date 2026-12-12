**The atom as an instance.** Take for $\beta$ the [atomic braid](#def:atomic-braid) $\mathcal{A} \in H_{A+Z}(q)$ of a neutral atom $(Z, N)$, $A = Z + N$, built from $Z$ :refterm[protons]{#categorical-proton}, $N$ :refterm[neutrons]{#categorical-neutron} and $Z$ electrons. Adding the constituent masses to the [three-invariant Wedderburn functional](#thm:wedderburn-mass-formula) of $\mathcal{A}$ gives the **three-invariant atomic mass**

$$
  \mathfrak{m}(Z, N)
  =
  Z \cdot m_{\mathfrak{p}}
  + N \cdot m_{\mathfrak{n}}
  + Z \cdot m_e
  + \mathcal{W}_\alpha(\mathcal{A}),
  \qquad
  \alpha = m_e \times 8G .
$$

The reading adds one named input to the choice (W) of the theorem:

- (C) the scale $\alpha = m_e \times 8G$ is the archimedean evaluation of the algebraic binding scale $m_e \cdot \mathrm{Vol}_q(\mathcal{B}_3)$, with $\mathrm{Vol}(\mathcal{B}_3) = 8G$ the Borromean volume, and is conditional on the [binding-scale conjecture](#conj:binding-scale-catalan).

Given (W) and (C), every quantity in $\mathfrak{m}(Z, N)$ is fixed by $q_0$ and $m_e$, and the formula has no fitted parameter. The binding term $\mathcal{W}_\alpha(\mathcal{A})$ is the weighted sum of the three extremal-block invariants of the atomic braid; the block correspondence of the theorem holds for it unconditionally, and only the value of $\alpha$ rests on (C).

**The weights in this reading.** The determinant weight $\beta_2 = -2[3]_q$ is the degree-two baryon weight of the mass-formula chapter: the three colour channels give the pair count $\binom{3}{2} = 3$, $q$-deformed to $[3]_q$, with the sign fixed by the determinant sign accumulation and the factor $2$ by the $\mathfrak{p}\mathfrak{n}$ crossing-doubling convention. The chirality weight $h_{\mathrm{A}}^2$ is the minimal even power of the Hecke parameter compatible with the $S$-parity classification of the three terms ([$S$-classification](#prop:frobenius-s-classification)) and with the vanishing of the chirality contribution in the commutative limit ([commutative chirality](#cor:commutative-chirality-vanishes)): $h_{\mathrm{A}} \to 0$ as $q \to 1$, so, when $\Phi_3$ has a finite limit there, $h_{\mathrm{A}}^2 \Phi_3 \to 0$ and the classical mass formula retains no chirality term. The factor $2$ and the exponent of $h_{\mathrm{A}}$ are consistent with these constraints but not consequences of them.

**Strand groups are nucleons.** In the atomic braid the strand groups of the theorem are the $A$ nucleons. The adjacent-chain bridges $M_1, \dots, M_{A-1}$ join neighbouring nucleons, and for $A \ge 3$ there are strictly fewer of them than the $A(A-1)/2$ nucleon pairs, since $2(A-1) < A(A-1)$ exactly when $A > 2$. The functional therefore reads adjacent bridges only, not all pairs.

**A second mass expression.** The same atom carries the [Gröbner–Shirshov mass expression](#def:atomic-mass-gb-nf), which is evaluated on the electron-free nuclear core $\mathcal{B}_K \in H_{3A}(q)$, not on $\mathcal{A}$. The two expressions read different braids of the same atom.
