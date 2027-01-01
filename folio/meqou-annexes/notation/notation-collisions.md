A handful of common letters carry overloaded meanings in the literature. One enforces the following conventions throughout this paper to disambiguate them:

- **$c$** = color (never charm; charm is $\mathfrak{c}$).
- **$b$** = generic variable (never bottom quark; bottom is $\mathfrak{b}$).
- **$p$** = :refterm[brane]{#brane} point (never :refterm[proton]{#meqou-standard-model:categorical-proton} number; proton number is $Z$).
- **$E$** alone = not used for an :refterm[exceptional divisor]{#meqou-foundations:exceptional-divisor}, energy, or elliptic curve. One uses $\mathcal{S}_p$, $\mathfrak{E}$, or $\mathcal{E}_q$ respectively. $E_{\mathfrak{H}}$ (with :refterm[hadron]{#meqou-standard-model:hadron} subscript) is allowed for :refterm[crossing energy]{#meqou-standard-model:crossing-energy}.
- **$\mathfrak{E}$** bare = the energy $\mathfrak{m}\,c_q^2$ of a braid class ([rest energy of a braid class](#meqou-standard-model:cor:braid-rest-energy)). Every other energy carries a subscript: $\mathfrak{E}_{\mathrm{cross}}$ (crossing energy, which is a different quantity), $\mathfrak{E}_0$, $\mathfrak{E}_{\mathrm{bind}}$, $\mathfrak{E}_{\gamma}$, $\mathfrak{E}_{\mathrm{pole}}$. The Euler–Lagrange operator is $\mathrm{EL}$.
- **$\beta_q$ vs $\beta = \ln q$** — two inverse temperatures that measure energy in different units. $\beta_q = 1/T_q = t_P = q/(q-1)$ ([quantum temperature](#meqou-geometry-and-mass:def:quantum-temperature)) multiplies an action such as $\mathfrak{S}_q(K)$ in the partition function of the [quantum pressure](#meqou-geometry-and-mass:def:quantum-pressure). $\beta = \ln q$ ([dictionary](#meqou-foundations:prop:beta-eq-ln-q-dictionary)) multiplies a $q$-exponent $E_\lambda = -\log_q y_\lambda$, so $e^{-\beta E_\lambda} = q^{-E_\lambda}$. They are not interchangeable and not reciprocal: $\ln q \cdot t_P = -\ln(1-\hbar_q)/\hbar_q = \sum_{k \ge 0} \hbar_q^k/(k+1) = 1 + \hbar_q/2 + r$ with $\hbar_q^2/3 \le r \le q\,\hbar_q^2/3$, which exceeds $1$ for every $q > 1$. Bare $\beta$ with no subscript means the dictionary's $\ln q$ only inside that block.
- **$\mathfrak{E}_0$ vs $Q_\beta(n)$** — two distinct hadronic-sector scalars that must not be conflated. They are not interchangeable:
    - $\mathfrak{E}_0$ = hadronic energy scale. Under Convention U-1 ([energy scale $E_0$ and the Planck time](../../meqou-standard-model/nuclear-interactions/energy-scale-planck.md)), the order-zero candidate backup form is $\mathfrak{E}_0^{(N=0)} = m_e/(q_0(q_0-1)) \approx 4.186$ MeV (built from $m_e$ and $q_0$ with no fourth empirical input, backup to the class unit $m_e/f$; not derived from $(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$ alone). The tower-summed backup form is $\mathfrak{E}_0^{\text{full}} = \mathfrak{E}_0^{(N=0)}/(1-\hbar_q^2) \approx 4.228$ MeV. It sets the MeV-per-dimensionless-trace-unit conversion in that convention.
    - $Q_\beta(n) = 0.78233356\,\text{MeV}$ = the free-neutron $\beta$-decay Q-value. One relates this to the bar-skew $\beta$-channel ($P_{\mathrm{skew}}^{\beta}$). One uses it as the binding-energy-scale multiplier in [Categorical mass as Markov trace](../../meqou-geometry-and-mass/mass-endomorphism/categorical-mass-markov.md)'s explicit binding formula $B = Q_\beta(n) \cdot (|\mathrm{tr}_M(W_{\text{free}})| - |\mathrm{tr}_M(W_{\text{atom}})|)$.
  The two backup forms and the calibrated scale stand in different ratios to $Q_\beta(n)$. The convention-D trace of the nucleon difference is $|\mathrm{tr}_M(\mathfrak{n} - \mathfrak{p})| = h(q^4+1)/(2q(q^2+1)) \approx 0.10624$, with $h = q - q^{-1}$, at $q_0$ ([the neutron–proton difference in characters](../../meqou-standard-model/nuclear-interactions/deuteron-binding-dressing-proton-net.md)). The calibration cross-check of [the energy scale of the Hecke normal form](../../meqou-standard-model/nuclear-interactions/beta-decay-energy-scale.md) divides the measured $Q_\beta(n)$ by it, $\mathfrak{E}_0^{(\mathrm{cal})} = Q_\beta(n)/|\mathrm{tr}_M(\mathfrak{n} - \mathfrak{p})| \approx 7.364$ MeV, so $\mathfrak{E}_0^{(\mathrm{cal})}/Q_\beta(n) = 1/|\mathrm{tr}_M(\mathfrak{n} - \mathfrak{p})| \approx 9.413$, a function of $q_0$ alone. The order-zero backup form is a different scale: against the measured $Q_\beta(n)$ it gives $\mathfrak{E}_0^{(N=0)}/Q_\beta(n) \approx 5.351$, and $\mathfrak{E}_0^{(N=0)}/\mathfrak{E}_0^{(\mathrm{cal})} \approx 0.568$: the factor $1.76$ that the same remark leaves open. Using $\mathfrak{E}_0$ for a $Q_\beta$-valued binding-scale quantity is a registered notation violation.
- **$\gamma$** = three reserved meanings, all standard, disambiguated by context: (i) the :refterm[photon]{#meqou-standard-model:photon} (default reading in particle / QED contexts: pair production $\gamma\gamma \to e^+ e^-$, photonic channels, Breit–Wheeler vertices); (ii) the Euler–Mascheroni constant (only inside zeta-value identities, e.g. $\zeta'(0) = -\tfrac{1}{2}\log(2\pi)$, $\gamma = \lim(H_n - \log n)$); (iii) Dirac matrices $\gamma^\mu$ (always with an explicit Lorentz index). One never uses $\gamma$ for a vortex or closed cycle — the vortex morphism is $\varrho$.
- **$c_k$ vs $\mathrm{cl}_k$** — the letter $c$ carried **three** distinct coefficient families, two of them within ~12% of each other numerically, which is how they stayed conflated. One now splits them:
    - $c_k$ = **Q$_\beta$ precision-ladder** coefficients only, $Q_\beta = Q_{\text{base}}\prod_k(1 + c_k u^k)$ with $u = b\hbar_q^2$ — dimensionless, $c_2 = -1$. (This register fixes the *symbol*; each rung's epistemic tier and its convention scoping live in the c$_k$/d$_k$ canonical registry. Here $c_2$ is Taylor-exact as the $u^2$ coefficient of the explicit-factor product $\prod_{k\ge2}(1 + c_k u^k)$, which re-reads the $N{=}2$ factor rather than deriving it independently; it is $\tilde c_2 = -9/8$ for the normalised series with the cosine factor inside — so always specify *which series*.)
    - $\tilde c_k$ = the **normalised-series** coefficients of the *same* ladder model: the $u^k$ coefficients of $\Phi(u)/\Phi(0)$ rather than of the explicit factors. The tilde marks a **different normalisation of the same object**. The two families are **not** interchangeable: the model's cosine factor contributes at every order, and $\tilde c_2 = c_2 - 1/8$ exactly, independently of the phase $\alpha$, so the committed $c_2 = -1$ has $\tilde c_2 = -9/8$. **Both are correct** — one model at two normalisations. The $-1/8$ is contributed entirely by the half-argument in $\cos(\alpha - u/2)$.
    - $c_k^{\mathrm{even}}$ = the **bar-even part** of the ladder data, exact in $\mathbb{Q}(\sqrt 3)$ — a third object, read as neither $c_k$ nor $\tilde c_k$.
    - $\mathrm{cl}_k$ = **cluster / Ursell coefficients** of the many-body expansion — MeV-valued. $\mathrm{cl}_3 = -\mathfrak{E}_0\,\Delta^2 g$ is the three-body cluster coefficient of the $\mu_3$ door ($\mu_3 > 0 \iff \Delta^2 g < 0$), and the Borromean H$_9$ magnitude lift is the same family.
  One never writes a bare $c_k$ for a cluster coefficient, and never quotes a $c_k$ value without saying which of $c_k$ / $\tilde c_k$ / $c_k^{\mathrm{even}}$ it is — the three differ at the same $k$ ($-1$, $-9/8$, $\approx -7.4588$ at $k = 2$). Rationale for the roman two-letter tag rather than a new single letter: **every** single Roman letter is either register-claimed or produces a same-domain case-collision ($X_k$ vs the knot object $X_K$; $Y_k$ vs the Markov weight $y_\lambda$; $Z$ = proton number; $W_\lambda$ = geometric weight; $j$ vs the Jones polynomial $J_K(q)$). This follows the same resolution already used for $\mathrm{Sk}$ (Skein module, moved off $\mathcal{S}$) and $h_{\mathrm{A}}$ (Hecke amplitude, moved off bare $H_A$).
- **$\chi_q$** = Lyapunov exponent (distinct from $\chi_\zeta(c)$, the character).
- **Euler characteristic is $\chi_{\mathrm{eu}}$ — never a bare $\chi$.** The glyph $\chi$ is shared by three register-claimed families: the **characters** $\chi_\lambda$ (:refterm[Frobenius pairing]{#meqou-foundations:frobenius-pairing} $\mathrm{tr}_M = \sum_\lambda y_\lambda \chi_\lambda$) and $\chi_\zeta(c)$; the Lyapunov exponent $\chi_q$ above; and the **Euler characteristic**, which keeps the standard glyph but always carries the roman subscript: $\chi_{\mathrm{eu}}$. A bare $\chi$ is a notation violation in all three senses. When a total and its strata both appear one subscripts further rather than overload: $\chi_{\mathrm{eu}}(M)$ for the whole moduli, $\chi_{\mathrm{eu},i}$ for the $i$-th Behrend stratum. The DT setting is where this bites — a Donaldson–Thomas count is a *Behrend-weighted* Euler characteristic $\sum_i n_i\,\chi_{\mathrm{eu},i}$, whose unweighted total $\sum_i \chi_{\mathrm{eu},i} = \chi_{\mathrm{eu}}(M)$ is a different number. (Write $\chi_{\mathrm{eu}}$, never a putative uppercase control sequence: uppercase Greek chi is glyph-identical to Latin X and has no standard LaTeX macro. The orbifold Euler *number* of $\Sigma(2,3,5)$ keeps its own conventional symbol $e = -1/30$.)
- **$-2$ vs $-6$ in the Stokes/DT sector** — two integers that are not the same object and must not be swapped. $\sum_{\lambda \vdash 3} \Delta_\lambda = -2$ is the QOU Wedderburn/Springer Euler characteristic and is the *prefactor* of the GGM sandwich $A \cdot W_{-1} \cdot B \cdot W_{-1}^{\mathsf{T}} \cdot C = -2\,S^{+}(0)$. The sandwich $(0,1)$ entry is $-6 = (-2)\cdot 3$ — the prefactor times the Stokes/DT **count** $S^{+}(0)_{01} = 3$ — and is *not* an Euler characteristic. Cite $-2$ for the Euler characteristic and $3$ for the count.
- **$\mathrm{tr}(\mathrm{id}_A)$ names three different objects, and two claims about it are in direct conflict — resolve the symbol to its object before quoting a value.** [Euler-characteristic stability](#meqou-foundations:prop:euler-char-stability) fixes one bridge, $\chi_{\mathrm{eu}}(A_n) := \mathrm{tr}(\mathrm{id}_{A_n}) = \chi_{\mathrm{eu}}(\mathcal{S}_n)$, the topological Euler characteristic of the total space. Three passages read it three ways. (i) [Bring's Euler characteristic](#meqou-geometry-and-mass:lem:brings-euler-characteristic) takes the generic fibre of $\mathcal{S}$ to be :refterm[Bring's surface]{#meqou-foundations:brings-surface} $\Sigma_4$ and so reports $-6$. (ii) [Quantum characteristic classes for SU(2)](#meqou-foundations:ex:quantum-characteristic-classes-su2) takes $\mathcal{S} = \mathrm{SU}(2)/\mathrm{U}(1) \cong \mathbb{CP}^1$ and so reports $\chi_{\mathrm{eu}}(\mathbb{CP}^1) = 2$. These are the *same* bridge applied to *different* $\mathcal{S}$, and the two disagree about the fibre — genus $4$ against genus $0$ — so at most one of them describes the state bundle of the Descartes universe. (iii) [Knot-operator selection](#meqou-standard-model:prf:knot-operator-selection) writes $\mathrm{tr}(\mathrm{id}_A) = [2]_q = q + q^{-1} \approx 2.0108968667$ at the proton $q_0$. That is $\dim_q$ of the **fundamental** $V_1$, not of the base algebra $A = \mathcal{O}_q(\mathrm{SU}(2))$ — a third object, sharing only the glyph. **The conflict is one of objects, not of notation.** [Aether line bundle: base not fibre](#meqou-foundations:rem:aether-line-bundle-base-not-fibre) states that $\chi_{\mathrm{eu}}(A) = \mathrm{tr}(\mathrm{id}_A)$ is *strictly independent of $q$*, while [Bring's Euler characteristic](#meqou-geometry-and-mass:lem:brings-euler-characteristic)'s own proof recovers the $-6$ as *"the quantum dimension specialised at the Descartes :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q_0$"*. A quantity independent of $q$ does not need specialising at $q_0$, and reading (iii) is manifestly $q$-dependent. **Resolution — reading (iii) is the categorical trace: $\mathrm{tr}(\mathrm{id}_A) = \dim_q(A)$, the quantum dimension, i.e. the Euler characteristic of an object in the QOU category.** Three consequences follow. **(1) $\mathrm{tr}(\mathrm{id}_A)$ is $q$-DEPENDENT.** So [aether line bundle: base not fibre](#meqou-foundations:rem:aether-line-bundle-base-not-fibre)'s bullet — *"$\chi_{\mathrm{eu}}(A) = \mathrm{tr}(\mathrm{id}_A)$ is strictly independent of $q$"* — is **withdrawn**. Its four sibling bullets ($\mathrm{Hom}(\emptystrand, \mathrm{Ad}(A))$, $c_1$, $c_2$, the Euler class $e(\xi)$) are untouched; only the trace bullet moves. **(2) The integers $-6$ and $2$ are TOPOLOGICAL Euler characteristics $\chi_{\mathrm{eu}}(\mathcal{S})$, a different object from the categorical trace.** They are therefore not competing values of one quantity, and neither is "wrong" — but [Euler-characteristic stability](#meqou-foundations:prop:euler-char-stability)'s bridge $\mathrm{tr}(\mathrm{id}_{A_n}) = \chi_{\mathrm{eu}}(\mathcal{S}_n)$ is now a **substantive claim relating two different things**, not a restatement: it equates a $q$-dependent quantity with a $q$-independent integer, so it can hold at most on a locus in $q$ unless a regularisation is supplied. Whether that locus contains $q_0$ is open. **(3) [Bring's Euler characteristic](#meqou-geometry-and-mass:lem:brings-euler-characteristic)'s proof requires an explicit regularisation.** Its statement *"the quantum dimension of $A$ specialises at $q_0$ to $-6$"* sits in the categorical-trace convention. At $q_0 > 1$, $\dim_q(V_n) = [n+1]_q$ is **positive and strictly increasing** with infimum $[1]_q = 1$, so $-6$ is not the naive quantum dimension of any finite-dimensional irrep. Sharper still, $A = \mathcal{O}_q(\mathrm{SU}(2))$ is **not an irrep** — by Peter–Weyl it is $\bigoplus_n V_n \otimes V_n^{*}$, so its naive quantum dimension is $\sum_n [n+1]_q^2$, whose terms grow like $q^{2n}$. At $q_0 > 1$ that series **diverges**: consecutive-term ratio $1.23205245417$ at $n = 120$, partial sum already $1.12 \times 10^{13}$. **So the naive $\dim_q(A)$ is not a real number at $q_0$ at all** — a regularisation is *required* before $\mathrm{tr}(\mathrm{id}_A)$ has a value. Alternating sums over the same tower do reach negatives ($\sum_{k=0}^{3} (-1)^k [k+1]_q = -2.0769$), which is the shape a $-6$ would have to come from; that the value $-6$ arises *that* way is **not** claimed. Treating $\mathrm{tr}(\mathrm{id}) = -6$ as a constant across every strand count and parameter conflicts with the $q$-dependence of the categorical trace. Cite a value **with its object**, never a bare $\mathrm{tr}(\mathrm{id}_A)$. **Symbol separation (distinct symbols for distinct objects):** Four symbols, never interchanged: $\chi_{\mathrm{eu}}(M_0)$ is the topological Euler characteristic of the base curve (the $-6$; [three Euler characteristics](#meqou-geometry-and-mass:rem:three-euler-characteristics)); $\chi(M_0, V)$, always with two arguments, is the sheaf Euler characteristic $h^0 - h^1$ of a bundle on the base (Hirzebruch–Riemann–Roch; equals $\chi_{\mathrm{eu}}(M_0)$ only when $\mathrm{rk}\, V = 2$ and $\deg V = 0$); $\dim_q(X) = \mathrm{tr}(\mathrm{id}_X)$ is the rigid trace of an object of $\mathbf{C}$, so $\dim_q(V) = [2]_q$ for the :refterm[fundamental object]{#meqou-foundations:fundamental-object} and $\dim_q(A)$ for the Frobenius–Hopf object is a *regularised* quantity, written $\dim_q^{\zeta}(A)$ when the scheme matters, equal to $0 = \chi_{\mathrm{eu}}(\mathrm{SU}(2))$ under $\zeta$-regularisation ([regular representation](#meqou-geometry-and-mass:rem:euler-characteristic-of-the-regular-representation)); and $w(A)$ is the obstruction class of the [Wigner–Euler conjecture](#meqou-geometry-and-mass:conj:wigner-axiom), whose archimedean image is the Euler class $e(\xi)$. A bare $\chi(A)$ is retired. The Hecke characters $\chi_\lambda$ carry a partition subscript, the Lyapunov exponent $\chi_q$ carries $q$, the motivic measure is $\chi_{\mathrm{top}}$, and the Euler characteristics carry roman $\mathrm{eu}$ or two arguments, so no two of these can be confused by glyph alone. The two-argument notation $\chi(M_0, V)$ preserves the standard Hirzebruch–Riemann–Roch glyph, and the superscript $\dim_q^{\zeta}(A)$ makes the regularisation scheme explicit.
- **$\theta_p$ vs $\vartheta_K$** — two unrelated objects sharing a glyph. $\theta_p(w) = \sum_{n\in\mathbb{Z}} p^{-n(n+1)/2}w^{n}$ is the $q$-theta of a $q$-difference operator: a function of a complex variable, satisfying $\theta_p(pw) = w\,\theta_p(w)$, whose zero set is the orbit $-p^{\mathbb{Z}}$. $\vartheta_K$ is the **angular** deformation parameter of the volume channel $S_K = A_\omega\,\kappa\,(\ln^{2} q_0 - \vartheta_K^{2})$ — a real angle attached to a knot, not a function. Neither is a Newton-polygon slope; "theta order" in the slope register is a third, again unrelated, use of the word.
- **$\Omega_q$** = the **Reeb period** only. This is one object across two regimes: in the finite categorical model it is the order of the loop step, the smallest positive integer with $\varphi_\zeta^{\Omega_q} = \mathrm{id}_A$ ([time loop](../../meqou-foundations/quantum-observable-universes/reeb-time-loop.md); the general Reeb step of the [categorical Reeb derivation](../../meqou-foundations/quantum-observable-universes/categorical-reeb-derivation.md) carries no period; the divisibility $6 \mid \Omega_q$ is an integer-regime statement only), and at the :refterm[aether]{#aether} it is the infinite surreal $\Omega_q \asymp \varepsilon^{-1} \asymp \omega$ ([surreal rate calculus](../../meqou-geometry-and-mass/mechanics-of-the-aether/surreal-asymptotic-rate-calculus.md)). These are the same period lifted, not a collision. What is **not** $\Omega_q$: the $q$-deformed **Kerov limit-shape space** — the target of the Plancherel pushforwards $\iota_n$ — is $\mathcal{K}_q$ (calligraphic, per the space convention; was written $\Omega_q$ before, colliding with the period). A topological space is not a period; do not carry $6 \mid \Omega_q$ to $\mathcal{K}_q$ or to the surreal. The $q$-oper datum $\Omega^1_q$ (a differential, `q-geometric-langlands`) is a superscripted third use and unrelated; its tensor powers keep the superscript, $(\Omega^1_q)^{\otimes 2}$, never a bare $\Omega_q^{\otimes 2}$ (which reads as a power of the period).
- **$\zeta$** = three distinct uses, never bare. One uses $\zeta_n := e^{2\pi i/n}$ (primitive $n$-th root of unity, always with integer subscript — e.g. $\zeta_5$, $\zeta_6 = e^{i\pi/3}$); $\zeta(s)$ (Riemann zeta function, always parenthesised, e.g. $\zeta(2) = \pi^2/6$, $\zeta(3)$ — Apéry's constant); $\chi_\zeta(c)$ (character, always with $\chi$ prefix and argument). One does not use the bare token $\zeta$ alone.
- **$\mathcal{P}_n$** = Goncharov period filtration class (weight-$n$ periods modulo lower-weight). This is distinct from $P_\ell$, the elementary symmetric polynomials in Jucys–Murphy elements ([Elementary symmetric polynomials in Jucys–Murphy elements are central in $H_n(q)$](#meqou-foundations:prop:hecke-jucys-murphy-central-spectrum)), which are non-calligraphic and indexed by symmetric-polynomial degree.
- **$H_q$** alone = not used. Three distinct concepts share the letter $H$: $\mathcal{H}_q$ (shuffle Hopf algebra), $\hat{H}_q$ (Hamiltonian operator), $H_n(q)$ or $H_q(\lambda)$ (Hecke / hook-length, always with argument). The Hecke amplitude $q - q^{-1}$ is $h_{\mathrm{A}}$ (plain-italic scalar, roman subscript). Older text splits this between "$\mathrm{HA}$" and a bare "$H_A$"; bare $H_A$ collided with the Hecke algebra $H_A(q)$ on $A$ strands.
- **$W$** alone = not used. Two unrelated objects claim the bare letter: the rank-2 Hodge plane of $H^1(\text{Bring}) = 2(W \otimes \mathrm{sgn})$ ([sign-twisted module](#meqou-standard-model:rem:equivariant-hodge-moduli-calibration-reading)), which carries the three calibrations ([three-calibration discipline](#meqou-empirics:rem:three-calibration-discipline-discussion)), and the three-dimensional object with irreducible $\mathrm{Sym}^2$ that the eightfold way is missing ([eightfold open problems](#meqou-standard-model:rem:eightfold-open-problems)). One writes the first only as $2(W \otimes \mathrm{sgn})$ or as the rank-2 $W$-plane, and the second only with its dimension stated, so that no occurrence relies on context. The decorated forms are separately claimed and are neither of these: $W_\lambda$ (geometric weight), $W(\gamma)$ (abstract Wilson-loop functional; the confinement observable is $\mathfrak{W}$), $W(A_2)$ (Weyl group, always with a root system as argument), and $W_{\text{free}}$ / $W_{\text{atom}}$ (braid words in the binding formula above).
- **$\mathrm{SU}(3)$** alone = permitted only for a representation-theoretic statement true of any $\mathrm{SU}(3)$ (e.g. "$\mathbf{3}\otimes\bar{\mathbf{3}} = \mathbf{8}\oplus\mathbf{1}$ is standard $\mathrm{SU}(3)$ representation theory"). The two groups the paper actually uses are distinct and are always subscripted: $\mathrm{SU}(3)_{\mathrm{c}}$ (colour — the stabiliser $\mathrm{SU}(3)_{\mathrm{c}} \subset G_2 = \mathrm{Aut}(\mathbb{O})$, the colour tubes, the gluon octet) and $\mathrm{SU}(3)_{\mathrm{f}}$ (flavour — the group organising the :refterm[meson]{#meqou-standard-model:categorical-meson}/baryon octets, the decuplet, and quark flavour). Roman lowercase subscripts, matching $h_{\mathrm{A}}$ and $\chi_{\mathrm{eu}}$. The reason is that [the eightfold-way open-problems block](../../meqou-standard-model/eightfold-way/eightfold-open-problems.md) asks, as its item 4, whether the two are the same, different, or groupoid-dual; a shared glyph presupposes an answer. A sentence that deliberately compares them carries both subscripts. Legacy spellings — $\mathrm{SU}(3)_c$, $\mathrm{SU}(3)_L$, and $\mathrm{SU}(3)_R$ (chiral, in the colour-superconductivity observation) — remain distinct from the two subscripted forms above.
- **$\mathfrak{S}$** = :refterm[categorical action]{#meqou-foundations:categorical-action} (fraktur, Hamilton's $S$). The action is written $\mathfrak{S}_q$ throughout the paper, never calligraphic $\mathcal{S}_q$ or plain $S_q$. This frees calligraphic $\mathcal{S}$ for the state bundle alone (the [archimedean quantum universe](#meqou-foundations:ex:c-quantum-universe)). Three other objects deliberately keep $S$ / $\mathrm{Sk}$ and are not the action:
    - the Hopf antipode $S$ (plain $S$, or $S_q$ on the $q$-shuffle Hopf algebra);
    - the q-entropy $S_q(U)$ (`quantum-temperature`, with $\partial S_q/\partial \mathfrak{E}_q = 1/T_q$) and the Bekenstein–Hawking entropy $S_{BH}$ — entropy is a distinct thermodynamic observable, never the action;
    - the Skein module $\mathrm{Sk}_q(\mathbf{C})$ — the $\mathbb{Z}[q^{\pm 1}]$-algebra of knot classes, with mass functional $\mathfrak{m}\colon \mathrm{Sk}_q \to \mathbb{R}_{\geq 0}$ (fraktur; the calligraphic $\mathcal{M}$ is reserved for the mass *endomorphism* $\mathcal{M}(K)\in\mathrm{End}_{\mathbf{C}}(X_K)$ — see the $\mathcal{M}$ convention below). One moved the Skein *module* off calligraphic $\mathcal{S}$ (where it collided with the state bundle) to roman $\mathrm{Sk}$, since single-letter calligraphic was blocked: $\mathcal{S}$ = state bundle, $\mathcal{K}$ = knot.
- **$\mathfrak{O}$** = observation / intent morphism — the section $(\mathfrak{O}, \epsilon)$ of $\mathrm{Ad}(J^1\mathcal{S})$ and its germ endomorphism $\mathfrak{O}_p$. One never uses this for an ideal. The genus-filtration ideal keeps $\mathfrak{I}$ ($\mathfrak{I}_4 = (u^5)$). One moved intent off $\mathfrak{I}$ to disambiguate the two.
- **$\mathfrak{W}$** = confinement observable / $q$-Wilson loop $\mathfrak{W}(\mathcal{K}, \mathcal{T})$. One never uses this for the observation morphism (now $\mathfrak{O}$). The abstract Wilson-loop functional is plain $W(\gamma)$. This is distinct from $\mathfrak{V}$ (below).
- **$\mathbb{M}_{n,q}$** = the **$q$-Plancherel measure** on partitions of $n$, $\mathbb{M}_{n,q}(\lambda) = q^{n(\lambda)} f^\lambda / \prod_\square \{h(\square)\}_q$ with the *asymmetric* $q$-integers $\{k\}_q = (q^k-1)/(q-1)$ ([Asymptotic skeleton of the q-Plancherel measure $\mathbb{M}_{n,q}$](../../meqou-empirics/observations/q-plancherel-asymptotic-skeleton.md)). Blackboard bold for the same reason as $\mathbb{V}$ above — it is the source literature's own symbol and both cheaper glyphs are taken: plain $M$ is the (deprecated) base manifold and appears as $\chi_{\mathrm{eu}}(M)$, and $\mathcal{M}$ is the mass endomorphism, which the $\mathcal{M}$ convention below reserves exclusively. **Three distinct things are NOT this measure and must not be written $\mathbb{M}$:** the Wedderburn weight $w_\lambda = \dim_q^2/[n]_q!$ (a different measure — it disagrees with $\mathbb{M}_{n,q^2}$ by a relative $978$ at $n=12$, and is not even normalised), the Markov weights $y_\lambda$, and the Markov trace $\mathrm{tr}_M$, whose subscript $M$ is Markov and is unrelated. Note also that $n(\lambda) = \sum_i (i-1)\lambda_i$ is Macdonald's statistic, not a function of the size $n$; the size is always the bare $n$. The Molien / fake-degree weight is this same measure at $Q = q^2$ — exactly, as verified by direct computation — so a claim proved for one holds for the other and neither transfers to $w_\lambda$.
- **$\mathfrak{V}$** = the complex-volume observable (QOU analogue of the Neumann–Zagier complex volume $\mathbb{V}=\mathrm{Vol}+i\,\mathrm{CS}$): $\mathfrak{V}(K) = \mathfrak{E}_0\,\mathrm{tr}_M((\Pi_{\text{free}}-\mathbf{1})\circ\mathcal{M})$. Its real part is binding $\mathfrak{E}_{\mathrm{bind}} = \mathrm{Re}\mathfrak{V}$ (bar-even / $\cosh$) and its imaginary part is the $\beta$-decay Q-value $\mathfrak{Q}_\beta = \mathrm{Im}\mathfrak{V}$ (bar-odd / $\sinh$) ([Complex-volume unification](../../meqou-geometry-and-mass/mass-endomorphism/binding-qbeta-complex-volume.md)). One does not use $\mathfrak{W}$ (Wilson loop) or $\mathbb{V}$ (the literal NZ symbol, used only as the analogy reference).
- **$\Pi_{\text{free}}$** = idempotent projector onto the factorized sub-object (parabolic/Young subalgebra; constituents un-linked). The "free" trace is $\mathrm{tr}_M\circ\Pi_{\text{free}}$.
- **$\mathfrak{Q}_\beta$ (fraktur)** = the $\beta$-decay Q-value as a *trace-component* ($\mathrm{Im}\mathfrak{V}$, derived). Fraktur marks it as an observable. The measured/experimental value is $\mathfrak{Q}_\beta^{\,\mathrm{obs}} = (m_n - m_p - m_e)c^2$, computed from CODATA masses \cite{codata2022}.
- **$\mathfrak{D}$ (decay width) vs $\mathcal{D}$ (operator)** — visually close but register-distinct. One writes $\mathfrak{D}$ (fraktur, a genuine decay-rate observable) always carrying a decay subscript — $\mathfrak{D}_n$ (:refterm[neutron]{#meqou-standard-model:categorical-neutron}), $\mathfrak{D}_\mu$ (muon), $\mathfrak{D}_K$ (generic hadron) — under the convention $\mathfrak{D}_K = \hbar/\tau_K$. The weak and meson calibration channels $P_{\mathrm{skew}}^{\beta}$ and $P_{\mathrm{avg}}^{\pi}$ do not carry this symbol: they are bar-parity projections, not rates, and their proxies are a $Q$-value and a mass respectively. One writes $\mathcal{D}$ (calligraphic, an operator) as the :refterm[categorical Dirac operator]{#meqou-foundations:categorical-dirac-operator} $\mathcal{D}_\nabla$ or the path measure $\mathcal{D}\phi$. The subscript / decoration disambiguates. One never writes a bare $\mathfrak{D}$ or bare $\mathcal{D}$.
- **$S_n$ vs $H_n(q)$** — $q$-deformed braiding decompositions (eigenvalues $\{q, -q^{-1}\}$) are actions of the Iwahori–Hecke algebra $H_n(q)$, not the symmetric group $S_n$, even when the block dimensions match the classical $S_n$ irreps. One writes classical $S_n$ only for a genuine $\epsilon = \pm 1$ flip. One never writes fraktur $\mathfrak{S}_n$ (fraktur $\mathfrak{S}$ is the action).
- **$\boxtimes_q$ vs $\boxtimes$ vs spatial $6j$ $q$-tetrahedra** — three distinct mathematical objects share either the boxtimes glyph or the phrase "$q$-tetrahedron":
    - $\boxtimes_q$ (always with subscript $q$, unary noun) = the **Ito–Terwilliger $q$-tetrahedron algebra** ([Ito–Terwilliger $q$-tetrahedron algebra $\boxtimes_q$](../../meqou-geometry-and-mass/mass-endomorphism/q-tetrahedron-algebra-leonard-hinge-bridge.md)) — the infinite-dimensional non-commutative associative $R$-algebra generated by eight operators $\{x_{ij} \mid i, j \in \mathbb{Z}_4,\; j - i \in \{1, 2\}\}$ covering the six edges of $K_4$, carrying equitable $U_q(\mathfrak{sl}_2)$ subalgebras on its four faces and $q$-Onsager subalgebras on its $[S_4 : D_4] = 3$ opposite-edge hinge pairs.
    - $V_\mu \boxtimes V_\nu$ (bare $\boxtimes$, always binary infix between two modules) = the **outer tensor product** of representations over a product algebra such as $H_n(q) \otimes H_m(q)$ ([Hecke branching trace decomposition](../../meqou-geometry-and-mass/mass-endomorphism/hecke-branching-trace-decomposition.md)). When Hartwig and Terwilliger's classical ($q = 1$) three-point $\mathfrak{sl}_2$ Lie algebra is referenced in prose, it is named explicitly ("the classical Hartwig–Terwilliger tetrahedron Lie algebra") rather than written as a bare standalone $\boxtimes$.
    - **spatial $6j$ $q$-tetrahedron** = a combinatorial $3$-simplex $K_4$ whose six undirected edges carry natural-number Kauffman–Lins spin labels evaluating to a scalar quantum $6j$ symbol. A spin-coloured simplex is a combinatorial state-sum datum, not an associative operator algebra; prose always qualifies $\boxtimes_q$ as the *$q$-tetrahedron algebra* when contrasting the two.
- **"depth"** = **seven** distinct filtration/cutoff indices share this English word (or the companion level letter $n$), and the register had never claimed it — which is why the name stayed available to be taken repeatedly. One never writes a bare "depth"; each sense carries its own symbol and is named in full on first use in a block.
    - **transcendence depth** $n$ — the iterated-integral index of $\mathcal{H}_q^{(n,K)}$, where $G^{(n)}$ adjoins $\mathrm{Li}_n^q$ and $\tau_{\mathrm{arch}}(G^{(n)}) \subseteq \mathcal{P}_n$. This is the sense moved *additively* by the $q$-shuffle ($\mathcal{H}^{(n_1)} \ast_q \mathcal{H}^{(n_2)} \subseteq \bigoplus \mathcal{H}^{(n_1+n_2)}$), and the sense the $K$-theory period rosetta indexes.
    - **cell** $\lambda_K \vdash n_K$ — the Hecke/knot partition cell of an atom's braid. A partition, not an integer; write the partition, never "the depth of $K$".
    - **:refterm[curvature-rank]{#meqou-foundations:curvature-rank}** $k$ — the combinatorial partition-hook index, $k = \mathrm{depth}(\lambda) - 1$ with $\mathrm{depth}(\lambda)$ the *partition* depth (max hook length; [curvature-rank mass](#meqou-foundations:prop:orthogonal-idempotent-stratified-functional)). **Scope note**: all three candidate readings of an underlying algebra filtration $J^\bullet$ fail — the image of the $\ell$-th power of the presentation ideal vanishes identically for every $\ell \ge 1$, the Coxeter-length span fails the centre dimension count for every $n \ge 2$, and the rewrite-step count is not well defined on normal forms — so this index is not yet attached to a well-defined filtration. Renaming it does not supply one.
    - **cascade depth** $N_{\mathrm{eff}} = \lfloor \log_q(\mathrm{Re}(N)^{3/4}) \rfloor$ — the $q$-turbulence Reynolds cutoff of the fluid-dynamics chapter. Not a filtration at all, and unrelated to every sense above.
    - **Kummer divisibility level** $n$ — the torsion/monodromy divisibility index of $\mathrm{LocSys}_{\check{G}_q}^{(n)}(X)$ ([Kummer filtration on $q$-local systems](speculative-open-problems:prop:q-gl-kummer-filtration), [the Kummer tower](#meqou-foundations:rem:kummer-tower)), ordered by the multiplicative divisibility poset $(\mathbb{N}_+, \mid)$ rather than the linear order $(\mathbb{N}, \le)$: $m \mid n$ implies $\mathrm{LocSys}_{\check{G}_q}^{(n)}(X) \subseteq \mathrm{LocSys}_{\check{G}_q}^{(m)}(X)$, whereas non-dividing levels $m < n$ need not nest.
    - **triangulation size** $n$ — the number of ideal tetrahedra in a hyperbolic
      triangulation of the $\Phi_q$-piece $K_S$. It differs from the
      **GB-depth** $k_\star(T_w) = n$ and from **transcendence depth** $n$ above: for the
      figure-eight $4_1$ the triangulation has **2** tetrahedra and **1** cusp, while the
      braid whose closure it is, $(\sigma_1\sigma_2^{-1})^2$, lives in $H_3(q)$. Treating
      triangulation size and GB-depth as equal ("GB-PL bijection" in
      [thurston-relaxation](#meqou-geometry-and-mass:sec:thurston-relaxation)) is an unproved premise, not a
      theorem.
      Never write a bare $n$ in this arc.

    - **tower depth** $N$ — the brane-tower truncation index, as in $\mathfrak{E}_0^{(N)}$ and $N_v = 120\,q_0^{90}$. This is the one sense the register already carried, inside the energy row of the fraktur table, where nothing marked it as a claim on the word.

  Two further names are *identified* with senses above by propositions rather than by definition, and are therefore one object or two according to those propositions' status: **NF support depth** (with GB-depth fixed as the $a$-function, [Cell-depth truncation of a trace](#meqou-standard-model:prop:cell-depth-truncation) shows that it is the depth at which a trace truncates and that it equals $\binom n2$ on $T_w$; the level-wise identification with $\Phi_q$ products is false) and **slicing depth** (given as the Coxeter length $\ell(w)$ in the atom-word mass derivation's dictionary). Cite the proposition when using either as a synonym. **"cyclotomic depth"** and **"Bring-natural depth"** read as transcendence depth under a different adjective — recorded as probably synonymous, not measured to be.

- **Three partition-weight families** — Markov $y_\lambda$, q-deformed Wedderburn $w_\lambda(q)$, classical Plancherel $w_\lambda(1)$ — are distinct at $q \neq 1$ and must not be conflated. They coincide at $q = 1$. Specifically:
    - $y_\lambda$ = Jones–Markov central coefficient ($\mathrm{tr}_M = \sum y_\lambda \chi_\lambda$, Wenzl hook–content closed form);
    - $w_\lambda(1) = (\dim V_\lambda)^2 / n!$ = classical Plancherel probability measure, $\sum_\lambda w_\lambda(1) = 1$ exactly;
    - $w_\lambda(q) = \dim_q^2(\lambda) / [n]_q!$ = q-deformed Wedderburn-block weight, $\sum w_\lambda(q)$ finite but $\neq 1$ at $q \neq 1$ (empirically $\approx 1.51$ at $q_0$, $n = 12$).
  **Convention.** $w_\lambda(q)$ **is** the $q$-deformed Wedderburn-block weight, and the classical Plancherel measure is its specialisation $w_\lambda(1)$ — not a separate symbol. The two are the same function at different points: $\dim_q(\lambda) \to \dim V_\lambda$ and $[n]_q! \to n!$ as $q \to 1$, verified per-partition for $n = 3, 4, 5$. Bare $w_\lambda$ means $w_\lambda(q)$ at the ambient $q$; $\tilde w_\lambda$ is not used. **Never write a normalisation claim on bare $w_\lambda$** — $\sum_\lambda w_\lambda(1) = 1$ is exact, $\sum_\lambda w_\lambda(q)$ is not (0.987 at $n = 3$, 1.051 at $n = 8$). The Wenzl-bridge identity $y_\lambda = w_\lambda(q)$ holds on the self-conjugate stratum only (where $\kappa_\lambda = \sum_{x} c(x) = 0$).

  One has a fourth scalar that does NOT belong to the weight family but is easy to misread as one because of the symbol $\mu_\lambda$:

    - $\mu_\lambda(q)$ = $q$-Laplacian eigenvalue on $V_\lambda$ from [Peter--Weyl decomposition of the $q$-heat kernel (archimedean)](../../meqou-geometry-and-mass/mechanics-of-the-aether/q-heat-kernel-peter-weyl.md) — the heat-flow decay rate $\sum_{x \in \lambda} [c(x)]_q [c(x)+1]_q$. This is NOT a Markov-trace ingredient. It does not multiply $\chi^\lambda$, does not sum to anything normalised, and does not appear in the Frobenius expansion. Symbol-similarity to $w_\lambda(q)$ / $w_\lambda(1)$ makes conflation tempting. One avoids it.

  **Concrete $H_3$ values at $q = 1$** (Jones-normalised $V / [2]_q^{c-1}$ convention of [Borromean Markov trace $\mathrm{tr}_M(\beta_{\mathrm{Bor}}) = (4 + h^2 - 3h^4 - h^6)/(h^2 + 4)$](../../meqou-geometry-and-mass/mass-endomorphism/borromean-markov-trace-closed-form.md) and [Closed-form Jones/Temperley–Lieb weights on $H_3(q)$ (Borromean Jones polynomial)](../../meqou-geometry-and-mass/mass-endomorphism/h3-markov-wenzl-weights.md)):

  | $\lambda$ | $d_\lambda$ | $y_\lambda(1)$ | $w_\lambda(1)$ | $\mu_\lambda(1)$ |
  |---|---|---|---|---|
  | $(3)$ | $1$ | $1/2$ | $1/6$ | $8$ |
  | $(2,1)$ | $2$ | $1/4$ | $2/3$ | $2$ |
  | $(1^3)$ | $1$ | $0$ | $1/6$ | $2$ |
  | sum identity | — | $\sum y_\lambda d_\lambda = 1$ | $\sum w_\lambda(1) = 1$ | (no sum) |

  The $y_\lambda$ vector $(1/2, 1/4, 0)$ is not uniform and $y_{(1^3)} = 0$ identically (Temperley–Lieb quotient — Jones factors through TL). The Wenzl-bridge $y_\lambda = w_\lambda(q)$ fails at $\lambda = (2,1)$ here ($1/4 \neq 2/3$) because the bridge identity uses a different (non-Jones, Schur-element) normalisation of $y_\lambda$. They coincide on the self-conjugate stratum after matching normalisation conventions. When in doubt, one cites the source proposition.
- **$\check{q}$** (q-háček, meaning "little hook" in Czech) = spinor information rate satisfying $\check{q}^2 = q$. This is the eigenvalue of the elementary half-twist on the spin-½ fundamental rep of $\mathrm{SU}_q(2)$. One reserves it exclusively for this purpose. The háček diacritic encodes the relation $\check{q}^2 = q$ in the glyph, making every occurrence self-documenting. The relation to $q$ is exactly analogous to $i$ vs $-1$. The spinor rate $\check{q}$ opens up the 2-D spinor (spin-½) representation from the 1-D adjoint (spin-1) representation. Older text writes $r$ for this; one reserves $r$ for radius / generic-real contexts. One never uses $r$ or $t$ for $\check{q}$ ($t$ clashes with the $V_K(t)$ knot variable and with time-like usage). One reserves $\iota$ for involution / inclusion.
- **$u$** = LP shadow-price $u_\lambda, u_0$ (Schrijver convention for operator-selection LP dual variables, see Table 3 row 15) or the $Q_\beta$ precision-ladder step variable $u_{\text{ladder}} = b\,\hbar_q^2$ with $Q_\beta = Q_{\text{base}} \prod_k (1 + c_k\,u_{\text{ladder}}^k)$, $b$ the Hoefsmit coupling and $\hbar_q = (q-1)/q$. At $q_0$, $u_{\text{ladder}} \approx 0.00852$. The older Habiro convention writing $u$ for $\check{q}$ is not used. The Habiro-ring expansion is written as $\mathrm{tr}_M = \sum_m a_m(\check{q})\,(\check{q};\check{q})_m / D(\check{q})$ with $\check{q}$ the spinor rate above. When a computation uses both the ladder step and either the LP shadow-price $u_\lambda$ or the older Habiro $u$, the ladder variable is written $u_{\text{ladder}}$ to keep contexts unambiguous.
- **"Borel"** = three unrelated senses, never to be cross-linked: (i) the Lie-theoretic **Borel subalgebra** (Armand Borel) of the $q$-oper chapter ([$q$-Oper](speculative-open-problems:def:q-oper)); (ii) the K-theoretic **Borel regulator** (Armand Borel, 1977) of [Borel's theorem gives the $K$-group ranks of the Bring-natural fields, not the sharpness of the depth correspondence](../../meqou-geometry-and-mass/mass-endomorphism/bring-natural-field-k-ranks.md) and [Rational linear independence of QOU hyperbolic volumes (Borel--Zagier)](../../meqou-empirics/predicted-spectra/borel-zagier-qou-volumes.md); (iii) **Écalle–Borel resummation** (Émile Borel) — the Borel transform $\mathcal{B}$, lateral/median Laplace–Borel sums, alien derivatives $\Delta_\omega$ ([Écalle–Borel resummation: the Borel transform $\mathcal{B}$ and its lateral and median sums](../appendix-surreals/ecalle-borel-resummation.md)). Resummation statements bear neither on regulator transcendence (ℚ-linear independence of volumes) nor on flag/oper data; conflating the senses is a notation violation.
- **$\ell$** = Wenzl principal-specialisation length (number of points in $s_\lambda(1, q^2, \ldots, q^{2(\ell-1)})$). Older text writes $r_W$ for this quantity.
- **$\mathcal{A}$ vs $\mathcal{B}_K$ — two different braids, never both called "the atomic braid" or both written $\mathcal{A}$.** $\mathcal{A} \in H_{A+Z}(q)$ is the **neutral atom**: $Z$ protons, $N$ neutrons and $Z$ **electrons** on $A + Z$ strands, with the six crossing types of [Atomic braid $H_{A+Z}(q)$](../../meqou-standard-model/knots-particles-confinement/atomic-braid.md) including the three electronic ones ($\mathfrak{p}e$, $\mathfrak{n}e$, $ee$). $\mathcal{B}_K \in H_{3A}(q)$ is the **electron-free nuclear core** — three quark strands per nucleon, no :refterm[electron]{#meqou-standard-model:electron-knot} content — and keeps the entry it already has in Table 3. They are not two conventions for one object: $H_{A+Z}$ cannot hold the $3A$ word at any $A$ (the proton's word needs $3$ strands and $A+Z$ gives it $2$), and $A+Z < 3A$ strictly for every $Z \geq 1$. **Convention: $\mathcal{A}$ denotes the $A+Z$ neutral-atom braid; a $3A$ nuclear-core element is written $\mathcal{B}_K$ and never $\mathcal{A}$.** The [derived atom](#meqou-standard-model:def:derived-atom) is a third object: its six steps place three quark strands on each nucleon and one strand on each electron, so it lies in $H_{3A+Z}(q)$, and it is written \mathcal{A}^{\mathrm{der}}$(Z, N)$. Its electron-free part after step 5 is $\mathcal{B}_K$. On the recorded $\Phi_3$ column of the $Z=1$–$20$ mass table, the $A+Z$ strand count reproduces all $19$ rows parameter-free whereas the nucleon-only, $3A$, and $3A+Z$ counts reproduce none.
- One does not use numerical $q \approx 1.110$ (or any specific value of the aether deformation parameter) outside the introduction, [Information-Theoretic Perspectives](#meqou-standard-model:chap:info-theory) (for falsifiability computations), and [Physical Observations](#meqou-empirics:chap:observations). Geometry chapters use symbolic $q$.

**Approximation convention (derived / observed values).** Numerical values derived from the aether deformation parameter $q_0$ or compared to experimental data use $\approx$ (or $\simeq$), never $=$, unless an explicit error term is present. Exact algebraic identities (e.g. $c_q = 1/(q-1)$) use $=$ since they hold for all $q$.

**Hecke–Skein convention.** The Hecke algebra generator is $\sigma_i$ (never $T$, never $t$ or $A$ for the Jones polynomial variable). The Iwahori–Hecke algebra $H_n(q)$ is presented as a quotient of the :refterm[braid group]{#meqou-foundations:braid-group} algebra of $B_n$. One uses the same symbol $\sigma_i$ to denote both the braid-group generator and its image in $H_n(q)$. Context disambiguates. The Jones polynomial is always $J_K(q)$, not $V_K(t)$. The letter $J$ is shared with the Hahn–Exton q-Bessel function $J_\nu^{(3)}(x;q)$ (aether harmonic analysis, the $\mathrm{SU}_q(2)\to E_q(2)$ contraction) and the ordinary Bessel weights $J_n(x)$ of the Jacobi–Anger expansion. One disambiguates these by their subscript. One uses a knot/link $K$ for the Jones polynomial, and an order $\nu$/$n$ (always with an argument $x$, and the $(3)$ superscript for Hahn–Exton) for Bessel. One never writes bare $J$.

**Categories vs CPT operators.** One typesets categories in bold, $\mathbf{C}$, $\mathbf{Mod}_R$, etc.; the representation-category constructor is roman, $\mathrm{Rep}(\mathrm{SU}_q(2))$, like $\mathrm{End}$ and $\mathrm{Hom}$. One reserves the calligraphic $\mathcal{C}$ for the charge-conjugation operator in CPT discussions (parity $\mathcal{P}$, time-reversal $\mathcal{T}$, combined $\mathcal{CP}$, $\mathcal{CPT}$). Calligraphic $\mathcal{C}$ never denotes a category in this paper. Readers should parse a calligraphic $\mathcal{C}$ in context as a discrete symmetry operator. The $\mathcal{P}$ / $\mathcal{T}$ / $\mathcal{CP}$ companions are likewise CPT operators. They do not collide with any categorical or geometric reservation.

**Composition and tensoring with identities.** Composition of morphisms is written $g \circ f$ (first $f$, then $g$) throughout; the paper uses no diagrammatic composition symbol. A morphism tensored with an identity is always written out as $f \otimes \mathrm{id}_X$ or $\mathrm{id}_X \otimes f$, never abbreviated by writing the object $X$ in place of $\mathrm{id}_X$ or by triangle-action shorthand. The Haar-dual convolution action morphism is written $\mathrm{act}_X \colon A \otimes X \to X$ (never with a subscripted prefix triangle). The binary infix symbols $\triangleright$ and $\triangleleft$ are kept only for genuine infix binary relations: the Hopf adjoint action $h \triangleright a$, a quandle operation $a \triangleleft b$, and an ideal $I \triangleleft R$.

**Dirac bra–ket $\lvert \psi \rangle$ / $\langle \phi \vert \psi \rangle$ — default mathematical notation with typed physical-context exception.** Across this monograph, standard mathematical notation is favored by default: states and basis elements in algebraic, categorical, Frobenius-algebra, and Hecke-module Gram-matrix contexts ($H_n(R, q)$, Young seminormal bases $v_T \in S_\lambda$, channel vectors $v_c$, and bilinear forms highlighting explicit left/right adjoint placement $\langle u, \Phi v\rangle_F$ versus $\langle \Phi^* u, v\rangle_F$) are written as module or algebra elements paired in comma form $\langle x, y \rangle_F$. :refterm[Categorical bra–ket notation]{#categorical-bra-ket} ($\lvert\psi\rangle \in \operatorname{Hom}_{\mathbf{C}}(\emptystrand, X)$, $\langle\phi\rvert \in \operatorname{Hom}_{\mathbf{C}}(X, \emptystrand)$, $\langle\phi \mid f \mid \psi\rangle \in \operatorname{End}_{\mathbf{C}}(\emptystrand) \cong R$, and $\lvert\psi\rangle\langle\phi\rvert \in \operatorname{Hom}_{\mathbf{C}}(Y, X)$) and the curried slot operators of [the physics-to-mathematics notation translation table](#meqou-standard-model:prose:intro-physics-notation-translation) are formally adopted as a **typed exception in appropriate physical contexts** — two-state site fibres $\lvert 0\rangle, \lvert 1\rangle \in \operatorname{Hom}_{\mathbf{C}}(\emptystrand, V)$ and product register kets $\lvert 01\rangle \in \operatorname{Hom}_{\mathbf{C}}(\emptystrand, V \otimes V)$, the vertex-operator vacuum $\lvert 0\rangle \in \operatorname{Hom}_{\mathbf{C}}(\emptystrand, A_0)$, multi-particle spin--isospin Slater kets $\lvert {}^3\mathrm{H}\uparrow\rangle$, quantum-circuit registers, and standard quantum-mechanical amplitude comparisons — provided context explicitly specifies the carrier object $X \in \mathrm{Ob}(\mathbf{C})$ (or its fibre $\tau(X)$) and whether the costate $\langle x\rvert$ is $R$-bilinear Frobenius-curried (for which $\langle x, f y \rangle_F = \langle x \mid f \mid y \rangle_F$ identically in $\operatorname{End}_{\mathbf{C}}(\emptystrand)$) or $\bar{q}$-semilinear bar-dagger transposed.

**Base ring convention.** The generic ground ring is $R$, with the weakest structure that admits the construction (a commutative ring, a field, a group with zero, etc.). The real numbers $\mathbb{R}$ enter only past the archimedean wall — specifically, when a statement genuinely needs square roots, real powers, cosines, exponentials or logarithms, an ordering predicate ($0 < q$), or a CODATA / experimental numerical value. Categorical content, algebraic identities, q-deformation combinatorics, and Wenzl / Hecke / Hoefsmit structural data all live over generic $R$. The aether deformation parameter is written $q \in R$ when only the algebraic structure matters, and $q \in \mathbb{R}$ only when an archimedean evaluation is under discussion.

**Non-degeneracy of $q$.** The pre-Archimedean aether's non-degeneracy condition on the parameter is $\lvert q \rvert > 1$. This is sufficient to make $q$ a unit on any commutative ring with a norm, in particular $R = \mathbb{C}$ (see [The pre-Archimedean aether is polymorphic in its base ring](../../meqou-standard-model/mass-theory/q-zero-complex-extension.md)). When writing aether-level statements (pre-$\tau$, categorical / algebraic content), $\lvert q \rvert > 1$ is preferred, and $q > 1$ is reserved for post-$\tau$ content that genuinely needs the real ordering (Hoefsmit seminormal orthogonality, square-root-bearing identities, CODATA comparisons).

**Decay width $\mathfrak{D}$ vs lifetime $\tau$ vs sheaf sections $\Gamma$.** Three standard physics/math symbols collide in this paper:

| Symbol | Paper use | Physics use (avoided) | Resolution |
|--------|----------|----------------------|------------|
| $\tau$ | **Fibre functor** $\tau : \mathbf{C} \to \mathbf{Arch}$ | Lifetime $\tau_n, \tau_\mu$ | Use $\hbar / \mathfrak{D}$ for lifetime |
| $\Gamma$ | **Sheaf sections** $\Gamma(N)$, local cohomology $\Gamma_{\mathfrak{m}_1}$ | Decay width $\Gamma_n, \Gamma_\mu$ | Use $\mathfrak{D}$ (fraktur D) |
| $\mathfrak{D}$ | **Decay width** (NEW) | — | $\mathfrak{D}_K$ = decay width of hadron $K$ |

Convention: $\mathfrak{D}_K = \hbar / (\text{lifetime of } K)$. Subscripts: $\mathfrak{D}_\mu$ (muon), $\mathfrak{D}_n$ (neutron), $\mathfrak{D}_K$ (generic hadron). **The family contains rates only.** A bar-parity calibration channel takes $P_{\mathrm{skew}}$ / $P_{\mathrm{avg}}$, never $\mathfrak{D}$: writing the weak calibration channel as $\mathfrak{D}_\beta$ placed it one subscript from the genuine $\mathfrak{D}_n$ while denoting a different kind of object, and invited the relation $\mathfrak{Q}_\beta = \hbar/\mathfrak{D}_\beta$, which is dimensionally inconsistent — $\mathfrak{Q}_\beta$ is an energy and $\hbar/\mathfrak{D}_n$ is a time. Fermi theory: $\mathfrak{D}_\mu = G_F^2 \mathfrak{m}_\mu^5 / (192\pi^3)$.

**Archimedean / fibre / forgetful functors.** Three nominally similar functors appear in the QOU framework and must not be conflated:

| Functor | Domain → Codomain | Role |
|---|---|---|
| **Fibre functor** $\tau$ | $\mathbf{C} \to \mathbf{Arch}$ | Tannakian fibre over a brane point; selects which aether object becomes the observation. |
| **Forgetful functor** $U$ | $\mathbf{Arch} \to \mathbf{Vec}_{\mathbb{R}}$ | Drops the archimedean enrichment, leaving the underlying real vector space. |
| **Archimedean realisation** (informal "Arch") | $\mathbf{C}(R) \to \mathbf{C}(\mathbb{R})$ | Base-ring substitution (`R ↦ ℝ`) at the archimedean wall; **not** a functor between QOU categories. |

The category $\mathbf{Arch}$ is the target of $\tau$, not the name of a functor. When authoring, one says which one: "$\tau$ specialised to $\mathbf{Arch}$" or "the $R \mapsto \mathbb{R}$ realisation". One never writes "the archimedean realisation" without context.

**Pinning $\tau$'s codomain — one functor, several de-enriched levels.** The canonical fibre functor is $\tau \colon \mathbf{C} \to \mathbf{Arch}$. Where $\tau$ is written into a *different* target, it means a **composite** with $\tau$, not a rival functor:

| Written as | Means | Level |
|---|---|---|
| $\tau \colon \mathbf{C} \to \mathbf{Arch}$ | the fibre functor itself | enriched (canonical) |
| $\tau \colon \mathbf{C} \to \mathbf{Vec}_{\mathbb{R}}$ | $U \circ \tau$ | forget archimedean enrichment |
| $\tau \colon \mathbf{C} \to \mathbf{Type}$ | underlying set-valued functor (Tannakian $\omega$) | forget linear structure |
| $\tau \colon \mathbf{C} \to \mathbf{D}$ (spatial realisation) | $\tau$ into a chosen geometric model $\mathbf{D}$ | model-specific |

These are genuine functors (they act on morphisms). What is **not** a functor is the archimedean **evaluation** $\pi_\infty \colon \mathrm{Obj}(\mathbf{Arch}) \to \mathbb{R}$ (an object-level map / place), and the *ring-level* realisations it induces: the motivic measure $\mathcal{R}_{\mathrm{top}} \colon K_0(\mathrm{Var}) \to \mathbb{R}$ (a ring homomorphism) and the :refterm[standard-part map]{#meqou-foundations:standard-part-functor} $\mathrm{st} \colon \mathbf{No}_{\mathrm{fin}} \to \mathbb{R}$ (a ring homomorphism). Reserve "functor" for $\tau$, $U$, and $\mathrm{St}$; call the maps into $\mathbb{R}$ *realisations / evaluations*.

**"Forgetful functor $\tau$" (classical usage) — a synonym, not a clash.** The core definition blocks write "the **forgetful functor** $\tau$" (e.g. *a QOU is a $(\mathbf{C}, A, \tau)$ with the forgetful functor $\tau$ **faithful***; [Quantum Observable Universe](#meqou-foundations:def:quantum-observable-universe)), and [Notation: the forgetful functor $\tau$](../../meqou-foundations/quantum-universes/tau-notation.md) names $\tau$ "the forgetful functor". This is the **classical Tannakian name**: for $\mathbf{C} = \mathrm{Rep}(U_q\mathfrak{sl}_2)$ the fibre functor and the forgetful functor are the *same* functor $\tau$ — the one $\mathbf{C} \to \mathbf{Mod}_R$ that forgets the coaction, keeping the underlying module. In the enriched register above that classical $\tau$ is the composite $U \circ \tau \colon \mathbf{C} \to \mathbf{Vec}_{\mathbb{R}}$ (row 2 of the previous table); the faithfulness axiom is a statement about this underlying-module level. So "**forgetful functor $\tau$**" and "**fibre functor $\tau$**" name the **same genuine functor** at different codomain levels — the only *distinct* forgetful arrow is the intermediate $U \colon \mathbf{Arch} \to \mathbf{Vec}_{\mathbb{R}}$. This is naming synonymy, **not** a functor-vs-map error: $\tau$ is a genuine functor under either name, so the core-block wording needs no change.

**Binding-energy notions $B_\bullet$.** The framework accumulates many distinct "binding energy" objects, almost all written as a bare $B$ or $B(K)$. One keeps binding as plain $B$ with systematic subscripts. The kept canonical symbols:

| Symbol | Definition | Role | Status |
|---|---|---|---|
| $B_{\mathrm{AME}}$ | AME 2020 \cite{ame2020} measurement | experimental ground truth | anchor |
| $B_{\mathrm{sym}}$ | $-\alpha \ln\lvert\varphi(\mathrm{tr}_M(K))\rvert$ (log-trace; comparison reading of $\mathrm{tr}_M \in \mathbb{Q}(q)$) | **exact** symbolic, light $A$ | kept |
| $B_{\mathrm{qCLT}}$ | $-\alpha \sum_i \ln\lvert V_i\rvert$ | factorised log-trace chain proxy (not a CLT) | Conditional (factorised-log-sum ansatz) |
| $B_{\mathrm{lin}}$ | $Q_\beta(n)\,(\mathrm{tr}_M(W_{\text{free}}) - \mathrm{tr}_M(W_{\text{atom}}))$ | **linear-truncation** production | canonical compute |
| $B_{\mathrm{depth}}$ | $\sum_k \alpha_k \Phi_k$ | depth-stratified tower | default; empirical $\alpha_k$ |
| $B_{\mathrm{magic}}$ | $2\,m_e A\,\mathrm{Vol}(L6a4)$ (⁴He) | flat magic-$A$ | ⁴He canonical |
| $B_\lambda$ | $m_e \sum_\lambda y_\lambda \chi^\lambda \Delta_\lambda$ | per-partition | open (the $\Delta_\lambda$ magnitude) |

**Critical distinction — $B_{\mathrm{sym}}$ (exact) vs $B_{\mathrm{lin}}$ (linear).** $B_{\mathrm{lin}}$ is the linearization of $B_{\mathrm{sym}}$ (Kashaev $\mathrm{tr}_M \sim \exp(\mathrm{Vol})$; the scalar $\Delta\mathrm{tr}$ is the first-order term). They are NOT interchangeable. Their ratio is the binding deficit
$$ B_{\mathrm{sym}} / B_{\mathrm{lin}} \;\approx\; q_0^{\,5(2A-1)}, $$
i.e. the residual $B_{\mathrm{AME}}/B_{\mathrm{lin}}$ (not $\Delta_\lambda$, which is the signed Springer dimension in the $B_\lambda$ row above). One always subscripts $B$. A bare $B$ in prose denotes the production $B_{\mathrm{lin}}$.

**Mass: endomorphism $\mathcal{M}$ vs element $\Phi_{\mathrm{mass}}$ vs functional $\mathfrak{m}$**

The phrase "mass endomorphism" names **three** distinct objects across the mass
chapter. They must not be conflated: only the first is an endomorphism, only the
third is the observable.

| Symbol | Object | Type | Name to use |
|---|---|---|---|
| $\mathcal{M}(K)$ | the **endomorphism** of the knot object | $\mathrm{End}_{\mathbf{C}}(X_K)$, i.e. $X_K \to X_K$ | **mass endomorphism** |
| $\Phi_{\mathrm{mass}}(\beta)$ | the **Hecke mass element** | an element of $H_n(R, q)$ | **Hecke mass element** (never "endomorphism") |
| $\mathfrak{m}(\varrho)$ | the observable mass | a scalar from $\mathrm{tr}_M(\rho(\beta))$ ($\mathrm{VolDensity}$ in relative binding ratios; $\mathrm{Vol}(4_1)/\hbar_q^2$ carrier on nucleons) | **categorical mass functional** |

- **Reserve "mass endomorphism" for $\mathcal{M}(K)$.** It is a genuine
  endomorphism only in the Reshetikhin–Turaev **long-knot (1–1 tangle)** sense
  \cite{reshetikhin1991, turaev2010}: a long knot is $V \to V$; **closing** it
  (Markov trace) lands in $\mathrm{End}_{\mathbf{C}}(\emptystrand) = k$, a scalar.
- **$\Phi_{\mathrm{mass}}(\beta) \in H_n(R, q)$ is an element, not a map.** It
  *maps to* an endomorphism of $V^{\otimes n}$ via $q$-Schur–Weyl
  $H_n(q) \twoheadrightarrow \mathrm{End}_{U_q\mathfrak{sl}_N}(V^{\otimes n})$
  \cite{jimbo1986}, or *is* one faithfully via the left-regular map
  $a \mapsto L_a \in \mathrm{End}_R(H_n)$ \cite{kock2004} — but say which; do not
  write "$\Phi_{\mathrm{mass}}$ is the mass endomorphism" bare.
  **The Schur–Weyl arrow is a surjection, not an isomorphism, unless $N \ge n$.**
  Below that it has kernel the blocks with more than $N$ rows, so an element of
  the kernel maps to the zero endomorphism and the identification is not
  faithful. This framework runs at $N = 2$ with $n = 3A$, where
  the image is $\mathrm{TL}_n(q) = \mathrm{End}_{U_q\mathfrak{sl}_2}(V^{\otimes n})$
  of dimension $C_n$, against $\dim H_n = n!$ — a kernel of dimension
  $n! - C_n$, i.e. $1, 10, 78, 588, 4611, 38890$ at $n = 3,\dots,8$. Only the
  left-regular map is faithful unconditionally.
- **$\mathfrak{m}$ is a functional, not an endomorphism.** The Markov trace
  $\mathrm{tr}_M \colon H_n \to R$ is a trace functional \cite{jones1987,
  geckpfeiffer2000}; the trace collapses $\mathcal{M}$ to a number. Note
  $\mathrm{tr}_M(a) \neq \mathrm{tr}(L_a)$: the Markov trace is the *quantum*
  trace, not the regular-representation trace.

**Convention — $\mathcal{M}$ = endomorphism; the mass functional is $\mathfrak{m}$.** The glyph $\mathcal{M}$ is overloaded **three** ways in the literature and in earlier text, which is forbidden here:

| Sense | Object | Type | Canonical glyph |
|---|---|---|---|
| **mass endomorphism** | $\mathcal{M}(K)$ (complex-volume block, $\mathfrak{V}$ entry) | $\mathrm{End}_{\mathbf{C}}(X_K)$ | **$\mathcal{M}$** (keep) |
| **mass functional** | Skein-module map $\mathrm{Sk}_q\to\mathbb{R}_{\geq0}$ (evaluates a knot class to its mass) | functional | **$\mathfrak{m}$** (migrate ← $\mathcal{M}$) |
| **scattering amplitude** | transition matrix element $\lvert\mathcal{M}_q\rvert^2$ (e.g. [`hadron-half-life`](../../meqou-standard-model/nuclear-interactions/hadron-half-life.md)) | scalar amplitude | **$\mathcal{M}_q$** (distinct; unaffected) |

Convention: reserve $\mathcal{M}$ (calligraphic operator) for the **endomorphism**; the Skein **functional** becomes $\mathfrak{m}\colon\mathrm{Sk}_q\to\mathbb{R}_{\geq0}$ (fraktur observable register, matching the mass scalar $\mathfrak{m}$ it outputs); the QFT **amplitude** $\mathcal{M}_q$ keeps its subscripted glyph. The Skein-module entry above is updated to $\mathfrak{m}$ accordingly.

> **Scope of the convention.** The rename applies to the functional sense only. The
> amplitude sense $\lvert\mathcal{M}_q\rvert^2$ and the endomorphism sense
> $\mathcal{M}(K)$ keep $\mathcal{M}$, so the two must be distinguished case by
> case rather than by a blanket substitution; some earlier text still uses
> $\mathcal{M}$ in the functional sense.

**Quantum dilogarithm: $\Phi_q$ (compact) vs $\Phi_b$ (Faddeev non-compact)**

Two distinct functions must never share the name "Faddeev $\Phi_q$":

| Symbol | Definition | Correct name |
|---|---|---|
| $\Phi_q(z)$ | $\prod_{k\ge 1}(1 - q^{-k}z)^{-1}$ (reciprocal $q$-Pochhammer) | **compact quantum dilogarithm** / $q$-exponential |
| $\Phi_b(z)$ | modular-double ratio, kernel $\sinh(zb)\sinh(z/b)$, poles at $c_b + ib\mathbb{N} + i b^{-1}\mathbb{N}$ | **Faddeev** (non-compact) quantum dilogarithm |

- **"Faddeev" belongs to $\Phi_b$ only.** Never write "Faddeev $\Phi_q$" for
  the compact form; write "compact quantum dilogarithm $\Phi_q$" (or
  "$q$-Pochhammer").
- $\Phi_q$ is correct on the real-$q$ / **mass** (bar-even, Rogers) face;
  $\Phi_b$ is the **decay** ($\mathfrak{Q}_\beta$, bar-odd, root-of-unity)
  face. At the real aether $\Phi_b \to \Phi_q$ (the modular dual
  $\tilde q$ is $\sim 10^{-165}$-suppressed).
- Numerical values of $\Phi_b$ are checked against Hikami (math/0604094).
- **Residual collision.** A few Askey-two-saddle passages write the single
  glyph "$\Phi_q$" where context makes clear the non-compact regulator is
  meant. That collision is unresolved: no distinct glyph is reserved for it
  here, so disambiguate from the surrounding prose.

**Photon $\gamma$ vs the unknot $\unknot$**

The photon and the unknot are **different objects** and must never be
identified:

| Object | Symbol | Particle | Never write |
|--------|--------|----------|-------------|
| Empty knot / identity element (trivial Hecke representation; empty braid word, zero crossings, bar-invariant) | $\emptystrand$, $\mathbf{1}$, $T_e$ | **photon** $\gamma$ | "the photon is the unknot" |
| Unknot (closed single strand, crossing number 0) | $\unknot$ | **neutrino** $\nu$ | "the unknot is the photon" |

The photon is the trivial knot **representation** — the identity element of
$H_n(R, q)$, with no closed strand at all. The unknot $\unknot$ is a **closed
strand** and represents the neutrino. The closure of the photon's identity
word on $n$ strands is $n$ disjoint unknots; describing that *closure* as
disjoint unknots is correct, but assigning the single unknot $\unknot$ to the
photon as its knot identity is a canon violation. Authoritative statement:
the atlas registry
([Atlas registry](../appendix-knot-periodic-table/recursive-atom-atlas-registry.md):
"the bare photon (identity $\mathbf{1}$, not the unknot)").

**Bar-even / bar-odd: always the coefficient half**

The words **bar-even** and **bar-odd** label four different gradings in this
paper. They are not four involutions. All four descend from the single
[Bar-involution and its $P_{\mathrm{avg}}$ / $P_{\mathrm{skew}}$ projections](../../meqou-foundations/braids-and-knots/bar-involution.md) on $H_n(q)$,

$$
  \overline{\sigma_i} = \sigma_i^{-1}, \qquad \overline{q} = q^{-1},
$$

which has **two halves that blocks apply independently**:

| Half | Acts by | Geometrically |
|---|---|---|
| **coefficient half** | $q \mapsto q^{-1}$, diagram fixed | reciprocates the weights |
| **diagram half** | $\sigma_i \mapsto \sigma_i^{-1}$, coefficients fixed | the **mirror**: exchanges positive and negative crossings, $p \leftrightarrow m$ |

**Convention.** In this paper *bar-even* and *bar-odd* always mean parity
under the **coefficient half**. A parity taken under the diagram half is
called **mirror-even** / **mirror-odd**, never "bar-". Which grading is meant:

| | Splits | Graded by | Where |
|---|---|---|---|
| **A** | the Laurent scalar $\mathfrak{E}_{\mathrm{cross}}$ into $\cosh\lambda$ / $\sinh\lambda$ | coefficient half | [crossing-energy decomposition](../../meqou-standard-model/knots-particles-confinement/crossing-energy-decomposition.md) |
| **B** | the Hecke module into $e_+$ / $e_-$ by eigenvalue $q$ / $-q^{-1}$ | **neither** — the full involution *fixes* both idempotents | [Electromagnetic coupling from the antisymmetric braiding and force-carrier crossings](../../meqou-standard-model/mass-theory/em-coupling-projection.md) |
| **C** | the knot, by the mirror; the channel totals $E_{\mathrm{sym}}$ / $E_{\mathrm{asym}}$ | diagram half | same block as A, item 2 |
| **D** | the algebra $A = A_+ \oplus A_-$ by the spin involution | coefficient half | [Spin involution on a Frobenius $*$-algebra](../../meqou-standard-model/knots-particles-confinement/spin-involution.md) |

**A and D are the same grading.** On the symmetric/alternating Hecke block the
spin involution acts as the eigenvalue swap $q^{2k} \leftrightarrow q^{-2k}$,
which is exactly the coefficient half; its sectors are $A_+ = \cosh(2k\lambda)$
and $A_- = \sinh(2k\lambda)$. So $A_+$ bar-even and $A_-$ bar-odd agrees with
$\cosh\lambda$ bar-even and $\sinh\lambda$ bar-odd, and the shared vocabulary
is consistent rather than colliding.

**C is anti-correlated with A, and this is not an error.** The weight
$\cosh\lambda$ is bar-even, while its channel total
$E_{\mathrm{sym}} = (p - m)\cosh\lambda$ is mirror-**odd**, because the mirror
flips the multiplicity $p - m$ as well as the weight. Both statements hold of
the same summand; only the half differs. Read a parity claim about a *weight*
as coefficient-half and a parity claim about a *channel total* as diagram-half
unless the text says otherwise.

**Never say "bar-even" unqualified of a channel.** Under the full involution
both crossing-energy channels are negated, and both Hecke idempotents are
fixed, so the words separate nothing there. They are informative only relative
to a named half. This is proved over a general field; the full atlas, including
gradings B and D, is computed numerically.

**Four different objects wear the glyph $\sigma$** — the Hecke generator
$\sigma_i$, the mirror $K \mapsto K^{\sigma}$, the spin involution
$\sigma : A \to A$, and the bar involution itself, which several blocks write
as $\sigma \colon q \mapsto q^{-1}$. A bare $\sigma$ therefore never
disambiguates a parity claim; name the half instead.

That last usage carries its own hazard: writing the bar involution as
"$\sigma \colon q \mapsto q^{-1}$" states only the **coefficient half**, and a
reader who takes it as the definition will compute the wrong parity for
anything living inside $H_n(q)$. In particular, the crossing-energy channels
require distinguishing coefficient and diagram halves, the $V_\lambda
\leftrightarrow V_{\lambda'}$ intertwiner is the sign twist $\sigma_i
\mapsto -\sigma_i^{-1}$ rather than the bar involution, and bar-invariance does
not fix the Markov parameter $z$ because its bar-partner is $z - h$, not $z$
(since M3 contains $\sigma_n$; the Markov parameter $z = q^3/(q^2+1)$ is fixed
independently by the Temperley--Lieb loop weight — see
[Primitive Markov-trace axioms](../../meqou-foundations/quantum-observable-universes/markov-axioms-primitive.md)).
When the object being graded lies in the algebra, use both halves.

**QCD vocabulary: five words that mean something else here**

Every collision above is **internal** — two objects inside this framework
wearing one glyph. A different hazard is five terms that
carry a standard meaning in QCD and a *different*, unrelated meaning in this
paper. The risk is not that two of the paper's own objects are confused, but
that a reader encountering a standard QCD noun misreads it in its continuum-scattering sense.

| Term | Standard QCD meaning | What it means in this paper |
|------|----------------------|-----------------------------|
| **saturation** | small-$x$ gluon recombination; the saturation scale $Q_s(x)$ | three unrelated things: the *genus* saturation of $T_{2,9}$; **nuclear saturation**, meaning the $B/A$ plateau ([`QOU.Mass.CoordinationSaturation`](../../quantum-observable-universe/lean/QOU/MassTheory/CoordinationSaturation.lean)); and "scales saturate" in the cosmological limits |
| **shadowing** | nuclear shadowing; Gribov inelastic screening | **LP-dual shadow prices** $y_0^{\star}, y^{\star}$ — the binding-energy duals of [Knot operator selection as linear program with LP duality](../../meqou-standard-model/mass-habiro-plancherel/operator-selection-lp.md). Also "archimedean shadow" and the $a_1$ "parity shadow" |
| **diffraction** | Pomeron exchange; diffractive dissociation | **optical** diffraction — Fraunhofer, Airy, the double-slit chapter |
| **S-matrix** | the scattering matrix | the **modular** $S$-matrix of a modular tensor category — the Reshetikhin–Turaev / Chern–Simons vacuum row and total quantum dimension $D = \sum_i d_i^2$ |
| **Fourier transform** | conjugate to momentum or impact parameter | the discrete transform on $C_n$ (Lagrange resolvent), the **categorical** Fourier transform, and the adelic one. None is a transform over a transverse plane |

**Absent continuum-kinematics concepts.** Parton distributions, Bjorken scaling,
DGLAP evolution, deep-inelastic scattering, photoproduction, Gribov nuclear
shadowing, Mandelstam invariants, impact-parameter transforms, and transverse-momentum
amplitudes do not appear in this framework: observables are evaluated at a single
aether modulus as knot and link invariants rather than momentum-transfer amplitudes.
By contrast, *S-matrix* and *Fourier transform* appear frequently throughout the
paper, always in the modular-tensor-category and discrete/categorical/adelic senses
tabulated above rather than the continuum-scattering senses.

Related: the bare-$\sigma$ hazard above, and the three distinct partition-weight
families in
[the notation register](notation-register.md), are the internal instances of
the same discipline — resolve a name to its definition before reasoning about
what it denotes.

**"One-dimensional": four senses, and the spatial one is the rarest**

Four unrelated senses share the phrase *one-dimensional*:

- **Representation dimension** — a Wedderburn block, irrep or character of
  dimension one; a one-row or one-column Young diagram.
- **Linear-algebraic dimension** — a solution space, a cohomology group, a
  module of forms: *"$HH^2 \cong k$ is one-dimensional"*, *"$\Lambda^2 H^*$ is
  one-dimensional"*.
- **Seminormal channel dimension** — the channel on which a generator acts by a
  scalar.
- **Spatial dimension** — $\dim M_k = 1$: the descent stratum, the linear
  layout, the filament.

In the first three senses, the disambiguating noun (`block`, `channel`,
`representation`, `character`, `irrep`, `Wedderburn`, `space`, `group`, `module`)
normally accompanies the adjective. Because the spatial sense is much rarer, write
it explicitly as $\dim M_k = 1$ or qualify it in words as *spatially
one-dimensional* / *one spatial dimension*; a bare *one-dimensional* without
spatial qualification denotes algebraic or representation dimension.

**Demand magnitude: always $|\mathrm{dem}|$, never $|\mathrm{def}|$**

[Demand profile of a derived atom](#meqou-standard-model:def:demand-profile) defines, for a derived atom in
normal form $\mathcal{A}^{\mathrm{der}}(Z,N) = \sum_w c_w \cdot w$,

$$
  \mathrm{dem}(\mathcal{A}^{\mathrm{der}}) = \{(w, c_w) : c_w < 0\},
  \qquad
  |\mathrm{dem}| = \sum_{c_w < 0} |c_w| ,
$$

the sum of the negative normal-form coefficients. **That quantity has one
symbol: $|\mathrm{dem}|$.** In prose, *deficit-free*, *deficit closure*, and
*the periodic table deficit conjecture* describe the condition $|\mathrm{dem}| = 0$
(as in [Li-6: post-magic operator transition](#meqou-standard-model:ex:li6-derived-nf) and
[O-16: doubly magic at $Z = N = 8$](#meqou-standard-model:ex:o16-derived-nf)), whereas the mathematical
symbol is always $|\mathrm{dem}|$ and never $|\mathrm{def}|$.

**Translation generators $P_\mu$ and the mass-shell quadric $P^2$**

The four-momentum of a free field is written $P_\mu$ and called the
*translation generators*; in light-cone coordinates
$P_{\alpha\dot\alpha}$ has entries $P_0, P_1, P_2, P_3$. The wave operator is the
mass-shell quadric
$P^2 = \det P_{\alpha\dot\alpha} = P_0P_3 - P_1P_2$, never $\square$.

| Symbol | Paper use | Avoided use | Resolution |
|--------|-----------|-------------|------------|
| $\square$ | **Young-diagram cell** ($d_\square$, $c(\square)$, $h(\square)$) | d'Alembertian | Write the wave operator as $P^2$ |
| $P_\mu$ | **Translation generators** (four-momentum of a free field) | — | Distinct from the braid q-momentum $p_q(\beta)$ of [the q-momentum](#meqou-geometry-and-mass:def:q-momentum), which is a braid exponent sum |
