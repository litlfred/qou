The paper runs in four parts: the axioms, the machinery that turns braids into numbers, the comparison with the measured world, and what the same machinery says about motion, information and measurement. Its destination is one table: Standard Model quantities set beside experiment, each computed from one algebraic skeleton and one :refterm[aether deformation parameter]{#aether-parameter} $q$ ([Table](#tbl:intro-sm-26-parameters)).

**Foundations.**
[*Quantum Universes*](#chap:qu) sets up the skeleton. A **:refterm[quantum universe]{#quantum-universe}** is a :refterm[braided monoidal category]{#braided-monoidal-category} $\mathbf{C}$ of processes, together with one shared object $A$, the [Frobenius–Hopf aether](#def:frobenius-hopf-aether), through which every observer sees every process. Writing it down over a commutative ring $R$ with a transcription functor $\tau$ gives a **model** $(\mathbf{C}, A, \tau)$. On that model the Frobenius trace $\int_{\tau(A)}$ integrates and the differential module $\Omega^1(\tau A)$ differentiates, and the two are compatible. From the symmetry group's representations alone the group itself is rebuilt (Tannaka–Krein).

[*Quantum Observable Universes*](#chap:qou) adds the requirements that observation imposes: duals, a non-degenerate trace, measurability and a volume form. The result is a **:refterm[quantum observable universe]{#quantum-observable-universe}** (QOU). With one named assumption on how state spaces grow, the symmetry group $G$ comes out as $G = \mathrm{SU}_2(R)$, with a coordinate $q$ and a direction of ordering ([rank two](#prop:transcription-fibre-rank-two)); the :refterm[Descartes condition]{#archimedean-condition} then fixes the genus of the state space at four. The dynamics is one endomorphism of $A$. It is built from the categorical **Dirac operator**, which mixes the connection $\nabla$ with its part along the internal time flow $\xi$, which is what remains visible of the category's [clock](#def:categorical-time), the twist, after transcription:
$$
  \mathcal{D}_\nabla = q^{-1}\nabla + (1 - q^{-1})\,\iota_\xi\nabla \colon A \to A,
$$
which is the ordinary covariant derivative at $q = 1$. Coupled to a state $\psi \colon \mathbf{1} \to A$ it gives the **[categorical Lagrangian](#def:categorical-lagrangian)**
$$
  \mathcal{L}_q(\nabla, \psi) = \mathcal{D}_\nabla^{2} + \psi^{\ast} \otimes \mathcal{D}_\nabla\psi \in \mathrm{End}_{\mathbf{C}}(A),
$$
and its trace is a [categorical action](#def:categorical-action). The [canonical action](#prop:qou-canonical-action) adds one term from the curvature of $\int_A$, which no power of $\mathcal{D}_\nabla$ can supply ([powers of the Dirac operator](#prop:dirac-power-expansion)); reading that term as gravity is a [named choice](#sec:introduction-named-choices) (N28). Varying in $\psi$ gives the transport equation $\mathcal{D}_\nabla\psi = 0$, and varying in $\nabla$ gives the discrete Ampère law in the abelian finite case ([variational equations](#prop:variational-equations)); with a $q$-wedge product the [Yang–Mills equation](#prop:yang-mills-twisted) has a correction, and the [Einstein equation](#prop:einstein-equation-frame-variation) comes from varying the frame, given N28.

[*Models of QOUs*](#chap:models-qou) shows the axioms realised over the real numbers, over $p$-adic numbers and over finite fields. The real model is the one that meets experiment; the others are arithmetic mirrors of it. The state space is :refterm[Bring's surface]{#brings-surface}, of genus four.

[*Lifting and Descent*](#chap:torsion) asks when local data glue into global data. An object lifts exactly when one obstruction class vanishes (the :refterm[quantum lifting condition]{#yekutieli-lifting-condition}), and the :refterm[descent projection]{#descent-involution} separates what can be observed from what passes through unseen.

**Structural mechanics.**
[*Braids and Knots*](#chap:path-integrals-braiding) replaces the continuum path integral with braids in the Iwahori–Hecke algebra $H_n(q)$, where a braid carries the :refterm[crossing energy]{#crossing-energy} $\mathfrak{E}_{\mathrm{cross}} = w\cosh\lambda + d\sinh\lambda$ with $q = e^{\lambda}$, built from its writhe $w$ and the degree $d$ of its HOMFLY trace, so that it depends on the braid and not on the word that writes it. Particles are braids: the :refterm[neutrino]{#neutrino-knot} is the unknot, the :refterm[electron]{#electron-knot} is $\sigma_0\sigma_1\sigma_0$ closing to the Hopf link, the heavier leptons are the torus links $T(2,4)$ and $T(2,6)$, and the :refterm[photon]{#photon} is the four-term element $\gamma = \mathbf{1} + \varphi_0\sigma_0 + \varphi_1\sigma_1 + \varphi_{01}\sigma_0\sigma_1^{-1}$.

[*Quantum Networks and Entanglement*](#chap:quantum-networks-entanglement) treats strands as electrical networks: Kirchhoff's laws, Kron reduction and its exact refinements, done over any commutative ring.

[*Bring's Surface*](#chap:brings-surface) studies the genus-four curve itself: Euler characteristic $-6$, eight independent loops, symmetry group $S_5$. Its colour tubes give coordinates for fields, and the knots that fit on it run out at genus four.

[*Knots, Particles, and Confinement*](#chap:knots-particles-confinement) builds the knot–particle dictionary: quarks and nucleons from pair production, the :refterm[hadron]{#hadron} algebra, the :refterm[Borromean baryon]{#borromean-baryon}, the electroweak torus-link triplet, and the confinement hierarchy up to atomic shells.

[*The Eightfold Way and Flavor Structure*](#chap:eightfold-way) assembles these braids into the meson octet and baryon decuplet, and separates two things with the same $A_2$ root type: the symmetry of three-strand braiding, which always holds, and flavour $\mathfrak{sl}_3$, which holds only approximately.

[*The Mass Endomorphism*](#chap:mass-endomorphism) defines mass as a trace: the Jones–Markov trace of the :refterm[Hecke mass element]{#hecke-mass-element}, paired with a complex volume whose real part gives binding energy and whose imaginary part gives $\beta$-decay energy.

[*$q$-Hyperbolic Geometry*](#chap:climax-volume-mass) sets that trace beside the geometry of the knot's complement, whose volume over $\hbar_q^2$ is the [vacuum volume scale](#def:vacuum-volume-scale).

[*Mass Analysis*](#chap:mass-theory) puts it together into one exact pipeline over $\mathbb{Q}(q)$, calibrated by three measurements and nothing else. The proton relation $m_{\mathfrak{p}}/m_e = 2\,\mathrm{Vol}(4_1)F_{\mathrm{Bor}}(q)/\hbar_q^{2} - 12$ fixes $q_0$.

[*Nuclear Interactions and Binding*](#chap:nuclear-interactions) binds nucleons: braids of many nucleons are put in normal form by Gröbner–Shirshov reduction, and the binding comes from strand networks on tetrahedral cells.

[*Gravity and Spacetime Emergence*](#chap:gravity-spacetime-emergence) reads the curvature term of the action as gravity ([named choice N28](#sec:introduction-named-choices)) and shows how contact geometry gives a large-scale spacetime.

**Physical realization.**
[*Predicted Particle Spectra*](#chap:predicted-spectra) lists the fundamental fermions as knots and builds mesons, nucleons and atomic shells from them.

[*Physical Observations*](#chap:observations) sets the numbers against measurement. Three inputs calibrate: the electron mass sets the scale, the proton-to-electron ratio fixes $q_0 \approx 1.10998$ ([which pin the numbers use](#rem:epistemic-status-of-calibrations)), and the charged-pion mass sets the meson scale. Everything else is computed, and each result is reported against the target of one hundredth of the experimental error bar.

As a concrete instance, the fine-structure constant $\alpha$ satisfies the conditional two-loop Bring–Schwinger fixed-point equation ([EM coupling fixed point](#prop:em-coupling-fixed-point), [two-loop Bloch–Schwinger fixed point](#conj:alpha-em-two-loop-bloch-schwinger)). Writing $[n]_q := (q^n - q^{-n})/(q - q^{-1})$ for the balanced quantum integer, $h := q - q^{-1}$ for the Hecke skein step, and $\mathrm{Li}_3(z) := \sum_{m \ge 1} z^m/m^3$ for the trilogarithm, the self-consistent coupling relation reads

$$
  \frac{1}{\alpha}
  \;=\;
  q\,[9]_q\,[10]_q \;+\;
  \frac{2}{3\pi} \;+\;
  \alpha\,\frac{[2]_q}{8\pi}\bigl(1 - h^2\alpha\bigr) \;+\;
  \frac{[2]_q\bigl(\zeta(3) - \mathrm{Li}_3(q^{-2})\bigr)}{64\pi^2}\,\alpha^2 .
$$

At the proton-pinned local ambient patch parameter $q_0 \approx 1.109978582751$ ($\mathrm{Cal}_q$, using zero electromagnetic input, where $[2]_{q_0} \approx 2.010897$ and $h_0 := q_0 - q_0^{-1} \approx 0.209060$), the four terms evaluate in sequence: the bare $9/10$-strand holonomy gives $q_0[9]_{q_0}[10]_{q_0} \approx 136.823208854$ (with $[9]_{q_0} \approx 10.363518$ and $[10]_{q_0} \approx 11.894275$); the genus-$4$ Bring Gauss–Bonnet zero mode $b_1/\mathrm{Area} = 2g/(4\pi(g - 1)) = 2/(3\pi)$ adds $+0.212206591$, bringing tree plus zero mode to $137.035415444$; the one-loop Habiro self-energy $+\alpha([2]_{q_0}/(8\pi))(1 - h_0^2\alpha)$ adds $+0.000583683$, giving the one-loop Form-B fixed point $1/\alpha \approx 137.035999127$ ($-0.37\;\mathrm{ppb}$, $-2.38\sigma$ against CODATA 2022 \cite{codata2022}); and the two-loop weight-three Bloch defect $+c_2\alpha^2$ with $c_2 := [2]_{q_0}(\zeta(3) - \mathrm{Li}_3(q_0^{-2}))/(64\pi^2)$ adds $+0.000000047$, giving the conditional two-loop Form-C fixed point $1/\alpha \approx 137.035999174$ against the CODATA 2022 measurement $137.035999177(21)$ ($-0.024\;\mathrm{ppb}$, $-0.16\sigma$, within $1\sigma$). Three algebraic ingredients in this equation are proved: the $[9]_q[10]_q$ Clebsch–Gordan parabolic index algebra, the zero-mode ratio $b_1/\mathrm{Area} = 2/(3\pi)$ from the genus-$4$ Bring tiling and Gauss–Bonnet, and the bar-odd vertex-pair scalar $-h^2$. Named conditional premises still gate the full relation: the two-strand index selection $N = 9$ together with the leading factor $q$, the per-loop period share $\mu_1 = 1/(8\pi)$, the Dyson additive self-energy assembly, and the two-loop Bloch-defect coefficient $c_2$, alongside the integer $12$ in the proton pin fixing $q_0$.

[*Molecular Construction from Nucleon Braids*](#chap:molecular-construction) and [*Organic Chemistry from Hopf Chains*](#chap:organic-chemistry) carry the braids up to molecules, from water's bond angle to the benzene ring.

**Dynamics, information, emergence.**
[*Information*](#chap:information) starts the closing part of Volume I. Without naming a particle it says what an observer cannot see (the [jet horizon](#def:jet-horizon)), what no computation inside the aether can reach ([geometry of incompleteness](#thm:geometry-of-incompleteness)), and how much a [line of aether](#def:one-dim-qou-channel) carries.

[*Computation*](#chap:computation) is the last chapter of Volume I. It proves that a word in the tile generators has [one normal form](#prop:nuclear-groebner-reduction) in the Hecke algebra, however it is reduced, and measures by the [confinement level](#def:confinement-level) how high in energy the trace of a braid reaches. It then selects braids by [linear](#prop:operator-selection-lp) and [semidefinite](#prop:confinement-sdp) programs, whose dual prices certify the answer, and finds the [cheapest way to assemble](#prop:nuclear-chamber-groebner-basis) several blocks. Last, it reads braids as programs, [dense at roots of unity](#prop:flw-jones-wenzl-density) and of [linear cost](#prop:bounded-width-trace-cost) at bounded width. It names no particle; Volume II applies its theorems to the braid words of matter.

[*Fluid Dynamics of the Brane*](#chap:fluid-dynamics) derives a $q$-deformed Navier–Stokes equation, with vortices as braided strands.

[*Stochastic Mechanics*](#chap:stochastic-mechanics) turns the Markov trace into a random process.

[*Information-Theoretic Perspectives*](#chap:info-theory) shows the mechanics is Turing-complete. From the causal speed $c_q = 1/(q - 1)$ ([information speed of light](#def:information-speed-of-light)) it derives rest energy $E(0) = m_{\mathrm{in}} c_q^{2}$ ([mass–energy equivalence](#prop:mass-energy)), and the same for a whole braid under one stated identification ([rest energy of a braid class](#cor:braid-rest-energy)).

[*Measurement and Observation*](#chap:measurement-observation) puts the observer inside the theory: a measurement is an open braid map.

**Annexes.**
The [Reference Atlas](#app:knot-periodic-table) tabulates braids, particles, nuclei and molecules. Further annexes hold the [algorithms](#app:mass-binding-algorithms), the [Standard Model ledger](#app:standard-model), the [non-Archimedean and surreal extensions](#app:surreals), the [formal verification architecture](#app:formalisation-notes), the [notation and glossary](#chap:notation) and the [classical results used by reference](#app:classical-results). Analogical readings of open problems (Yang–Mills, the Riemann hypothesis, Birch and Swinnerton-Dyer, P versus NP, Collatz) live in a companion paper, so that proved algebra here stays separate from unproved analogy.

**Reading routes.**
For the particle and nuclear numbers, read [Braids and Knots](#chap:path-integrals-braiding), the [mass chapters](#chap:mass-theory) and [Physical Observations](#chap:observations) first, taking the axioms through the concrete example $\mathcal{C} = \mathrm{Rep}(U_q(\mathfrak{sl}_2))$, $A = \mathcal{O}_q(\mathrm{SU}(2))$. For the axiomatics, read the foundations in order. The calibration rules are in [Mathematics and measurement](#prose:intro-model-and-measurement).
