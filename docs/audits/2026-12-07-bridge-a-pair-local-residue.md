# Bridge A, last step: the pair-local residue is cluster factorization

**Date:** 2026-12-07 · **Base:** main `2f5b3ee839b` · structural gap 9, last step
**Lean:** [`QOU/MassTheory/BridgeAClusterFactorization.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/BridgeAClusterFactorization.lean)
(sorry-free; every theorem's axioms are `propext, Classical.choice, Quot.sound`)
**Earlier:** [`2026-12-07-bridge-a-hecke-from-local-residue.md`](2026-12-07-bridge-a-hecke-from-local-residue.md),
[`2026-12-03-triple-collision-residue-eigenvalue-route.md`](2026-12-03-triple-collision-residue-eigenvalue-route.md),
[`2026-11-15-bridge-a2-lagrangian-kz.md`](2026-11-15-bridge-a2-lagrangian-kz.md)

No measured value enters anything here.

## 1. What was left

After [`2026-12-07-bridge-a-hecke-from-local-residue.md`](2026-12-07-bridge-a-hecke-from-local-residue.md),
the Hecke presentation the masses use (BA-Hecke) needs one postulate: the action defines an
`S_n`-equivariant flat connection on `V^{⊗n}` over `Conf_n`, with a logarithmic pole along each
diagonal and a **pair-local** residue there. Pair-local means the residue along `z_i = z_j` acts
only on the two colliding factors. In Lean that input is the class
`QOU.Mass.TripleCollision.PairLocalResidue`, which had no instance.

The task was to show that the action gives this. This note proves the algebraic half: what
pair-locality *is*, as a property that can be checked. It also names the one structural input
that the analytic half needs. That input is **not** derivable from
`def:categorical-lagrangian` as written.

## 2. Why equivariance alone does not give it

`𝔤𝔩_N`-equivariance on `V^{⊗n}` does not force pair-locality. By Schur–Weyl duality, the
equivariant operators on `V^{⊗n}` are the image of `ℂ[S_n]`. So an equivariant residue along
`z_i = z_j` could contain the transposition `(i k)` for a third strand `k`, or a 3-cycle. Naturality
in the braided category `C` has the same weakness: cross terms `Ω_ik` are natural too. So neither
symmetry singles out the two colliding strands. Locality must be an extra input.

## 3. What is proved

| Statement | Lean |
|---|---|
| A quadratic relation `(m − c)(m + d) = 0` of the two-body half-monodromy passes to `m ⊗ 1` on pair ⊗ spectators | `kron_one_quad` |
| An operator on `K^α ⊗ K^β` that commutes with `1 ⊗ M` for every `M` is `X ⊗ 1` (`β` nonempty) | `eq_kron_one_of_commute` |
| `X ⊗ 1` and `Y ⊗ 1` commute only if `X` and `Y` do | `commute_of_kron_one` |

Ring-first form (2026-12-11, pre-transcription strangler): operators are kernels `γ → γ → K` composed by `kmul`, with identity `kone` and tensor `kron X Y (i,k) (j,l) = X i j · Y k l`, in place of `Matrix` and `⊗ₖ`. A matrix is such a kernel and `kmul` is its product, so the statements are unchanged in content; commutation is written as `kmul X Y = kmul Y X`.
| A residue that commutes with every spectator operator `1 ⊗ M` and with `G t ⊗ 1` is `X ⊗ 1` with `X` commuting with every `G t`; for `G = Δ(E_ab)` this is the content of `PairLocalResidue` | `pair_local_of_commute` |

All four hold over any commutative ring `K`. The existing `PairLocalResidue` class is stated over a
characteristic-zero field, so its instance is a one-line consumer:
`⟨pair_local_of_commute (fun t => coprodE t.1 t.2) R hspec hgl⟩` (checked to compile; kept out of
the file so that it adds no field-class use).

**The reading.** On one fibre, "the residue does not act on the spectators" is the same as "the
residue commutes with every operator on the spectators". The converse direction is immediate,
since `X ⊗ 1` commutes with `1 ⊗ M`. The second hypothesis of `pair_local_of_commute` is
not an extra assumption. Global `𝔤𝔩_N`-equivariance of `R` means `R` commutes with
`Δ⁽ⁿ⁾(E_ab) = Δ(E_ab) ⊗ 1 + 1 ⊗ Δ'(E_ab)`. Given the first hypothesis, `R` already commutes with
the second summand, so it commutes with the first.

Once the instance exists, the chain already on main finishes the job:

* `LagrangianKZ.schurWeyl_two` gives `R = (α + βP) ⊗ 1`;
* `TripleCollision.pairResidue_const_of_pairLocal` makes `α, β` constant along the diagonal;
* `BridgeAHeckeFromLocalResidue` gives the Hecke quadratic;
* `kron_one_quad` carries the quadratic from the pair to the whole fibre.

## 4. Where the commutation comes from: cluster factorization

The analytic statement behind the hypothesis of `eq_kron_one_of_commute` is **cluster
factorization**. Take the boundary stratum of the Fulton–MacPherson compactification where
`z_i, z_j` collide far from the other points. On a small tube around that stratum, the `n`-body
local system is the external product of two systems:

* the two-body system on the colliding pair, and
* the `(n−1)`-body system in which the pair counts as one point.

Then the local monodromy around the stratum is `m ⊗ 1`, with `m` the two-body half-monodromy.
By Deligne's normal form (Deligne 1970, II.1, II.5) the residue is a logarithm of that monodromy,
so it lies in `End(V_i ⊗ V_j) ⊗ 1`. In particular it commutes with every spectator operator.

This is the little-disks (`E_2`) structure of the `n`-body sector. It is the same as the
connection form being a sum of pair terms, `ω = Σ_{i<j} Ω_ij dlog(z_i − z_j)` with each `Ω_ij`
acting on `V_i ⊗ V_j` only. In physics it is the cluster decomposition principle.

**The remaining input (one axiom).** *The action's `n`-body sector is factorizable: near each
two-point collision, its flat connection is the two-body connection tensored with the identity
on the spectators.* Together with P1, this is everything BA-Hecke uses. `def:categorical-lagrangian`
does not mention `Conf_n` or locality, so as written it cannot supply the axiom. Making it part
of the definition of the Lagrangian, or keeping it as a named postulate of Bridge A, is a content
decision for the owner (§6).

**What this does not do.** It does not prove P1, the flat connection itself. It also does not fix
the value of `β`.

## 5. Literature

* **Cartier 1993**, *Construction combinatoire des invariants de Vassiliev–Kontsevich des nœuds*,
  CRAS 316: infinitesimal braidings. The braiding's infinitesimal generator is a pair term `t_ij`.
* **Kassel 1995**, *Quantum Groups*, GTM 155, ch. XIX (KZ connection, built from pair terms
  `Ω_ij`) and ch. XX (Drinfeld–Kohno).
* **Kohno 1987**, *Monodromy representations of braid groups and Yang–Baxter equations*, Ann.
  Inst. Fourier 37; **Drinfeld 1990**, *On quasitriangular quasi-Hopf algebras and a group
  closely connected with Gal(Q̄/Q)*, Leningrad Math. J. 2.
* **Bar-Natan 1998**, *On associators and the Grothendieck–Teichmüller group I*, Selecta Math. 4:
  parenthesized braids and the boundary strata of configuration space.
* **Fulton–MacPherson 1994**, *A compactification of configuration spaces*, Ann. Math. 139.
* **Lurie**, *Higher Algebra*, §5.1: `E_2`-algebras (little 2-disks) and braided monoidal
  categories. Factorization is the `E_2` structure.
* **Deligne 1970**, LNM 163, II.1 and II.5: local normal form, residue as logarithm of monodromy.
* **Weinberg 1995**, *The Quantum Theory of Fields I*, ch. 4: cluster decomposition. It forces
  the interaction to be a sum of connected pieces. This is cited for the shape of the axiom only;
  it is not used in any proof.

None of these is held in `library/`.

**Corpus grep** (`folio/`, `docs/`, `computations/` for "pair-local", "cluster factori",
"little disks", "factorizab"):
* [`2026-09-14-pair-locality-is-not-a-generic-q-fact-the-brick-dissolves.md`](2026-09-14-pair-locality-is-not-a-generic-q-fact-the-brick-dissolves.md)
  uses "pair-locality" for a different property, equalities among crossing-model weights, and
  does not bear on this one.
* [`2026-12-03-triple-collision-residue-eigenvalue-route.md`](2026-12-03-triple-collision-residue-eigenvalue-route.md)
  introduced `PairLocalResidue` as the open input this note reduces.

No earlier statement was found of the reduction to spectator commutation.

## 6. Proposed follow-ups (owner's call; nothing here changes content)

1. Name the axiom: add "the `n`-body sector is factorizable (cluster decomposition)" to the
   Bridge A block as its one structural postulate beside P1. Alternatively, make it a clause of
   `def:categorical-lagrangian`.
2. An assembly theorem that goes from factorized local monodromy `m ⊗ 1` to `HeckeMonodromy`,
   with the braid relations as a hypothesis named for `π₁(Conf_n/S_n) = B_n`.
