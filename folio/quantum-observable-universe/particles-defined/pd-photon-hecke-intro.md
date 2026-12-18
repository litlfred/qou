The [photon](#def:photon) is defined as a conjugacy class in $H_3(R,q)$ rather than as one element. Its standard representative is spanned by $\mathbf{1}$ and the three directions $\sigma_0$, $\sigma_1$ and the vertex $V = \sigma_0\sigma_1^{-1}$. Two questions follow at once. How much of a photon depends on the representative we chose? And what can a trace readout detect? This section answers both over a commutative ring $R$ in which $q$ is a unit.

The section works toward one conclusion: trace readouts see a photon only up to a known kernel. Three steps lead there.

1. **The vertex as a class.** The five neutral vertex words are conjugate, but writing the vertex inside a photon is not a gauge choice ([vertex class](#prop:photon-vertex-class)). Conjugation by $\Delta = \sigma_0\sigma_1\sigma_0$ moves photons, and trace readouts do not see this ([gauge-blind readout](#prop:photon-gauge-blind-readout)).
2. **The concrete picture.** On the two-dimensional block $V_{[2,1]}$, the vertex splits along a Cartan direction ([Cartan split](#prop:photon-cartan-split)). This step is an explicit matrix computation.
3. **What a readout can see.** The photon directions are not closed under the bracket, and their Lie closure is the kernel of the canonical trace ([Lie closure](#prop:photon-lie-closure), [trace kernel](#prop:photon-lie-closure-trace-kernel)). The augmentation jet $I/I^2$ of $H_n(q)$ vanishes, and a photon is not augmentation-normalised ([augmentation jet](#prop:photon-augmentation-jet)). Under the two-row Markov trace the Temperley–Lieb kernel is inaudible ([TL kernel](#prop:photons-cannot-hear-tl-kernel)).

Throughout, $h = q - q^{-1}$ and $[n]_q$ is the quantum integer. Step 2 also needs $[2]_q$ to be a unit.
