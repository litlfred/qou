This remark collects the steps that lead from a braid word $\beta \in B_n$ to its [mass](#meqou-geometry-and-mass:def:mass-identity). Each step is a result proved elsewhere in the paper.

$$
  \beta
  \;\xrightarrow{\;\rho_\lambda\;}
  \prod_i \rho_\lambda(\sigma_i)
  \;\xrightarrow{\;\mathrm{tr}_M\;}
  \mathrm{tr}_M(\beta)
  \;\longrightarrow\;
  \mathfrak{m}([\beta])
$$

**Step 1: crossings as matrices.** The irreducible representation $\rho_\lambda$ of the Hecke algebra has a basis $v_T$ indexed by the standard Young tableaux $T$ of shape $\lambda$. In this basis a crossing $\sigma_i$ acts by the [Hoefsmit seminormal form](#meqou-foundations:prop:hoefsmit-seminormal-form). Write $(T)_i$ for the tableau $T$ with $i$ and $i+1$ exchanged, and $\rho$ for the axial distance between them. The matrix entries can be read as scattering amplitudes from the state $T$ to the state $T'$:

$$
  \langle T' \mid \sigma_i \mid T \rangle
  = \begin{cases}
    a_\rho & T' = T \quad\text{(forward scattering)} \\
    b_\rho & T' = (T)_i \quad\text{(exchange scattering)} \\
    0 & \text{otherwise}
  \end{cases}
  \qquad
  a_\rho = \frac{q - q^{-1}}{1 - q^{-2\rho}},
  \quad
  b_\rho^2 = a_\rho a_{-\rho} + 1 .
$$

Each row has at most two nonzero entries. This is what makes the product over a long braid word practical to compute.

**Step 2: the trace.** The Markov trace adds the characters $\chi_\lambda(\beta) = \mathrm{Tr}(\rho_\lambda(\beta))$ of all blocks, each with its own weight ([Wedderburn trace identity](#meqou-foundations:prop:hecke-wedderburn-trace-normalisation)):

$$
  \mathrm{tr}_M(\beta) = \sum_{\lambda\,\vdash\,n} y_\lambda\, \chi_\lambda(\beta),
  \qquad
  y_\lambda = \frac{s_\lambda(q, q^{-1})}{[2]_q^{\,n}},
$$

where $s_\lambda$ is the Schur polynomial. The number of strands at which the braid is read does not matter: a strand without crossings leaves the normalised trace unchanged ([level independence](#prop:transfer-matrix-level-independence)).

**Step 3: the mass.** A stabilisation of the braid multiplies the trace by a fixed unit. A power of $q$ and a power of $[2]_q$ cancel these units. For a knot $K$ that is the closure of $\beta$, with $e$ the exponent sum of $\beta$, the result is

$$
  \mathfrak{m}([\beta]) = q^{-2e}\,[2]_q^{\,n-1}\,\mathrm{tr}_M(\beta) = J_K(q),
$$

the Jones polynomial of $K$ at $t = q^{-2}$ ([Jones--Markov trace](#meqou-foundations:thm:jones-markov-trace)). The mass is an element of the ground ring, and it is [never zero](#meqou-geometry-and-mass:prop:braid-trace-never-zero). No geometric factor enters: neither the hyperbolic volume nor the Chern--Simons invariant of the knot complement is part of the mass.
