# Is the q-Askey / 6j work connected to the spectral-duality / Laplacian work? (2026-12-17)

Owner question, relayed by the coordinator on 2026-12-17: is the q-Askey / 6j work connected to the
corpus's existing spectral-duality / Laplacian work? Bean `qou-q6j3` item 5 (epic `qou-q6ji`).

**Answer.** In the Lean, no: no module imports both threads, and the one content block that names
both does so in two separate table rows. In the mathematics, yes, at four places. One is exact and
needs only a bridge lemma. One is exact on paper and needs a block extraction that the corpus does
not have. Two are analogies today.

This is an audit. It runs no probe and adds no Lean. Every claim below carries one of four marks:
**proved** (a named Lean theorem on main), **exact** (follows by inspection of two named Lean
definitions, lemma not written), **cited** (in the literature, not in the corpus), **analogy**
(same shape, no statement).

## Literature first

From memory, not re-fetched; treat as pointers until someone checks them against the sources.

- Kirillov–Reshetikhin (1989): the q-6j symbols are q-Racah polynomials; orthogonality and the
  pentagon identity. Already cited in the corpus (`kirillov-reshetikhin1989`).
- Zhedanov (1991), *Hidden symmetry of Askey–Wilson polynomials*; Granovskii–Zhedanov (1993) on the
  Racah problem for `sl_q(2)`: the two intermediate Casimirs of a triple tensor product generate
  the Askey–Wilson algebra. Corpus key `zhedanov1991`.
- Terwilliger (2001), *Two linear transformations each tridiagonal with respect to an eigenbasis
  of the other*: Leonard pairs; the transition matrix is a q-Racah-type polynomial. Corpus key
  `terwilliger2001`.
- Crampé–Vinet–Zaimi (about 2021), on Temperley–Lieb and Askey–Wilson algebras as centralisers of
  `U_q(sl₂)`: the image of the Askey–Wilson algebra in `End(V^{⊗3})` is a quotient related to the
  Temperley–Lieb algebra. This is the statement that would join the two threads in general. Not in
  the corpus bibliography.
- Jimbo (1986), Ram (1997), Okounkov–Vershik (1996): quantum Schur–Weyl duality and Jucys–Murphy
  elements; already the literature section of
  [`2026-12-05-spectral-relations-across-duality.md`](2026-12-05-spectral-relations-across-duality.md).
- Bonzom–Livine, self-duality of the 6j symbol: cited only as a reference title in
  `MathlibExt/Electrical/StarTriangleDuality.lean` line 41.

## What was measured

Lean root `folio/quantum-observable-universe/lean/`. Read on main `93317963d0`.

| Thread | Files read | Base ring | Mentions the other thread? |
|---|---|---|---|
| A: spectral duality | `QOU/Nuclear/SpectralDualityTransfer.lean`, `TwoRowSpinDuality.lean`, `SpectralDualityTransferThree.lean`, `HeckeTemperleyLieb/SpectralProjector.lean`, `MathlibExt/Electrical/StarTriangleDuality.lean`, `WeightedK4Spectrum.lean` | `[CommRing R]`, `q : Rˣ` (the two `Electrical` files and `SpectralProjector`: `[Field]`) | No 6j, Racah, Askey, Leonard, tridiagonal, recoupling or associator. One Jones–Wenzl mention in the 12-05 audit, as the route needed for general `n`. |
| B: q-Askey / 6j | `QOU/MassTheory/RacahSchultenGordon*.lean`, `QTetrahedronAlgebraBridge.lean`, `MathlibExt/QuantumSixJ/*.lean` | `[CommRing R]`, `q : Rˣ` or `δ : R` | No Jucys–Murphy, Casimir transfer or star–triangle. |

Imports: thread A's importers are `SpectralDualityTransferThree`, `TwoRowContentSum`,
`JimboEveryN`; thread B's are the `Racah*` files. Only the aggregate `QOU.lean` imports both.

The one substantive co-mention is the content block
`braids-and-knots/braid-operation-dispersion-table-data.md`: the row "crossing across channels"
names the Leonard pair and the q-Racah recurrence, and the row "vertex-operator pivot" names the
Jucys–Murphy contents and the Kron reduction. The table puts them side by side and does not relate
them. About fifteen other documents mention a term from each thread in unrelated paragraphs.

