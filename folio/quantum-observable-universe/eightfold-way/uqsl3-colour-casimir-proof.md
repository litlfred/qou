Part 1 is proved from the relations alone in `UqSl3QuantumCasimir`. For each generator $g$, the
difference $Xg - c_g\,gX$ is written as an explicit two-sided combination $\sum L\,(\text{relator})\,R$ of
the defining relators, and every relator vanishes (`casX_E1`, `casX_E2`, `casX_F1`, `casX_F2`, `casX_K1`,
`casX_K2`, `casX_K1i`, `casX_K2i`). The multipliers were found by a Gröbner computation and are checked
in Lean by `simp`, with no division. Part 2 follows by moving $M$ past each generator
(`casC_comm_E1` through `casC_comm_K2i`). The first-node $\mathfrak{sl}_2$ Casimir
$(q - q^{-1})^2F_1E_1 + qK_1 + q^{-1}K_1^{-1}$ is checked the same way (`casimir1_comm_E1`,
`casimir1_comm_K1`).

For part 3, `UqSl3CasimirFundamental` checks that the unit-built generators on $W$ satisfy the relations
(`fundamental_rel`), evaluates $X$ to the diagonal element
$(1 + q^{-4} + q^{-6})e_{11} + (q^2 + q^{-2} + q^{-4})(e_{22} + e_{33})$ (`casX_fundamental`), checks that
$M$ is a companion (`fundM_companion`), and multiplies (`casC_fundamental`).
