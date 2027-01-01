*This remark is a reading, not a result.* What is proved is the knot theory: $T(2,2k)$ is a two-component link of Seifert genus $k-1$, so $T(2,8)$ has genus $3$ ([the torus-link proposition](#meqou-standard-model:prop:torus-link-t2n-genus)). The statements below that a Seifert surface "spans" exceptional divisors, that the Reeb windings cancel, and that $T(2,8)$ is unique are not defined statements: no definition of spanning a divisor is given, and the orientation of the two components is chosen. The mass formulas include dressings matched to the measured masses, and are labelled so where they appear.

*The torus link $T(2,8)$ is the mass word of the [Higgs boson](#meqou-standard-model:def:higgs-boson) $h$: it acts on the two strands of the Higgs bidoublet and gives the mass of $h$. The link $T(2,8)$ is the unique genus-$3$ link on the :refterm[Bring's surface]{#meqou-foundations:brings-surface} whose Seifert surface spans all three exceptional divisors simultaneously.*

**The three exceptional divisors.**

The Bring's surface ($\chi = -6$, genus $4$) has three color tubes $(r, g, b)$ ([color tube coordinates](#meqou-geometry-and-mass:def:color-tube-coordinates)). The :refterm[brane]{#meqou-annexes:brane} tower blow-up produces three exceptional divisors $D_r, D_g, D_b$, one for each color fiber. The Borromean link $\mathcal{B}_3$ ([Borromean quark](#meqou-standard-model:def:borromean-quark)) lies at the intersection of these three divisors.

The torus links $T(2, 2k)$ have Seifert genus $k - 1$ ([the torus-link proposition](#meqou-standard-model:prop:torus-link-t2n-genus)), and on the Bring's surface they interact with the exceptional divisors by genus:

| Link | Genus | Divisors spanned | Role |
|------|------:|:----------------:|------|
| $T(2,2)$ | 0 | 0 (trivial Seifert) | Hopf word (mesons) |
| $T(2,4)$ | 1 | 1 ($D_r$ or $D_g$ or $D_b$) | $W$ boson |
| $T(2,6)$ | 2 | 2 ($D_r \cup D_g$ etc.) | $Z$ boson |
| $T(2,8)$ | 3 | **all 3** ($D_r \cup D_g \cup D_b$) | mass word of the **Higgs boson** $h$ |

The torus link $T(2,8)$ is the first and only link with a Seifert surface genus large enough to span all three exceptional divisors. Its genus ($3$) exactly matches the number of color tubes.

**Scalar (spin $0$) character of $T(2,8)$.**

The two components of $T(2,8)$ each wind $4$ times around the torus longitude and $1$ time around the meridian. The fermion--boson correspondence ([knots, links and the winding form](#meqou-standard-model:rem:fermion-boson-weight)) identifies even-$n$ links as bosons, with components related by the fiber adjoint involution.

For $T(2,8)$, the linking number is $4$. The two components cross each other $8$ times, contributing $4$ crossings each. The Reeb winding of the two components cancels exactly: one winds $+4$ and the other $-4$ around the Reeb direction. The total angular momentum vanishes:

$$
  J =  J_1 + J_2 =  +4 + (-4) =  0.
$$

The word $T(2,8)$ is therefore read as scalar (spin $0$), as is its bar-even part $A_+$. The link $T(2,8)$ is the only member of the $T(2,n)$ family where Reeb windings cancel exactly due to genus-$3$ symmetry.

**The Higgs mechanism as linking with $T(2,8)$.**

A particle (knot or link) acquires mass by crossing with $T(2,8)$. The crossing energy ([crossing energy](#meqou-standard-model:def:crossing-energy)) of the interaction is proportional to the number of crossings between the particle and the link $T(2,8)$:

$$
  m_{\mathrm{Higgs}}  \propto 
  N_{\mathrm{cross}}(T(2,8))
   \times  \frac{q - q^{-1}}{q + q^{-1}}
$$

where $N_{\mathrm{cross}}(L)$ counts crossings between the particle braid and the link $L$.

Particles that cross all three exceptional divisors (heavy quarks, $W$, $Z$) interact strongly with $T(2,8)$ and acquire large masses. Particles confined to fewer divisors interact less. The :refterm[photon]{#meqou-standard-model:photon} ($\mathbf{1}_{B_4}$, the 4-strand identity, knot-trivial under Markov closure; see [confined-particle](#meqou-standard-model:def:confined-particle)) has zero crossings with $T(2, 8)$ and remains massless.

**Mass of the word, assigned to $h$.**

The torus link $T(2,8)$ has genus $3$. Its Seifert surface area is proportional to the product of the three :refterm[exceptional divisor]{#meqou-foundations:exceptional-divisor} volumes. The quantities below are evaluations of the whole word $T(2,8)$, not of its bar-even part $A_+$. The boson mass $m_h$ is read off this value. That assignment is a stated premise, not a derived step. With it, the self-crossing energy of $T(2,8)$ gives $m_H$ ($\sim 125$ GeV) via the Skein polynomial evaluated at $q = q_0$:

$$
  m_H =  \frac{\mathrm{Vol}(\text{Seifert}(T(2,8)))}{\hbar_q^2}
  \cdot c_{\mathcal{B}}
$$

Here $c_{\mathcal{B}}$ denotes the common Borromean reference term $\mathfrak{m}_{\mathcal{B}_3}(q_0)$ of the [Borromean baryon mass formula](#meqou-standard-model:ident:borromean-baryon-mass-formula), recorded as a near-form resting on an acknowledged calibration input rather than a standalone scale factor. Because torus links carry zero hyperbolic complement volume, this $\sim 125$ GeV surface-area estimate remains heuristic, and the quantitative evaluation proceeds through the Plancherel trace hierarchy below.

The value stems from the genus-$3$ Seifert surface volume, determined by the three :refterm[color tube]{#meqou-geometry-and-mass:color-tube-fibers} volumes of the Bring's surface. In the 2-strand torus-link Plancherel trace hierarchy $P_m(h) = \sum_{j=0}^m \tfrac{1}{2}\binom{m+j}{2j}h^{2j}$ ($h = q - q^{-1}$, with $(q+q^{-1})\cdot 2P_m(h) = q^{2m+1}+q^{-(2m+1)}$ a proved identity), dressing the $W \to Z$ step by $([2]_q/2)^2 = 1 + h^2/4$ (the square of $[2]_q/2 = \cosh\ln q$, the normalised trace of the pivotal element on $V_1$; its use as a scale is the choice named in the [electroweak tree](#meqou-standard-model:ident:electroweak-higgs-torus-link-triplet)) reconciles the $W$-anchored and $Z$-anchored categorical mass ratios:
$$
  m_H^{(W)} \;=\; m_W\,\frac{P_4(h_0)}{P_2(h_0)}\,\frac{6}{5}\,\frac{[2]_{q_0}}{2}\,C_{\mathrm{loop}},
  \qquad
  m_H^{(Z)} \;=\; m_Z\,\frac{P_4(h_0)}{P_3(h_0)}\,\frac{6}{5}\,\frac{2}{[2]_{q_0}}\,C_{\mathrm{loop}},
$$
so the $W$-anchor and $Z$-anchor evaluations agree to within $21.3\;\mathrm{MeV}$ ($170.3\;\mathrm{ppm}$) and land inside the PDG \cite{pdg2024} $125.20 \pm 0.11\;\mathrm{GeV}$ window under the parameter-free 1-loop / Bring zero-mode factors ($125.230\;\mathrm{GeV}$ from $W$ and $125.209\;\mathrm{GeV}$ from $Z$ with $C_{\mathrm{loop}} = 1 - \tfrac{2}{3\pi}\hbar_q^2$; $125.200\;\mathrm{GeV}$ from $W$ and $125.178\;\mathrm{GeV}$ from $Z$ with $C_{\mathrm{loop}} = 1 - \alpha_{\mathrm{EM}}/\pi$; or $125.052\;\mathrm{GeV}$ / $125.031\;\mathrm{GeV}$ with $C_{\mathrm{loop}} = 1 - 2G h_0^4$). Which 1-loop factor is canonical remains open alongside the C1/C$_{\text{sector}}$ torus-link identification.

**Fitted and derived Higgs dressings.** Write $D = [2]_q/2$. The Higgs factors above, $D^{1}$ against $W$ and $D^{-1}$ against $Z$, are matched to the measured masses (fitted); no rule derives them. The one sewing rule that gives the $W \to Z$ step weights each carrier by $D^{-\chi}$, with $\chi$ the Euler characteristic of its minimal Seifert surface. A two-component link of Seifert genus $g$ has $\chi = -2g$, so $W = T(2,4)$, $Z = T(2,6)$ and $H = T(2,8)$, of genus $1$, $2$ and $3$, carry $D^{2}$, $D^{4}$ and $D^{6}$. The derived exponents are therefore $Z/W = D^{2}$ (the step used above), $H/W = D^{4}$ and $H/Z = D^{2}$. *Parity.* An orientable surface of genus $g$ bounded by a two-component link has $\chi = 2 - 2g - 2$, which is even, so any two-component Higgs carrier has an even exponent against $W$. The fitted exponent $1$ is odd, so it is not of this form.

**Uniqueness of the Higgs.**

On the genus-$4$ Bring's surface, the Seifert surface of $T(2,8)$ has genus $3$, filling $3$ of the $4$ available handles. Up to isotopy, there is exactly one way to embed a genus-$3$ surface into a genus-$4$ surface leaving one handle free. The next link $T(2,10)$ would require genus $4$ (all handles), saturating the surface and precluding the coexistence of Borromean and knot structures. Therefore, $T(2,8)$ is the unique candidate for the mass word of the Higgs boson.
