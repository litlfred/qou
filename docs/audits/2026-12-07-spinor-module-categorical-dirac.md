# A spinor module for the categorical Dirac operator (2026-12-07)

Owner, 2026-12-07: *"Work on adding the spinor module"*. Follows B1–B4 of
[`2026-12-04-bring-su2-weyl-deformation-duality.md`](2026-12-04-bring-su2-weyl-deformation-duality.md)
and the Podleś–Galois audit [`2026-12-07-podles-bring-galois-connection.md`](2026-12-07-podles-bring-galois-connection.md).
Lean: [`QOU/QuantumGroup/PodlesSpinorModule.lean`](../../folio/quantum-observable-universe/lean/QOU/QuantumGroup/PodlesSpinorModule.lean)
(lean-direct with the overlay, exit 0, no `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound`).
Everything is over a commutative ring at a unit `q`. No measured value enters. No content block is changed.

## The question

The corpus operator `𝒟 = q⁻¹∇ + ℏ_q ι_ξ∇` (`ℏ_q = 1 − q⁻¹`) acts on `A`. The Dirac operator of
Dąbrowski–Landi–Sitarz–van Suijlekom–Várilly (DLSSV) acts on spinors, `A ⊗ ℂ²`. B1 found the corpus
operator has no spinor module, so the two cannot be compared. This audit supplies the module and
checks which axioms survive when the corpus formula is put on it.

## Literature first

