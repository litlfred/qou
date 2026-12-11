The electron is the word $e^- = \sigma_0\sigma_1\sigma_0$ ([electron](#def:electron-knot)). Its mirror image $\sigma_0^{-1}\sigma_1^{-1}\sigma_0^{-1}$ has all crossings reversed. Crossing reversal is the mirror, which is parity; time reversal $T$ is word reversal, and braid inversion $\beta \mapsto \beta^{-1}$ is their composite. The mirror and braid inversion take the same value on every Markov trace and agree as words on palindromes such as the electron ([crossing reversal and orientation reversal](#conj:p-from-braid-mirror)). The [antiparticle](#def:antiparticle) is the mirror word with the dual weights, so the mirror word is the word of the [positron](#def:positron-knot).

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
3. **:refterm[Coulomb charge]{#coulomb-charge} reversal.** The Coulomb charge $Q = \tfrac{1}{2}(n_+ - n_-)$ is the coefficient of the symmetric weight $q + q^{-1}$ in the crossing energy. Reversing every crossing swaps $n_+$ and $n_-$, so it reverses sign: $Q(\mathfrak{H}^{\sigma}) = -Q(\mathfrak{H})$. For the proton the Borromean word is conjugate to its mirror, so $\mathfrak{p}^{\sigma}$ has the class and the trace of $\mathfrak{p}$, and the antiproton is distinguished by its dual weights.
4. **Topological mass invariance.** The mirror operation need not preserve the knot type (the trefoil is chiral), but the complement of the mirror is homeomorphic to the original complement by an orientation-reversing map, so the hyperbolic volume is preserved. The topological mass of a particle equals that of its mirror, and so that of its antiparticle, whose closure is the mirror closure: $m_{\mathrm{topological}}(\mathfrak{H}^{\sigma}) = m_{\mathrm{topological}}(\mathfrak{H})$.

**Scope of item 3.** The quantity $Q$ in item 3 is the Coulomb channel of [the Coulomb charge](#def:coulomb-charge), which is not the electric charge. For a charged lepton the mirror word is the inverse word up to cyclic rotation (for the electron, $(\sigma_0\sigma_1\sigma_0)^{-1} = \sigma_0^{-1}\sigma_1^{-1}\sigma_0^{-1}$), so the mirror closes to the same link with its orientation reversed; this is the word of the antilepton. The sign of the antilepton's electric charge comes from the dual weights of the [antiparticle](#def:antiparticle) map, which dualise the whole strand weight (weak isospin, baryon number and hypercharge together). Dualising weak isospin alone would give the positron charge $0$. The electric charge itself lives on the module ([what a lepton word carries](#rem:lepton-word-gauge-ledger)).
