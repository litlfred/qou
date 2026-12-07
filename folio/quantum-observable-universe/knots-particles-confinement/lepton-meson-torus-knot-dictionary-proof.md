The idea is that every entry of the table is either read off a braid word or added up from entries already read off. A lepton's label is the number of crossings in its word. A quark carries its lepton partner's label by definition. A meson's entry is the sum of its two quarks' labels. So the proof is a count of letters, a check of what each word closes to, and three additions.

**Step 1. The lepton labels.** The electron word $\sigma_0\sigma_1\sigma_0 \in B_3$ has $3$ letters, so $n = 3$. Its permutation is the product of the transpositions $(0\,1)(1\,2)(0\,1) = (0\,2)$, which fixes strand $1$; the closure has one component per cycle, so it has two components, and it is the Hopf link. In the two-strand tower the lepton at generation $k$ is $\sigma_1^{2k+1}$, with $2k + 1$ letters; its permutation is the transposition of the two strands raised to an odd power, a single cycle, so its closure is a knot, the torus knot $T(2, 2k+1)$. For $k = 2, 3$ this gives the muon and tau labels $5$ and $7$.

**Step 2. The quark labels.** A quark is an unknot strand carrying one crossing letter; its index is, by definition, the label of its lepton partner. So $u$ and $d$ carry $3$, $\mathfrak{c}$ and $s$ carry $5$, and $\mathfrak{t}$ and $\mathfrak{b}$ carry $7$. These are generation labels, not crossings on the quark strand.

**Step 3. The meson entries.** A :refterm[meson]{#categorical-meson} $q_1\bar q_2$ is entered under the sum of its constituents' labels:
$$
  \pi = \bar u d:\ 3 + 3 = 6, \qquad K = \bar u s:\ 3 + 5 = 8, \qquad \phi = s \bar s:\ 5 + 5 = 10 .
$$
The $\eta$ sits on the same row as the $\phi$, as an $\mathrm{SU}(3)_{\mathrm{f}}$-octet mixture of $u\bar u$, $d\bar d$ and $s\bar s$ rather than pure $s\bar s$. Each row's meson entry is the row's lepton label plus $3$, the first-generation label. $\square$

The label sums index the rows; they are not crossing counts of the meson's own braid word, which is the Hopf class $\sigma_0^{\pm 2} \in B_2$ with normal forms $\sigma_0^2 = \mathbf{1} + h\sigma_0$ and $\sigma_0^{-2} = (1 + h^2)\mathbf{1} - h\sigma_0$ in $H_2(q)$.

In Lean, Step 1 is `electron_label`, `torus_label` and `muon_tau_labels` in `QOU.ParticleInteractions`, computed from the words and their permutations; Step 3 is `meson_crossing_is_sum` and the row offset is `lepton_meson_crossing_match`.
