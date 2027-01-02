We reframe the black hole information paradox as a question of arithmetic rather than gravity. The incompleteness--horizon identification provides the bridge.

**The horizon as syntax boundary.**
We treat the horizon as a syntax boundary. Behind it lie sections that exist as well-defined semantic elements of the full algebra $\Gamma(\mathcal{S}, A_0)$. However, no finite braid computation from outside can derive them. They are syntactically unprovable. This instantiates the categorical reading of Gödel: existence without provability characterises the boundary. The Bekenstein–Hawking entropy counts only the degree-$1$ witnesses that leak across, not the hidden degree-$0$ truth.

**The paradox.**
A black hole interior is a region where $A_0 = 0$. The degree-$0$ sections describing particle identities, crossing structures, and fibre values inside the horizon exist in $\Gamma(\mathcal{S}, A_0)$. But they do not belong to $\Gamma_{\mathrm{fin}}(\mathcal{S}, A_0)$: no finite braid computation from outside the horizon produces them.

This mirrors a Gödel sentence, which is true in the model but unprovable from the accessible axioms.

We map the three standard positions on the information paradox to positions on incompleteness:

| Position | Information paradox | Incompleteness analog |
|----------|-------------------|---------------------|
| Information is destroyed | Sections in the interior have no algebraic meaning | Gödel sentences are neither true nor false (rejected by standard model theory) |
| Information is preserved but inaccessible | Sections exist but cannot be computed from outside | Gödel sentences are true but unprovable (the standard reading) |
| Information escapes via Hawking radiation | Degree $\geq 1$ data gradually reconstructs degree-$0$ truth | Partial witnesses accumulate toward a proof that never terminates |

We adopt the second position. Three physics references bear on this choice. Harlow and Hayden argue that extracting the relevant information from the radiation takes time exponential in the entropy of the black hole \cite[§3.4]{arxiv-1301.4504v4}, a computational form of "preserved but inaccessible". Susskind and Thorlacius show by a gedanken experiment that an observer who samples the Hawking radiation and then crosses the horizon cannot discover the duplicated information inside the black hole before reaching the singularity \cite{susskind-thorlacius1993}, so no single observer sees the information both preserved and accessible. Lowe, Polchinski and Susskind argue that the standard argument for information loss assumes the effective theory outside the horizon is a local quantum field theory, and give evidence from string theory that this locality fails across the horizon \cite{arxiv-hep-th-9506138v1}; the second position therefore carries a cost in locality. The algebra $A$ is well-defined everywhere, including behind the horizon, but no finite sequence of Planck steps from the outside can reach it.

**The Bekenstein--Hawking entropy as a Gödel count.**
The Bekenstein--Hawking entropy $S = A / (4\ell_P^2)$ counts the dimension of $\Gamma(\mathcal{H}, A_1/A_0)$, the independent degree-$1$ sections on the horizon surface. These are the verifiable partial evidence, thermal leakage, and NP witnesses accessible from the outside.

The degree-$0$ sections behind the horizon remain uncounted by the Bekenstein--Hawking entropy. The entropy counts proof fragments, not theorems.

$$
  S_{\mathrm{BH}}
  \;=\;
  \dim \Gamma(\mathcal{H},\, A_1/A_0)
  \;=\;
  \text{number of witnessable facts}
  \;\neq\;
  \dim \Gamma(\mathcal{H},\, A_0)
  \;=\; 0.
$$

The entropy scales with area because the degree-$1$ space is rich. The degree-$0$ space is empty because no complete truths cross the boundary. This asymmetry characterises any formal system powerful enough to encode self-referential computation.

**:refterm[Aeon]{#aeon} boundaries as Gödel boundaries.**
This identification extends to cosmological horizons. An :refterm[aeon boundary]{#aeon-boundary} is a locus where $A_0 = 0$. Degree-$0$ sections vanish, and the :refterm[observable subcategory]{#meqou-geometry-and-mass:observable-subcategory} $\mathrm{Bun}^{\circ}$ terminates. The :refterm[Big Bang state]{#meqou-geometry-and-mass:big-bang-state} is one such boundary: the universe begins with no degree-$0$ data and accumulates it through Planck-step computation.

Each aeon acts as a consistent theory: a connected component of $\mathrm{Bun}^{\circ}$ where degree-$0$ sections are non-trivial and the :refterm[Frobenius pairing]{#meqou-foundations:frobenius-pairing} is non-degenerate. The aeon boundary is the expressive limit where Gödelian sentences reside. Crossing an aeon boundary transitions to a stronger theory. The degree $\geq 1$ data from the dying aeon seeds the axioms of the next.

The universe iterates past its own incompleteness rather than resolving it. Each aeon is a consistent fragment bounded by the limit of finite derivation.
