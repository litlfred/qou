A **:defterm[meson]{#categorical-meson}** is a valence-2 [hadron](#def:hadron): a quark and an antiquark. Its braid word is the Hopf class

$$
  \mathfrak{M}_\pm = \sigma_0^{\pm 2} \in B_2 ,
$$

equivalently $\sigma_0^{\pm 2}\sigma_1 \in B_3$ by one Markov stabilisation. The closure is the Hopf link $\mathcal{L}_H$ ([knot notation](#sec:knot-notation-convention)). The charged pions are $\pi^+ = \sigma_0^{2}$ with the weights $(u, \bar d)$ and $\pi^- = \overline{\pi^+} = \sigma_0^{-2}$, the mirror word with the dual weights $(d, \bar u)$ ([antiparticle](#def:antiparticle)).

**Why this word.** A quark and an antiquark are two constituents, so the closure has two components, and they are linked, so the components do not split. Among such closures the Hopf link has the fewest crossings, namely two, and $\sigma_0^{\pm 2}$ is the shortest pure braid on two strands with linking number $\pm 1$. Read with the pure-braid constituent rule ([named choices](#sec:introduction-named-choices), N26), the meson word is unique up to chirality. The word does not carry colour: every braid word is invertible in the Hecke algebra, $\sigma(\sigma - h) = 1$, so it has a nonzero image in every Wedderburn block. Whether the pair is a colour singlet is therefore a property of the module, not of the word.

**Normal form.** With $h = q - q^{-1}$ and the Hecke relation $\sigma_0^2 = h\sigma_0 + \mathbf{1}$,

$$
  \mathfrak{M}_+ = \mathbf{1} + h\,\sigma_0 ,
  \qquad
  \mathfrak{M}_- = (\sigma_0 - h)^2 = (1 + h^2)\,\mathbf{1} - h\,\sigma_0 .
$$

**The earlier word.** An earlier form of this definition used $(\sigma_0\sigma_1)^2\sigma_1\sigma_0 \in B_3$, built as $T_{01}\cdot\mathcal{B}\cdot T_{10}$ from two [quark--antiquark productions](#def:quark-antiquark-production) and the binding pair $\mathcal{B} = \sigma_0\sigma_1$. That word has six crossings, and its closure is the cinquefoil $T(2,5)$, which is a knot. It has one component, so it is not a two-constituent closure, and it is replaced by the Hopf class.
