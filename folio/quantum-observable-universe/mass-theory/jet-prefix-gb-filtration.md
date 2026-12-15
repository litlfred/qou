Let $J^0(q) \subseteq J^1(q) \subseteq \cdots \subseteq J^m(q) = H_n(R, q)$ be the [confinement filtration](#def:confinement-level) at generic $q$, an increasing chain of sums of whole Wedderburn blocks, and let $e_\lambda$, $\lambda \vdash n$, be the central primitive idempotents. For each level $j$ put

```tex
\[
  \varepsilon_j \;=\; \sum_{\lambda \vdash n,\; E(\lambda, q) = E_j(q)} e_\lambda ,
\]
```

the sum of the block idempotents at energy $E_j(q)$. It is a central idempotent, the $\varepsilon_j$ for different $j$ are orthogonal, and $J^j(q) = J^{j-1}(q) \oplus H_n(R, q)\,\varepsilon_j$, so $x \mapsto x\,\varepsilon_j$ identifies the graded piece $J^j(q)/J^{j-1}(q)$ with the block sum $H_n(R, q)\,\varepsilon_j$.

The **:defterm[jet-level prefix]{#jet-prefix-block-idempotent}** of an :refterm[atomic braid]{#atomic-braid} word $T_w \in H_n(R, q)$, $n = 3A$, at jet level $k \ge 3$ is the block-sum component

$$
  \beta_k \;:=\; T_w\,\varepsilon_{k-3} \;\in\; H_n(R, q)\,\varepsilon_{k-3},
$$

and its value is

$$
  a_k \;=\; \frac{\mathrm{tr}_M\bigl(T_w\,\varepsilon_{k-3}\bigr)}
       {\sum_{\lambda} w_\lambda\, m_\lambda},
  \qquad
  m_\lambda \;=\; \sum_{\mu \vdash 3} \bigl[\mathrm{Res}^{H_n}_{H_3} V_\lambda : V_\mu\bigr],
$$

where $\lambda$ runs over the blocks in $\varepsilon_{k-3}$, the weights $w_\lambda$ are those of the candidate Term 6 and are not fixed by this definition, and $m_\lambda$ counts the irreducible constituents of the restriction, with multiplicity. The numerator is the Markov trace restricted to the block sum.

**What the Lean covers.** `QOU.MassTheory.JetPrefixBlockIdempotent` proves, for pairwise orthogonal idempotents in any ring, that their sum $\varepsilon$ is idempotent (`sum_idempotent`), that $x \mapsto x\varepsilon$ is a projection (`mul_eps_idem`), and that the sums over disjoint level sets are orthogonal (`mul_eps_of_disjoint`).
