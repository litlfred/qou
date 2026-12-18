# Integration by parts decides how a derivative counts (bean qou-wlkl)

Follows PR 14168, which left open whether a derivative D adds one order of
h = q − q⁻¹ ("factor" reading: D inserts the departure J_m − 1) or none
("dressing" reading: D inserts the Jucys–Murphy word J_m itself).

Status: **Reading**, not Derived. Exact arithmetic only; no measured value.
Preregistered in `computations/probes/dim6_ibp/PREREGISTRATION.md`, committed
before the run. All claims passed.

## Literature

- Jucys (1974), Murphy (1981): the additive JM elements generate a maximal
  commutative subalgebra, and symmetric functions in them are central. Their
  sum, which is all the transpositions, acts on the irreducible λ by the content
  sum c(λ).
- Dipper–James (1987), Mathas (1999): the multiplicative JM elements of the
  Hecke algebra commute, and their product is the full twist Δ², which is central.
- In EFT, the Warsaw basis (Grzadkowski–Iskrzyński–Misiak–Rosiek 2010) is the
  dimension-6 basis left after removing total derivatives (IBP) and
  equation-of-motion redundancies.

## Results (n = 2..5 strands, exact Z[h])

| Claim | Result |
|---|---|
| C1. Δ²ₙ = J₂J₃⋯Jₙ | holds; Lean `full_twist_three` uses the braid relation only |
| C2. Σ(J_m − 1) and Δ² − 1 have h-order 1, with leading symbol = sum of all transpositions | holds; Lean `prod_departure` gives the order-h part as the plain sum |
| C3. At h = 0, the factor reading gives total derivative 0; the dressing reading gives (n−1)·1 | holds |
| C4. The transposition sum has eigenvalues c(λ) with multiplicity (dim λ)² | holds, n = 2, 3, 4, by exact characteristic polynomial |

## What this decides

**The dressing reading contradicts classical IBP.** A total derivative must
vanish classically. Under the dressing reading it equals n − 1 times the vertex
at h = 0. Only the factor reading gives 0 there. So a derivative counts as one
power of h, and the orders from PR 14168 stand: **H⁴D² at h⁴, ψ²H²D at h³.**

**New consequence, a Reading:** under the factor reading, IBP holds only
classically. A total derivative on a vertex in channel λ is h·c(λ) times the
vertex, plus O(h²).
- In the symmetric (bosonic) channel, c = C(n,2) > 0.
- In the antisymmetric channel, c = −C(n,2).
- Lean proves both signs for every n: `sum_swaps_mul_sym` and `sum_swaps_mul_antisym`.

So operators that the Warsaw reduction drops as total derivatives come back one
order of h higher. That is one order above the class they were reduced against.
Only the channels with c(λ) = 0, such as (2,1), (2,2), (3,1,1) and (3,2,1),
keep IBP at order h.

## Open

- Whether the equation-of-motion reductions also hold only classically. That
  needs a braid form of the field equations, which the model does not yet have.
- Which channel each Warsaw operator's vertex sits in. Its c(λ) sets the size
  of the IBP defect.

## Files

- `computations/probes/dim6_ibp/` (preregistration, probe, results)
- `folio/quantum-observable-universe/lean/QOU/StandardModel/TotalDerivativeIBP.lean`
  (sorry-free; axioms propext, Classical.choice, Quot.sound)

## Exact form, and the link to non-abelian Stokes (owner question 2026-12-13)

The owner asked whether this IBP defect is the non-abelian Stokes defect. It
appears to be. This is a Reading.

- **Exact scalar.** Δₙ² is central in Hₙ(q) and acts on the irreducible λ by
  the exact scalar q^{2c(λ)}. Check: `computations/probes/dim6_ibp/exact_twist_scalar.py`
  computes the characteristic polynomial of left multiplication by Δ² on Hₙ as
  ∏_λ (x − q^{2c(λ)})^{(dim λ)²}, exactly, for n = 2, 3, 4. Literature: Jones
  (1987) and Wenzl (1988) on the full twist in the Hecke algebra.
- So the exact IBP defect is **q^{2c(λ)} − 1 = h·c(λ) + O(h²)**. Classically,
  a total derivative integrates to a boundary term that vanishes. Here the
  boundary is the full twist, the holonomy around the whole vertex, and it
  leaves a central curvature factor that is the exponential of the Casimir.
