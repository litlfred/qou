The three charged-lepton words are $e = \sigma_0\sigma_1\sigma_0$ ([electron](#meqou-standard-model:def:electron-knot)), $\mu = \sigma_0^4\sigma_1^{-1}$ and the $\tau$, which is the class of braids in $B_3$ whose closure is the oriented torus link $T(2,6)$. Each word carries two pieces of data and no more:

1. **The charge class.** The word has odd length and its closure has two components.
2. **The generation.** The linking number $\mathrm{lk}$ of the two components: $1$ for $e$ (Hopf link), $2$ for $\mu$ ($T(2,4)$), $3$ for $\tau$ ($T(2,6)$).

**The gauge quantum numbers are not on the word.** The electric charge lives on the module: the charge operator commutes with every generator of $H_3(q)$, so no word changes it. The halved writhe $w/2$ is not the electric charge ([Coulomb charge](#meqou-standard-model:def:coulomb-charge)). The first-generation charges $Q = T_3 + Y$ are fixed on the strand slots by one neutral lepton ([neutral lepton](#prop:neutral-lepton-fixes-charges)), and the hypercharge sign is the chirality sign ([chirality](#meqou-foundations:prop:split-bundle-levi-sign-involution)). The isospin $T_3$ is the weight of the strand in the fibre, also on the module; the crossing orientation of a word marks particle against antiparticle, not $T_3$.

**Consequence.** The gauge data are generation-blind by construction, which matches the universality of the charged-lepton gauge couplings. For the same reason they cannot select a word for $\tau$.

**The $\tau$ is one particle, not two.** Two words of linking number $3$ survive the photon rule: $\sigma_0^6\sigma_1^{-1}$ (writhe $5$) and $\sigma_0^5\sigma_1\sigma_0$ (writhe $7$). The second is conjugate to $\sigma_0^6\sigma_1$, so both are stabilisations of $\sigma_0^6 \in B_2$, one by $\sigma_1^{-1}$ and one by $\sigma_1$. They close to the same oriented link $T(2,6)$ and lie in the same Markov class. For a $3$-braid with a two-component closure the writhe splits as $w = 2\,\mathrm{lk} + s$, where $s$ is the signed self-crossing count of the two-strand component; the two words differ only in $s = \mp 1$. The mass of [the mass identity](#meqou-geometry-and-mass:def:mass-identity) is a Markov invariant, so it takes one value on both:

$$
  M(\tau) = \frac{(q^4+1)(q^8-q^2+1)}{q^{16}(q^2+1)}.
$$

This is the trace mass of the class, and it is $1$ at $q = 1$. It is not compared with the measured mass of the tau: for $q > 1$ the trace mass falls from the electron to the muon to the tau, and the measured masses of the muon and the tau are read by the two rules of :refterm[N5]{#meqou-foundations:named-choice-n5}.

The antilepton is the lepton's word turned by half a turn on the dual strands, and its mirror picture is the mirror word with dual strand weights ([antiparticle](#meqou-standard-model:def:antiparticle)). Its charge sign is the weight dualisation, which negates $T_3$ and $Y$ together; the writhe is not read as the charge. The antitau has the trace mass $M(\tau)$. Its mirror picture gives $\overline{M(\tau)}$, the image of $M(\tau)$ under $q \mapsto q^{-1}$, when it is read at $q$, and $M(\tau)$ when it is read at $q^{-1}$ ([antiparticle mass readout](#meqou-standard-model:def:antiparticle-mass-readout)).
