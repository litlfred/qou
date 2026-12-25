For a single simple $V_j$, Clebsch--Gordan gives $V_j \otimes V_j = \bigoplus_{k=0}^{2j} V_k$, and
$V_k$ lies in $\mathrm{Sym}^2 V_j$ exactly when $2j - k$ is even. So the singlet $k = 0$ lies in
$\mathrm{Sym}^2 V_j$ exactly when $2j$ is even, that is, when $\dim V_j$ is odd
(`Sym2GateParity.gate_fails_iff_odd_dim`). Self-duality alone does not decide the gate: the
symplectic fundamental passes and the orthogonal adjoint fails
(`self_duality_does_not_decide_gate`).

For an object, `Sym2GateMultiplicity.sym2SingletCount_eq_zero_iff` shows the count above vanishes
iff every $m_j$ with $2j$ even is $0$ and every $m_j$ with $2j$ odd is at most $1$. Then
`even_dimOfMult_of_gate` gives even dimension and `dimOfMult_ne_three_of_gate` excludes $3$. The
Clebsch--Gordan rule and the Frobenius--Schur types are cited inputs, encoded in the index model
`sym2Indices`; the counting is proved.
