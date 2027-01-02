*This is a reading, not a theorem.* It concerns the brane-tower sum $\Phi_{\mathrm{mass}}^{\mathrm{trans}}(\beta) = \sum_i \Phi_q(z_i)$ of the brane-tower model, whose summands are [not elements of the $z$-Habiro ring](#prop:quantum-dilogarithm-not-z-habiro).

**Context.** For low :refterm[isotopes]{#isotope-word} $\{D, T, {}^3\mathrm{He}\}$, the per-generator volumes satisfy $z_i \in [0.85, 1.0]$, just below the first pole of $\Phi_q$ at $z = q_0 \approx 1.11$. Numerical evaluations $\Phi_q(0.989) \approx 6.7 \times 10^5$ and $\Phi_q(1) \approx 9 \times 10^5$ exceed the empirical binding scale by five orders of magnitude, causing the analytic :refterm[brane]{#meqou-annexes:brane} tower to dominate the mass formula.

One reads the physical truncation depth as a **canonical level-selection rule**

$$
  n_\star \;:\; \{\text{confined particles}\} \;\longrightarrow\; \mathbb{N}_{\geq 1},
  \qquad
  \mathfrak{H} \;\longmapsto\; n_\star(\mathfrak{H}),
$$

derivable from QOU aether data alone, such that the cyclotomic projection evaluated at $q = q_0$ and $z = z_i$ recovers the empirical brane-tower contribution to the binding $B(\mathfrak{H})$ uniformly across atoms. At generic $z$ the target "empirical brane-tower contribution" has no referent, and the criterion is agreement with measured data, so this is not a mathematical conjecture.

If such a rule existed, it would promote Yekutieli truncation to a structural cyclotomic projection at a canonical level and predict $n_\star$ structurally.

**The open component: $n_\star$**

The level-selection rule $n_\star$ is the open part of this reading. A correct $n_\star$ must be a structural invariant of $\mathfrak{H}$, reproduce the empirical $B(\mathfrak{H})$ across atoms, and be derivable without external calibration.

**Empirical observation.** A uniform-depth numerical evaluation sweeping $k \in \{1, 2, 3, 4, 5, 6, 8, 10\}$ across $\{D, T, {}^3\mathrm{He}\}$ shows:
1. The absolute formula overshoots at every uniform $k$.
2. The subtractive form has a sign-flip at $k = 2$.
3. ${}^3\mathrm{He}$ overshoots at every $k \geq 2$ in subtractive form.

**Falsifiability**

The reading is testable by computation:
1. Pick a candidate $n_\star$ rule.
2. Compute the projection at $q_0$ for each isotope.
3. Form the binding $B(\mathfrak{H})$.
4. Compare with the AME \cite{ame2020,ame2020tables} values $\{2.224566, 8.481798, 7.71806\}$ MeV.

A candidate rule closing all three to within $\sim 5\%$ without per-atom retuning constitutes the empirical signature.

**Probed families**

Six candidate families have been tested (scalar, operator-valued, multiplicity-refined, pair-knot product, pair-knot Markov-trace, regularisation sweep), and none closes.

**Structural finding: pair-knot operators are selected at closed shells**

Independently of these candidate forms, the LP dual active set distinguishes the pair-knot composites $\sigma_{pp}, \sigma_{nn}$ from per-generator operators exactly at magic configurations, exposing the operator-level signature of shell closure.

**Structural finding: $Z \leftrightarrow N$ isospin symmetry**

At the canonical Markov-trace operator-volume level, the two magic-shell sub-braids are isomorphic Hecke elements with equal Markov trace $\mathrm{tr}_M(\sigma_{pp}) = \mathrm{tr}_M(\sigma_{nn}) \approx 0.0622$, preserving $Z \leftrightarrow N$ isospin symmetry at this level.

**Structural conclusion**

No tested choice recovers the light-isotope binding uniformly; the ${}^3\mathrm{He}$ gap represents a structural deficit at $A=3$, not an operator-volume choice.
