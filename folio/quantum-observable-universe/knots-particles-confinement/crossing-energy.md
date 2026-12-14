Let $\mathfrak{H} = [K_1, \ldots, K_n]_p \oplus \mathcal{L}$ be a composite of knots linked by $\mathcal{L}$, with braid $\beta \in B_n$ representing the linking, and write $q = e^{\lambda}$ for the aether parameter ([aether parameter](#def:aether-parameter)). The **:defterm[crossing energy]{#crossing-energy}** of $\mathfrak{H}$ is

$$
  \mathfrak{E}_{\mathrm{cross}}(\mathfrak{H})
  = w(\beta)\,\cosh\lambda + d(\beta)\,\sinh\lambda,
$$

where $w(\beta) = p - m$ is the writhe of any word for $\beta$, with $p$ positive and $m$ negative crossings, and

$$
  d(\beta) = \max\deg_z P_{\hat\beta}(a, z) + n - 1
$$

is the trace degree. Here $P_{\hat\beta}$ is the HOMFLY polynomial of the closure, the normalised Ocneanu trace on the Hecke algebra with $T_i^2 = z T_i + 1$, in which $z$ plays the part of $h = q - q^{-1} = 2\sinh\lambda$ (Jones 1987, \cite{jones1987}). Both $w$ and $d$ are class functions on $B_n$. They do not change under conjugation, and they do not change when a cancelling pair $\sigma_i\sigma_i^{-1}$ is inserted, so $\mathfrak{E}_{\mathrm{cross}}$ depends only on the braid, not on the word chosen to write it.

**Relation to the crossing sum.** For every word, $d(\beta) \le p + m$ by the Morton–Franks–Williams inequality (Morton 1986, \cite{morton1986}; Franks–Williams 1987, \cite{franks1987}). Equality holds when the word is homogeneous, meaning each generator $\sigma_i$ occurs with one sign only (Cromwell 1989, \cite{cromwell1989}). The inequality, and the equality for words in the $\sigma_i$ alone, are proved in Lean for any Markov trace on a Hecke-type braid tower (`QOU.StandardModel.MFWBraidedTraceDegree`); the equality for homogeneous words with both signs is cited from Cromwell and also proved in Lean for any Markov trace, with each negative column contributing $(-1)^{c-1}(\alpha-\beta)$ (`QOU.StandardModel.MFWHomogeneousColumns`, `homogeneous_top` and `homogeneous_sharp`). On a homogeneous word the definition is therefore the sum over crossings

$$
  \mathfrak{E}_{\mathrm{cross}}(\mathfrak{H})
  =
  \sum_{\text{crossings in } \beta}
  \begin{cases}
    q   & \text{positive crossing } (L_+), \\
    -q^{-1} & \text{negative crossing } (L_-),
  \end{cases}
$$

because $p\,q - m\,q^{-1} = (p - m)\cosh\lambda + (p + m)\sinh\lambda$. Every word the paper uses for a particle is homogeneous: the two-strand ladder $\sigma_0^{\pm 2g}$, the three-strand words $\sigma_0\sigma_1\sigma_0$ and $\sigma_0^{-1}\sigma_1^{-1}\sigma_0^{-1}$, and the Borromean core $(\sigma_0\sigma_1^{-1})^3$. On these words the two forms agree. For these words the equality $d = p + m$ is proved in Lean rather than cited: `QOU.StandardModel.CrossingEnergyTraceDegree` covers these words, and `QOU.StandardModel.TwoStrandLadderTraceDegree` covers $\sigma_0^m$ for every $m \ge 1$. On a non-homogeneous word the crossing sum is not a function of the braid: each inserted cancelling pair raises it by $h$, and the definition above discards that dependence.

The sign convention follows the Skein relation

$$
  q\,L_+ - q^{-1} L_-
  = (q^{1/2} - q^{-1/2})\,L_0.
$$

The crossing energy is an un-traced Skein writhe functional in dimensionless :refterm[aether]{#aether} units, distinct from the traced [categorical Hamiltonian](#def:categorical-hamiltonian). On the trivial $n$-strand braid $\mathfrak{E}_{\mathrm{cross}} = 0$, whereas the traced rest Hamiltonian is nonzero. A positive $\mathfrak{E}_{\mathrm{cross}}$ indicates that positive-crossing repulsion dominates; a negative value indicates that negative-crossing pairing dominates.

**Archimedean specialisation.** What follows sits on the archimedean side of the algebraic→archimedean wall. It invokes real- or complex-analytic constructs—real-valued physical observables, real-analytic bounds, transcendental constants, or numerical evaluation at the aether parameter $q_0$. The generic categorical/$q$-deformation identities it relies upon remain valid over an abstract coefficient ring; only their archimedean realisation is specialised here.
