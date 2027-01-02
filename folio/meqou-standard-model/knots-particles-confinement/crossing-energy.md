Let $\mathfrak{H} = [K_1, \ldots, K_n]_p \oplus \mathcal{L}$ be a composite of knots linked by $\mathcal{L}$, with braid $\beta \in B_n$ representing the linking, and write $q = e^{\lambda}$ for the aether deformation parameter ([aether deformation parameter](#meqou-foundations:def:aether-parameter)). The **:defterm[crossing energy]{#crossing-energy}** of $\mathfrak{H}$ is

$$
  \mathfrak{E}_{\mathrm{cross}}(\mathfrak{H})
  = w(\beta)\,\cosh\lambda + d(\beta)\,\sinh\lambda,
$$

where $w(\beta) = p - m$ is the writhe of any word for $\beta$, with $p$ positive and $m$ negative crossings, and

$$
  d(\beta) = \max\deg_z P_{\hat\beta}(a, z) + n - 1
$$

is the trace degree. Here $P_{\hat\beta}$ is the HOMFLY-PT polynomial of the closure, the normalised Ocneanu trace on the Hecke algebra with $T_i^2 = z T_i + 1$, in which $z$ plays the part of $h = q - q^{-1} = 2\sinh\lambda$ (Jones 1987, \cite{jones1987}). Both $w$ and $d$ are class functions on $B_n$. They do not change under conjugation, and they do not change when a cancelling pair $\sigma_i\sigma_i^{-1}$ is inserted, so $\mathfrak{E}_{\mathrm{cross}}$ depends only on the braid, not on the word chosen to write it.

On a homogeneous word, one in which each generator $\sigma_i$ occurs with one sign only, $\mathfrak{E}_{\mathrm{cross}}$ is the sum over crossings of $q$ for each positive and $-q^{-1}$ for each negative crossing ([crossing sum and sign convention](#rem:crossing-energy-crossing-sum)).
