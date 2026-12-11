*There is a single evaluation of the binding energy $B(Z,N)$ that does not branch on $A$, whose dominant contribution changes character exactly at the boundaries of the pair-graph regimes $r(A)$ of [Pair-graph regimes of $A$](#prop:pair-graph-regime-trichotomy): regime I ($A=2$), regime II ($A\in\{3,4\}$) and regime III ($A\ge5$). The piecewise evaluation*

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

*is then a description of that change, not a definition of $B$.*

What is proved is only where the boundaries fall: by [Pair-graph regimes of $A$](#prop:pair-graph-regime-trichotomy), $2\bigl(\binom A2-(3A-6)\bigr)=(A-3)(A-4)$, so the cut-offs $2\mid3$ and $4\mid5$ depend on $A$ alone. That criterion was identified after the cut-offs had been selected against the measured binding energies. No result derives which evaluation belongs to which regime, and no $A$-uniform evaluation with this property has been established.

The earlier description of the regimes as "non-additive", because the Schur–Weyl and Bethe–Weizsäcker evaluations would count overlapping Wedderburn content, is not a well-posed statement: $B_{\mathrm{BW}+\chi}$ is a polynomial in $A$ and $Z$ with $q$-integer coefficients, not a sum over Wedderburn blocks, so there is no common index set on which an overlap could be shown or refuted.

The piecewise description is proved for arbitrary evaluations: given any three functions $B_{\mathrm{SW}}$, $B_{\mathrm{BW}+\chi}$ and $B_{\mathrm{BW}+\mathrm{shell}}$, the dispatch on $A = Z + N$ returns the first on regime I, the second on regime II and the third on regime III, and the regime-II condition $3 \le A \le 4$ is exactly the vanishing of $(A-3)(A-4)$. No binding energy enters it.

The conjecture itself is stated precisely but not proved. An $A$-uniform evaluation is a sum $B = c_0 + c_1 + c_2$ of three contributions, each drawn from a fixed class of admissible evaluations that do not branch on $A$; its dominant contribution at $(Z,N)$ is the one of strictly largest absolute value. The conjecture asks for such a sum whose dominant index is the regime of $A$ for every $A \ge 2$. Dominance picks out at most one index, since two contributions cannot each be strictly larger than the other, and the regime index changes between $A$ and $A+1$ exactly at $A = 2$ and $A = 4$; so in such a sum the dominant term changes character exactly at the pair-graph boundaries. The admissible class cannot be left out. If every function were admissible, any binding would have such a decomposition: put $B + 2t$ on the regime's index and $-t$ on the other two, with $t = \lvert B\rvert + 1$; the three sum to $B$, and the first has absolute value at least $\lvert B\rvert + 2 > t$. So all of the content lies in the uniformity of the contributions, which is why the conjecture is stated relative to the class of evaluations built uniformly from the Hecke data.

How the selected evaluations compare with the measured binding energies is in [the measured comparison](#rem:mass-formula-regime-switching-measured-comparison).

**Archimedean specialisation.** What follows sits on the archimedean side of the algebraic→archimedean wall. It invokes real-analytic constructs. Any generic categorical identities remain valid over an abstract coefficient ring.
