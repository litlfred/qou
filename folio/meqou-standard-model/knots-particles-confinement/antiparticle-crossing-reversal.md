The electron is the word $e^- = \sigma_0\sigma_1\sigma_0$ ([electron](#def:electron-knot)). Its mirror image $\sigma_0^{-1}\sigma_1^{-1}\sigma_0^{-1}$ has all crossings reversed. Crossing reversal is the mirror, which is parity; time reversal $T$ is word reversal, and braid inversion $\beta \mapsto \beta^{-1}$ is their composite. The mirror and braid inversion take the same value on every Markov trace and agree as words on palindromes such as the electron ([crossing reversal and orientation reversal](#meqou-foundations:prop:braid-crossing-mirror-markov-shift)). The mirror word with the dual weights is the mirror picture of the [antiparticle](#def:antiparticle), so the mirror word is the word of that picture of the [positron](#def:positron-knot).

**Statement.**

1. **Crossing reversal agrees with braid inversion on traces.** Replacing every constituent $K_i$ with its mirror $K_i^{\sigma}$ yields the mirror hadron $\mathfrak{H}^{\sigma}$, which has the same trace values as the braid-inverted hadron of a composite :refterm[hadron]{#hadron} $\mathfrak{H} = [K_1, \ldots, K_n]_p \oplus \mathcal{L}$. The braid word $\beta$ representing the linking has all crossing signs reversed.
2. **Crossing energy sign reversal.** The [crossing energy](#def:crossing-energy) of $\mathfrak{H}$ is

   $$
     \mathfrak{E}_{\mathrm{cross}}(\mathfrak{H}) = \sum_{\text{crossings}} \epsilon_i,
     \qquad \epsilon_i \in \{q, -q^{-1}\}.
   $$

   The crossing energy of the mirror hadron satisfies

   $$
     \mathfrak{E}_{\mathrm{cross}}(\mathfrak{H}^{\sigma}) = -\mathfrak{E}_{\mathrm{cross}}(\mathfrak{H})
     \bigg|_{q \leftrightarrow q^{-1}}.
   $$

   Positive crossings ($+q$) become negative ($-q^{-1}$) and vice versa.
3. **:refterm[Coulomb charge]{#meqou-foundations:writhe-character} reversal.** The Coulomb charge $Q = \tfrac{1}{2}(n_+ - n_-)$ is the coefficient of the symmetric weight $q + q^{-1}$ in the crossing energy. Reversing every crossing swaps $n_+$ and $n_-$, so it reverses sign: $Q(\mathfrak{H}^{\sigma}) = -Q(\mathfrak{H})$. For the proton the Borromean word is conjugate to its mirror, so $\mathfrak{p}^{\sigma}$ has the class and the trace of $\mathfrak{p}$, and the antiproton is distinguished by its dual weights.

**Scope of item 3.** The quantity $Q$ in item 3 is the Coulomb channel of [the Coulomb charge](#meqou-foundations:def:writhe-character), which is not the electric charge. The electric charge, the effect of the mirror on the link complement and its volume are discussed in [the mirror-volume remark](#meqou-empirics:rem:antiparticle-mirror-volume).
