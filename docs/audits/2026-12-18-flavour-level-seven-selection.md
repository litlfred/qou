# Why flavour sits in the PSL(2,p) family and picks p = 7 (2026-12-18)

N = 3 front (`qou-dm8q`). Follows #11307 (`complex_three_iff`, selection *inside* the
`PSL(2,p)` family) and #15614 (`ConductorSevenModular`, the conductor-7 data). Open item from
the S1 gap map: "Neither inequality says which level flavour uses."

## Result

**Theorem (level selection, conditional on one named hypothesis).** Let `ρ : B₃ → GL(W)`,
`dim W = 3`, be irreducible with finite projective image `G`, and let `N` be the projective
order of `ρ(σ₁)`. Suppose

* (P) `G` is primitive (no three lines of `W` permuted by the braid action), and
* (C) `W` is not projectively self-dual (`W* ≇ W ⊗ λ` for every character `λ` of `B₃`;
  this is the flavour datum `Hom(𝟙, W ⊗ W) = 0` read up to the writhe twist).

Then `G ≅ PSL(2,7)`, `N = 7`, and `W` is the Klein 3 (or its dual) up to a character of `B₃`.
Without (C), (P) alone gives `G ∈ {A₅, PSL(2,7)} = {PSL(2,5), PSL(2,7)}`: **the `PSL(2,p)`
family is exactly the primitive case.**

### Proof

1. `Δ² = (σ₁σ₂)³` is central, so `ρ(Δ²)` is scalar (Schur). With `x = σ₁σ₂σ₁`, `y = σ₁σ₂`:
   `x² = y³ = Δ²`, `σ₁ = y⁻¹x`. So `G = ⟨x̄, ȳ⟩` with `x̄² = ȳ³ = 1`, `(x̄ȳ)` of order `N`:
   a finite quotient of the triangle group `(2,3,N)`.
