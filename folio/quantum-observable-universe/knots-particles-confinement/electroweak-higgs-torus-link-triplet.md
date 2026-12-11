*In any QOU built on :refterm[Bring's surface]{#brings-surface} with EM/strong sector $\{T_{2,9}, T_{3,5}\}$, the standard-model electroweak gauge bosons $W^\pm, Z$ and the Higgs scalar $H$ correspond to the three even-twist $2$-component torus links of the sub-saturating complement:*

$$
  W^{\pm} \;\longleftrightarrow\; T(2,4),
  \qquad
  Z \;\longleftrightarrow\; T(2,6),
  \qquad
  H \;\longleftrightarrow\; T(2,8).
$$

This is the top of the electroweak chain of conjectures. Its provable base — that these three links exist, have Seifert genera $1, 2, 3$, co-embed in Bring's genus-$4$ fiber alongside the saturating carriers, and fit minimally in $B_6$ at the far-commuting triple $(1,3,5)$ — is proved. Given an assignment of a link to each of $W^\pm$, $Z$ and $H$, the displayed triplet is equivalent to two conditions on the assignment: the selection rule C1 and the crossing order $W < Z < H$. What remains conjectural is that the physical bosons satisfy these two conditions. Charge and spin are proved consequences of the sector assignment, which is a labelling choice that the links themselves do not force.

**The chain of conjectures.**

| Node | Status | Content |
|------|--------|---------|
| **C1** selection | postulate on the assignment | Each boson is carried by a link that passes the selection rule (two components, Seifert genus $0 < g < 4$), and distinct bosons by distinct links. |
| **C2** enumeration | theorem | The selection rule holds for exactly $T(2,4)$, $T(2,6)$, $T(2,8)$; under C1 each of the three carries a boson. |
| **C$_{\text{order}}$** crossing order | postulate on the assignment | The crossing numbers increase from $W$ to $Z$ to $H$, mirroring $m_W < m_Z < m_H$. |
| **C$_{\text{top}}$** identification | theorem, equivalent to C1 and C$_{\text{order}}$ | An assignment is the map above exactly when it satisfies C1 and C$_{\text{order}}$. |
| **C$_{\text{sector}}$** sector assignment | labelling choice | $H$ in the singlet $A_+$, $W^\pm$ and $Z$ in the doublet $A_-$ of the :refterm[spin involution]{#spin-involution}. Proved not to be forced by the links. |

Charge and spin are proved consequences of C$_{\text{sector}}$ rather than
independent postulates.

**C1 — the selection principle.**

The electroweak carriers are the nontrivial, strictly sub-saturating even-twist $2$-component torus links. Their Seifert genus $g$ lies in the window $0 < g < 4 = g(\Sigma_4)$. This forms the sub-saturating complement of the genus-$4$ saturating force-carrier knots $\{T_{2,9}, T_{3,5}\}$. These two are the only coprime solutions of $(p-1)(q-1) = 8$, exhausting Bring's genus-$4$ capacity. The Hopf link $T(2,2)$ (genus $0$) is the trivial endpoint and is excluded. The saturation mechanism that forces $\{T_{2,9}, T_{3,5}\}$ for the strong carriers selects the sub-saturating window for the weak carriers.

**C2 — enumeration.**

The selection rule picks out exactly the triplet $T(2,4), T(2,6), T(2,8)$, and this is a theorem about braid words, not an assumption. Every positive braid on two strands is $\sigma_1^c$ for some $c \ge 0$, and its closure is the torus link $T(2,c)$. The permutation of $\sigma_1^c$ is the $c$-th power of a transposition, so the closure has two components when $c$ is even and is a knot when $c$ is odd; the two-component condition leaves $c = 2k$. Seifert's algorithm \cite{seifert1935} applied to the closed braid gives a surface built from $2$ discs, one per strand, and $c$ bands, one per crossing. It is connected once $c > 0$, and its Euler characteristic is $2 - c = 2 - 2g - 2$, so its genus is $g = k - 1$. For a positive braid this surface has minimal genus, so $g$ is the Seifert genus \cite{stallings1978, cromwell1989}; the selection argument uses only the surface itself. The window $0 < k - 1 < 4$ leaves $k \in \{2, 3, 4\}$, that is $c \in \{4, 6, 8\}$.

The enumeration follows. Under C1 the three bosons are carried by three distinct links, each one of $T(2,4)$, $T(2,6)$, $T(2,8)$. Three distinct choices from a set of three use every element, so each of the three links carries a boson. If, in addition, the crossing numbers increase from $W$ to $Z$ to $H$, the only order-preserving bijection from $(W, Z, H)$ to $(4, 6, 8)$ is the displayed one. Conversely the displayed map satisfies C1 and the crossing order. So the triplet is equivalent to C1 together with the crossing order.

**C$_{\text{sector}}$ — the sector assignment is a labelling choice.**

Charge and spin are unified by one $\mathbb{Z}/2$ datum: the assignment of each carrier to a sector of the spin involution $\sigma$, $A = A_+ \oplus A_-$. Restricted to the sym/alt Hecke block, $\sigma$ is the swap of the eigenvalues $q^{2k} \leftrightarrow q^{-2k}$. Its projections give a bar-even part in $A_+$ (neutral, retained by the Markov trace) and a bar-odd part in $A_-$ (charged, traceless). The Higgs is the bar-even self-dual carrier.

The link does not decide the sector. For the carrier $T(2,c)$ the block has eigenvalues $q^{c}$ and $q^{-c}$, with $q$ a unit of a commutative ring, and $\sigma$ swaps them. Twice the bar-even part of the block is $(q^{c} + q^{-c},\, q^{c} + q^{-c})$ and twice the bar-odd part is $(q^{c} - q^{-c},\, q^{-c} - q^{c})$, written with the factor $\tfrac12$ cleared. Multiplying by $q^{c}$ shows that the first vanishes only if $q^{2c} = -1$ and the second only if $q^{2c} = 1$. So whenever $q^{2c} \neq \pm 1$ both parts are nonzero, and each carrier can sit in either sector. Placing $H$ in $A_+$ and $W^\pm, Z$ in $A_-$ is therefore a choice of labels, not a consequence of the links; once it is made, the Higgs state is bar-even and the $W^\pm$ and $Z$ states are bar-odd.

Given the sector assignment ($H$ singlet, $W^\pm, Z$ doublets), spin and charge follow. $H \in A_+$ implies scalar (spin $0$) and neutral. $W^\pm \in A_-$ implies vector (spin $1$) with $T_3 = \pm 1$. $Z \in A_-$ implies vector, neutral with $T_3 = 0$ via the $(W^3, B) \mapsto (Z, \gamma)$ Weinberg mixing. The input that the links leave open is the sector assignment itself.

**The $\sigma_5^8$ bar-grading is derived from spin.**

In the Weinberg-angle construction the Hoefsmit slot $\sigma_5^8$ represents the $\mathrm{U}(1)_Y$ hypercharge gauge boson $B$, whereas here $\sigma_5^8$ ($= T(2,8)$, strands $5$–$6$) as the Higgs. There is no conflict: $\sigma_5^8$ carries both, bar-graded by the spin involution. The Higgs boson $H$ is the $A_+$ (bar-even, scalar) part. The hypercharge gauge boson $B$ is the $A_-$ (bar-odd, vector) part.

This bar-grading is derived from the two carriers' spins. The sector$\to$spin map is injective and inverts. Spin determines the sector. The Higgs is a scalar and $B$ a vector as independent physical inputs, so $H \in A_+$ and $B \in A_-$ are forced. The residual postulate is that both $H$ and $B$ inhabit the one $\sigma_5^8$ slot. The self-dual figure-eight $4_1$ is the Higgs mass mechanism, not the $125\,$GeV Higgs boson. The boson is the electroweak-slot link $T(2,8) = A_+$ of $\sigma_5^8$.

**The $W$ vs $Z$ slot assignment is a free label.**

Spin fixes each carrier's sector (scalar $H \to A_+$; vectors $W, Z \to A_-$). It does not fix which of the two $A_-$ vector slots is the charged $W^\pm$ and which is the neutral $Z$. The crossing-to-charge map $Q = \tfrac12\,\mathrm{writhe}$ on the all-positive braid $\sigma_1^{2k}$ gives $Q(T(2,2k)) = k > 0$ for all three carriers. It cannot single out the neutral slot. The assignment $W = \sigma_1^4$ relies on the crossing order $4 < 6 < 8$, which mirrors the mass ordering. Without that order the triplet is not forced: the mirror assignment $W \mapsto T(2,6)$, $Z \mapsto T(2,4)$, $H \mapsto T(2,8)$ satisfies the selection rule C1 and is not the displayed map.

**The carriers are slot words, not lepton closures.** The three carriers are the $B_6$ words $\sigma_1^4$, $\sigma_3^6$ and $\sigma_5^8$ at the far-commuting triple $(1,3,5)$. Their two-strand links coincide with lepton closures: the muon word $\sigma_0^4\sigma_1^{-1}$ closes to $T(2,4)$ and the $\tau$ class closes to $T(2,6)$. Under a mass that is a link invariant, $W^\pm$ and $\mu$ share one link, as do $Z$ and $\tau$. Every consumer of this conjecture reads only the twist index $k$ of $T(2,2k)$, so the coincidence moves no number; it does mean the identification is a statement about the slot words, not about the link type alone.

**Supporting evidence.**

1. **Mass ordering.** The standard-model ordering $m_{W^\pm} < m_Z < m_H$ maps monotonically onto the crossing-number ordering $4 < 6 < 8$.
2. **PSD-feasibility probe.** An exploratory SDP-feasibility probe shows PSD discrimination. Among the candidates tested, only the even-twist torus links, here the triplet $\{T(2,4), T(2,6), T(2,8)\}$, produced positive-semidefinite Hecke certificates on every Wedderburn block. 

PSD-feasibility is necessary but not sufficient. It holds for every even-twist $T(2, 2k)$ at any $k \geq 1$.

**Scope of the closure.**

If true, the identification supplies the categorical structure for the weak scale in :refterm[proton]{#categorical-proton} units, $N_v = v / m_p$ (the crossing count is $3v/m_e$), in the Fermi-constant decomposition $G_F = 1/(\sqrt{2}\,v^2)$. The following hold, with the numerical values verified at 50 dps:

1. **Electroweak Bring Seifert–Hodge Zero-Mode ($1/\pi$) and 1-Loop Schwinger Fixed Point ($-29.37\;\mathrm{ppb}$ on $v$):**
   The Seifert genera of $\{W^\pm = T(2,4),\, Z^0 = T(2,6),\, H = T(2,8)\}$ are $(g_W, g_Z, g_H) = (1, 2, 3)$, whose sum $G_{\mathrm{EW}} = 1 + 2 + 3 = 6$ equals the absolute Euler characteristic $-\chi(\Sigma_4) = 2g - 2 = 6$ of Bring's genus-$4$ surface. Dividing the total Seifert first-Betti count $2(g_W + g_Z + g_H) = 12$ by the Bring Gauss–Bonnet area $\mathrm{Area}(\Sigma_4) = 4\pi(g - 1) = 12\pi$ yields the zero-mode shift (counting Seifert genera rather than the surface genus, as in the electromagnetic sector, is a structural modelling choice; see below)
   $$
     T_{\mathrm{zero}}^{\mathrm{EW}} \;=\; \frac{2(g_W + g_Z + g_H)}{4\pi(g - 1)}\Bigg|_{g=4} \;=\; \frac{12}{12\pi} \;=\; \frac{1}{\pi} \;=\; \frac{3}{2}\cdot\frac{2}{3\pi}
   $$
   Combining the $2$-strand quantum-dimension-dressed tree complexity $N_v^{\mathrm{tree}}(q) = q\,\tfrac{[2]_q}{2}\,[4]_q\,[6]_q\,[8]_q$ with $1/\pi$ and the 1-loop Schwinger/Habiro self-consistency term ($H = [2]_q/(8\pi)$, $\hbar_q = 1 - q^{-1}$; the fixed-point relation is equivalent to a cubic in $\alpha_v$),
   $$
     N_v \;=\; \frac{1}{\alpha_v} \;=\; \underbrace{q\,\frac{[2]_q}{2}\,[4]_q\,[6]_q\,[8]_q + \frac{1}{\pi}}_{T_{\mathrm{EW}}(q)} \;-\; \alpha_v\,H\,\bigl(1 - \hbar_q^2\,\alpha_v\bigr),
   $$
   gives at the proton-pinned $q_0$ (conditional on the hypothesis that $\alpha_v = m_p/v$ is a positive root of this fixed-point relation; no continuous parameter is fitted, but four discrete choices are not derived, see the scope note below):
   - $N_v^{\mathrm{pred}} = 262.418168819\ldots$ vs. $v_{\mathrm{exp}}/m_p = 262.418176527\ldots$ ($-29.37\;\mathrm{ppb} = -0.114\,\sigma_{G_F}$),
   - $v^{\mathrm{pred}} = N_v^{\mathrm{pred}}\,m_p = 246.21964356\;\mathrm{GeV}$ vs. $246.21965079(63)\;\mathrm{GeV}$ ($-29.37\;\mathrm{ppb} = -0.114\,\sigma_{G_F}$),
   - $G_F^{\mathrm{pred}} = 1/(\sqrt{2}\,(v^{\mathrm{pred}})^2) = 1.1663787685\times 10^{-5}\;\mathrm{GeV}^{-2}$ vs. CODATA 2022 \cite{codata2022} $1.1663787(6)\times 10^{-5}\;\mathrm{GeV}^{-2}$ ($+58.74\;\mathrm{ppb} = +0.114\,\sigma_{G_F}$).
   - *Scope.* The agreement rests on four choices that no proved result fixes: the tree prefactor $q\,[2]_q/2$ (its factor $[2]_q/2 = \cosh \ln q$ is the normalised trace of the pivotal element on $V_1$, which is forced; the choice is the scale $1/\dim V_1$ of the one trace on $\operatorname{End}(V_1 \otimes V_3 \otimes V_5 \otimes V_7)$ that the tree evaluates, since traciality fixes that trace only up to scale), the counting rule that gives the zero mode $1/\pi$ (the electromagnetic sector uses a different rule, and no single rule gives both), the loop sign, and the identification of the loop coupling with $\alpha_v = m_p/v$, which is not an electroweak gauge coupling. Changing any one of them alone moves $N_v$ by between $4.4\,\sigma_{G_F}$ and $4\times 10^{4}\,\sigma_{G_F}$; with the electromagnetic loop sign the miss is $+2294\;\mathrm{ppb}$. The proved skein contraction gives $h^2$ in place of $\hbar_q^2$ in the loop term, which moves the result by $0.15\;\mathrm{ppb}$. So the $-29.37\;\mathrm{ppb}$ is the miss of one selected formula, not of a derivation.
2. **2-Strand Plancherel Trace Polynomials $P_m(h)$ and $W/Z$-Anchor Reconciliation for $m_H$:**
   The binomial trace polynomials $P_m(h) = \sum_{j=0}^m \tfrac{1}{2}\binom{m+j}{2j}h^{2j}$ ($h = q - q^{-1}$) satisfy the exact Laurent identity $(q + q^{-1})\cdot 2P_m(q - q^{-1}) = q^{2m+1} + q^{-(2m+1)}$. Including the dressing $([2]_q/2)^2 = 1 + h^2/4$, the square of the normalised pivotal trace on $V_1$ in the tree prefactor, across the $W \to Z$ genus step gives $m_Z / m_W = (P_3(h_0)/P_2(h_0))\cdot([2]_{q_0}/2)^2 = 1.1348070$ vs. PDG \cite{pdg2024} $1.1346088$ ($+174.7\;\mathrm{ppm} = +1.06\,\sigma_W$, or $m_W^{\mathrm{pred}} = 80.3552\;\mathrm{GeV}$ from $m_Z$) and brings the $W$-anchored and $Z$-anchored Higgs mass formulas together, collapsing their previously reported $1.34\;\mathrm{GeV}$ discrepancy down to $21.9\;\mathrm{MeV}$ ($174.7\;\mathrm{ppm}$). Two choices enter this ratio and neither is derived: the dressing exponent is $2$ here, while $N_v$ uses $1$, and the step is taken as $P_3/P_2$. What remains to close is whether the physical bosons satisfy C1 and the crossing order (the sector assignment being a choice of labels), and the first-principles derivation of that fixed-point hypothesis.