## The four connections

### 1. One fusion step: the same three-term equation in both threads. Exact.

- Thread A, `SpectralDualityTransfer.IsStationaryHarmonic l w`:
  `l * w 0 = w 1 ∧ ∀ m, l * w (m + 1) = w (m + 2) + w m`, with `harmonic_eq_chebU` (uniqueness) and
  `qnum_isStationaryHarmonic` (the quantum dimensions `[m + 1]` solve it at `l = [2]`). **Proved.**
- Thread B, `QTetrahedronAlgebraBridge.IsEigencolumn a b c θ v`:
  `a 0 * v 1 + b 0 * v 0 = θ * v 0 ∧ ∀ n, a (n+1) * v (n+2) + b (n+1) * v (n+1) + c (n+1) * v n
  = θ * v (n+1)`, with `eigencolumn_eq_overlap` (uniqueness). **Proved.**
- With `a = 1`, `b = 0`, `c = 1`, `θ = l` the second is the first, so `harmonic_eq_chebU` is the
  constant-coefficient case of `eigencolumn_eq_overlap`. **Exact**; the lemma is not written
  because no file imports both.
- In the new library the solution is `MathlibExt.QuantumSixJ.qInt δ (n + 1)`, by `qInt_add_two`,
  and it is Mathlib's `Polynomial.Chebyshev.S` (`qInt_succ_eq_aeval_chebyshevS`). **Proved.**

Reading: the tridiagonal operator here is the adjacency operator of the fusion graph (a half-line),
and `[2] − adjacency` is its graph Laplacian. This is the `[k]_q` tower of
`docs/coordination/q-laplacian-unifying-perspective.md`. It is the Chebyshev corner of the Askey
scheme, not the q-Racah level.

Carrier note for the vacuum-stratum worker's map: `SpectralDualityTransfer.chebU` (`U₀ = 1`,
`U₁ = l`) is a further copy of `uₙ(δ)`, shifted by one against `qInt` and against
`T2VacuumAetherHypothesisStrata.chebU` (`u₀ = 0`). Two different functions share the name `chebU`.

### 2. The 6j matrix on the (2,1) hook as a transition matrix of thread A's operators. Exact on paper; one half proved, the join is not in Lean.