2. `N ≤ 5` (spherical, `spherical_two_three_iff` #11360): `G` is a quotient of `S₃, A₄, S₄, A₅`.
   Their 3-dim projective irreps are linear (the double covers have no faithful 3-dim irrep)
   and real, so (C) fails. This is the Bring/icosahedral side: the last spherical level gives
   real flavour.
3. Blichfeldt (1917): primitive finite subgroups of `PGL₃(ℂ)` are `A₅, A₆, PSL(2,7)` and the
   Hessian groups `3²⋊ℤ/4`, `3²⋊Q₈`, `3²⋊SL(2,3)` (orders 36, 72, 216).
4. `A₆` is not `(2,3)`-generated: its element orders are `≤ 5`, so `N ≤ 5` and step 2 bounds
   `|G| ≤ 60`. The Hessian groups are not: each maps onto `H ∈ {ℤ/4, Q₈, SL(2,3)}`, which has
   one involution and it is central, so the image of `⟨x̄, ȳ⟩` is abelian and is not `H`.
5. So primitive ⇒ `G ∈ {A₅, PSL(2,7)}`. `A₅` is real (#11307), so (C) ⇒ `PSL(2,7)`. Its
   element orders are `1,2,3,4,7`, and `N ≥ 6` (step 2) forces `N = 7`. The Schur multiplier
   of `PSL(2,7)` is `ℤ/2` and `SL(2,7)` has no faithful 3-dim irrep, so `W` is linear up to a
   character: the conductor-7 `S, T` of #15614.

### (P) is needed

The monomial representation `σ₁ ↦ [[ζ,0,0],[0,0,1],[0,ζ⁶,0]]`, `σ₂ ↦ [[0,0,ζ⁶],[0,ζ,0],[1,0,0]]`,
`ζ = e^{2πi/7}`, is a braid representation, irreducible, with image `(ℤ/7)² ⋊ S₃` (order 294)
and projective conductor 14, and it satisfies (C): the writhe-zero word
`c = σ₁⁴σ₂⁻¹σ₁⁻²σ₂⁻¹ = diag(ζ⁶, ζ⁴, ζ⁴)` has `tr c ≠ tr c⁻¹` (norm `7³`). So "complex 3" alone
does not give level 7.

Reading of (P). In the imprimitive case `G/K = S₃` is the strand permutation and `K` is the
image of the pure braid group `P₃`, acting on the three lines by linking-number phases
(`H₁(P₃) = ℤ³`, the rank-3 grading lead `choose_two_eq_three_iff`). So (P) says: the braid
action does not conserve generation lines up to relabelling and linking phases. Equivalent
forms here: `G` primitive ⇔ `G` non-solvable ⇔ `G` perfect.

## Follow-up (same day): primitivity from the modular side, and the spherical step in Lean

**Primitivity on rank-3 modular data.** Rowell–Stong–Wang (2009) leave three fusion rules at
rank 3: `ℤ/3`, Ising, `(A₁,5)½`. Their `B₃` representations (`σ₁ ↦ T`, `σ₂ ↦ STS⁻¹`) behave
as follows (numeric probe `ising_and_c7.py` in the project files):

* `ℤ/3`: reducible (`e₁ − e₂` spans an invariant line).
* Ising, all 16 data: irreducible, **complex**, imprimitive, with projective image of order
  384 and conductor 16. This is a second complex competitor, so rank-3 modular data alone do
  not give level 7.
* `(A₁,5)½`, all six Galois conjugates: primitive, image `PSL(2,7)`, conductor 7, complex.

So on rank-3 modular data, **primitive ⇔ no simple object other than `𝟙` is invertible**:
`ℤ/3` is all invertible and Ising has `ψ`. Lean `qdim_one_two`, `qdim_one_three`, `qdim_two_three` show that the three quantum-dimension
sums `ζ + ζ⁶`, `ζ² + ζ⁵`, `ζ³ + ζ⁴` differ by units, so in the conductor-7 `S`-matrix no two
entries of a row have equal squares, so whichever simple is the unit, none
of the others is invertible (`S_{𝟙a} = ±S_{𝟙𝟙}` would be needed). The categorical form of
the hypothesis is "trivial universal grading": no `ℤ/n` flavour charge.

This is not a derivation of primitivity from the QOU axioms. It trades primitivity for one of
two equivalent named hypotheses. Note: the merged lepton reading "linking number =
generation" has the shape of the *imprimitive* case (generation lines carrying `P₃`
linking-number phases). Which reading the framework wants is an owner question.

**Spherical step in Lean.** For `x² = y³ = (xy)ᴺ = 1` in any group with `N = 2, 3, 4, 5`,
`⟨x, y⟩` has at most `6, 12, 24, 60` elements (`T2.card_le` … `T5.card_le`). The proof is a
Knuth–Bendix certificate: every rewriting rule is proved from the three relations by an
explicit chain, and the normal forms are closed under right multiplication by `x` and `y`
(generator `computations/flavour-level-selection/triangle_kb_lean.py`). With
`a6_orders_le_five` this gives `a6_not_two_three_generated` in full.

## Lean

`QOU/EightfoldWay/FlavourLevelSelection.lean` (sorry-free; axioms `propext`,
`Classical.choice`, `Quot.sound`; about 60 s):

| Lean | Statement |
|---|---|
| `closure_ne_top_of_commute` | a commuting pair never generates a non-abelian group |
| `q8_involution_central`, `q8_not_two_three_generated` | `Q₈` is not generated by an involution and anything |
| `zmod4_two_three` | `ℤ/4` is not `(2,3)`-generated |
| `sl23_unique_involution`, `neg_one_central`, `sl23_not_comm` | `SL(2,3)`: one involution, central; non-abelian |
| `a6_orders_le_five` | every element of `A₆` has order `≤ 5` |
| `psl27_projective_orders`, `level_eq_seven` | `PSL(2,7)` element orders divide 3, 4 or 7; with `N ≥ 6` this is `N = 7` |
| `spherical_of_le_five` | `N ≤ 5` is spherical |
| `T2.card_le` … `T5.card_le` | `x² = y³ = (xy)ᴺ = 1`, `N ≤ 5` ⇒ `|⟨x,y⟩| ≤ 6, 12, 24, 60`, in every group |
| `a6_not_two_three_generated` | `A₆` is not generated by an element of order 2 and one of order 3 |
| `qdim_one_two`, `qdim_one_three`, `qdim_two_three` | conductor-7 quantum dimensions distinct: no nontrivial invertible object |
| `MathlibExt.MonomialBraidWitness`: `braid`, `word_c`, `imprimitive_not_self_dual`, `imprimitive_commutant_scalar` | the imprimitive witness: braid relation, `c`, non-self-dual, irreducible |

Cited, not formalised: Blichfeldt's list; finiteness and orders of spherical triangle groups
(Coxeter); character tables and Schur multipliers (ATLAS). Checked by enumeration
(`computations/flavour-level-selection/`): `A₅`, `PSL(2,7)` are `(2,3)`-generated with
`N = 5, 7`; `A₆` and the three Hessian groups are not; the witness has image order 294 (numeric probe kept outside the repo, in the project files).

## Ring-first (steward, 2026-12-18)

No `Field`, no `Matrix`. The witness (in `MathlibExt/MonomialBraidWitness.lean`, no QOU imports; the QOU file stays ring-level) has operators `Module.End R (Fin 3 → R)` over any
commutative ring with `Φ₇(ζ) = 0` and `7` a unit; every unit used comes from
`7 = ∏ₖ(1 − ζᵏ)`. Non-self-duality is stated by eigenvalues (`Module.End.HasEigenvalue`), not
traces. `matrix-use-ratchet --check` and `base-ring-audit --check` are clean.

## Tiers

Proved: the finite-group facts and the witness. Conditional: the selection theorem, on (P).
Cited: Blichfeldt, Coxeter, ATLAS. No measured input. (P) is a named hypothesis, not an axiom
change.

## Follow-on (2026-12-19): the integer-spin part of `SU(2)_k` (branch `claude/flavour-even-part-level-five-2026-12-19`)

`QOU/EightfoldWay/FlavourEvenPartLevel.lean` (sorry-free, standard axioms; reuses
`KirillovOstrikADE.Fuses` and `confWeight`). Hypothesis (E): flavour is the integer-spin part of
the level-`k` `U_q(sl₂)` / Temperley–Lieb category, with three simples.

* Rank 3 ⇔ `k ∈ {4, 5}` (`evenLabels_card_eq_three_iff`).
* The invertible simples of `C_k` are `L₀` and `L_k`, by the truncated Clebsch–Gordan rule
  (`invertible_iff`). `L_k` has integer spin exactly when `k` is even.
* So rank 3 with no nontrivial invertible simple ⇔ `k = 5` (`rank_three_no_invertible_iff`).
  At `k = 4`, `L₄` is invertible: this is the pointed `ℤ/3` case, which is reducible.
* At `k = 5` the conformal weights are `0, 2/7, 6/7` (`confWeight_level_five`,
  `level_five_conductor`). The twists `1, ζ², ζ⁶`, multiplied by `ζ²`, are the `T` of #15614,
  so the conductor is `k + 2 = 7` and the category is `SO(3)₅`.
* Ising is excluded by (E): the integer-spin part of `C₂` has rank 2.

(E) is a named hypothesis on the braid side. It replaces "no invertible object" and primitivity
by "integer spin + three generations + no invertible simple", and the last condition is now a
statement about the simple current `L_k` and the parity of `k`.

## 2026-12-25: the two rank-3 levels (colour k = 4, flavour k = 5)

PR #16010 (merged 12-21) builds the non-self-dual `W` as a local module of `L₀ ⊕ L₄` in
`SU(2)₄`, giving the `SU(3)₁` data. Together with the 12-19 result, the two levels whose
integer-spin part has rank 3 are both used, and they split cleanly:

- `k = 4`: `L₄` is invertible with `h₄ = 1` (`confWeight_level_four_top`), so it condenses
  (`rank_three_condensable_iff`: rank 3 ∧ condensable simple current ⇔ `k = 4`). Its local modules
  give `W` (the colour fundamental, per the 12-05 naming note).
- `k = 5`: no nontrivial invertible simple, nothing condenses; the braid representation is the
  primitive conductor-7 one (flavour).
- `rank_three_split`: every rank-3 integer-spin part is exactly one of these.

Reading. The "primitivity" hypothesis for flavour is the same as "the rank-3 level that does
*not* condense". This does not derive which object is flavour and which is colour; it shows the
two existing constructions use the two rank-3 levels and cannot collide. Scope (a). Lean in
`QOU/EightfoldWay/FlavourEvenPartLevel.lean`, std axioms only.

### Which is colour, which is flavour (Deligne factor test)

PR #19243 ("colour is a Deligne factor", gl2×gl3 Jimbo model over a field, generic q) and #19248
are about tensor factorisation of the generic-q crossing. They do not apply directly to the
root-of-unity rank-3 data here, so they do not separate k = 4 from k = 5 as stated. The
categorical analogue does separate them:

- Monodromy charge of `L_k` against `L_j` is `−j/2` (`top_monodromy_charge`), double braiding `(−1)^j`.
- `k = 4`: `L₄` is in the integer-spin part and transparent to it (`level_four_top_transparent`), so
  that part is degenerate. It is not a Deligne factor of `SU(2)₄`; it becomes modular only after
  condensation, as `SU(3)₁` (colour `W`, #16010).
- `k = 5`: `L₅` is outside the integer-spin part and centralises it exactly (`level_five_top_splits`).
  By Müger's decomposition (M. Müger, "On the structure of modular categories", Proc. London
  Math. Soc. 87 (2003) 291–308) `SU(2)₅ ≅ SO(3)₅ ⊠ ⟨L₅⟩`: flavour is a Deligne factor, with no
  condensation. The splitting is cited, not formalised.

So "flavour = the rank-3 Deligne factor of SU(2)_k" picks k = 5, and "colour = the rank-3 local
modules" picks k = 4. This is a reading, not a derivation from the QOU axioms: the axioms still
postulate W.

### Relation to `FlavourColourDiscriminator` and a naming tension

`FlavourColourDiscriminator.no_object_gate_separates` shows no object-level gate (dimension,
FS type, triality) separates the colour and flavour triples. The monodromy split above is not
such a gate: it reads the category the triple lives in (degenerate even part that must condense,
vs a Deligne factor), not the triple's own data. It is a second candidate beside that file's
Young-channel gate.

Naming (owner ruling 2026-12-25, card cmsg_01CLiYvjTLE97k3bqmy2GDQMCv6KZQqYCswk1xZU7NcuzC): the level-4
`SU(3)₁` condensate is the **colour** fundamental, as in the 2026-12-05 note in
`FlavouredQuantumObservableUniverse`; level 5 is flavour, conductor 7. `FlavourLevelFourConformal`
and `FlavourLocalModuleSU3LevelOne` keep their file names for now; a rename is a separate proposal.
