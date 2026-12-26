One module tests several candidate sources for a three-dimensional flavour object against the requirement that it be of complex type, that is, not self-dual. Each test is a separate small statement. None of them produces the object.

**Hecke hooks.** With $[2]_q = q + q^{-1}$, $[3]_q = q^2 + 1 + q^{-2}$ and $[4]_q = [2]_q(q^2 + q^{-2})$, the ring identities $[2]_q \cdot [3]_q = [3]_q!$ and $[3]_q \cdot [4]_q [2]_q = [4]_q!$ hold, and at $q = 1$ the values are $[2]_q = 2$ and $[3]_q = 3$ (`h3_and_h4_hook_quantum_dimensions_cleared`). Read through the hook-length formula, the hook $(2,1)$ of $H_3(q)$ has $q$-dimension $[2]_q$, which is $2$ at $q = 1$, and the hook $(3,1)$ of $H_4(q)$ has $q$-dimension $[3]_q$.

**Symmetric-group characters.** For the permutation character $(3, 1, 0)$ of $S_3$ on classes of sizes $(1, 3, 2)$, $\sum \chi(g)^2 = 12 = 2|S_3|$. For the character $(3, 1, -1, 0, -1)$ of $S_4$ on classes of sizes $(1, 6, 3, 8, 6)$, $\sum \chi(g)^2 = 24 = |S_4|$ and $\sum \chi(g^2) = 24$ (`s3_perm_and_s4_hook31_self_dual_sym2_obstructions`). By the standard criteria these say that the permutation module of $S_3$ is reducible, and that the hook $(3,1)$ of $S_4$ is irreducible with Frobenius–Schur indicator $+1$, hence real. A real object fails the gate of [the symmetric-square proposition](#prop:sym2-gate-three-dim-object).

**$S_5$.** The list of degrees $1, 4, 5, 6, 5, 4, 1$ has squares summing to $120$ and does not contain $3$ (`s5_burnside_no_rank_three_irrep_and_bring_h1_split`). With that list as the degrees of the irreducible representations of $S_5$, the group has no three-dimensional irreducible representation.

**A $2 + 1$ split.** Over an ordered commutative ring with $q q^{-1} = 1$,

$$
  q^2\bigl([3]_q - ([2]_q + 1)\bigr) = (q - 1)^2 (q^2 + q + 1),
$$

so $[2]_q + 1 = [3]_q$ at $q = 1$, and $[2]_q + 1 < [3]_q$ when $q > 1$ (`approximate_two_plus_one_flavour_qdim_breaking`). A doublet plus a singlet therefore matches the $q$-dimension of a triple only at $q = 1$.

**Bar parity.** Any map from three flavours to a two-element set sends two of them to the same value, and any character $\varepsilon$ of $\mathbb{Z}^2$ with $\varepsilon^2 = 1$ is $1$ on $2\mathbb{Z} \times 2\mathbb{Z}$ (`z2_bar_parity_pigeonhole_and_even_sublattice_collapse`). On Laurent degree pairs $(d_{\max}, d_{\min})$, the bar involution acts by $(d_{\max}, d_{\min}) \mapsto (-d_{\min}, -d_{\max})$. Every $\mathbb{Z}$-linear functional that it negates is a multiple of $d_{\max} + d_{\min}$ (`laurent_bar_degree_involution_and_odd_rank_one_bound`). So Laurent degree supplies at most one charge-conjugation-odd grading, while [the Cartan proposition](#prop:flavour-cartan-third-grading) needs more than one.

> **Scope.** The character values of $S_3$ and $S_4$ and the degree list of $S_5$ are typed in from the standard tables, and the Lean checks only the arithmetic on them. The hook-length reading of the $q$-dimensions is cited. The Frobenius–Schur and irreducibility criteria used to read the sums are cited. An exact complex-type three-dimensional flavour object is the structure `FlavourRankThreeIrrepPremise`, and a second grading paired with bar degree is the structure `BarGradeFlavourCartanPremise`; neither has an instance. The module's section on a Demazure transient and a Breit–Wigner norm is not part of this remark. Nothing here constructs a three-dimensional flavour object, the object $W$ of [the flavoured universe](#def:flavoured-quantum-observable-universe) stays postulated, and nothing here selects $[2]_q + 1$ as the flavour carrier.
