# Block invariants and two-row spin duality (2026-12-04)

Bean `qou-brng`. Follow-up to PR #11474 (`QOU/Nuclear/ConfinementBlockDecomposition.lean`).
Requested by Carl (Dec 4, 6:29–6:33 PM ET): the blocks act like transfer matrices inside the
R-matrix; bring the blocks out so we can choose what we need for fast compute or for invariants
(trace, determinant, all of them), then use duality to link them through spectral relations.

Lean files (Mathlib only, any commutative ring, no `ℝ`, no measured value, no `sorry`; axioms
`propext`, `Classical.choice`, `Quot.sound`):

- `folio/quantum-observable-universe/lean/QOU/Nuclear/BlockSimilarityInvariants.lean`
- `folio/quantum-observable-universe/lean/QOU/Nuclear/TwoRowSpinDuality.lean`

## 1. Literature first

- **Block-diagonal determinant and characteristic polynomial.** Standard linear algebra
  (Bourbaki, *Algèbre* ch. III §8; Lang, *Algebra* XIII). Mathlib has the block-triangular forms
  (`Matrix.BlockTriangular.det`, `Matrix.BlockTriangular.charpoly`) and the block-diagonal matrix
  of a map that respects a direct sum (`LinearMap.toMatrix_directSum_collectedBasis_eq_blockDiagonal'`),
  but not the charpoly or det of `blockDiagonal'` with blocks of different sizes. We add those.
- **Central idempotents as polynomials in a separating central element.** Lagrange
  interpolation; Curtis–Reiner, *Methods of Representation Theory* I, §3 and §9 (central
  characters separate blocks).
- **Quantum Schur–Weyl duality.** M. Jimbo, *A q-analogue of U(gl(N+1)), Hecke algebra, and the
  Yang–Baxter equation*, Lett. Math. Phys. 11 (1986) 247–252. For `N = 2` and generic `q`:
  `V^{⊗n} ≅ ⊕_{k ≤ n/2} L(n−2k) ⊗ S^{(n−k,k)}`, and `H_n(q)` and `U_q(sl₂)` are each other's
  commutants. P. Martin, *Potts Models and Related Problems in Statistical Mechanics* (1991),
  for the Temperley–Lieb/two-row case.
- **`U_q(sl₂)` modules and the Casimir.** C. Kassel, *Quantum Groups*, GTM 155 (1995), ch. VI
  (the modules `V_{ε,n}`, the Casimir `C_q`, and its scalar on `V_{1,n}`); J. C. Jantzen,
  *Lectures on Quantum Groups* (1996), ch. 2.
