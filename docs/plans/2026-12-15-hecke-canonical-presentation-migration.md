# Plan: move the Lean tree onto the canonical Hecke presentations

**Status:** plan only. No Lean or content changes in the PR that adds this file.
**Bean:** `qou-img9` (with `qou-csgy`). **Owner rulings:** 2026-12-07 "Two canonical
Hecke presentations in Lean" (`docs/coordination/owner-rulings.md`), and the
2026-12-15 tap on "Hecke core first" (milestone drain card 2, option A).
**Measured on:** `main` `088284e8f4`, with
`python3 ../../scripts/lean-hecke-presentation-consumers.py` run from
`folio/quantum-observable-universe`.

## 1. What "one canonical H_n(q)" means here

The owner ruled on 2026-12-07 that there are **two** canonical presentations, not
one:

- **A**: `QOU.MathlibExt.IwahoriHecke.HeckeAlgebra R q M`. Iwahori T-form,
  `(T − q)(T + 1) = 0`, any Coxeter matrix `M`, with the `T_w` basis.
- **C**: `QOU.SchurWeyl.Hecke R q qi n`. The two-parameter σ-form,
  `σ² = (q − qi)σ + q·qi`, type A on `Fin n` generators.

This plan reads "one canonical H_n(q)" as this pair, joined by **one named algebra
isomorphism at type A**. Neither is dropped. A is the general Coxeter object and C is
the corpus's skein convention. The two meet at `M = strandMatrix n`, `Q = qi²`,
`σ ↦ −q·T` (`Sl3AltIwahori.toIwahoriSq`, PR #14505), or at `Q = s²` through
`iwahoriEquivSigma` (`HeckeModelsBridge.lean:160`). All of these hold over a
commutative ring once `q·qi = 1`. No square root is adjoined and no field is
needed.

Every other presentation either becomes a one-line transport to A or C, or goes to
the Recycle Bin (`scripts/retire-to-fsh-guts.sh`) once nothing uses it. This is what
the ruling says.

## 2. The inventory

Consumers are files that import the defining module and use the name. Comments,
fences and imports are stripped first. D means a direct use and T means a
transitive one.

| Row | Declaration | Consumers (D + T) | Map to A or C on main | Action |
|---|---|---|---|---|
| C | `SchurWeyl.Hecke` | 19 + 236 | is C | canonical |
| A | `MathlibExt.IwahoriHecke.HeckeAlgebra` | 9 + 8 | is A | canonical |
| B | `Hecke.IwahoriHecke` (Iwahori `RingQuot`, `Fin n`) | 12 + 66 | `iwahoriEquivSigma` to C; `algEquiv` to B′ = A | port, last (see §3) |
| — | `Hecke.HeckeAlgebra` (class, `σ² = (q − q⁻¹)σ + 1`) | 7 + 12 | instances on H2, H3A, H4A only | keep as the *interface* class; add the instance on C (§4) |
| — | `H3.HeckeAlgebra` (Prop class) | 0 + 8 | none | merge into the interface class |
| W | `HeckeTowerWitness.HeckeTower` (ℕ-indexed) | 6 + 1 | `sectorEquivTower` | one tower over C (§5) |
| P | `MarkovTransfer.Pres` (`σ² = aσ + b`) | 2 + 4 | `presEquivHecke` to C | port, then bin |
| B′ | `IwahoriHeckeOfSn` | 2 + 1 | is A at `strandMatrix` | keep as an `abbrev` (adds a name, not an object) |
| G | `GoldmanIwahori.Hecke` | 2 + 1 | `goldmanIwahoriEquiv` to C | port, then bin |
| S | `HeckeSectorRep.Hecke` (ℕ-indexed) | 2 + 0 | `sectorEquivTower` | fold into the tower (§5) |
| Hn | `HeckeSectorRep.Hn` | 2 + 0 | `sectorEquiv` to C | port, then bin |
| I | `HeckeInf` (ℕ-indexed) | 1 + 0 | `heckeInfEquivTower` | fold into the tower (§5) |
| T | `StrandHecke` (a category) | 1 + 0 | `k = 2, 3` equivalences | out of scope: a category whose endomorphism algebras are `H_k`, not a presentation |
| — | `IwahoriHeckeAPI.IwahoriHeckeAlgebra` (structure) | 1 + 0 | none | port the one consumer to C, then bin |
| D | `IwahoriHecke.IwahoriHecke` (A at `coxeterMatrixOn S`) | 0 | is A | bin now |
| — | `HeckeTwBasis.Hecke` (`Perm →₀ R`, a free module) | 0 | — | bin now |

**What the table changes in the bean's picture.** The bean's last count, from
2026-09-03, had C at 31 and B at 18. Today C has 255 consumers and B has 78. The
load has moved onto C as the ruling intended. B is still the second-largest, and it
is **load-bearing**: the Murphy basis (`QOU.BraidKnot.MurphyBasis.murphyBasis`, PR
#14416, the `lean.ref` of `prop:murphy-basis`) is a basis of
`QOU.Hecke.IwahoriHecke K q n`. The `T_w` basis and `finrank = (n+1)!`
(`TwBasisField.lean`) are also stated on B.

## 3. B is ported by transport, not by rewriting

Re-proving 78 files on A would be churn and would risk regressions. The plan
instead:

1. **Restate each headline result of B on A, and on C, by transport along the
   equivalence.** For example, `murphyBasis.map algEquiv.symm` gives the Murphy
   basis of `IwahoriHeckeOfSn`, which is A at `strandMatrix`. Composing with
   `toIwahoriSq` gives the Murphy basis of C. Each transport is a few lines with no
   new mathematics.
2. **Repoint the `lean.ref`s** of the paper blocks that name B's declarations to the
   restated ones on A or C.
3. **Leave B's proof files where they are** as the proof engine. A file under B is
   only binned once a `lean.ref` scan and the consumer script both show that no
   block and no canonical-side file depends on it.

The bridge files themselves (`HeckeCarrierEquiv`, `HeckeTypeAPresentationEquiv`,
`HeckeModelsBridge`, `CoxeterCarrierEquiv`) are the proofs that B, A and C agree.
They stay until the very end.

## 4. The two interface classes

`Hecke.HeckeAlgebra R n q A` is not a presentation. It says that an algebra `A`
*satisfies* the relations of C at `qi = q⁻¹`, and it has concrete instances on H2,
H3A and H4A. The plan keeps it and adds two things:

- the instance on `SchurWeyl.Hecke R q q⁻¹ n` (C is the universal model);
- `C.lift`: an instance is the same as an algebra map out of C, via the universal
  property `SchurWeyl.Hecke.lift` that C already has.

`H3.HeckeAlgebra`, a Prop-valued class with 0 direct users, is merged into it.

## 5. One tower

W, S and I are three ℕ-indexed towers, already proved equivalent by
`sectorEquivTower`, `heckeInfEquivTower` and `heckeInfEquivSector`
(`HeckeInfinitePresentationsEquiv.lean`). The plan defines the canonical tower as
the directed system `n ↦ C R q qi n` with the inclusions `HeckeInclusion.lean`
already gives. It then ports W's six direct users to it, and bins S and I.
Whether W is redefined over C or kept and pointed at C is decided in that PR, by
whichever leaves the smaller diff.

## 6. Order of PRs

Each PR is small, has an issue, runs `scripts/strangler-ratchet-diff.py` and
`scripts/kg-update-check.sh --check`, and goes to the merge steward. Lean is
checked with one build at a time (`LEAN_NUM_THREADS=1 nice`, lean-direct).

| # | PR | Lean? | Size |
|---|---|---|---|
| 0 | this plan, plus `qou-img9` and `qou-csgy` re-measured | no | doc |
| 1 | bin D and `HeckeTwBasis.Hecke` (0 consumers) | moves only | 2 files |
| 2 | one named type-A bridge `typeAEquiv : A R Q (strandMatrix n) ≃ₐ C R q qi n` from the existing `algEquiv`, `iwahoriEquivSigma` and `toIwahoriSq` | yes | 1 file |
| 3 | port P, G, Hn and the `IwahoriHeckeAPI` structure (7 direct consumers), then bin them | yes | ~8 files |
| 4 | interface class: the instance on C, `lift`, merge `H3.HeckeAlgebra` | yes | ~3 files |
| 5 | one tower (§5) | yes | ~8 files |
| 6 | Murphy basis, `T_w` basis and `finrank` restated on A and C by transport; the block `lean.ref`s repointed | yes | ~3 files |
| 7+ | B's direct consumers in batches of at most 4 files | yes | 12 files |

## 7. After the migration: the rest of the Hecke core

This plan stops at PR 7+. The representation theory the manager queued after it is
stated on **C**, with A used where a general Coxeter statement is wanted:

1. **Cell modules.** These come from the Murphy basis (Mathas 1999, ch. 3; Murphy
   1995): the cellular structure, the cell modules `S^λ` with their Gram forms, and
   the radical. `HeckeCellular.lean` holds the anti-automorphism and the parabolic
   pieces.
2. **Highest weight** (owner tap 2026-12-15, physics colour/flavour card):
   - the weight decomposition of `V^{⊗n}`;
   - the Hecke action preserves weights;
   - the highest-weight spaces;
   - `dim HW_λ = f^λ` and `HW_λ ≅ S^λ`.
3. **Schur–Weyl with U_q(gl_N)** (Jimbo 1986; Dipper–James 1987). This reuses
   `QSchurWeyl.lean`, the `MatrixSchurCommutant`, and the Markov trace at every
   `z`.
4. **Wenzl's criterion** (Wenzl 1988). This reuses `OcneanuWeightWenzl.lean`
   (ring forms) and the JM centre.

## 8. Literature

- Mathas, *Iwahori–Hecke algebras and Schur algebras of the symmetric group*
  (`mathas1999`). Murphy basis, cellular structure, cell modules (ch. 2–3).
- Murphy, "The representations of Hecke algebras of type A_n" (`murphy1995`). The
  Murphy basis.
- Dipper–James (`dipper-james1986`, `dipper-james1987`). Specht modules and q-Schur
  algebras.
- Jimbo (`jimbo1986`). The q-analogue of Schur–Weyl duality.
- Wenzl (`wenzl1988`). Hecke algebras of type A_n and subfactors: the positivity
  criterion.
- Geck–Pfeiffer (`geckpfeiffer2000`) and Humphreys (`humphreys1990`). Generic
  Iwahori–Hecke algebras of Coxeter groups, which is the reason A is the general
  object.

All of these are cited results. None enters a proof as an assumption.
Measured values play no part in anything here.