- **Proved** (thread B, #15415): on the hook module, `hookF` is the change of basis between the
  eigenvectors of `e₁` and those of `e₂` (`sum_hookF_smul_hookBasis₁`, `…₂`), with
  `sum_hookF_mul_hookF` as orthogonality; and it is the Kauffman–Lins 6j symbol
  (`sixJ_hook_eq_hookF`, #15423).
- **Proved** (thread A): the Jucys–Murphy sum of a two-row block is a function of the Casimir
  eigenvalue (`jm_spectral`, `jm_casimir_operator`), for every `n` per the 12-05 addendum.
- **Not in the corpus**: thread A has no 2×2 statement on the (2,1) block. The `n = 3` file works
  on 8×8 matrices and proves only that the reflection sum has the value `q − q⁻¹` there
  (`Slit_quad`). So "the 6j matrix is the transition matrix of `SpectralDualityTransfer` on the
  hook" cannot be stated against existing declarations.
- What the join would say: under the Jimbo data, `e₁` and `e₂` are affine functions of the two
  intermediate Casimirs `C₁₂` and `C₂₃`; each is diagonal in one basis; `hookF` goes between the
  bases. That makes `(e₁, e₂)` on the hook the smallest Leonard pair (diameter 1), and the 6j
  symbol its transition matrix. **Cited** in general (Zhedanov; Terwilliger; Crampé–Vinet–Zaimi).

One correction to the question as posed. The 6j matrix does not go *across* the Hecke ↔ `U_q`
duality. It goes between two coupling orders on the same side. The duality supplies the dictionary
that lets either side name the two operators: Jucys–Murphy elements of two different chains
`H₂ ⊂ H₃` on the Hecke side, intermediate Casimirs on the `U_q` side.

### 3. The q-Racah recursion as a Laplacian on the fusion graph. Analogy.

- **Proved** (thread B): `QSchultenGordon` is a three-term recursion in the channel label `j`,
  `coefUp · v (j+1) + midP · v j + coefDn · v (j−1) = 0`, with `racahCol_eq_overlap` identifying
  the Racah column with the orthogonal polynomials of that tridiagonal operator at `θ = 0`.
- Any tridiagonal operator with a nowhere-zero kernel vector becomes a weighted path-graph
  Laplacian after rescaling by that vector. So "it is a Laplacian" is true for a trivial reason
  and carries no information as it stands. **Analogy.**
- A statement with content would be: in a named normalisation (for instance the unitary one),
  `midP = −(coefUp + coefDn)` up to the Casimir eigenvalue, so the operator is the intermediate
  Casimir written as a Laplacian plus a potential. This has not been tested. It is a polynomial
  identity in q-integers and can be checked exactly; it should be preregistered before it is run.
  **Tested 2026-12-31, negative in the Racah-sum gauge:** with `W(j) = [2j][2j+1][2j+2]`, the row sum
  `coefUp + midP + coefDn` is not `W(j)` times a function of `j₄` alone (preregistered exact check,
  `computations/probes/sixj/sg_row_sum_register.md`; every one of 10311 pairs fails at δ = 3, 5, 7).
  The unitary gauge and the q-Racah polynomial gauge are not tested.
- `ChannelLeonardDuality` (thread B) is a conjecture class with no global instance beyond the
  Chebyshev case and `finite_d1_leonard_overlap_duality` (diameter 1). The bispectral statement
  for the 6j operator is therefore **cited**, not proved.

### 4. Star–triangle, Yang–Baxter, pentagon. Analogy, with one small exact point.

- Thread A's `StarTriangleDuality` is the Kennelly Δ–Y transform of resistor networks and a
  spanning-tree count on `K₄`, over a field. Thread B has no pentagon beyond level 4 over `ℚ`
  (`HeckeTemperleyLieb/SixJLevelFour.lean`). No statement links them. **Analogy.**
- In the literature the link runs through face models: 6j symbols as Boltzmann weights, the
  pentagon and orthogonality giving the face Yang–Baxter equation. **Cited** (Kirillov–
  Reshetikhin; Bonzom–Livine for the duality of the 6j symbol itself).
- The exact point: `rotated_is_inverse` in thread A uses the loop value `d = −A² − A⁻²`, and
  `sixJ_hook_eq_hookF` in thread B shows the Kauffman–Lins 6j symbols are the hook associator at
  loop value `−δ`. Both are the same Kauffman-bracket convention. **Proved** on each side.

## What would close each gap

| # | Gap | Size | Where |
|---|---|---|---|
| 1 | Lemma `IsStationaryHarmonic l w ↔ IsEigencolumn 1 0 1 l w`, and `SpectralDualityTransfer.chebU l m = qInt l (m + 1)` | small; one file importing both threads | QOU side |
| 2 | Extract the (2,1) block of `SpectralDualityTransferThree` as an `IsTLPair` on a rank-2 module and identify it with `hookE₁`, `hookE₂` | medium; needs the 8×8 operators restricted to an invariant submodule | QOU side |
| 3 | Preregister and run the exact check of `midP` against `coefUp + coefDn` in the unitary gauge | small probe; then a Lean identity if it holds | `computations/`, then QOU |
| 4 | General orthogonality and pentagon for `sixJNum / sixJDen` | large | `MathlibExt/QuantumSixJ`, bean `qou-q6j3` items 1–2 |

For the other workers. N-table worker: the "dispersion function" of the channel label is, in this
language, the eigenvalue of the diagonal member of the Leonard pair, which on the Hecke side is the
Jucys–Murphy value `q^{2·content}` and on the `U_q` side the Casimir value `cas m`; thread A's
`jm_spectral` is the proved relation between them. Vacuum-stratum worker: connection 1 lives over
`[CommRing R]` with `δ` alone (vacuum ring); connections 2 and 3 use a unit `q` (aether ring);
connection 4 as it stands uses a field.
