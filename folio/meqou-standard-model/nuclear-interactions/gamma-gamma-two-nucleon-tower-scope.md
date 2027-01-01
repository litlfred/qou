[Proposition](#prop:gamma-gamma-two-nucleon-tower-vertex) separates what multi-strand :refterm[photon]{#photon} algebra determines unconditionally along the $H_{12} \to H_6 \to H_3$ tower from what remains structurally underdetermined.

**Order-zero obstruction to rigid strand-climbing shifts**

When $k$ successive chiral vertices $V_{p_j} = \sigma_{p_j}\sigma_{p_j+1}^{-1}$ are placed at rigidly shifted strand offsets $p_j = s j$ and projected down the tower by the [two-row Markov conditional expectation](#meqou-geometry-and-mass:prop:h3-markov-wenzl-weights) at $z = q^3/(q^2 + 1)$ \cite{jones1987,wenzl1988,hoefsmit1974}, only the stationary placement $s = 0$ accumulates a confined three-strand [Borromean core](#prop:borromean-two-photon-factorisation) $V_0^3$. By assertion (2) of [Proposition](#prop:gamma-gamma-two-nucleon-tower-vertex), the upward single-strand shift $s = +1$ collapses in the :refterm[braid group]{#meqou-foundations:braid-group} to the two-crossing word $\sigma_0\sigma_k^{-1}$. For the remaining non-zero shifts $s \in \{-1, +2, -2, +3\}$, closing the upper strands of three collisions down to $H_3$ already yields a negative standard-representation character in the symmetric-group limit $q = 1$:

$$
\left.\chi_{(2,1)}\!\bigl(E_{n \to 3}(W_3^{(-1)})\bigr)\right|_{q=1} \;=\; -\frac{1}{4},
\qquad
\left.\chi_{(2,1)}\!\bigl(E_{n \to 3}(W_3^{(s)})\bigr)\right|_{q=1} \;=\; -\frac{1}{16}
\quad (s \in \{+2, -2, +3\}),
$$

with numerator and denominator free of positive roots above $q = 1$. Failure of two-row Frobenius positivity on rigid non-zero shifts is therefore an order-zero permutation invariant rather than a $q$-deformation effect.

**Six-strand selection and scalar $H_{12} \to H_6 \to H_3$ descent**

On six strands ($V_0, V_1, V_2, V_3$), free reduction of chiral-vertex words of length at most $6$ yields $5460$ distinct words, of which $1906$ satisfy componentwise linking neutrality and $58$ satisfy two-row Frobenius positivity across $\lambda \in \{(6), (5,1), (4,2), (3,3)\}$ at every intermediate tower level $m \in \{3, 4, 5, 6\}$. At minimal crossing count ($6$ crossings), the unique survivors are the four single-triple Borromean cubes $V_0^3, V_1^3, V_2^3, V_3^3$; all remaining survivors up to six vertices are two-cube block products. At the symmetric-group specialisation $q = 1$, self-neutrality forces every closure cycle to have odd length, and two-row character positivity on six strands forces the closure permutation to be the identity (a pure braid).

Under the Ocneanu factorisation of assertion (4) in [Proposition](#prop:gamma-gamma-two-nucleon-tower-vertex), any disjoint upper Borromean core $V^3$ on strands $(3,4,5)$, $(6,7,8)$, or $(9,10,11)$ descends into the lower level as multiplication by the exact rational function

$$
\mathrm{tr}_{H_3}(V^3) \;=\; -\frac{q^{12} - 3q^{10} + 2q^8 - 4q^6 + 2q^4 - 3q^2 + 1}{q^4\,(q^2 + 1)^2} \;=\; 1 + O(h^2),
$$

which equals $1$ at $q = 1$. Appending disjoint pair-creation blocks at $H_6$ or $H_{12}$ and closing their strands down to $H_6$ or $H_3$ multiplies a lower-level operator only by powers of $1 + O(h^2)$ and therefore supplies no order-unity rescaling factor.

**Open structural boundaries**

Two pieces of the one- and two-nucleon tower construction remain open:

1. **Quark-parity flavour assignment.** Appending a three-letter tail $T = \ell_1\ell_2\ell_3$ drawn from the six-letter parity alphabet $\{\sigma_g, \sigma_g^{-1}, \tfrac{1}{2}(\sigma_g + \sigma_g^{-1})\}_{g \in \{0,1\}}$ together with a chiral factor $V$, a Borromean step, to $V_0^3 \in H_3$ admits $112$ of the $216$ candidate tails under two-row Frobenius positivity, including all $27$ parity triples on generator placement $(0,0,1)$. Because positivity holds uniformly across all $27$ parity choices on $(0,0,1)$, the photon-selection and Frobenius-positivity rules constrain generator placement without assigning $u$- versus $d$-quark labels to individual parity letters.
2. **Internucleon binding and decay-scale functional.** Joining two dressed three-strand nucleon blocks in $B_6 \subseteq H_{12}$ by a single chiral interface cube $V_2^3 = (\sigma_2\sigma_3^{-1})^3$ descends cleanly from $H_{12}$ to $H_6$ under assertion (4) whenever the upper pair-creation blocks factor on strands $6..11$, while the normalization of the $\beta$-decay transition functional and the coupled four-strand lepton-pair operator remain governed by the choice of trace and energy map rather than by additional neutral chiral-vertex factors. No empirical decay or binding target is used to filter or rank candidate tower words.
