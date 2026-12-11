# Hecke quantum involution, the Z3 ⋊ Z2 structure, and its links (2026-12-06)

Scope (a) throughout: nothing here is wired, no number changes, no Derived row.

## Literature
Iwahori–Matsumoto-type involution on the Hecke algebra (σ ↦ −σ⁻¹ is the standard
q-sign/mirror twist, Kassel, Jones); KZ equivariance under S_n is standard (Kohno, Drinfeld).
Nothing here is new beyond assembling them with corpus objects. Not re-checked this session:
Kohno/Drinfeld normalisation of the KZ statement.

## Claim table
| # | Claim | Status | Where |
|---|---|---|---|
| 1 | θ(s)=h−s=−s⁻¹ preserves the Hecke quadratic and braid relation, θ²=id | **Lean** sorry-free (generic ring) | `HeckeQuantumInvolution.theta_*` (file `QOU/BraidsAndKnots/HeckeQuantumInvolution.lean`; block in `…Block.lean`) |
| 2 | D₊−D₋=h·1 and θ(D₊)=−D₋ | **Lean** | `Dplus_sub_Dminus`, `theta_Dminus` |
| 3 | With c=σ₀σ₁, J intertwining θ, K=σ₀J: KcK⁻¹=c⁻¹, K²=−J² | **Lean** (abstract, generic ring) | `dihedral_relations`, `K_sq` |
| 4 | c³=1 on the (2,1) block, c≠1, K and c do not commute (non-abelian, order ≥ 6 image) | **Lean** over a generic commutative ring (inverses as parameters), explicit 2×2 | `block_c_cubed`, `block_semidirect` |
| 5 | Image in PGL₂ has order exactly 6 (S3) at q=2,3,5/3 | **exact probe** (Fractions), not Lean | `computations/probes/hecke_quantum_involution/` |
| 6 | In GL₂ the group ⟨c,K⟩ is Z3 ⋊ Z with K²=−J² a central scalar: S3 if K²=1 (J²=−1), Dic3 if K²=−1 (J²=1), otherwise infinite; S3 only projectively (PGL₂, order 6 by claim 5) | **Lean** (K_sq) — corrects PR 12397's "Z3⋊Z2" wording to "in PGL₂ / J²=−1" | |
| 7 | This S3 is a finite subgroup of the torus normaliser, not the image of B3 (B3 image is Zariski dense) | **argument**, not Lean | |
| 8 | Bring cover: two distinct transpositions generate S3 on 3 sheets, 3-cycle = sheet shift; RH numbers 24=6(−2)+12·3 | **Lean** (permutation facts, counting) | `Monodromy.*` |
| 9 | Constant-gauge holonomy: gauge by K conjugates closed holonomy and reverses the c-loop; c³=1 gives trivial 3-fold loop | **Lean** (generic group) | `Holonomy.*` |
| 10 | Braid-block S3 = Bring-monodromy S3 | **Reading**. Out(S3)=1, so abstractly isomorphic; equivariant intertwining (3 strands ↔ 3 sheets, c ↔ sheet shift, θ ↔ ruling swap / √5 Galois) is unproved | named gap G1 |
| 11 | KZ on 3 points: S3-equivariant; ΣP_ij=0 on std so rotation holonomy is κ-independent; J A_κ J⁻¹=A_{−κ} | **argument**, tentative (normalisation unchecked), not Lean | G2 |
| 12 | θ is a *-automorphism, tr_z∘θ=tr_{h−z}, y_λ(h−z)=y_{λ′}(z); support ≤2 rows → ≤2 columns | **argument**, not probed, not Lean | G3 |
| 13 | Dual trace does not close the colour-singlet (A,A,A) weight for A≥3 | **unverified guess** | G3 |
| 14 | 1/h=4.783 vs 4.788 MeV | **numerology**, not used | |

PR 12397 claims (θ automorphism, D₊−D₋=h·1, outer on H₃): now Lean (1–2). Its "h² cost" and
lattice ρ numbers and PR 12401's finite-subgroup counts were not re-derived here: status stays as
in their own audits. PR 12401's (2,4,5)→(2,5,5) correction must be carried by anything that quotes it.

## Inconsistencies found
- "Z3 ⋊ Z2 = S3" is true only in PGL₂ or when J²=−1; otherwise Dic3 (claim 6).
- Three different Z3's are easy to conflate: Hopf-fibre Z3 (L(3,1)), Bring trigonal base Z3, braid-block Z3 (c). Nothing proved identifies them. The 7-node count vs Z3 and the inter-alpha thread were not examined this session.
- At q=1 the block is the S3 standard rep, but K's reflection axis is offset 45° from σ₀'s, giving a different D3 with the same rotation subgroup (argument).

## Unproved links (conditional classes only, never Derived)
- G1 equivariant braid-block S3 ≅ Bring monodromy S3. Target: a Lean class carrying the intertwiner as a *hypothesis*, then the theorem that it transports θ and c.
- G1′ at the B3→SL(2,F5)→A5 specialisation, braid-block S3 = N_{A5}(Z3) (q²=−1 over F5, non-semisimple). Check against `BringBraidIcosahedral`.
- G2 KZ gauge statement (J implements κ→−κ). Needs the corpus connection stated first.
- G3 Markov dual trace statement; needs the corpus Ocneanu weights (module not located).

## Downstream use (all Readings)
N-choice table and SM/eightfold: θ is a structural second pairing candidate (z ↔ h−z), relevant to the "a second pairing is needed" finding of PR 12113, but claim 13 is unverified, so it closes nothing. Eightfold: the S3 acts on the 2-dim block as the Weyl-type symmetry of the 3 sheets; no row changes.
Corpus modules found: DegreeThreeFromQuadric, BringConeTwoIAction, BringBraidIcosahedral, IcosahedralBranchedCoversG2, NonabelianStokesTrace (sorry-free); BringConeIcosahedral (1 sorry), EquivariantSurfaceAndBranchedPullback (2), CombinatorialRiemannHurwitz (1).
