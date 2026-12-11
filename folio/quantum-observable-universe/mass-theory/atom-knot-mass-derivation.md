*Let $\mathfrak{H}$ be a :refterm[confined particle]{#confined-particle} with canonical Hecke element $T_w$ in Gröbner–Shirshov normal form. Its categorical mass invariant is the exact finite sum:*

$$
 M(\mathfrak{H}) \;=\; \nu_{\mathrm{SDP}} \cdot \bigl[\,\mathrm{tr}_M(T_w) + \mathrm{tower}(T_w) + \mathrm{tr}_M(C_{\dim_q})\,\bigr].
$$

*After applying the :refterm[Archimedean realization functor]{#archimedean-realization-functor} at $q = q_0$, the physical binding energy is:*

$$
 B(\mathfrak{H}) \;=\; m_e \cdot M(\mathfrak{H}) \big|_{q = q_0}.
$$

*The derivation evaluates Yekutieli's multiplicative integral at finite slices. No result shows that the GB spectral sequence collapses at $E_2$: at $H_3$ the length-filtered sequence has $d_4 \neq 0$ and stabilises at $E_5$, so whether higher slices contribute is open (corrected 2026-12-04). The computation relies entirely on the pre-Archimedean data encoded in the GB-filtration jet-order certificate.*

The statement carries one condition the display above leaves implicit: that the certificate under discussion is one the pipeline actually emitted. A mass-derivation certificate is a tuple of numbers that records no provenance — a tuple with a negative $B_{\mathrm{pred}}$ is still a well-formed tuple. Stated for *every* certificate, the :refterm[mass identity]{#mass-identity} is false, so the identity is asserted only for pipeline-derived certificates, and that condition is taken as a hypothesis. Independently of that hypothesis, the Lean sibling treats the formula itself symbolically: for any multiplicity $\nu_{\mathrm{SDP}}$, any scale $m_e$ and any three trace terms in a commutative ring, $B = m_e M(\mathfrak{H})$ splits into the three contributions $\nu_{\mathrm{SDP}} m_e\,\mathrm{tr}_M(T_w)$, $\nu_{\mathrm{SDP}} m_e\,\mathrm{tower}(T_w)$ and $\nu_{\mathrm{SDP}} m_e\,\mathrm{tr}_M(C_{\dim_q})$, and scales linearly in $\nu_{\mathrm{SDP}}$. Any certificate whose prediction has the form $m_e M$ with $m_e, M \ge 0$ satisfies the non-negativity part of the identity. No evaluated or measured value enters these statements. The recorded predictions for ten atoms and their comparison with AME \cite{ame2020} are in [the measured comparison](#rem:atom-knot-mass-derivation-measured-comparison).

One hypothesis in the formal statement is free rather than load-bearing: the Yekutieli condition is the mere existence of a braid element, which the mass identity does not mention. A former $E_2$-collapse hypothesis, which reduced to $2 = 2$, was removed on 2026-12-04.
