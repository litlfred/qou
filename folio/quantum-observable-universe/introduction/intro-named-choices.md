Each active named choice below, numbered within N1 to N29 (with N14 and N22 retired as derived), is adopted rather than derived. Its statement is in the linked block, and every block that uses it links back here. There are **27** active named choices. The three calibrations, which fix the scale and the parameter $q_0$ from measurement, are a separate class and are not counted here. The last column lists the earlier choices that each one is stated in terms of. The mass-tower choices are adopted assumptions, and each can be relaxed ([assumed principles](#rem:mtower-assumed-principles)).

| ID | Area | Choice | Rests on |
|---|---|---|---|
| N1 | Particle words | The four-term [photon](#def:photon). | — |
| N2 | Particle words | Term-by-term neutrality, from which the photon weights $\pm q^{\pm 1}h$ are derived ([photon](#def:photon)). | N1 |
| N3 | Particle words | The selection rule under which the Borromean word is [minimal](#thm:borromean-word-minimal). | N1, N2 |
| N4 | Particle words | The quark typing of the [proton](#def:categorical-proton) and [neutron](#def:categorical-neutron). | N3, N9, N10 |
| N5 | Particle words | The [electron](#def:electron-knot) $\sigma_0\sigma_1\sigma_0$, whose closure is the positive Hopf link. The trefoil $\sigma_0^3$ is recorded as a fallback, not as a second choice. | N29 |
| N6 | Particle words | The muon word of the [lepton word ledger](#rem:lepton-word-gauge-ledger). | — |
| N7 | Particle words | The tau as the $T(2,6)$ link class ([lepton word ledger](#rem:lepton-word-gauge-ledger)). | N5, N6 |
| N8 | Particle words | The [neutrino](#def:neutrino-knot) as the unknot. | — |
| N9 | Particle words | The [up quark](#def:up-quark) as an unknot strand of weight $T_3 = +\tfrac12$. Its crossings are positive because it is matter (N29); the flavour is the strand weight, not the crossing sign. | N3, N29 |
| N10 | Particle words | The [down quark](#def:down-quark) as an unknot strand of weight $T_3 = -\tfrac12$, with positive crossings as for the up quark. Reversing every crossing gives the antiquark ([positron](#def:positron-knot)). | N3, N29 |
| N11 | Particle words | The two-nucleon bond of [the two-photon hadron table](#tbl:intro-gg-hadron-highlights). | N1, N4 |
| N12 | Particle words | The torus links of the $W$, $Z$ and Higgs bosons ([electroweak triplet](#conj:electroweak-higgs-torus-link-triplet)). | — |
| N13 | States | The mass channel is read on the closed-diagram layer of the [canonical two-layer readout](#def:quantum-observable-universe), so its trace is the categorical trace of the fibre action on $V^{\otimes n}$. The rest is derived: that trace weights channel $\lambda$ by $[\dim V_\lambda]_q/[2]_q^{\,n}$, where the fibre has rank two ([rank two from unitarity](#prop:transcription-fibre-rank-two), derived), so the weight is zero on every channel with three or more rows and nonzero on the rest, and the [Markov trace selection](#prop:markov-trace-frobenius-selection) theorem then forces $z = q^3/(q^2+1)$. The choice is the layer, not the trace. | — |
| N14 | States | *Retired, derived.* The lepton generation weight is the canonical post-$\tau$ module trace $\operatorname{tr}_R$ on $\operatorname{End}_R(\tau(V)^{\otimes 3})$, the unique cyclic trace on post-$\tau$ generation endomorphisms, fixing $Q = n^2/(3(n^2-2)) = 2/3$ from the proved classical exterior-rank identity $\dim\tau(V) = 2$ ([post-transcription Koide trace](#prop:koide-fibre-generation-weight)). Kept in place so subsequent choice numbers remain stable, and as the reference point for a reader who treats the post-$\tau$ generation-layer assignment as an explicit structural premise. | post-τ layer |
| N15 | States | The scale $1/\dim V_1$ of the trace that the electroweak tree evaluates. The factor $[2]_q/2$ beside it is forced, and traciality fixes the trace only up to this scale ([electroweak triplet](#conj:electroweak-higgs-torus-link-triplet), scope note). | — |
| N16 | Mass tower | One-row colour tower ([assumed principles](#rem:mtower-assumed-principles), item 1). | — |
| N17 | Mass tower | Extensivity ([assumed principles](#rem:mtower-assumed-principles), item 2). | — |
| N18 | Mass tower | Piece-locality ([assumed principles](#rem:mtower-assumed-principles), item 3). | — |
| N19 | Mass tower | Cluster decomposition ([assumed principles](#rem:mtower-assumed-principles), item 4). | — |
| N20 | Mass tower | Positivity of the slot product ([assumed principles](#rem:mtower-assumed-principles), item 5). | — |
| N21 | Mass tower | Binding unit ([assumed principles](#rem:mtower-assumed-principles), item 6). | — |
| N22 | Mass tower | *Retired, derived.* Stretch principle ([assumed principles](#rem:mtower-assumed-principles), item 7). With the vacuum form (N24), the orientation (N25) and cluster decomposition (N19), a composite binds exactly when $\hat R_k(\text{bound}) > \prod \hat R_k(\text{pieces})$ ([colour–fidelity chart](#def:mass-tower-colour-fidelity)); the stretch reading is that criterion, not an extra input. The sign of binding is the product of the two signs fixed by N24 and N25. | N19, N24, N25 |
| N23 | Mass tower | Fixed presentations ([assumed principles](#rem:mtower-assumed-principles), item 8). | — |
| N24 | Mass tower | Vacuum form ([assumed principles](#rem:mtower-assumed-principles), item 9). | N18 |
| N25 | Mass tower | Orientation ([assumed principles](#rem:mtower-assumed-principles), item 10). | — |
| N26 | Hadron words | The number of closure components equals the number of constituents, with the fewest crossings. Applied to the [meson](#def:categorical-meson) (a quark and an antiquark), it selects the Hopf class $\sigma_0^{\pm 2}$. | N9, N10 |
| N27 | Gravity | The gravity term is taken to be the Palatini four-form $\tfrac14\,\varepsilon_{abcd}\, e^a \wedge e^b \wedge R^{cd}$, with a central frame; this is a choice, not derived from the categorical action ([trace-reversal contraction](#prop:palatini-trace-reversal)). | — |
| N28 | Gravity | The categorical gravity term $\mathrm{tr}(q \cdot R_{\int})$ is the Palatini four-form of N27; this reads in a rank-four frame with its volume form, reads $\mathrm{tr}_A R_{\int}$ as the scalar curvature, and takes $q$ as the normalisation. It is a choice: the axioms supply no such frame ([variational equations](#prop:variational-equations)). | N27 |
| N29 | Reeb structure | The unit $\zeta$ of the ground ring with $\zeta^{\Omega} = 1$ that fixes the Reeb step $\varphi = \zeta^{n}$ on weight $n$. The weight grading and the Reeb derivation are not choices, and neither is the sign of the weights: it is fixed by the braiding, since the positive crossing $c$ singles out the raising part of the $R$-matrix, and $c$ is the forward direction of time ([braiding orientation](#rem:i-as-braiding-orientation)). Which root $\zeta$ is a choice ([Reeb derivation](#def:categorical-reeb-derivation)). It requires the ground ring to contain an element of order $\Omega$. | — |

**Derived given named choices.** Each result below is proved once the listed choices are granted. None of them is a further choice.

| Result | Derived from |
|---|---|
| Photon weights $\pm q^{\pm 1}h$ ([photon](#def:photon)) | N1, N2 |
| The Borromean core is the minimal neutral word ([minimality](#thm:borromean-word-minimal)) | N1, N2, N3 |
| The Markov parameter $z = q^3/(q^2+1)$ ([Markov trace selection](#prop:markov-trace-frobenius-selection)) | N13, with rank two derived |
| The stretch criterion for binding (former N22) | N19, N24, N25 |
| The Molien colour measure on the slot ([assumed principles](#rem:mtower-assumed-principles), item 11) | N20 |
| The Koide quotient $2/3$ ([post-transcription Koide trace](#prop:koide-fibre-generation-weight)) | the generation weight read after transcription (former N14) |
| The meson word is the Hopf class $\sigma_0^{\pm 2}$ ([meson](#def:categorical-meson)) | N26 |
| The Einstein trace-reversal coefficient $-\tfrac12$ ([trace reversal](#prop:palatini-trace-reversal)) | N27 |

**Cited premises.** These are published results used as inputs, not choices.

- **Fibre functors.** For $q$ not a root of unity, the fibre functors on $\mathrm{Rep}\,U_q(\mathfrak{sl}_2)$ are classified by non-degenerate bilinear forms \cite{etingof-ostrik2004} \cite{bichon2003}.
- **Temperley–Lieb.** $\mathrm{Rep}\,U_q(\mathfrak{sl}_2)$ is the idempotent completion of the Temperley–Lieb category.
- **Unitary duality.** The unitary fibre functors are those of \cite{bichon-derijdt-vaes2006}, used in [rank two from unitarity](#prop:transcription-fibre-rank-two).