- That factor is the term abelian Stokes drops and non-abelian Stokes keeps.
  The Drinfeld–Kohno theorem says the same thing: the monodromy of the full
  twist under the KZ connection is q to the Casimir. In our derivation chain
  this is the Yekutieli non-abelian Stokes step (`yekutieli2010`), and
  `braids-and-knots/shaped-tetrahedra-qsc-and-nonabelian-stokes` is the
  nearest content block.
- Lean (owner "try lean proof"): `QOU/StandardModel/FullTwistScalar.lean`, no sorry.
  - `full_twist_sym` and `full_twist_antisym` prove, for **every n**, that the
    full twist acts on the symmetric channel by q^{n(n−1)} = q^{2C(n,2)} and
    on the antisymmetric channel by (q⁻¹)^{n(n−1)}. Those are the exact defects
    q^{±2C(n,2)} − 1 for the bosonic and fermionic channels.
  - `full_twist_three_central` proves that on three strands the full twist is
    the square of the half twist and commutes with both generators, using the
    braid relation only.
- Mixed channels, general n (added 2026-12-13, owner "work closable" and
  "try to work on braided monoidal for many, it is clearer/cleaner"):
  - `HeckeTemperleyLieb/MurphyProductScalar.lean`: `murphy_eigenvalue_prod`
    proves that the Murphy eigenvalues on the seminormal vector of every
    standard tableau T of shape μ multiply to `q^{2c(μ)}`, the same for every T
    (from `sum_cellOf_range`). `smul_eq_of_basis_smul` proves, basis-free, that
    an algebra element acting by the same scalar on every vector of a basis acts
    by that scalar on the whole module. With Ram's Theorem 4.1
    (`seminormalRepOf_qJM`, already proved: the seminormal vectors are joint
    eigenvectors with these eigenvalues), the Murphy product acts on every
    channel μ as `q^{2c(μ)}`. The coordinate (Matrix) form of that last step,
    `seminormalRepOf_murphyProduct`, was moved to the Recycle Bin
    (fsh-guts, `retired-lean/HeckeTemperleyLieb/`) so that the new files carry
    no Matrix use (matrix-use strangler ratchet). Axioms: propext,
    Classical.choice, Quot.sound; lean-direct rc 0.
  - `MathlibExt/BalancedFullTwist.lean`, the braided monoidal form: in any
    balanced braided category, `fullTwist_comp_twistPow` proves
    `Δ²_n ≫ θ_X^{⊗n} = θ_{X^{⊗n}}` for every n, and `fullTwist_comm` proves that
    `Δ²_n` commutes with every endomorphism of `X^{⊗n}` that commutes with the
    strandwise twist. When `θ_X` is a scalar, that is every endomorphism, and
    on a summand V the full twist is `θ_V` times the inverse strandwise twist,
    which in the Hecke setting is the `q^{2c(λ)}` above. Axioms: propext,
    Classical.choice, Quot.sound (the main identity uses propext and
    Quot.sound only).
- Still not done:
  - DONE 2026-12-13 (owner "add in missing"): `HeckeTemperleyLieb/FullTwistMurphy.lean`.
    In any monoid with braid and far-commutation relations (no quadratic
    relation, no inverses), `halfTwist_sq_eq_murphy` proves Δ_n² = L₀ L₁ ⋯ L_{n−1}
    for every n. `hecke_halfTwist_sq_eq_murphyProduct` specialises it to
    `H_{n+1}(q)`; with MurphyProductScalar the full twist Δ² acts on every
    shape μ as `q^{2c(μ)}` (the Matrix corollary `seminormalRep_halfTwist_sq` is
    in the Recycle Bin, as above). Axioms: propext, Classical.choice,
    Quot.sound; lean-direct rc 0.
    Prior work found afterwards: the same identity in the power form
    `L₀ ⋯ L_k = (σ₀ ⋯ σ_{k−1})^{k+1}` on the bounded Hecke presentation is
    already on main as `BraidKnotOctonion/HeckeBoundedFullTwist.lean`,
    `jmProdB_eq_deltaB_pow`, with the weight-vector consequence
    `fullTwistB_smul_of_weight`. FullTwistMurphy is the half-twist form over any
    monoid; it adds generality (no Hecke relation, no algebra) but not a new
    identity, and its docstring cites the earlier file.
  - A Lean instance that realises the Hecke channels as a balanced category,
    so that the two results above are formally the same statement.
  - A check that Yekutieli's surface-ordered correction reduces to this
    Casimir term.
