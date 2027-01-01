The Feynman--Stueckelberg interpretation frames the [positron](#meqou-standard-model:def:positron-knot) as a backward-traveling :refterm[electron]{#meqou-standard-model:electron-knot}. In QOU, reversing every crossing of a word is parity $P$ ([braid mirror](#meqou-foundations:prop:braid-crossing-mirror-markov-shift)), reversing the order of its letters is time reversal $T$ ([word reversal](#meqou-geometry-and-mass:prop:t-from-trace-cyclicity)), and braid inversion, which runs the strand world-lines backwards, is their composite $PT$. Time reversal alone leaves every Markov trace unchanged and fixes the palindromic electron word. On that word braid inversion is the mirror, so the backward-traveling electron is a chirality reversal: the positive Hopf link of its closure is replaced by the negative Hopf link. For the electron this demands infinite energy in the observable sector. For particles whose closures are amphichiral, the link type supplies no such barrier.

**Elementary fermions (electron).**
The electron is the word $\sigma_0\sigma_1\sigma_0 \in B_3$, whose oriented closure is the positive Hopf link, with linking number $+1$; the positron's word $\sigma_0^{-1}\sigma_1^{-1}\sigma_0^{-1}$ closes to the negative Hopf link, with linking number $-1$ ([chirality remark](#rem:chirality-trefoil-electron-positron)). The linking number is an isotopy invariant of oriented links, so no continuous deformation carries one oriented closure to the other, and the Jones polynomials differ: $-t^{1/2} - t^{5/2}$ against $-t^{-1/2} - t^{-5/2}$. The barrier is a property of the oriented closure. As unoriented links the two Hopf links coincide, since reversing one component's orientation negates the linking number. In the trefoil backup reading the same conclusion holds for $T_{2,3}$ and $T_{2,3}^{\sigma}$, which are distinct even unoriented ([trefoil vortex chirality flip](#meqou-geometry-and-mass:rem:trefoil-vortex-chirality-flip)). In the observable sector ($q \in \mathbb{R}$, $q \geq 1$), crossing this topological barrier requires infinite energy:

$$
  \mathfrak{E}_{\text{flip}}(e^-) =  +\infty.
$$

No finite-energy process converts an electron into a positron. The only accessible channel is [pair creation](#rem:pair-creation-energy) at the :refterm[exceptional divisor]{#meqou-foundations:exceptional-divisor}, costing $2m_e \approx 1.022$ MeV.

**Composite fermions (:refterm[proton]{#meqou-standard-model:categorical-proton}, :refterm[neutron]{#meqou-standard-model:categorical-neutron}).**
The proton is a [Borromean baryon](#meqou-standard-model:def:borromean-baryon): $\mathfrak{p} = [\mathfrak{u}, \mathfrak{u}, \mathfrak{d}]_p \oplus \mathcal{L}_H$, three unknot strands joined by the Borromean word $\mathcal{B}_3 = (\sigma_0\sigma_1^{-1})^3$ and bound by the Hopf link $\mathcal{L}_H$. Its mirror $\mathfrak{p}^{\sigma}$ reverses every crossing; the antiproton is the mirror with the dual strand weights ([chirality remark](#rem:chirality-trefoil-electron-positron)).

The protection argument for the electron does not carry over to the Borromean core:

1. **:refterm[Link type]{#meqou-foundations:link-type}: no barrier.** The Borromean rings are amphichiral: the Borromean word is conjugate in $B_3$ to its crossing reversal ([proton](#meqou-standard-model:def:categorical-proton)), so the closures of $\mathcal{B}_3$ and $\mathcal{B}_3^{\sigma}$ are isotopic by [Markov's theorem](#meqou-foundations:prop:markov-theorem). The Milnor triple linking number $\bar{\mu}(123) = \pm 1$ changes sign under the mirror, but it also changes sign under a [transposition of two components](#meqou-foundations:prop:milnor-triple-number); the isotopy permutes the components, so $\bar{\mu}(123)$ does not separate the two closures as links.
2. **Constituents: no barrier.** The constituents are unknot strands, and the unknot is amphichiral. No constituent carries a chirality of its own.
3. **The Hopf summand.** The oriented Hopf link $\mathcal{L}_H$ carries linking number $+1$ and its mirror $-1$. As for the electron, this separates the two only as oriented links.

Consequently $\mathfrak{E}_{\text{flip}}(\mathfrak{p}) = +\infty$ does not follow from the link type of the Borromean core: its chirality reversal is a conjugation of the braid, with no topological cost. The writhe of $\mathcal{B}_3$ is $0$, the same as its mirror's, so the framing does not separate them either. What distinguishes the proton from the antiproton is the strand weights, $(\mathfrak{u}, \mathfrak{u}, \mathfrak{d})$ against their duals, which is charge conjugation and not a chirality reversal; and, if its orientation is part of the proton's data, the sign of the Hopf summand $\mathcal{L}_H$. The same holds for the neutron $[\mathfrak{u}, \mathfrak{d}, \mathfrak{d}]_p \oplus \mathcal{L}_H$. Antiproton production by pair creation costs $2m_p \approx 1876.5$ MeV.

**:refterm[Beta decay]{#meqou-standard-model:beta-decay-skein} is not chirality reversal.**
The neutron decay $\mathfrak{n} \to \mathfrak{p} + e^- + \bar{\nu}_e^{\sigma}$ changes the crossing orientation partition (from $[\mathfrak{u}, \mathfrak{d}, \mathfrak{d}]$ to $[\mathfrak{u}, \mathfrak{u}, \mathfrak{d}]$). This R-I embedding move preserves link type and reverses no crossing of the core.

**Summary.**

| Particle | Chirality reversal energy | Pair creation threshold |
|----------|--------------------------|----------------------|
| Electron $e^-$ | $\infty$ (oriented Hopf link, linking number $+1 \to -1$) | $2m_e \approx 1.022$ MeV |
| Proton $\mathfrak{p}$ | no barrier from the Borromean core (amphichiral); only the oriented Hopf summand | $2m_p \approx 1876.5$ MeV |
| Neutron $\mathfrak{n}$ | as the proton | $2m_n \approx 1879.1$ MeV |
| :refterm[Neutrino]{#meqou-standard-model:neutrino-knot} $\nu$ | no barrier from the link type (the unknot is amphichiral); only the framing changes sign, $+1 \to -1$ | $\approx 0$ |

Running a particle's world-lines backwards, braid inversion $PT$, reverses its chirality; time reversal $T$ alone, the reversal of the word, does not. The infinite energy barrier follows from the link type only where the oriented closure is chiral: among the tabulated words, the electron, meson, muon and tau. The neutrino's unknot and the proton's Borromean core are amphichiral, so for them the link type gives no barrier; for the neutrino the framing sign ([antineutrino](#meqou-standard-model:def:antineutrino-knot)) is the only topological difference between its word and the mirror word, and whether a framing change costs infinite energy is pending. Pair creation produces the antiparticles, which carry the dual weights and are drawn as the mirror partners.