- **Jucys–Murphy elements and contents.** A. Jucys (1974); G. Murphy, J. Algebra 152 (1992);
  A. Okounkov and A. Vershik, Selecta Math. 2 (1996) (the spectrum of the Gelfand–Tsetlin algebra
  is the content vectors); A. Ram, Proc. LMS 75 (1997) Thm 4.1 (q-version: `L_k` diagonal on the
  seminormal basis with eigenvalue `q^{2·content}`). In the repo: `QJucysMurphyEigen.lean`
  (Ram's theorem, over a field) and `cellContentCoshSum`.
- **The classical shadow of our spectral relation.** At `q = 1` the sum of all transpositions
  acts on `S^λ` by the content sum, and on `V^{⊗n}` it equals `j(j+1) + n(n−4)/4` on spin `j`
  (Schur–Weyl and the `sl₂` Casimir). Check: `n = 2`: content sums `1` and `−1`, spins `1` and `0`.
  Our identity is the `q`-version, written without division.

The literature already has every statement in §2–§4 for fields and generic `q`. What is new here
is the formal proof over a commutative ring, the cleared (division-free) form, and the wiring to
the confinement blocks of PR #11474.

## 2. Every similarity invariant factors over the blocks

Setting: `e : I → End_K M` a complete orthogonal family of idempotents, `f` commuting with each
`eᵢ`, `Mᵢ = range eᵢ`, `fᵢ = f|Mᵢ`. Blocks free of finite rank.

| Statement (human form) | Lean |
|---|---|
| `M = ⊕ᵢ Mᵢ` | `isInternal_range` |
| `f` is block diagonal in an adapted basis | `toMatrix_eq_blockDiagonal'` |
| `χ_f = ∏ᵢ χ_{fᵢ}`, so every coefficient of `χ_f` comes from the blocks | `charpoly_eq_prod`, `charpoly_coeff_eq` |
| `det f = ∏ᵢ det fᵢ` | `det_eq_prod` |
| `tr fᵏ = Σᵢ tr fᵢᵏ` for every `k` | `trace_pow_eq_sum` |
| `p(f) = 0 ⟺ p(fᵢ) = 0` for all `i` (annihilating ideal; minimal polynomial over a field) | `aeval_eq_zero_iff` |
| `f` is similar to `Πᵢ fᵢ` (so **every** similarity invariant is one of the tuple of blocks) | `conj_eq_pi` |
| a block of multiplicity `d` contributes `χ^d`, `det^d` | `charpoly_blockDiagonal'_const`, `det_blockDiagonal'_const` |
| `p(Σ zᵢeᵢ) = Σ p(zᵢ) eᵢ` | `aeval_sum_smul` |
| if the `zᵢ − zⱼ` are units, `eᵢ = (∏_{j≠i}(zᵢ−zⱼ))⁻¹ ∏_{j≠i}(Z − zⱼ)` | `interpolation_idempotent` |

The similarity statement is the strongest form of "all invariants": Jordan or rational canonical
form, elementary divisors, Fitting ideals and the characteristic polynomial of every polynomial
in `f` are all invariants of the tuple `(fᵢ)`.

## 3. The `U_q(sl₂)` side, concretely

`[k] = q^{k−1} + q^{k−3} + ⋯ + q^{1−k}` is a Laurent polynomial (`qnum`), and
`(q − q⁻¹)[k] = q^k − q^{−k}` (`qnum_clear`). On weight vectors `v₀, …, v_m`:
`K vᵢ = q^{m−2i} vᵢ`, `F vᵢ = [m−i] vᵢ₊₁`, `E vᵢ₊₁ = [i+1] vᵢ`.

- The span of `v₀, …, v_m` is stable (`supported_Eop`, `supported_Fop`, `supported_Kop`).
- `KE = q²EK`, `KF = q⁻²FK`, `KK⁻¹ = 1`, `(q − q⁻¹)(EF − FE) = K − K⁻¹` (`K_E`, `K_F`,
  `K_Kinv`, `commutator`).
- The cleared Casimir `(q−q⁻¹)²FE + qK + q⁻¹K⁻¹` acts on the module by the scalar
  `cas(m) = q^{m+1} + q^{−(m+1)}` (`casimir_eq_smul`).
- The `K`-character is `[m+1]` (`trace_K_eq_qnum`).

## 4. Duality and spectral relations

For the two-row diagram `λ = (a, b)`, `b ≤ a`, the Jucys–Murphy content sum is
`JM(a,b) = Σ_{cells} q^{2·content}` (first row contents `0..a−1`, second row `−1..b−2`).

**Spectral relation** (`jm_spectral`):
`(q² − 1)·JM(a,b) + 1 + q⁻² = q^{a+b−1} · cas(a − b)`,
and its bar image (`jmBar_spectral`):
`(q⁻² − 1)·JM̄(a,b) + 1 + q² = q^{−(a+b−1)} · cas(a − b)`.

So the Hecke central element and the `U_q(sl₂)` Casimir carry the same spectral information on
dual blocks: the Hecke block `(a, b)` sits opposite the spin `(a−b)/2` block. The relation is
affine with coefficients that depend only on `n = a + b`.

**Separation** (`cas_sub`, `cas_injective`, `jm_injective`): over a domain with `q` of infinite
order, `cas` is injective on `ℕ`, and the content sum tells apart all two-row shapes of a given
`n`. With `interpolation_idempotent`, every isotypic block of `V^{⊗n}` is a polynomial in the
one Casimir (or the one JM central sum).

**The decomposition itself is a named hypothesis**, `TwoRowJimboData q A n`: a complete
orthogonal family of isotypic idempotents in `A = End(V^{⊗n})`, with the JM element and the
Casimir acting on block `k` by `JM(n−k, k)` and `cas(n−2k)`. The Casimir field is what §3 proves
on each `L(n−2k)`; the JM field is Ram's theorem (in the repo over a field). What is assumed is
Jimbo's decomposition. From it:

- `jm_casimir_operator`: `(q²−1) J + (1+q⁻²) = q^{n−1} C` as operators on `V^{⊗n}`.
- `block_eq_poly_casimir`: each isotypic idempotent is an explicit polynomial in `C`.

**Multiplicity swap.** `S^{(n−k,k)}` occurs `n−2k+1` times and `L(n−2k)` occurs `f^{(n−k,k)}`
(ballot number) times. At the level of `K`-characters,
`[2]ⁿ = Σ_k f^{(n−k,k)} [n−2k+1]` is already proved:
`QOU.Nuclear.QDimNormalisation.qdim_normalisation_general` (over a field). With §2, an element `h`
of `H_n(q)` acting on `V^{⊗n}` has
`χ_h = ∏_k χ_{ρ_{(n−k,k)}(h)}^{n−2k+1}` and `det h = ∏_k det ρ_{(n−k,k)}(h)^{n−2k+1}`
(`charpoly_eq_prod` + `charpoly_blockDiagonal'_const`, given the duality hypothesis).

## 5. What this buys for compute

- Any similarity invariant of an operator on `V^{⊗n}` (size `2ⁿ`) is computed on the Specht
  blocks (size `f^{(n−k,k)} ≤ C(n, ⌊n/2⌋)`) and raised to the spin
  multiplicity. Determinant and charpoly cost drop from `O(8ⁿ)` to `O(Σ_k (f^λ)³)`.
- The block projectors need no basis change: they are polynomials in one central element whose
  eigenvalues are known in closed form (`cas(n−2k)`).
- Traces of all powers are block sums, so the Markov trace and every power-sum invariant are
  weighted sums of block traces (the V^{⊗3} case: `y₃χ₍₃₎ + y₂₁χ₍₂,₁₎`, as in PR #11622).

## 6. Open, named

- Jimbo's decomposition on `V^{⊗n}` (the field set of `TwoRowJimboData`): not constructed. The
  older `QOU.SchurWeyl.HeckeWedderburnData` names the same theorem for general `N`.
- ~~The link from the explicit `jm` to `cellContentCoshSum`~~ Done (2026-12-05,
  `QOU/Nuclear/TwoRowContentSum.lean`): a diagram with row lengths `a, b, 0` has
  `Σ_{cells} q^{±2·content} = JM(a,b)`, `JM̄(a,b)` (any comm ring, `q` a unit). Summing the two, Ram's block eigenvalue
  `cellContentCoshSum (shape lam) q` (defined over a field) is `JM(a,b) + JM̄(a,b)` and obeys
  `jm_spectral` / `jmBar_spectral`; that field-side corollary is left out of Lean to keep the file
  off the base-ring ratchet.
- Instances of `TwoRowJimboData`: 2 and 3 strands in PR #11693 (thread "Transfer spectral
  relations across duality"), every `n` via Jones–Wenzl in progress there.
- Roots of unity: at `q` a root of unity the blocks are not semisimple and `cas` is not
  injective; nothing here is claimed there.
