Each named choice below is adopted rather than derived; its full statement is in the linked block, and every block that uses it links back here. There are **27** active choices, numbered N1 to N29 (N14 and N22 are retired as derived). The three calibrations, which fix the scale and $q_0$ from measurement, are a separate class and are not counted. The rows are grouped by what they fix, in an order where each choice rests only on its own group or an earlier one; the last column names the choices it is stated in terms of.

| Group | ID | Choice | Rests on |
|---|---|---|---|
| Orientation | N29 | The root $\zeta$, $\zeta^{\Omega} = 1$, of the Reeb step $\varphi = \zeta^{n}$ on weight $n$ ([Reeb derivation](#def:categorical-reeb-derivation)). The grading, the derivation and the sign of the weights are not choices: the positive crossing is the forward direction of time ([braiding orientation](#rem:i-as-braiding-orientation)). | — |
| Neutral words | N1 | The four-term [photon](#def:photon). | — |
| | N2 | Term-by-term neutrality; the photon weights $\pm q^{\pm 1}h$ follow. | N1 |
| | N3 | The selection rule under which the Borromean word is [minimal](#thm:borromean-word-minimal). | N1, N2 |
| Lepton words | N5 | [Electron](#def:electron-knot) $\sigma_0\sigma_1\sigma_0$, the positive Hopf link (trefoil $\sigma_0^3$ a fallback). | N29 |
| | N6 | Muon $T(2,4)$ ([lepton word ledger](#rem:lepton-word-gauge-ledger)). | — |
| | N7 | Tau, the $T(2,6)$ class ([lepton word ledger](#rem:lepton-word-gauge-ledger)). | N5, N6 |
| | N8 | [Neutrino](#def:neutrino-knot) = unknot. | — |
| Quark and hadron words | N9 | [Up quark](#def:up-quark): unknot strand, weight $T_3 = +\tfrac12$, positive crossings. | N3, N8, N29 |
| | N10 | [Down quark](#def:down-quark): unknot strand, weight $T_3 = -\tfrac12$, positive crossings; reversing every crossing gives the antiparticle ([positron](#def:positron-knot)). | N3, N8, N29 |
| | N4 | Quark typing of the [proton](#def:categorical-proton) and [neutron](#def:categorical-neutron). | N3, N9, N10 |
| | N11 | Two-nucleon bond ([two-photon hadron table](#tbl:intro-gg-hadron-highlights)). | N1, N4 |
| | N26 | Closure components = constituents, fewest crossings; gives the [meson](#def:categorical-meson) $\sigma_0^{\pm 2}$. | N9, N10 |
| States and electroweak | N13 | The mass channel is read on the closed-diagram layer ([readout](#def:quantum-observable-universe)); with [rank two](#prop:transcription-fibre-rank-two) derived, $z = q^3/(q^2+1)$ is forced ([Markov trace selection](#prop:markov-trace-frobenius-selection)). | — |
| | N15 | The scale $1/\dim V_1$ of the electroweak trace ([electroweak triplet](#conj:electroweak-higgs-torus-link-triplet)). | — |
| | N12 | Torus links of $W$, $Z$, Higgs ([electroweak triplet](#conj:electroweak-higgs-torus-link-triplet)). | — |
| Mass tower ([assumed principles](#rem:mtower-assumed-principles), items 1–10; each relaxable) | N16–N21 | N16 one-row colour tower · N17 extensivity · N18 piece-locality · N19 cluster decomposition · N20 positivity of the slot product · N21 binding unit $Q_\beta(n)$. | — |
| | N23–N25 | N23 fixed presentations · N24 vacuum form (rests on N18) · N25 orientation $x_k = 1/\hat R_k$. | N18 |
| Gravity | N27 | Gravity term = Palatini four-form $\tfrac14\varepsilon_{abcd}e^a\wedge e^b\wedge R^{cd}$, central frame ([trace reversal](#prop:palatini-trace-reversal)). | — |
| | N28 | $\mathrm{tr}(q\cdot R_{\int})$ is that four-form: rank-four frame with volume form, $\mathrm{tr}_A R_{\int}$ read as scalar curvature ([variational equations](#prop:variational-equations)). | N27 |
| Retired | N14 | Derived: the canonical post-$\tau$ trace fixes the Koide quotient $2/3$ ([post-transcription Koide trace](#prop:koide-fibre-generation-weight)). | — |
| | N22 | Derived: the stretch criterion follows from N19, N24, N25 ([colour–fidelity chart](#def:mass-tower-colour-fidelity)). | N19, N24, N25 |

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
