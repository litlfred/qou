In this framework a particle is a braid: a word in the crossings $\sigma_0, \sigma_1, \ldots$ of a few strands, read in the Hecke algebra $H_n(q)$ of $n$-strand braids. The table follows one chain. Two photons meet, their product contains a three-crossing word, that word closes into the proton and neutron, and two nucleons share a bond. For each object the table gives the braid it is built from, the number it produces at the proton-pinned value $q_0^{(p)} = 1.1099785827513808\ldots$, and how much of that is proved. Throughout, $h = q - q^{-1}$ and the [Markov trace](#thm:jones-markov-trace) $\mathrm{tr}_M$ uses the parameter $z = q^3/(q^2 + 1)$.

| Object | What it is | Formula | Result at $q_0^{(p)}$ | Status |
|---|---|---|---|---|
| **Photons** $\gamma_\pm$ ([photon](#def:photon)) | The two light quanta, one of each handedness, with no net charge | $\gamma_\pm = \mathbf{1} \pm q^{\pm 1}h\,\sigma_0\sigma_1^{-1}$ | The product $\gamma_+\gamma_-$ reaches every element of the six-element basis of $H_3(q)$, so every three-strand braid is reachable from two photons ([pair production](#prop:gamma-gamma-generates-particles); [two-photon pair production](#rem:two-photon-pair-production)) | Algebra proved; the photon weights in the formula are a ruling |
| **Pair-production step** $V$ | One crossing over and one under. Its two crossings cancel in sign, so its writhe is $0$ | $V = \sigma_0\sigma_1^{-1} = -h\sigma_0 + \sigma_0\sigma_1$ | Net $+0.7912$. This is the smallest neutral step that confines strands | Proved |
| **Borromean core** $\beta_{\mathrm{Bor}}$ ([Borromean baryon](#def:borromean-baryon)) | Three rings, no two linked, all three inseparable. It is found inside $\gamma_+\gamma_-$ ([two-photon factorisation](#prop:borromean-two-photon-factorisation)) | $\beta_{\mathrm{Bor}} = V^3 = (\sigma_0\sigma_1^{-1})^3$ | Markov trace $0.998562\ldots$ ([closed form](#prop:borromean-markov-trace-closed-form)). Among words of up to $10$ crossings it is the only neutral word that passes the positivity test | Neutrality proved; uniqueness checked by enumeration up to $10$ crossings |
| **Proton and neutron** $\mathfrak{p}, \mathfrak{n}$ | The core with its crossings labelled by quark flavour ([up quark](#def:up-quark); [down quark](#def:down-quark)), closed to a colourless state with baryon number $1$ | Labels $\mathfrak{u}\mathfrak{u}\mathfrak{d}$ (proton) and $\mathfrak{u}\mathfrak{d}\mathfrak{d}$ (neutron) on the crossings of $V^3$ | Net $+0.9991$ for the proton and $+0.8108$ for the neutron, a difference of $-0.1883$ ([flavour-labelled crossings](#rem:meson-to-proton-via-borromean)) | $m_{\mathfrak{p}}/m_e$ is the calibration that fixes $q_0^{(p)}$; the neutron–proton mass difference is conditional and currently off by $-35.33\%$ |
| **Pion and kaon** $\pi^\pm, K^\pm$ | Quark–antiquark pairs on two strands. The pion is the Hopf link ([Hopf-link decomposition](#prop:hopf-link-symmetric-decomposition)); the kaon uses a different fusion channel ([kaon and pion](#prop:meson-kaon-pion-hecke-seifert)) | Pion: $\sigma_0^2$. Kaon: the $(3,4)$ fusion channel | The pion mass is a calibration input. The kaon-to-pion mass ratio is $3.5371186$, which is $+51.4\;\mathrm{ppb}$ from experiment ($< 0.002\,\sigma$) ([hadron spectrum](#tbl:master-atlas-hadrons)) | The pion mass is a calibration; the kaon ratio rests on the selected $(3,4)$ channel and is conditional |
| **Two-nucleon bond** (deuteron and heavier nuclei) | The same step $V$ placed between neighbouring nucleons. A nucleus has room for only a limited number of such bonds (the bound is in the formula column) | Bond: $V(k)^3 = (\sigma_k\sigma_{k+1}^{-1})^3$ in $H_6(q)$. At most $3\lfloor A/2 \rfloor$ bonds | Deuteron binding $6.36\;\mathrm{keV}$, against the measured $2.22\;\mathrm{MeV}$ ($-99.7\%$). With every bond filled, $4.293\;\mathrm{MeV}$ per nucleon, about $52\%$ of the binding per nucleon of heavy nuclei | The bound on the number of bonds is proved; the size of nuclear binding is conditional and open |

**Notation.**

- $\sigma_0, \sigma_1, \sigma_k$: the crossing of strands $k$ and $k+1$; $\sigma_k^{-1}$ is the same crossing taken under ([braid group](#def:braid-group)).
- $H_n(q)$: the Hecke algebra of $n$-strand braids, here with $n = 3$ or $n = 6$.
- $h = q - q^{-1}$, evaluated at $q = q_0^{(p)}$ ([aether parameter](#def:aether-parameter)).
- $\mathbf{1}$: the identity braid, no crossings.
- $V$, $V(k)$: the pair-production step $\sigma_0\sigma_1^{-1}$, and the same step on strands $k$ to $k+2$.
- $\beta_{\mathrm{Bor}}$: the Borromean core, the third power of $V$.
- $\mathfrak{u}, \mathfrak{d}$: up and down quark labels on a crossing.
- $(3,4)$: the fusion channel used for the kaon.
- $A$: the number of nucleons; $\lfloor x \rfloor$ is the largest integer not above $x$.

**Terms used in the table.**

- *Net*: reduce the element to its normal form, a combination of the six basis braids of $H_3(q)$, and add the six coefficients at $q_0^{(p)}$ ([normal form](#ex:nucleon-hecke-element-normal-form); [Hecke normal form](#def:hecke-normal-form)).
- *Positivity test*: the trace of the word restricted to each irreducible block labelled by the partitions $(3)$ and $(2,1)$ must be non-negative. This is the confinement condition the framework uses to decide which words are stable ([confined particle](#def:confined-particle)).
- *Writhe*: the number of over-crossings minus the number of under-crossings. A word with writhe $0$ carries no net twist ([writhe and chirality](#prop:chirality-writhe-ribbon-derivation)).
- *Calibration*: one of the three measured inputs ($m_e$, $m_{\mathfrak{p}}/m_e$, $m_{\pi^\pm}$). Every other number in the table is computed, not fitted ([calibration inputs](#rem:calibration-inputs)).
- *Conditional*: the computation is done, but it rests on an assumption that is not yet proved.