* Dąbrowski–Sitarz, *Dirac operator on the standard Podleś quantum sphere*, [math/0209048](https://arxiv.org/abs/math/0209048):
  the spinor module of `S²_q` is the sum of the two line bundles of charge `±1` (in the grading
  used here, `F 1 ⊕ F (−1)`), and `D` is off-diagonal, built from the `U_q(su(2))` action. Located; used
  only for the shape of the module and for `D` being odd.
* DLSSV, [math/0411609](https://arxiv.org/abs/math/0411609) (read in full 2026-12-04, see B): spinor
  module `A ⊗ ℂ²`, `D` commutes with a left and a right `U_q(su(2))` action, spectrum that of round `S³`.
* Ammann–Bär, *The Dirac operator on collapsing S¹-bundles*, [math/9812116](https://arxiv.org/abs/math/9812116):
  on spinors constant along the fibres, the total Dirac operator is the base Dirac operator plus a
  zero-order term from the curvature of the fibration, acting by Clifford multiplication. Located;
  used only for the claim, labelled Reading below, that the spin-connection lift of `ι_ξ` is a
  multiple of the chirality on Podleś spinors.
* Braden–Disney-Hogg, *Bring's curve: old and new*, [2208.13692](https://arxiv.org/abs/2208.13692),
  and Arbarello–Cornalba–Griffiths–Harris (genus-4 theta characteristics) for §4.

## Results

| # | Statement | Lean | Label |
|---|---|---|---|
| S1 | The spinor module of `S²_q = F 0` is `S = F 1 ⊕ F (−1)`. Both halves are `F 0`-modules, and `F 1 · F (−1) = F 0 = F (−1) · F 1`. So the half-spinor bundles are mutually inverse invertible bimodules (finitely generated projective of rank one by the Picard-group argument, cited). | `podles_mul_spinor_le`, `spinor_invertible_plus`, `spinor_invertible_minus` | **Derived** |
| S2 | Right translation by `χ_u = (u, 0, 0, u⁻¹)` acts on `F n` by `uⁿ`. On `S` it is `diag(u, u⁻¹)`, so the Reeb grading derivation `∂` (B2) is `diag(1, −1)`: **on Podleś spinors the Reeb derivation is the chirality grading `Γ`.** | `torus_F`, `rightTrans_F`, `torus_spinor_plus`, `torus_spinor_minus` | **Derived** |
| S3 | With spin weight `±1` added, `F (−1) ⊕ F 1` is fixed by the total torus action on the free module `O_q(SU(2)) ⊗ R²`. So the Podleś spinors sit inside the `SU_q(2)` spinor module as its torus invariants. | `spinor_total_weight_zero` | **Derived** (inclusion; equality needs the PBW weight decomposition, not proved) |
| S4 | Put the corpus formula on an even spinor module: `𝒟 = q⁻¹D + (ℏm)Γ`, where the Reeb lift acts as `mΓ`. Then `𝒟² = q⁻²D² + (ℏm)²`. **The corpus operator is a massive Dirac operator with mass `ℏ_q m`.** | `corpus_sq` | **Derived** (any ring, any odd `D`) |
| S5 | `𝒟Γ + Γ𝒟 = 2ℏm`. So the even-triple axiom (`𝒟` odd) holds iff `2ℏ_q m = 0`. For the orbital lift (`m = 1`) and `2` a nonzerodivisor this is `q = 1`. | `corpus_anticomm`, `corpus_odd_iff` | **Derived** |
| S6 | For every `a` commuting with `Γ` (all of `S²_q`), `[𝒟, a] = q⁻¹[D, a]`. The commutator and first-order conditions are exactly those of `D`, rescaled. | `corpus_comm_even` | **Derived** |
| S7 | `Dv = 0` and `𝒟v = 0` force `ℏm·v = 0`: the mass term removes `D`'s harmonic spinors from the kernel whenever `ℏ_q m` is a nonzerodivisor. | `corpus_harmonic` | **Derived** |
| S8 | On `SU_q(2)` spinors, take the Reeb lift `H` that commutes with `D` (the right Cartan generator, which DLSSV's right equivariance supplies). Then `[𝒟, H] = 0`, and `𝒟` commutes with every left operator commuting with `D` and `H`. But for a right raising operator `X` (`[H, X] = 2X`, `[D, X] = 0`), `[𝒟, X] = 2ℏ_q X`. **The corpus operator keeps the left `U_q(su(2))` symmetry and breaks the right one to its torus.** The Zeeman splitting of B3 is this axiom failure. | `corpus_comm_reeb`, `corpus_comm_left`, `corpus_comm_right_raise` | **Derived** (given DLSSV's `D`, cited) |
| S9 | Torus reading: `𝒟 = D + ℏ_q(L − D)` (since `q⁻¹ + ℏ_q = 1`). | `corpusDirac_torus` | **Derived** |

**Which lift `m`?** Three natural lifts of `ι_ξ` to spinors give three values of `m` on Podleś spinors:
the orbital lift `∂ ⊗ 1` gives `m = 1` (S2); the Kosmann (Lie-derivative) lift, which commutes with
`D`, vanishes on the torus invariants (S3), so `m = 0` and `𝒟 = q⁻¹D`, which keeps every algebraic
axiom; the spin-connection lift `∇^S_ξ` differs from the Kosmann lift by Clifford multiplication by
the curvature of the Hopf fibration, which on a surface is a multiple of `Γ` (Ammann–Bär), so `m` is
a fixed nonzero constant. **Reading**: the constant is not computed here, and in the `q`-setting it
needs a `q`-spin connection the corpus does not have.

## Which DLSSV axioms hold for `𝒟_q = q⁻¹D + ℏ_q H`

| Axiom (algebraic part) | Holds? | Where |
|---|---|---|
| Acts on a spinor module | yes, once `S` is supplied | S1, S3 |
| Bounded commutators / first order | inherited from `D` (rescaled by `q⁻¹`); `[H, a]` is multiplication by the graded part of `a` (B3) | S6, B3 |
| Left `U_q(su(2))` equivariance | yes | S8 |
| Right `U_q(su(2))` equivariance | **no**, only its torus, unless `2ℏ_q = 0` | S8 |
| Even grading (on `S²_q`) | **no** for `m ≠ 0`, defect `2ℏ_q m` | S5 |
| Spectrum linear in `j`, self-adjointness, compact resolvent, summability | archimedean; not stated | B3 (conditional) |

So the corpus operator on spinors is not a DLSSV operator for `q ≠ 1`. It is DLSSV's `D`, rescaled
and shifted by the Reeb torus generator. Classical recovery (remark): at `q = 1`, `ℏ_q = 0` and the
operator is `D`; every axiom returns.

## §4 Bring: the `S₅`-invariant kernel

| # | Statement | Lean | Label |
|---|---|---|---|
| K1 | On `Σxᵢ = 0`, Bring's quadric `Σxᵢ²` is `xᵀ(1 + J)x` in four variables, and `det(1 + J) = 5`. | `bring_quadric_restrict`, `bring_quadric_gram_det` | **Derived** |
| K2 | `(1 + J)(5 − J) = 5`: a fraction-free inverse, so the quadric is smooth whenever `5` is a unit. This upgrades the "smooth, classical" premise cited in `DegreeThreeFromQuadric.lean`. In characteristic 5 the quadric is a cone. | `bring_quadric_gram_adj` | **Derived** |
| K3 | An even theta characteristic of a non-hyperelliptic genus-4 curve has a section iff the canonical quadric is a cone (ACGH, cited). With K2 and the unique `S₅`-invariant even spin structure (`unique_S5_invariant_quadRefinement`), the `S₅`-invariant Dirac operator on Bring has **zero kernel** away from characteristic 5. | — | **Derived** from a cited classical criterion (not formalized) |
| K4 | The rulings of a smooth quadric surface are defined over the square root of its discriminant (classical). Here that is `√5`, the same `√5` as the ruling swap in PR #12850 (S2 there). | — | **Reading** of the match; each half is classical or Lean |

B4 stands, with its premise now a theorem.

## §5–§7 Follow-up (owner, 14:28Z: *"Try all with you what you can derive"*)

Lean: [`QOU/QuantumGroup/PodlesSpinorDirac.lean`](../../folio/quantum-observable-universe/lean/QOU/QuantumGroup/PodlesSpinorDirac.lean)
(lean-direct, exit 0, no `sorry`, standard three axioms).

### §5 The off-diagonal twisted derivations exist

`OqSU2TwistedDerivations.lean` left open whether twisted derivations that are non-zero on `β` or `γ`
exist. They do, over every commutative ring. A twisted derivation is the corner of an algebra map
into upper-triangular `2 × 2` matrices, so it is enough to find four matrices satisfying the seven
relations.

| # | Statement | Lean | Label |
|---|---|---|---|
| T1 | `α ↦ [[1, a], [0, q⁻¹]]`, `β ↦ [[0, b], [0, 0]]`, `γ ↦ [[0, c], [0, 0]]`, `δ ↦ [[1, −qa], [0, q]]` satisfy all seven relations, for every `a, b, c`. | `twist_quad` | **Derived** |
| T2 | The corner entry is an `(ε, χ_{q⁻¹})`-twisted derivation with values `(a, b, c, −qa)`. With `twistedDerivation_ext`, the twisted derivations at the pivotal twist form a free module of rank 3: the size of Woronowicz's 3D calculus. | `twistHom_lower`, `entry00_eq`, `entry11_eq`, `twistDer_leibniz` | **Derived** |

### §6 A Dirac operator on the Podleś spinors

| # | Statement | Lean | Label |
|---|---|---|---|
| T3 | The left-invariant fields `X = (id ⊗ φ)Δ` act by `α ↦ aα + cβ`, `β ↦ bα − qaβ`, `γ ↦ aγ + cδ`, `δ ↦ bγ − qaδ`. `X₊ = X_{(0,1,0)}` maps `F n → F (n + 2)` and `X₋ = X_{(0,0,1)}` maps `F n → F (n − 2)`. | `field_alpha` … `field_delta`, `field_shift`, `raise_shift`, `lower_shift` | **Derived** |
| T4 | `D(x, y) = (X₊y, X₋x)` maps `F 1 ⊕ F (−1)` to itself and is odd for `Γ`. This is the shape of the Dąbrowski–Sitarz operator. | `dirac`, `dirac_podles`, `dirac_odd` | **Derived**; equality with Dąbrowski–Sitarz up to normalisation is not proved |
| T5 | With this concrete `D`, the corpus operator satisfies `𝒟² = q⁻²D² + (ℏm)²`. | `podles_corpus_sq` | **Derived** |
| T6 | `D² = 1` on the lowest spinors `α ∈ F 1` and `β ∈ F (−1)`, at every `q`. So on them `𝒟² = q⁻² + (ℏm)²`. | `dirac_sq_alpha`, `dirac_sq_beta` | **Derived** |

### §7 The three lifts, side by side

For left-invariant fields on a group with bi-invariant metric, the three Cartan–Schouten
connections are `∇⁻_X Y = 0`, `∇⁰_X Y = ½[X, Y]` (Levi-Civita) and `∇⁺_X Y = [X, Y]`. Each lifts to
spinors as `X + ρ(A_X)`, linear in `A`. So **twice the Levi-Civita lift is the sum of the orbital
lift (`∇⁻`) and the Kosmann lift (`∇⁺`, the Lie derivative along the Killing field `ξ`)**. On the
Podleś spinors the Kosmann lift is `0` (S3: they are its invariants) and the orbital lift is `Γ`
(S2). So the Levi-Civita lift is `L` with `2L = Γ`. (Classical linear algebra; **Derived** at
`q = 1`. Its `q`-version needs a `q`-Levi-Civita connection, which the corpus does not have:
**Reading** for `q ≠ 1`.)

| Lift | `m` on Podleś spinors | `𝒟` on `S²_q` | Even axiom | On `SU_q(2)` | Lean |
|---|---|---|---|---|---|
| Orbital `∂ ⊗ 1` | `1` | `q⁻¹D + ℏΓ`, `𝒟² = q⁻²D² + ℏ²` | fails by `2ℏ` | does not commute with `D` | `podles_corpus_sq`, `corpus_anticomm` |
| Levi-Civita `∇^S_ξ` | `½` (`2L = Γ`) | `4𝒟² = 4q⁻²D² + ℏ²`, mass `ℏ/2` | fails by `ℏ` | does not commute with `D` | `corpus_sq_midpoint` |
| Kosmann `L_ξ` | `0` | `q⁻¹D`: every algebraic axiom holds | holds | commutes with `D`; right `U_q` broken to its torus by `2ℏ` | `corpus_comm_right_raise` |

On the lowest spinors (T6) the three give `𝒟² = q⁻² + ℏ²`, `q⁻² + ℏ²/4` and `q⁻²`. At `q = 1` all
three are `D` (remark: classical recovery). No lift makes the corpus operator a DLSSV operator for
`q ≠ 1`: the Kosmann lift keeps the Podleś axioms but still breaks the right symmetry on `SU_q(2)`,
and the other two break the grading.

## Not done, and next steps

1. Done in §5–§6: the twisted derivations exist and give `D`. Left: match it with
   Dąbrowski–Sitarz's normalisation and compute its full spectrum (`D² = 1` is proved only on the
   lowest spinors).
2. Prove S3 as an equality (`F n` is exactly the `uⁿ`-eigenspace), using `OqSU2PBW`.
3. All three lifts are now worked out (§7). Choosing one for the definition is still the owner's
   call, because it changes what the definition block means.
4. Do not change `def:categorical-dirac-operator` until (3) is decided.
