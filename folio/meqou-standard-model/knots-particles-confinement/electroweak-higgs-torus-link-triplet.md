*In any QOU built on :refterm[Bring's surface]{#meqou-foundations:brings-surface} with saturating force carriers $\{T_{2,9}, T_{3,5}\}$, the standard-model electroweak gauge bosons $W^\pm, Z$ and the Higgs scalar $H$ correspond to the three even-twist $2$-component torus links of the sub-saturating complement:*

$$
  W^{\pm} \;\longleftrightarrow\; T(2,4),
  \qquad
  Z \;\longleftrightarrow\; T(2,6),
  \qquad
  H \;\longleftrightarrow\; T(2,8).
$$

This is the top of the electroweak chain of conjectures. Its provable base — that these three links exist, have Seifert genera $1, 2, 3$, co-embed in Bring's genus-$4$ fiber alongside the saturating carriers, and fit minimally in $B_6$ at the far-commuting triple $(1,3,5)$ — is proved. What remains conjectural is the identification itself. Charge and spin are proved consequences of a single sector postulate.

**The chain of conjectures.**

| Node | Kind | Rests on | Content |
|------|------|----------|---------|
| **C1** selection | primary | — | EW carriers are the nontrivial, strictly sub-saturating even-twist links ($0 < g < 4$). |
| **C2** enumeration | dependent (C1) | C1 | These carriers are exactly $\{T(2,4), T(2,6), T(2,8)\}$. |
| **C$_{\text{sector}}$** sector assignment | primary | — | Which link sits in the singlet $A_+$ versus doublet $A_-$ of the :refterm[spin involution]{#spin-involution}. |
| **C$_{\text{top}}$** identification | dependent (C1, C$_{\text{sector}}$) | C1, C$_{\text{sector}}$ | The full map above. |

Charge and spin are proved consequences of C$_{\text{sector}}$ rather than
independent postulates.

**C1 — the selection principle.**

The electroweak carriers are the nontrivial, strictly sub-saturating even-twist $2$-component torus links. Their Seifert genus $g$ lies in the window $0 < g < 4 = g(\Sigma_4)$. This forms the sub-saturating complement of the genus-$4$ saturating force-carrier knots $\{T_{2,9}, T_{3,5}\}$. These two are the only coprime solutions of $(p-1)(q-1) = 8$, exhausting Bring's genus-$4$ capacity. The Hopf link $T(2,2)$ (genus $0$) is the trivial endpoint and is excluded. The saturation mechanism that forces $\{T_{2,9}, T_{3,5}\}$ for the strong carriers selects the sub-saturating window for the weak carriers.

**C2 — enumeration.**

Given C1, the carrier window $0 < g < 4$ contains exactly the genera $1, 2, 3$ ($k \in \{2, 3, 4\}$): the triplet $T(2,4), T(2,6), T(2,8)$. The forward inclusion is a provable enumeration. The conjectural content of C2 is the reverse inclusion: all three genera are realised as carriers.

**C$_{\text{sector}}$ — the single sector-assignment postulate.**

Charge and spin are unified by one $\mathbb{Z}/2$ datum: the assignment of each carrier to a sector of the spin involution $\sigma$, $A = A_+ \oplus A_-$. Restricted to the sym/alt Hecke block, $\sigma$ is the swap of the eigenvalues $q^{2k} \leftrightarrow q^{-2k}$. Its projections give a bar-even part in $A_+$ (neutral, retained by the Markov trace) and a bar-odd part in $A_-$ (charged, traceless). The Higgs is the bar-even self-dual carrier.

Given the sector assignment ($H$ singlet, $W^\pm, Z$ doublets), spin and charge follow. $H \in A_+$ implies scalar (spin $0$) and neutral. $W^\pm \in A_-$ implies vector (spin $1$) with $T_3 = \pm 1$. $Z \in A_-$ implies vector, neutral with $T_3 = 0$ via the $(W^3, B) \mapsto (Z, \gamma)$ Weinberg mixing. The remaining conjectural input is the sector assignment itself.

**The $\sigma_5^8$ bar-grading is derived from spin.**

In the Weinberg-angle construction the Hoefsmit slot $\sigma_5^8$ represents the $\mathrm{U}(1)_Y$ hypercharge gauge boson $B$, whereas here $\sigma_5^8$ ($= T(2,8)$, strands $5$–$6$) as the Higgs. There is no conflict: $\sigma_5^8$ carries both, bar-graded by the spin involution. The Higgs boson $H$ is matched with the $A_+$ (bar-even, scalar) part. The hypercharge gauge boson $B$ is the $A_-$ (bar-odd, vector) part.

This bar-grading is derived from the two carriers' spins. The sector$\to$spin map is injective and inverts. Spin determines the sector. The Higgs is a scalar and $B$ a vector as independent physical inputs, so $H \in A_+$ and $B \in A_-$ are forced. The residual postulate is that both $H$ and $B$ inhabit the one $\sigma_5^8$ slot. The self-dual figure-eight $4_1$ is the Higgs mass mechanism, not the $125\,$GeV Higgs boson. For the Higgs, the electroweak-slot link $T(2,8)$ gives the mass and not the doublet, which is [one strand of the bidoublet](#prop:higgs-doublet-one-strand). The part $A_+$ of $\sigma_5^8$ is the one matched with the boson, because the bar involution fixes it, as it must for a particle that is its own antiparticle. It does not fix the chiral word $\sigma_5^8$.

**The $W$ vs $Z$ slot assignment is a free label.**

Spin fixes each carrier's sector (scalar $H \to A_+$; vectors $W, Z \to A_-$). It does not fix which of the two $A_-$ vector slots is the charged $W^\pm$ and which is the neutral $Z$. The crossing-to-charge map $Q = \tfrac12\,\mathrm{writhe}$ on the all-positive braid $\sigma_1^{2k}$ gives $Q(T(2,2k)) = k > 0$ for all three carriers. It cannot single out the neutral slot. Giving the $W$ the mass word $\sigma_1^4$ relies on the mass ordering $4 < 6 < 8$. Both that assignment and the mirror one, which gives the $W$ the mass word $\sigma_3^6$, satisfy every proved constraint.

**The carriers are slot words, not lepton closures.** The three carriers are the $B_6$ words $\sigma_1^4$, $\sigma_3^6$ and $\sigma_5^8$ at the far-commuting triple $(1,3,5)$. Their two-strand links coincide with lepton closures: the muon word $\sigma_0^4\sigma_1^{-1}$ closes to $T(2,4)$ and the $\tau$ class closes to $T(2,6)$. Under a mass that is a link invariant, $W^\pm$ and $\mu$ share one link, as do $Z$ and $\tau$. Every consumer of this conjecture reads only the twist index $k$ of $T(2,2k)$, so the coincidence moves no number; it does mean the identification is a statement about the slot words, not about the link type alone.

**Supporting evidence.**

1. **Mass ordering.** The standard-model ordering $m_{W^\pm} < m_Z < m_H$ maps monotonically onto the crossing-number ordering $4 < 6 < 8$.
2. **PSD-feasibility probe.** An exploratory SDP-feasibility probe shows PSD discrimination. Among the candidates tested, only the even-twist torus links, here the triplet $\{T(2,4), T(2,6), T(2,8)\}$, produced positive-semidefinite Hecke certificates on every Wedderburn block. 

PSD-feasibility is necessary but not sufficient. It holds for every even-twist $T(2, 2k)$ at any $k \geq 1$.

**Scope of the closure.**

If true, the identification supplies the categorical structure for the weak scale in :refterm[proton]{#categorical-proton} units, $N_v = v / m_p$ (the crossing count is $3v/m_e$), in the Fermi-constant decomposition $G_F = 1/(\sqrt{2}\,v^2)$. The following hold, with the numerical values verified at 50 dps:

1. **Electroweak Bring Seifert–Hodge Zero-Mode ($1/\pi$) and 1-Loop Schwinger Fixed Point ($-29.22\;\mathrm{ppb}$ on $v$):**
   The Seifert genera of $\{W^\pm = T(2,4),\, Z^0 = T(2,6),\, H = T(2,8)\}$ are $(g_W, g_Z, g_H) = (1, 2, 3)$, whose sum $G_{\mathrm{EW}} = 1 + 2 + 3 = 6$ equals the absolute Euler characteristic $-\chi(\Sigma_4) = 2g - 2 = 6$ of Bring's genus-$4$ surface. Dividing the total Seifert first-Betti count $2(g_W + g_Z + g_H) = 12$ by the Bring Gauss–Bonnet area $\mathrm{Area}(\Sigma_4) = 4\pi(g - 1) = 12\pi$ yields the zero-mode shift (counting Seifert genera rather than the surface genus, as in the electromagnetic sector, is a structural modelling choice; see below)
   $$
     T_{\mathrm{zero}}^{\mathrm{EW}} \;=\; \frac{2(g_W + g_Z + g_H)}{4\pi(g - 1)}\Bigg|_{g=4} \;=\; \frac{12}{12\pi} \;=\; \frac{1}{\pi} \;=\; \frac{3}{2}\cdot\frac{2}{3\pi}
   $$
   Combining the $2$-strand quantum-dimension-dressed tree complexity $N_v^{\mathrm{tree}}(q) = q\,\tfrac{[2]_q}{2}\,[4]_q\,[6]_q\,[8]_q$ with $1/\pi$ and the 1-loop Schwinger/Habiro self-consistency term ($H = [2]_q/(8\pi)$, loop contraction $h^2$ with $h = q - q^{-1}$, and custodial loop sign $\sigma = -1$ from the $\varepsilon$-closure of the $\mathrm{SU}(2)_L \times \mathrm{SU}(2)_R$ bidoublet $\Phi = V_L \otimes V_R$, invariant under the Cartan hypercharge $T_3^R$; the fixed-point relation is equivalent to a strictly monotone cubic in $\alpha_v$ with a globally unique positive root),
   $$
     N_v \;=\; \frac{1}{\alpha_v} \;=\; \underbrace{q\,\frac{[2]_q}{2}\,[4]_q\,[6]_q\,[8]_q + \frac{1}{\pi}}_{T_{\mathrm{EW}}(q)} \;-\; \alpha_v\,H\,\bigl(1 - h^2\,\alpha_v\bigr),
   $$
   gives at the proton-pinned $q_0$ (conditional on the hypothesis that $\alpha_v = m_p/v$ is the unique positive root of this fixed-point relation; no continuous parameter is fitted, see the scope note below):
   - $N_v^{\mathrm{pred}} = 262.418168859\ldots$ vs. $v_{\mathrm{exp}}/m_p = 262.418176527\ldots$ ($-29.22\;\mathrm{ppb} = -0.114\,\sigma_{G_F}$),
   - $v^{\mathrm{pred}} = N_v^{\mathrm{pred}}\,m_p = 246.21964360\;\mathrm{GeV}$ vs. $246.21965079(63)\;\mathrm{GeV}$ ($-29.22\;\mathrm{ppb} = -0.114\,\sigma_{G_F}$),
   - $G_F^{\mathrm{pred}} = 1/(\sqrt{2}\,(v^{\mathrm{pred}})^2) = 1.1663787682\times 10^{-5}\;\mathrm{GeV}^{-2}$ vs. CODATA 2022 \cite{codata2022} $1.1663787(6)\times 10^{-5}\;\mathrm{GeV}^{-2}$ ($+58.44\;\mathrm{ppb} = +0.114\,\sigma_{G_F}$).
   - *Braid origin of $[4]_q[6]_q[8]_q$.* The quantum integers in the tree are not a choice. A crossing satisfies $\sigma^2 = h\sigma + 1$ with $h = q - q^{-1}$, so $\sigma^{-1} = \sigma - h$, and $\varepsilon = (2\sigma - h)/[2]_q$ squares to $1$: it is the sign of the two eigenspaces of $\sigma$. Expanding both powers in the basis $\{1, \sigma\}$ gives
     $$
       \sigma^{2k} - \sigma^{-2k} \;=\; h\,[2k]_q\,\varepsilon, \qquad \sigma^{2k} + \sigma^{-2k} \;=\; q^{2k} + q^{-2k},
     $$
     so $h\,[2k]_q$ is the amplitude of the bar-odd part of the carrier word $\sigma^{2k}$, read off with no trace and no scale. On the three carriers the tree is therefore $q[2]_q/(2h^3)$ times the product of the bar-odd amplitudes of $\sigma_1^4$, $\sigma_3^6$, $\sigma_5^8$; that prefactor is what remains of the first choice below. The bar-odd part of $\sigma_5^8$ is its $A_-$ part, which the sector assignment above gives to the hypercharge boson $B$; the Higgs is the $A_+$ part, whose amplitude is the scalar $q^8 + q^{-8}$.
     In ribbon-twist terms, the two-strand full twist is $\sigma^2$, acting by $\theta = q^2$ on the symmetric channel and $q^{-2}$ on the alternating one, so the carrier $\sigma^{2k}$ is $k$ full twists and $[2k]_q = (\theta^{k} - \theta^{-k})/(\theta^{1/2} - \theta^{-1/2})$. The factor $q[2]_q = 1 + \theta$ is the eigenvalue of the $q$-symmetriser $1 + q\sigma$ on the symmetric channel. The tree is then $\tfrac{q}{2}[2]_q[4]_q[6]_q[8]_q$, the product over four carriers $\sigma^2, \sigma^4, \sigma^6, \sigma^8$ (the first closes to the Hopf link, of genus $0$, so the zero mode is unchanged); with four carriers the product of the twist differences is the same on both channels. What is left unexplained is the prefactor $q/2$. Its $q$ is the half twist, the eigenvalue of one crossing on the symmetric channel. Its $\tfrac12$ is not a braid or twist value (these live in a ring that specialises to $\mathbb{Z}$ at $q = 1$, where $2$ is not a unit) but a count: the proved Clebsch–Gordan expansion of $X = V_1 \otimes V_3 \otimes V_5 \otimes V_7$ has vacuum term $2[1]_q$, so $\dim \operatorname{Hom}(\emptystrand, X) = 2$ and
     $$
       q\,\frac{[2]_q}{2}\,[4]_q[6]_q[8]_q \;=\; \frac{q\,\operatorname{qdim} X}{\dim \operatorname{Hom}(\emptystrand, X)} \;=\; \frac{q}{\mu_X(V_0)},
     $$
     where $\mu_X(V_0)$ is the Plancherel weight of the vacuum channel of $X$. This count needs no fibre functor. Without the Hopf carrier $V_1$ the product $V_3 \otimes V_5 \otimes V_7$ has no vacuum channel at all. Read this way, the tree-level coupling $1/N_v^{\mathrm{tree}} = q^{-1}\mu_X(V_0)$ is the half-twisted vacuum weight of the carriers; and with the proved single-period ratio $8H = [2]_q\,T_{\mathrm{zero}}^{\mathrm{EW}}$ the fixed point is exactly a Dyson equation on this weight, $8(1 - \alpha_v N_v^{\mathrm{tree}}) = \alpha_v\,T_{\mathrm{zero}}^{\mathrm{EW}}\bigl(8 - \alpha_v [2]_q (1 - h^2 \alpha_v)\bigr)$, with a self-energy that is a single multiple of the zero mode. Every braid and twist value lies in the field generated by $q$; if the dressed coupling did too, so would the zero mode, which carries the Bring period. So the dressing is not a braid quantity, and why it takes this form is open. On ribbons, the zero-mode numerator $2G_{\mathrm{EW}} = 12$ is the count bands $-$ discs of the carriers' Seifert ribbon surfaces ($18 - 6$), twice $|\chi(\Sigma_4)|$, and $\mathrm{Area}(\Sigma_4) = 2\pi|\chi(\Sigma_4)|$ by Gauss–Bonnet, so $T_{\mathrm{zero}}^{\mathrm{EW}} = 2/(2\pi)$: the period is the Gauss–Bonnet $2\pi$, which no twist value at real $q$ supplies.
   - *Scope.* The agreement rests on structural choices that remain conditional: the tree prefactor $q\,[2]_q/2$ (its factor $[2]_q/2 = \cosh \ln q$ is the normalised trace of the pivotal element on $V_1$, which is forced; the choice is the scale $1/\dim V_1$ of the one trace on $\operatorname{End}(V_1 \otimes V_3 \otimes V_5 \otimes V_7)$ that the tree evaluates, since traciality fixes that trace only up to scale), the counting rule that gives the zero mode $1/\pi$ (the electromagnetic sector uses a different rule, and no single rule gives both), the custodial $\mathrm{SU}(2)_L \times \mathrm{SU}(2)_R$ bidoublet $\varepsilon$-closure fixing the loop sign $\sigma = -1$ (on the bidoublet $\Phi = V_L \otimes V_R$ hypercharge acts as the Cartan generator $T_3^R$, and the $\varepsilon_R$-closure is invariant under it, which removes the hypercharge obstruction to the $\varepsilon$-closure while preserving the untwisted pivotal Markov trace $+[2]_q$ on $V_L$, whereas the abelian pivotal reading $\sigma = +1$ gives $+2294\;\mathrm{ppb}$), and the identification of the loop coupling with $\alpha_v = m_p/v$, which is not an electroweak gauge coupling. Changing any one of them alone moves $N_v$ by between $4.4\,\sigma_{G_F}$ and $4\times 10^{4}\,\sigma_{G_F}$. The loop parameter $c = h^2$ is the proved bar-Hermitian skein contraction, the same contraction as in the electromagnetic relation; bar-invariance excludes the non-bar-invariant $\hbar_q^2 = (1 - q^{-1})^2$, and the two differ by only $0.15\;\mathrm{ppb}$ in $N_v$. The $-29.22\;\mathrm{ppb}$ ($-0.114\,\sigma_{G_F}$) residual is a closed-form prediction of the conditional fixed-point relation with zero fitted continuous parameters.
2. **2-Strand Plancherel Trace Polynomials $P_m(h)$ and $W/Z$-Anchor Reconciliation for $m_H$:**
   The binomial trace polynomials $P_m(h) = \sum_{j=0}^m \tfrac{1}{2}\binom{m+j}{2j}h^{2j}$ ($h = q - q^{-1}$) satisfy the exact Laurent identity $(q + q^{-1})\cdot 2P_m(q - q^{-1}) = q^{2m+1} + q^{-(2m+1)}$. Including the dressing $([2]_q/2)^2 = 1 + h^2/4$, the square of the normalised pivotal trace on $V_1$ in the tree prefactor, across the $W \to Z$ genus step gives $m_Z / m_W = (P_3(h_0)/P_2(h_0))\cdot([2]_{q_0}/2)^2 = 1.1348070$ vs. PDG \cite{pdg2024} $1.1346138$ ($+170.3\;\mathrm{ppm} = +1.03\,\sigma_W$, or $m_W^{\mathrm{pred}} = 80.3555\;\mathrm{GeV}$ from $m_Z$) and brings the $W$-anchored and $Z$-anchored Higgs mass formulas together, collapsing their $1.34\;\mathrm{GeV}$ discrepancy down to $21.4\;\mathrm{MeV}$ ($170.3\;\mathrm{ppm}$). Two choices enter this ratio and neither is derived: the dressing exponent is $2$ here, while $N_v$ uses $1$, and the step is taken as $P_3/P_2$. The residual to close is C1 (selection), C$_{\text{sector}}$ (sector assignment), and the first-principles derivation of that fixed-point hypothesis.
