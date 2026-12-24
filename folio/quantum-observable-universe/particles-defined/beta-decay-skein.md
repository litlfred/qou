:defterm[Beta decay]{#beta-decay-skein} inserts the weak-force torus knot $T_{3,5}$ at the converting quark of a nuclear Gröbner–Shirshov normal form $\mathcal{N}(Z, N)$. The braid word is $\beta_{T_{3,5}} = (\sigma_1\sigma_2)^5$. It has $10$ crossings. The operation concludes with re-reduction. The emitted electron is the word $e^- = \sigma_0\sigma_1\sigma_0$ ([electron](#def:electron-knot)), whose closure is the Hopf link; the positron is $e^+ = \sigma_0^{-1}\sigma_1^{-1}\sigma_0^{-1}$ ([positron](#def:positron-knot)). Written in the generators $\sigma_0, \sigma_1$ of the electron word, the vertex is $(\sigma_0\sigma_1)^5$, and it carries the electron word as a braid factor:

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
  K_{0_1}^{\sigma}.
$$

The arrow is a reduction, not an equality of links: the closure of a braid on three strands has at most three components, fewer than the products on the right, so the emitted lepton needs strand creation, a coevaluation, beyond the inserted braid.

This separation is structural rather than notational. The nucleon carrier word $V^3 = (\sigma_1\sigma_2^{-1})^3$ is the amphichiral three-strand Borromean state (hyperbolic volume $2V_{\mathrm{oct}}$, zero writhe), whereas the weak vertex word $\beta_{T_{3,5}} = (\sigma_1\sigma_2)^5$ is a chiral Sector-2 operator factoring through the electron word $e^- = \sigma_0\sigma_1\sigma_0$. The two words are neither conjugate in $B_3$ up to any central full twist nor trace-equivalent on the $I = \tfrac{1}{2}$ nucleon representation, where $\det\bigl(V^3 - \Delta^{2k}\beta_{T_{3,5}}\bigr) = q^4 - q^2 + 3 - q^{-2} + q^{-4} > 0$ for every $k \in \mathbb{N}$ and every real unit $q$. Weak decay therefore cannot live inside the three-strand amphichiral two-photon electromagnetic sector; lepton emission requires Sector-2 coevaluation $\operatorname{coev}_V : \mathbf{1} \to V \otimes V^*$ coupled to the linking-number-$3$ electron-around-nucleon morphism (with Markov ratio $r_{\mathrm{loop}}$).

A $\beta^+$ transition is the mirror operation. It inserts the conjugate $T_{3,5}^{\sigma}$ braid with $q \leftrightarrow q^{-1}$:

$$
  \mathcal{N}(Z, N) \cdot \beta_{T_{3,5}}^{\sigma}
  \xrightarrow{ \text{reduce}}
  \mathcal{N}(Z - 1,  N + 1)
  \sqcup
  e^+
  \sqcup
  K_{0_1}.
$$
