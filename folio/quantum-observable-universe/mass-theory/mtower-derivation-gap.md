The functional $\mathrm{Li}_2^q$ in [the mass endomorphism tower](#conj:mass-endomorphism-tower) is not derived there from [the mass identity](#def:mass-identity): that block introduces it through a chosen flow integral on the per-generator presentation, not from the holonomy of the word. As the slot functional of the colour–fidelity chart it is now derived, conditional on slot-level additivity and totality of the slot on the base ring ([Verma origin](#prop:mtower-verma-origin)). The results of this section narrow the gap without closing it. The tower ratios and their pairing fidelity are derived ([telescoping](#prop:mtower-pairing-telescope)). The tower term $-\mathrm{Li}_2^q(-x)$ is the symmetric Jackson integral of $\ln(1+t)/t$ and a trace-log on $M(-\rho)$ ([radial trace-log](#prop:mtower-radial-trace-log)). This is conditional on bar covariance of the slot functional, which follows from slot-level additivity on the derived framing levels ([Verma origin](#prop:mtower-verma-origin)).

The slot values form one mass with values in the representation ring of $U_q(\mathfrak{sl}_2)$ ([the $K_0$-valued mass](#def:mass-tower-su-q2-valued)); the states that collapse it to a scalar, and the axioms that force them, are classified in [the classification of states](#prop:mass-states-classification).

No form of the slot sum is carried as the mass formula. The carried form is to be derived, not chosen or fitted, from four requirements:

1. invariance under framed Markov moves and conjugation, which leads to coloured traces ([framed colour tower](#prop:mtower-framed-colour-tower));
2. extensivity on the prime (connected-sum) decomposition;
3. vacuum subtraction ([Markov moves](#prop:mtower-markov-moves), item 3);
4. a derived slot functional $f$.

The downward reading $\sum_k g(1/R_k)$ binds, but it fails the Markov moves and conjugation, so it is not a carried form. The ribbon variants of the colour tower are research forms. Under the upward reading the binding is non-positive ([telescoping](#prop:mtower-pairing-telescope), item 4). A consistency audit of the whole chain is in progress.

Also open:

1. Premise $P_f$ and the log-determinant form of the radial factor are no longer open. Given slot-level additivity, $P_f$ holds on the derived framing levels for either slot statistic; totality of the slot on the base ring then selects the exclusion factor, and the radial factor is the $K$-normalised log-determinant over $M(-\rho)$ ([Verma origin](#prop:mtower-verma-origin)). Both inputs are listed [assumed principles](#rem:mtower-assumed-principles).
2. The orientation: whether a colour-tower ratio $\tilde r_k$ or its inverse $1/\tilde r_k$ is the argument $x$ of the slot functional. This is the one remaining chosen item of the slot; it amounts to the overall sign of $f$, up to the ribbon twist. Stokes data and $q$-Borel resummation cannot fix it: the $q$-difference equation of $f$ has rank $1$ and no Stokes moduli.
   - The argument $x$ is the fugacity of the half-line exclusion gas ([ladder remark](#rem:mtower-ladder-log-det)). Requiring it to lie in the disc of the defining series of $f$ (radius $q$, branch point $x = -q$) is a scoped convention, not a derivation.
   - Premise $P_f$ cannot decide the orientation: inversion commutes with every field automorphism, so if $f$ is bar covariant then so is $x \mapsto f(1/x)$. Choosing an orientation is choosing between the particle and the hole description of the slot. On a finite gas, $x \mapsto 1/x$ together with inverting the site energies is particle–hole duality, $\prod_y(1 + x a_y) = x^L\bigl(\prod_y a_y\bigr)\prod_y(1 + x^{-1}a_y^{-1})$. On the half-line this duality is anomalous, and the anomaly is the term $(h/(4\ln q))\ln^2 r$ of the inversion lemma.
   - No orientation keeps every factor inside the disc. For the photon word, $\tilde r_1 = 4.04$ lies outside it and $\tilde r_4 = 0.528$ lies inside it, so each orientation fails on one of them.
3. The ribbon bond lemma at colour $k \ge 2$ is proved for every $k$ (Dec 4 2026), given the cut property of the upper piece; see [the framed colour tower](#prop:mtower-framed-colour-tower).
4. Whether the colour recurrences of the nucleon towers are of little $q$-Jacobi or $q$-Bessel type.
5. The bond selection ([the $\gamma\gamma$ bond](#rem:mtower-gamma-gamma-bond)).
6. The scale. Every binding number computed on the single-crossing bond letters is a bond-count diagnostic (superseded letters, 2026-11-21). On those letters, the framed colour tower with the $1/r$ orientation gives the dimensionless $B/A$ as $0.48$ (²H), $0.56$ (⁴He) and $0.57$ (¹²C). At the scale $Q_\beta(n)$, ⁴He and ¹²C come out 5 to 15 times too small.
