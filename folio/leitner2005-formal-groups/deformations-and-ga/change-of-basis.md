The fact that this is a basis is contained in the following (c.f. \cite{dieudonne1973} II.2).

**Proposition 5.1.3.** Let $G$ be a formal group over $k$ a commutative $\mathbb{F}_p$-algebra. Let $x_< = \{x_1 < \dots < x_n\}$ be the choice of an ordered coordinate system for $G$. Then the set $\{\delta^I_<\}$ forms a $k$-basis for $\mathrm{Dist}(G)$. Moreover, we obtain a change of basis between the additive basis $\delta_{x^I}$ and the multiplicative basis $\delta^I_<$ according to the following algorithm:

```text
Input: I a multi-index.
1: f := δ_{x^I}
2: while f ≠ 0 do
3:    J := LM(f)
4:    γ^<_{I,J} := LC(f) / I!_p
5:    f := f − γ^<_{I,J} δ^J_<
6: end while
Output: δ_I = Σ_J γ^<_{I,J} δ^J_<
```

Here $\mathrm{LM}(f)$ is the leading monomial of $f$ and $\mathrm{LC}(f)$ is the leading coefficient where we have imposed the graded lexicographic ordering on the $p$-adic expansion of the multi-indices $I$ arising from the condition $\delta_{x_i^{p^r}} < \delta_{x_i^{p^s}}$ if $r < s$ and $\delta_{x_i^{p^r}} < \delta_{x_j^{p^s}}$ if $i < j$, and where we define $\deg(\delta_{x_i^{p^r}}) := p^r$.

The thesis gives no proof beyond the citation and [Remark 5.1.4](#rem:change-of-basis-remarks).

> **Erratum E5.5 (settled).** In line 4 the leading coefficient is divided by $I!_p$, the $p$-factorial of the *input*. For the subtraction in line 5 to remove the leading term $\mathrm{LC}(f)\,\delta_{x^J}$ one must divide by the leading coefficient of $\delta^J_<$ in the additive basis, which is $J!_p$ (up to the Lucas congruence of the erratum to 5.1.1.4), the $p$-factorial of the *current* leading monomial. The two agree in the first pass ($J = I$) and differ afterwards. The line should read $\gamma^<_{I,J} := \mathrm{LC}(f)/J!_p$. **Settled 2026-11-29 (delegated by the author):** Line 4 is corrected to $\gamma^<_{I,J} := \mathrm{LC}(f)/J!_p$.
