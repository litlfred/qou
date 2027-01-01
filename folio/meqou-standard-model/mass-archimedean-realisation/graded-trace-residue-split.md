*Let $J^0 = \mathbf{H}_n(q) \supseteq J^1 \supseteq \cdots \supseteq J^N = 0$ be a finite descending filtration of the Hecke algebra by submodules over the coefficient ring of $q$ (the confinement filtration), let $\sigma_\ell : J^\ell \to J^\ell / J^{\ell+1}$ be the symbol maps, and fix for each $\ell$ a linear lift $s_\ell$ with $\sigma_\ell \circ s_\ell = \mathrm{id}$. For $x \in J^0$ put $r_0 = x$ and $r_{\ell+1} = r_\ell - s_\ell(\sigma_\ell r_\ell)$. Then $r_\ell \in J^\ell$ for every $\ell$, and for every truncation depth $1 \le k \le N$ the Markov trace splits as*

$$
  \mathrm{tr}_M(T_w, q)
  \;=\;
  \mathrm{tr}_{\mathrm{gr}}^{(k)}(T_w, q)
  \;+\;
  \mathrm{Res}^{(k)}(T_w, q),
  \qquad
  \mathrm{tr}_{\mathrm{gr}}^{(k)} = \sum_{\ell < k} \mathrm{tr}_M\bigl(s_\ell(\sigma_\ell r_\ell)\bigr),
  \quad
  \mathrm{Res}^{(k)} = \mathrm{tr}_M(r_k),
$$

*with $x = T_w$ and $r_k \in J^k$. Once the lifts are fixed, this split is unique, and it holds for generic $q$. The graded trace evaluates on the associated graded algebra, transported back by the lifts; for $k = 1$ it is the leading-order term. The residue is the trace of the part of $T_w$ lying in the deeper stratum $J^k$.*

A different choice of lifts moves a term from the graded part to the residue and leaves the total unchanged, so the split is canonical only relative to the chosen lifts, for example reduced permutation elements $T_w$ of minimal filtration degree. Specialising to $q = q_0$ gives the split at the aether deformation parameter.

**Reading.** The residue is expected to coincide with the residue sum $\mathrm{Res}_{\mathrm{GB}}$ that tallies the rewriting defects from higher filtration strata via the Habiro expansion; that identification is not part of the proposition. Under it, the split mirrors Strutinsky's macroscopic-plus-shell decomposition, with the graded trace as the smooth, macroscopic liquid-drop baseline and the residue as the oscillating shell corrections.
