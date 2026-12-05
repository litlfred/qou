# Schur-Weyl link, part 1: the exponent identity is proved; the representation-theoretic link is not (issue #12176)

Stated before the proof was attempted: the target of lead 1 is "the Hecke Jucys-Murphy central element acts on shape lam as the U_q(su4) Casimir". It splits into (i) an integer identity between the gl_N Casimir exponent and the content sum, and (ii) the identification of the Hecke central element with the quantum Casimir through Schur-Weyl duality. No measured value enters either.

## (i) Proved
`QOU/Nuclear/UqSU4CasimirContentIdentity.lean` (lean-direct, `-DautoImplicit=false -s 65536`, exit 0, no sorry, Mathlib-only imports): for any N and any list of row lengths, `sum_i lam_i (lam_i + N - 1 - 2 i) = N * |lam| + 2 * content(lam)` (`glCasimir_eq`), hence for same-size shapes the Casimir difference is twice the content difference (`glCasimir_diff`). This is the integer identity under `casimir4x_eq_content` (N = 4), now proved for every N and every shape, not only four rows.

## (ii) Not proved
That the central element sum of Jucys-Murphy elements of the Hecke algebra acts, through the Drinfeld-Jimbo quantum group on V^(tensor A), by the quantum Casimir, and that its eigenvalue on shape lam is the sum of [c(b)]_q with that Casimir's q-deformed exponent. I believe this is a standard statement of quantum Schur-Weyl duality (Jimbo; Drinfeld; Dipper-James; Reshetikhin-Turaev), but I did not read those sources here (arXiv and publishers are blocked in this container), so I do not claim it as held literature. Proving it from scratch needs the quantum-group structure on V^(tensor A) and the R-matrix, which Mathlib does not have; it is a substantial development, not a one-session proof. `UqSU4CasimirOfYoungShape` therefore stays class-only, with no instance.

Also note: the q-deformed Casimir eigenvalue is not a sum of [c(b)]_q; it is built from q-numbers of the row lengths. What the Hecke element gives is the content sum [c(b)]_q, so even granting (ii) the class field `casimir_diff_eq_two_jm` is a hypothesis about a specific normalisation and may need restating. Scope: this does not change any binding number.

## Next
Either (a) fetch and read the duality theorem and cite it with a page, then record it as a class with a named source, or (b) build the quantum-group side in Lean. (a) is cheap and needs the sources on hand; I recommend it.
