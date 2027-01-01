A **:defterm[meson]{#categorical-meson}** is a state of a [quark](#def:quark) strand and an antiquark strand that is in the singlet for colour. The strands are [labelled](#def:labelled-mass-trace) $W \boxtimes F$ and $\overline W \boxtimes F$. The colour singlet is the image of the coevaluation in $W \otimes \overline W$, one of the two parts of the [splitting into singlet and octet](#prop:meson-octet-decomposition). So the state lies in $\emptystrand \boxtimes (V \otimes V)$, with $V^* \cong V$. Each strand keeps its generation. That these states are the mesons of physics is an identification, not a theorem.

**Mass word.** The *mass word* of a charged meson is the Hopf class

$$
  \mathfrak{M}_\pm = \sigma_0^{\pm 2} \in B_2 ,
$$

with $\sigma_0^{2}$ for charge $+1$ and the mirror word $\sigma_0^{-2}$ for its [antiparticle](#def:antiparticle). Equivalently it is $\sigma_0^{\pm 2}\sigma_1 \in B_3$ by one Markov stabilisation. Its closure is the Hopf link $\mathcal{L}_H$ ([knot notation](#meqou-foundations:sec:knot-notation-convention)), a [hadron](#def:hadron) with two constituents. The word is a scalar on the isospin triplet, where the charged mesons lie, so [it does not tell one of them from another](#prop:meson-pair-state). No mass word is assigned here to a neutral meson.

**Why this word.** A quark and an antiquark are two constituents, so the closure has two components, and they are linked, so the components do not split. Among such closures the Hopf link has the fewest crossings, namely two, and $\sigma_0^{\pm 2}$ is the shortest pure braid on two strands with linking number $\pm 1$. Read with the pure-braid constituent rule ([named choices](#meqou-foundations:sec:introduction-named-choices), N26), the mass word is unique up to chirality. The word does not carry colour: every braid word is invertible in the Hecke algebra, $\sigma(\sigma - h) = 1$, so it has a nonzero image in every Wedderburn block. This is why the definition states the colour singlet separately.

**Hecke quadratic expansion.** With $h = q - q^{-1}$ and the Hecke relation $\sigma_0^2 = h\sigma_0 + \mathbf{1}$,

$$
  \mathfrak{M}_+ = \mathbf{1} + h\,\sigma_0 ,
  \qquad
  \mathfrak{M}_- = (\sigma_0 - h)^2 = (1 + h^2)\,\mathbf{1} - h\,\sigma_0 .
$$
