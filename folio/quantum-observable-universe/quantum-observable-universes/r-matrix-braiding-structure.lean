import BraidKnotOctonion.QuantumSl2CompletionEmbedding

/-!
# The Yang–Baxter equation and the braid operator from the R-matrix of `U_q(su(2))`

LaTeX label: `prop:r-matrix-braiding-structure`

The four parts of the theorem are the four parts of the proposition. `Hat1`, `Hat2`, `Hat3` are the
completions over weight algebras (`WtAlg`), `universalR` is the universal R-matrix, `rCheckWt` is
`Ř = P R`, and `heckeR` is `s Ř` on the tensor square of the fundamental module.

-- Ref: [kassel1995] Kassel, "Quantum Groups", §VIII.2, Ch. XVII
-- Ref: [drinfeld1985] V. Drinfeld, Hopf algebras and the quantum Yang–Baxter equation
-- Ref: [jimbo1986] M. Jimbo, A q-analogue of U(gl(N+1)), Hecke algebra, and the Yang–Baxter equation
-/

namespace QOU.QuantumObservableUniverses

/-- **The R-matrix braiding of `U_q(su(2))`**: embeddings in the completions, quasitriangularity
and the Yang–Baxter equation, the braid representations, and the two Hecke channels. -/
alias r_matrix_braiding_structure := QOU.Mass.QuantumSl2.Alg.uq_rMatrix_braiding_structure

end QOU.QuantumObservableUniverses
