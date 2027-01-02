The [pair-graph regimes](#prop:pair-graph-regime-trichotomy) are regime I ($A = 2$), regime II ($A \in \{3,4\}$) and
regime III ($A \ge 5$). The comparison tables of this section use a different evaluation of the binding energy in
each of them:

$$
  B(Z, N)
  \;=\;
  \begin{cases}
    B_{\mathrm{SW}}(Z, N) + m_e\,\tau(C_{\dim_q}^{H_3})
      & \text{if } A = 2, \\[4pt]
    B_{\mathrm{BW}+\chi}(Z, N)
      & \text{if } 3 \leq A \leq 4, \\[4pt]
    B_{\mathrm{BW}}(Z, N) + B_{\mathrm{shell}}(A)
      & \text{if } A \geq 5
  \end{cases}
$$

**No single formula is found here.** One might ask for one evaluation that does not branch on $A$ and changes
its dominant term at the two boundaries. Such a formula exists for any three evaluations
$B_{\mathrm{I}}, B_{\mathrm{II}}, B_{\mathrm{III}}$. With $s_k = \min(1, A - k)$, taken to be $0$ for $A \le k$, it is

$$
  (1 - s_2)\,B_{\mathrm{I}} + (s_2 - s_4)\,B_{\mathrm{II}} + s_4\,B_{\mathrm{III}} .
$$

So its existence says nothing about the three evaluations.

What is proved is only where the boundaries fall: $2\bigl(\binom A2-(3A-6)\bigr)=(A-3)(A-4)$, so the
cut-offs $2\mid3$ and $4\mid5$ depend on $A$ alone. That criterion was identified after the cut-offs had been
selected. No result derives which evaluation belongs to which regime.

Calling the regimes "non-additive", on the grounds that the Schur–Weyl and Bethe–Weizsäcker evaluations would count overlapping Wedderburn content, is not a well-posed statement: $B_{\mathrm{BW}+\chi}$ is a polynomial in $A$ and $Z$ with $q$-integer coefficients, not a sum over Wedderburn blocks, so there is no common index set on which an overlap could be shown or refuted.

**Comparison (selection against the measured target; not a prediction).** Table 2 lists, per isotope, the error of each evaluation against AME \cite{ame2020}. The column marked regime-selected is chosen per isotope by the smaller AME deviation. This is post-hoc selection against the target (one discrete choice per branch) and therefore constitutes fitting. The statement that the selected regime agrees with AME to within $5\%$ for $A\le4$ uses a tolerance sized to its own largest miss ($^4$He, $-4.07\%$). The chirality factors in $B_{\mathrm{BW}+\chi}$ are assigned per isotope by hand. The readings "the Schur–Weyl evaluation applies to the light satellite topology of the deuteron" and "collective Wedderburn states dominate for the Borromean topologies at $A\ge3$" are physical glosses without a definition of "dominate".
