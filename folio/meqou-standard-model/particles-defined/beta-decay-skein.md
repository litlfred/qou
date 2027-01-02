:defterm[Beta decay]{#beta-decay-skein} inserts the torus knot $T_{3,5}$ at the converting quark of a nuclear Gröbner–Shirshov normal form $\mathcal{N}(Z, N)$. That this knot is the one inserted is an assumption. The braid word is $\beta_{T_{3,5}} = (\sigma_1\sigma_2)^5$. It has $10$ crossings. The operation concludes with re-reduction. The emitted electron is the word $e^- = \sigma_0\sigma_1\sigma_0$ ([electron](#def:electron-knot)), whose closure is the Hopf link; the positron is $e^+ = \sigma_0^{-1}\sigma_1^{-1}\sigma_0^{-1}$ ([positron](#def:positron-knot)). Written in the generators $\sigma_0, \sigma_1$ of the electron word, the vertex is $(\sigma_0\sigma_1)^5$, and it carries the electron word as a braid factor:

$$
  (\sigma_0\sigma_1)^5 = e^- \cdot \bigl(e^- \cdot (\sigma_0\sigma_1)^2\bigr) \quad\text{in } B_3 ,
$$

so the $10$ letters split into the $3$ of $e^-$ and a positive residue of $7$.

A $\beta^-$ transition inserts the $T_{3,5}$ braid at the converting $\mathfrak{d}$-quark crossing of $\mathcal{N}(Z, N)$, followed by re-reduction:

$$
  \mathcal{N}(Z, N) \cdot \beta_{T_{3,5}}
  \xrightarrow{ \text{reduce}}
  \mathcal{N}(Z + 1,  N - 1)
  \sqcup
  e^-
  \sqcup
  T_{1,0}^{\sigma}.
$$

The arrow is a reduction, not an equality of links: the closure of a braid on three strands has at most three components, fewer than the products on the right. The extra strands are not created. They are there from the start as inactive pairs, each a strand and an antistrand in the singlet ([q-ILP with a fixed number of strands](#meqou-foundations:def:fixed-strand-q-ilp)). For one nucleon the count is $3 + 4 = 3 + 3 + 1$: the neutron and two inactive pairs become the proton, the electron and the antineutrino. Both pairs here are lepton pairs, and a strand and its antistrand carry opposite hypercharge. If the three strands of the neutron become those of the proton and keep their hypercharge, and the antineutrino is one of the two antilepton strands, then the electron here consists of two lepton strands and one antilepton strand.

The weak vertex is not a word of the nucleon sector ([why](#rem:beta-decay-skein-separation)).

A $\beta^+$ transition is the mirror operation. It inserts the conjugate $T_{3,5}^{\sigma}$ braid with $q \leftrightarrow q^{-1}$:

$$
  \mathcal{N}(Z, N) \cdot \beta_{T_{3,5}}^{\sigma}
  \xrightarrow{ \text{reduce}}
  \mathcal{N}(Z - 1,  N + 1)
  \sqcup
  e^+
  \sqcup
  T_{1,0}.
$$
