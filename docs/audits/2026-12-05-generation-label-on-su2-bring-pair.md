# Is a generation label an invariant of the joint SU(2) / Bring structure? (2026-12-05)

Owner message (voice-dictated, 2026-12-05): generations are missing; probably a symmetry or
invariant that acts neither on SU(2) alone nor on Bring's surface alone, but on the two together,
where a deformation / rotation between them already exists. Reading used: look for a
generation-carrying invariant on the pair (SU(2) or U_q(sl2) on one side, Bring's S5-curve on the
other). Feeds N5 (even ladder T(2,2g) versus odd windings); nothing here assumes either.

## Short answer

1. The deformation / rotation between the two already exists and is recorded in
   [`2026-12-04-bring-su2-weyl-deformation-duality.md`](2026-12-04-bring-su2-weyl-deformation-duality.md)
   (R9, R10): the cone `Σxᵢ² = 0` carrying Bring deforms to `Σxᵢ² = ε`, i.e. `det M = 1`,
   `SL(2)` / `S³ = SU(2)`. S5 acts through `SO(4) = (SU(2)×SU(2))/±1`; even elements act as
   `M ↦ gMh⁻¹` (A5 via `2 ⊗ 2'`), odd elements swap the two SU(2) factors.
2. **New, exact (probe below):** `V = std(S5)` restricts to the irreducible `4` of A5, and
   `Λ²V = so(4) = su(2)_L ⊕ su(2)_R` restricts to `3 ⊕ 3'`, one triplet per SU(2) factor, Galois
   conjugate over ℚ(√5), swapped by odd elements. So the pair carries **two triplets exchanged by
   parity**: the L/R (chirality) structure (gap G9) and the dimension 3 per factor.
3. Inside one triplet, a generation label is **not an invariant**, it is a choice. An order-3
   element acts with eigenvalues `{1, ω, ω²}` (χ₃(g) = 0); an involution with `(1, −1, −1)`, so
   `V4 ⊂ A5` gives three distinct nontrivial characters. A label needs a chosen `Z3` (or `V4`).
   All 10 Z3's are conjugate; `N_A5(Z3) = S3` (order 6) has 3 elements inverting `ω ↔ ω²`. So
   what is canonical is the split **1 + {ω, ω²}** (singlet plus doublet), not three distinct
   labels. This is the corpus `S3 ⊂ S5` branching `3 → 2 ⊕ 1`, seen inside one SU(2) factor.
4. The other candidate is the Prym sector label (`10 = 4+3+3`, `BringPrymRiemannRochGenerations`):
   each nonzero `L ∈ Pic⁰[3]` gives a 3-dimensional sector. That is a torsion / monodromy class,
   but again a **choice of L**; S5 permutes the nonzero classes. It gives the *count 3* (a
   dimension from standard Riemann–Roch), not three labelled generations.
5. **Deformation obstruction (R11):** for `0 < |q| < 1` the only finite subgroups of `SU_q(2)` are
   cyclic (Podleś), so `2I ⊃ A5` is not a quantum subgroup at `q₀ ≈ 1.11`. Items 2–3 hold at
   `q = 1`, `q = −1`, or in the module-category sense at `q = e^{πi/30}` (Kirillov–Ostrik, E8).
   **At the substrate `q₀` no A5 generation label survives**; only `U_q(su2)×U_q(su2)` and the
   antipode parity do.

## Verdict on the three questions

* **Can a generation label be built as an invariant of the joint structure?** Not as stated.
  The joint invariants are `3 ⊕ 3'`, the parity swap (chirality), and the split 1 + {ω, ω²}
  under a chosen Z3. A three-way label needs breaking to a subgroup (Z3 or V4), i.e. a choice.
* **Does it avoid the Froggatt–Nielsen risk?** Partly. Nothing is fitted and no continuous
  parameter enters. But choosing Z3 / V4 / L to get three labels is the same structural move as
  a flavour-symmetry breaking pattern: class (b) risk (choice of object) unless something forces
  the subgroup. Status: **Reading**, not derived.
* **Open:** (a) what would force a Z3 or V4 (a stabiliser of a canonical vector, such as the
  pentad or the electron word, is the natural candidate and is untested); (b) the q-deformed
  replacement of item 3 at generic `q`; (c) whether the Prym sector L is canonical (an orbit
  or monodromy class) rather than chosen.

## Literature (checked first; cited from memory, not re-read this session)

* Modular flavour symmetry: Feruglio, *Are neutrino masses modular forms?* (2017,
  arXiv:1706.08749); Novichkov, Penedones, Petcov, Titov, *Modular A5 symmetry for flavour model
  building* (2018, arXiv:1812.02158): `A5 ≅ Γ5/±1`, generations as a 3 of A5, labels fixed by
  the modulus `τ` (a continuous input; nothing like it is used here).
* A4 / A5 flavour models: Ma–Rajasekaran (2001), Altarelli–Feruglio (2005), Everett–Stuart
  (2009): triplet generations with breaking `A4 → Z3` or `V4` by a vev direction, chosen by hand.
* Froggatt–Nielsen (1979): labels by charges with fitted spurion powers.
* Klein, *Vorlesungen über das Ikosaeder* (1884); Brieskorn–Slodowy for the ADE deformation behind
  the corpus link (cited in the duality audit).
* Podleś (finite subgroups of `SU_q(2)`), Kirillov–Ostrik (E8 at level 28): as in R11.
* No paper linking Bring's curve, the Chevalley slice and `SU(2)` was found (duality audit);
  absence in a search is not proof.

## Evidence

`computations/probes/su2_bring_generation_label/probe.py` (exact ℚ(√5) arithmetic, no floats, no
empirical input), output in `probe.out.txt`: `V|A5 = 4`; `Λ²V|A5 = 3 ⊕ 3'` (multiplicity 1 each,
nothing else); `|N_A5(Z3)| = 6`, 3 inverting elements.

## What this does not do

No Lean class, no scorecard row, no claim that the corpus generations are these triplets. Any
wiring needs a compiled Lean class forcing the subgroup first. N5 is untouched.

## Addendum: does a point-stabiliser force the Z3 or V4? (negative, same day)

Test of the natural forcing idea: choose the subgroup as the stabiliser of a canonical point of
Bring (the pentad or the 4-cycle point), so no choice is made by hand.

* Bring's S5-quotient has signature `(0; 2, 4, 5)` (duality audit, P4; `BringOrbifoldSignatures`),
  so the only point isotropy orders on Σ₄ are 2, 4, 5 with orbit sizes `120/2, 120/4, 120/5 =
  60, 30, 24`. **No point has isotropy of order 3, 6 or a Klein four-group.** Order-3 elements
  act freely (corpus, `EvenLadderMonodromyFixedPoints`), and the order-4 isotropy is cyclic Z4,
  not V4.
* So a point-stabiliser can force Z5 (the pentad `(1,ζ,…,ζ⁴)`, normaliser F20), Z4 or Z2, but
  **never Z3 or V4**.
* Z5 in the triplet `T₁`: `χ(5-cycle) = (1+√5)/2 = 1 + ζ + ζ⁻¹`, so the eigenvalues are
  `{1, ζ, ζ⁻¹}`. This is again `1 + {doublet}`, with the doublet swapped by inversion in F20.
  Same pattern as Z3: a canonical singlet plus a conjugate pair, not three labels.

Verdict: the stabiliser idea does not rescue a three-way label; it reproduces 1 + 2 with Z5 in
place of Z3. Scope (a): this shows point-stabilisers of Σ₄ do not give it, not that no canonical
structure can (the stabiliser of a vector in the triplet, or of a Prym class L, is untested).

## Addendum 2: stabiliser of a vector in the triplet, and of a Prym class L

**Vector in the triplet (exact group theory, standard).** A5 acts on the triplet as the rotation
group of the icosahedron. The stabiliser of a nonzero vector is the cyclic rotation subgroup about
its axis: Z5 (6 axes), Z3 (10 axes), Z2 (15 axes), trivial otherwise. **V4 fixes no nonzero vector**
(its three axes are perpendicular and each is inverted by the other two). So a vector can force Z3,
but the chosen vector is itself a choice among 20 vertices, and Z3 then acts on the orthogonal
plane as a rotation: eigenvalues `ω, ω²`, a complex-conjugate pair. Over ℝ the two are distinguished
only by an orientation of that plane, so the 2-versus-3 label is an **orientation bit, the same L/R
bit as G9**, not an independent label. Result: 1 (the vector) plus an oriented doublet.

**Prym class L.** The corpus Lean file `BringPrymRiemannRochGenerations` records the stabilisers of
nonzero classes in `Pic⁰[3]` as F₃[S5]-modules: S4 and S3×S2 each fix `3² − 1 = 8` nonzero classes,
and the alternating sheet has maximal stabiliser `A4 = S4 ∩ A5` (order 12) (docstring, §3
`bringStdF3_stabilizer_subspaces`, `bringAltF3_stabilizer_subspaces`; not re-proved here). **This is
the one case where V4 does appear:** `A4 ⊃ V4`, and the A4-restriction of the triplet is its
irreducible 3, on which V4 acts by the three distinct nontrivial characters and the normaliser Z3
permutes them cyclically. That gives a canonical *set* of three labels with a Z3 cyclic symmetry,
the structure of A4 flavour models. What is still not canonical: the starting point of the cycle
(no first generation), and L itself (a choice among classes with this stabiliser; S5 permutes
them). Distinguishing members of the cycle is breaking the cyclic Z3.

Revised verdict: **a canonical unlabelled triple with a cyclic Z3 symmetry exists exactly when the
Prym class L has stabiliser A4**; a labelled triple needs the Z3 broken (a further choice), and
nothing in the corpus forces L. Status: Reading, scope (a).

Preregistration for the next step (not run): for every nonzero class in `F₃⁸` under the
corpus S5-action, tabulate stabiliser order and whether it contains V4; prediction (from the
docstring) is that A4-stabilised classes exist and form a single S5-orbit. A different outcome
would refute the claim above that L is canonical up to S5.

## Addendum 3: what survives at generic q (from the U_q(sl2) thread, PR 12057; hand-derived, not machine-checked)

Correction to item 5 above, which said no A5 label survives at `q₀`: the **Z3 part does**, as a
Hopf-algebra automorphism rather than a subgroup. `E ↦ ωE, F ↦ ω⁻¹F, K ↦ K` preserves every
relation and the coproduct, so `Z3 ⊂ k^×` acts on each module as `ω^{wt}` (a classical Cartan-torus
element, independent of q). Setting `x³ = 1` in `ch V(2) = x² + 1 + x⁻²` gives the regular
representation of Z3, equal as a Z3-character to `V(0) ⊕ V(1)`. So "1 + doublet under Z3" is
the restriction of the irreducible `V(2)` to Z3 ⊂ torus and is the same at every q including real
`q₀ > 1`. Caveat (theirs, and mine): this is an equality of Z3-characters only; no
U_q-equivariant identification exists, and V4 / A5 still do not survive (Podleś). Net: the canonical
content "1 + oriented doublet" persists at `q₀`; the A4 cyclic triple (Addendum 2) does not.

## Addendum 4: preregistered tabulation, run (split case)

`computations/probes/su2_bring_generation_label/prym_stabiliser_tabulation.py` (exact, mod 3).
Module: `D ⊕ D`, `D = V_std(F₃) ⊗ sgn`, S5 acting diagonally. This is the **split** extension only;
the corpus proves its facts for every extension of D by D but does not say which one is
`Pic⁰[3]`, so the non-split case is not covered. Nonzero classes: 6560.

| stabiliser order | contains V4 | contains Z3 | classes | S5-orbits |
|---|---|---|---|---|
| 1 | no | no | 5040 | 42 |
| 2 | no | no | 720 | 12 |
| 3 | no | yes | 480 | 12 |
| 4 | no | no | 120 | 4 |
| 6 | no | yes | 160 | 8 |
| 12 | **yes** | yes | **40** | **4** |

* V4 occurs only with stabiliser of order 12 (`A4`, 5 conjugates, each fixing the 8 nonzero classes
  the corpus records: 5 × 8 = 40). It never occurs with a smaller stabiliser.
* **Preregistered prediction partly refuted:** the A4-stabilised classes are 4 S5-orbits of size 10,
  not one. They become a single orbit only modulo the multiplicity-space symmetry `GL₂(F₃)`
  (the 8 nonzero vectors of an A4-fixed plane are one GL₂(F₃)-orbit), which is a symmetry of the
  split module but not of `Pic⁰[3]` unless the extension is split. So "L with stabiliser A4 is
  canonical up to S5" is false as stated; it is canonical up to the choice of one of 4 orbits.
* Consequence for the generation label: the cyclic-Z3 unlabelled triple exists for exactly the
  40 classes with stabiliser A4 (0.6 % of the nonzero classes); picking one is a choice of 1 in 4
  orbits (split case), then labelling needs Z3 broken.

## Addendum 5: is Pic⁰(Bring)[3] split? and which subgroups can fix a class (preregistered, run)

**Literature.** `Pic⁰(C)[3] ≅ H₁(C; ℤ/3)` (standard: the `n`-torsion of a Jacobian is `H₁(C;ℤ/n)`,
with the Weil pairing equal to the intersection form). Bring's curve is the unique genus-4 curve with
`Aut = S₅`, and the regular map `{5,4}` with 30 vertices, 60 edges, 24 pentagons has orientation-
preserving group `S₅` of signature `(2,4,5)` (Euler characteristic `30 − 60 + 24 = −6`). No published
computation of `J(Bring)[3]` as an `F₃[S₅]`-module was found; arXiv is blocked here, so this is
computed, not read.

**Method** (`pic3_split_test.py`, exact mod 3): build the cellular chain complex of the map from a
generating pair `(a, b)` of `S₅` with `a² = b⁴ = (ab)⁵ = 1`, take `H₁(C; F₃)` (dim 8, checked), with
`S₅` acting by left multiplication on darts, and compute `dim Hom_{S₅}(D, M)` for
`D = V_std(F₃) ⊗ sgn` (simple, absolutely irreducible).

**Result.**
* `dim Hom_{S₅}(D, M) = 2`, hence `M ≅ D ⊕ D`: **the extension is split** (D simple, `dim M = 8`).
  The sign twist is confirmed (Hom is nonzero with `D = std ⊗ sgn`).
* `dim M^{A4} = 2` (8 nonzero classes), matching the corpus docstring.
* Consequence: the multiplicity-space symmetry `GL₂(F₃)` is a symmetry of the module. The Weil
  pairing is (symmetric form on D) ⊗ (alternating form on `F₃²`), so the pairing-preserving module
  automorphisms are `SL₂(F₃)`, which is transitive on the 8 nonzero vectors of an A4-fixed plane.
  So the 4 S5-orbits of A4-stabilised classes (Addendum 4) are **one orbit under module
  automorphisms preserving the pairing**. These are not automorphisms of the curve (`Aut = S₅`), so
  whether the 4 orbits give equivalent covers is not settled by this.

**Which subgroups fix a nonzero class** (`pic3_subgroup_fixed.py`, same module; reproduces the
corpus docstring exactly: C5, A5, S5, S4, S3×S2 fix none; A4, `(S3×S2)∩A5`, C6 fix 8; C3 fixes 80):

| subgroup | fixed nonzero classes |
|---|---|
| C5, D5, F20, A5, S5, S4, S3×S2 | 0 |
| plain S3 on {0,1,2}, V4 `{(01),(23)}` | 0 |
| A4, `(S3×S2)∩A5`, C6, C4, normal V4, C2 `(01)` | 8 |
| C3, C2 `(01)(23)` | 80 |

**Forcing candidates.** The pentad's group (Z5, D5, F20) fixes no class, so the pentad cannot
select an L. The plain S3 on three points (the natural image of a B₃ word) fixes none, so an
electron word through `B₃ → S₃ ⊂ S₅` cannot select one in that embedding; the twisted
`(S₃×S₂)∩A₅` does fix 8. So the only structures that can pick an L are A4, `S3tw`, C6 or smaller
cyclic groups, and the corpus has no argument that selects one of them. Open; nothing is forced.

## Addendum 6: does the Bring generation-split block select A4, S3tw or C6? (preregistered, run)

The block `BringGenerationSplitAndCKMTexture` works with `S₄`, `S₃` and `S₃×S₂` (generation
projector `projGen3` is `S₄`-equivariant; `3 → 2 ⊕ 1` under `S₃`), not with their `A₅`-parts `A4`,
`S3tw`. Because the Kummer cover for `L` and `−L = 2L` is the same cover, the relevant stabiliser is
"fixes the class up to sign". `pic3_up_to_sign.py` (exact, mod 3) on `M = D ⊕ D`:

| subgroup | order | classes fixed up to sign | classes fixed exactly |
|---|---|---|---|
| A4 | 12 | 8 | 8 |
| **S4** | 24 | **8** | 0 |
| S3tw | 6 | 16 | 8 |
| S3×S2 | 12 | 16 | 0 |
| C6 | 6 | 16 | 8 |
| plain S3 on {0,1,2} | 6 | 80 | 0 |
| C3 | 3 | 80 | 80 |
| C5, F20 | | 0 | 0 |

Preregistered prediction: S4 gives the 8 A4-classes up to sign (**confirmed**); S3×S2 gives the 8
S3tw-classes up to sign (**refuted, it gives 16**: S3×S2 acts by `−1` on 8 further classes).

**Reading.** The block's own symmetry `S₄` fixes no class exactly but fixes exactly the 8 A4-classes
up to sign. So *if* the Kummer class is required to respect the block's generation `S₄` up to sign,
`L` lies in the A4-stabilised set, and the generation triplet `3` of `S₄` restricts to the
irreducible `3` of `A4`, which is the V4-characters-permuted-by-Z3 triple of Addendum 2. That is a
consistent combination, **not a selection**: the block does not state that `L` is `S₄`-invariant up
to sign; it carries the Kummer input as the zero-instance class
`BringKummerGenerationClosureHypothesis`. Requiring it is a premise. It also leaves the 40 classes
in 4 S5-orbits (Addendum 4) and does not fix a first member of the cycle. The electron-word group
(plain S3) selects only the 80 `C3`-classes, which is weaker.

**Verdict.** The block selects none of A4, S3tw, C6 by itself. It supplies a natural premise
(`S₄`-invariance of `±L`) which, if adopted, singles out the A4 classes. Whether to adopt it is a
Reading and not derived. Closed here; the open items are the premise itself and the non-canonical
starting point of the Z3 cycle.

## Addendum 8: Kummer / μ₃ / Cartier-dual reading

**Corpus.** Cartier duality exists in Lean only as the formal-group step
`LiftingDescent/Cartier.lean` (divided-power bialgebra = `Dist` of a formal group law; Leitner 2005 Prop. 4.2.7)
and the Ĝ_m logarithm (`GmLogMorphism.lean`, `ExpHalfTruncGm.lean`). The
Prym class enters `BringPrymRiemannRochGenerations.lean` as `kummerClass` with `three_torsion`
inside a hypothesis class. No file ties the Kummer sequence to the Weil pairing on Pic⁰[3].

**Standard facts used (textbook, not re-derived here; Kummer theory, Mumford *Abelian Varieties* §20,
Waterhouse, Oort–Tate for order-p group schemes):**
`1 → μ₃ → G_m → G_m → 1` gives Pic⁰(C)[3] ≅ H¹(C, μ₃) over a base where 3 is invertible, and the
Weil pairing `e₃ : J[3] × J[3] → μ₃` is alternating, nondegenerate and equivariant for automorphisms of C
(automorphisms act trivially on μ₃ over ℂ). Cartier dual of Z/3 is μ₃.

**What integration does and does not do.**
1. Two different Z/3's appear and must not be conflated: the coefficient group μ₃ (target of `e₃`, Kummer
   kernel) and the symmetry Z3 ⊂ N_{S5}(A4) cycling the A4-fixed triple. The Kummer picture
   fixes neither a first member of the Z3 cycle nor the class L.
2. Identifying μ₃ ≅ Z/3 (needed to speak of H¹ with F₃-coefficients, as in the 8-dim module M) requires a
   primitive root. Lean: `KummerRootChoiceTorsor.sq_is_other_root` proves over any integral domain that the
   two primitive roots are exchanged by x ↦ x², with `1 + x + x² = 0`. So the choice is a Z/2-torsor,
   i.e. a sign; in the pairing it is the orientation of `e₃`, the same Z/2 as the L/R parity (N37/G9).
3. So the Kummer reading **restates** the labelling ambiguity as the sign of the Weil pairing; it does not
   remove it. A genuine gain would be an independent source of orientation (e.g. complex conjugation on
   the Bring curve defined over a real form); not found in corpus, not claimed.
4. The ζ³ = 1 target (N29) is available as the arithmetic of μ₃ itself, but only conditionally on the
   premise that the Reeb step acts through μ₃; unproved.

Status: conditional only; no ruling recorded; no N row closed. Lean:
`folio/quantum-observable-universe/lean/QOU/StandardModel/KummerRootChoiceTorsor.lean` (lean-direct exit 0, no sorry).
Still open: quaternion/octonion readings, adeles/group schemes.

## Addendum 9: quaternion and octonion readings

**Quaternions (icosians, Hurwitz).** The binary icosahedral group 2I ⊂ unit quaternions (the icosians) double
covers A5; its subgroup 2T (binary tetrahedral, Hurwitz units) double covers A4 ⊃ V4, with Q8 = {±1,±i,±j,±k} covering V4.
The Z3 of the A4-normaliser is conjugation by ω = (−1+i+j+k)/2. Lean
(`HurwitzOmegaCyclesImaginaryUnits.lean`, exit 0, no sorry): ω³ = 1 and conjugation by ω sends i ↦ k ↦ j ↦ i.
So the quaternion picture is the audit's own finding in different words: the triple is {i,j,k} = the three
nonidentity elements of V4 = the A4-restricted irreducible 3, with a cyclic Z3 and no distinguished start. The icosian
structure adds nothing that selects a first member; the Z3 orientation (i→k→j vs the reverse) is again a Z/2 choice
(ω versus ω̄), the same parity as in addendum 8.

**Octonions (G2, triality).** Existing thread: [`2026-12-04-bring-s3-cover-wg2-octonion.md`](2026-12-04-bring-s3-cover-wg2-octonion.md)
realises W(G2) = S3 × Z/2 in Aut(𝕆), with S3 permuting the three complex colour lines of e₁^⊥ ≅ ℂ³.
Spectrum check on Im 𝕆 (7-dim), by hand: the generation Z3 (SO(3) = Aut(ℍ) ⊂ G2 acting on 𝕆 = ℍ ⊕ ℍℓ) has
eigenvalues 1 (×3), ω (×2), ω² (×2); the colour Z3 (cyclic permutation of the three lines plus e₁ fixed) has the
same. Equal spectra are necessary, not sufficient, for G2-conjugacy; conjugacy is **not checked**. If they are
conjugate, the generation triple and the colour triple would be identified up to the same Z/2, which is target (1)
of the relay (generation triple ≅ colour W, equivariantly). That is a candidate, not a result.

**N rows touched.** N5 (count 3 only, via the three units; the even ladder T(2,2g) is not selected), N30/N34 (only
if the conjugacy above holds, and would bind colour and generation), N37/G9 (the Z/2 of ω vs ω̄). None closed.
Literature not re-read this tranche (Conway–Smith, Baez on octonions, Dixon/Furey): cited from the existing audit only.
## Addendum 7: Lean conditional layer (`GenerationLabelConditional.lean`)

File: `folio/quantum-observable-universe/lean/QOU/StandardModel/GenerationLabelConditional.lean`
(lean-direct exit 0, no `sorry`; axioms propext/choice/Quot.sound only).

Proved: A5 class sizes sum to 60; `⟨Λ²V,Λ²V⟩ = 2` from the tabulated
character (6,−2,0,1,1), so two distinct irreducible summands; the Z3
regular-character identity `x²+1+x⁴ = 1+x+x²` when `x³=1` over any
commutative ring; and the reduction, from the corpus theorem
`bringAltF3_stabilizer_subspaces`, that S4-sign-invariance of a class in the
Prym 3-torsion is exactly membership of the A4 line `(a,a,a,a,2a)`.

Not proved, kept as a premise with no instance: `S4SignInvariant v` for the
physical Prym class. This restates the S4 premise flagged in the audit
(it is the N37 sign question in other words); nothing here is a ruling and no
row of the N table is closed. The Z3 labelling choice (first member of the
cycle) is untouched.

## Addendum 10: odd elements on the F₃ classes ±L (request from the Dirac thread)

Computed fact (`OddElementActsByMinusOnL.lean`, lean-direct exit 0, no sorry): for v on the A4 line
`(a,a,a,a,2a)` and σ ∈ S₅ with σ(4)=4, `σ·v = sgn(σ)·v`; an odd σ ∈ S₄ acts by −1, exchanging L and −L.
Scope: S₄ only; an odd element of S₅ outside S₄ is not covered by this lemma.

The Dirac thread (PR 12094/12104) finds an odd S₅ element acts a ↦ −a on its five A₅-invariant Z/5 classes (swapping
the two kernels, the rulings, and 2 ↔ 2′), and that J[2]^{A₅} = J[3]^{A₅} = 0, so no A₅-equivariant map exists
between the Z/5 twists and the F₃ Prym classes. So both sides carry "S₅/A₅ acts by −1" but on unrelated modules.
This is a shared parity, not a tie: no equivariant map, and no relation between the Dirac label and L is claimed.
The three zero Dirac classes are not read as generations.

**Addendum 10b: odd elements outside S₄ (computed on D, all of S₅).** Lean `sigma_carries_Lvec`: with
`Lvec j a` = (2a at index j, a elsewhere), any σ ∈ S₅ carries `Lvec j a` to `Lvec (σ j) (sgn σ · a)`. So an
element outside S₄ does not act on ±L at all: it carries the A₄-line of index j to the A₄-line of index σ j (the
5 conjugate A₄ lines are permuted like the 5 points), with scalar sgn σ. Example σ = (0 4): (1,1,1,1,2) ↦
(1,2,2,2,2) = −(2,1,1,1,1). The "−1" is therefore a statement about the S₄ stabiliser (σ j = j); outside S₄ the
sign is carried along with a change of line. For the Dirac thread's question, the parity bit S₅/A₅ acts on ±L
only through the scalar sgn σ together with a permutation of the five A₄-lines; there is no S₅-equivariant
identification of a single ±L with the Z/5 classes ±2 (no A₅-equivariant map exists, per their J[3]^{A₅} = 0).

## Addendum 11: Seifert base S²(2,4,5) (negative; worked by hand, one-line exact check)

Prompted by the non-hyperbolic-knots thread (PR 12129): figure-eight surgery +2 is Seifert over S²(2,4,5), the base
orbifold of Bring/S₅; Borromean (±1,±1,±1) is the Poincaré sphere S³/2I. Tests fixed beforehand:
P1, the structure carries the generation Z3 if an exceptional fibre has multiplicity divisible by 3; P2, it carries
F₃-classes like the Prym classes if H₁ has 3-torsion.

Both negative. P1: exceptional fibres are the cone orders 2, 4, 5, none divisible by 3 (consistent with the
point-stabiliser result of addendum 2); the Z3 of A₄ is an element of the S₅ quotient, not isotropy of the base.
P2: p-surgery on a knot has H₁ = Z/|p| (standard fact, not re-derived), so figure-eight +2 gives Z/2, and the Poincaré
sphere has H₁ = 0. The Poincaré sphere's π₁ = 2I does contain Z3, but its base is S²(2,3,5), a different orbifold.

Status: worked by hand; the exact-integer check `computations/probes/su2_bring_generation_label/seifert_245_check.py`
only re-states the arithmetic on the cone orders and H₁ orders and does not compute the Seifert invariants of
figure-eight +2. No ruling, no N row changed.

## Addendum 12: library source for the {5,4} map and the S₅ action

Library paper `library/arxiv-2402.08782v1` (Hecke–Farey coordinates for Bring's surface; Thm 1 and §2, §9).
It proves there is a unique regular map of type {5,4} of genus 4 with automorphism group S₅, and gives the
epimorphism Γ(2,5,4) → S₅, X ↦ (1 5), Y ↦ (5 4 3 2 1), Z ↦ (2 3 4 5), kernel a surface group of index 120
(Bring's surface = H/H₄(5); counts 30 vertices, 60 edges, 24 faces, χ = −6). These counts match the map built in
`pic3_split_test.py` (addendum 5), so the construction there is the same map as the paper's. Note the cone generators
X (order 2) and Z (order 4) map to odd permutations and Y (order 5) to an even one, consistent with the
point-stabiliser result (Z5/Z4/Z2 only, no Z3). The paper's explicit 24-vertex Hecke–Farey coordinate table and side
pairings (its Table 3) were not used here: I checked only the theorem and generators, not that the script's S₅
action equals the paper's under an explicit isomorphism. That identification is the remaining step.

## Addendum 13: adeles and group schemes

**Corpus check (what exists).** The adelic substrate is an abstract interface only
(`QOU/BringsSurface/AdelicSubstrate.lean`, `AdelicBaseRing`: a carrier with an archimedean projection and per-prime
projections; no instance constructed, no Tate trace or Arthur–Selberg trace formula anywhere in `docs/` or the
Lean tree). The mass tower is the Hecke-algebra Markov trace, not an adelic trace formula, so there is no mass tower
or trace formula on the full adeles in the corpus. Finite constant group schemes (A4, S3, A5, S5, C6) are in the open
PR 12169 (functor of points; sheaf property a hypothesis there), not yet on `main`; not used here.

**New positive observation (textbook cyclotomic theory; Lean `CubeRootFrobeniusSwap.lean`, exit 0, no sorry).**
For x³ = 1, x^p = x^(p mod 3): Frobenius at p ≡ 1 (mod 3) fixes the cube roots of unity, and at p ≡ 2 (mod 3) it
swaps the two primitive roots (x ↦ x²). The same swap at the real place is complex conjugation. So the Z/2 sign of
addendum 8 (the choice of primitive root, equivalently the orientation of the Weil pairing) is the character
χ₃ = (·/3) of Gal(ℚ(ω)/ℚ), seen locally at each prime and at ∞. This does not derive the sign. It relocates it: the
orientation bit is the nontrivial element of Gal(ℚ(ω)/ℚ), and complex conjugation realises it at the archimedean
place, which fits the earlier hint that a real structure on the Bring curve would be an independent orientation source.
Whether the Bring curve's real structure picks +L or −L is not computed.

Status: conditional/observational; no ruling; no N row closed.

**Addendum 13b (group-scheme framing, from PR 12169, now on main).** Constant C₃ and μ₃ are different over ℚ:
μ₃ is the twist of the constant group scheme by χ₃, split over ℚ(ω). The constant group is
`PU (Multiplicative (ZMod 3)) S` in `MathlibExt/ConstantGroupScheme.lean`; the χ₃ twist is a Galois cocycle, the
setting of `MathlibExt/AffineGroupTorsors.lean` (`ptsCocycleTorsor`, sheaf property a hypothesis). Only functors of
points are built there, not Hopf algebras. The Lean proof of addendum 13 uses neither file; this is framing only.

## Addendum 14: does the real structure of Bring's curve pick +L or −L? (preregistered; negative, by structure)

**Preregistration (written before the Lean):** the real structure `c` is F₃-linear on M = D ⊕ D, so it cannot pick
the sign of L; it can at most pick the pair ±L (a real versus anti-real line in the multiplicity plane). Falsifier:
a computation showing `c` sends `L` to `−L` while fixing a nonzero class that is its own negative (impossible by
linearity), or an equivariant `c` acting non-linearly.

**Setting (assumed, not derived here):** Bring's curve has the ℚ-model Σxᵢ = Σxᵢ² = Σxᵢ³ = 0 in ℙ⁴ with S₅
permuting coordinates, so complex conjugation `c` commutes with S₅. By Schur on M = D ⊗ F₃², `c` is a matrix `C` on the
multiplicity plane, `C² = 1`. Since `c` inverts μ₃, the Weil form is reversed, so `det C = −1`.

**Result (Lean `RealStructureCannotPickSignL.lean`, exit 0, no sorry):** over F₃, `C² = 1` and `det C = −1` force
`trace C = 0`, so `C` is a reflection with eigenvalues ±1: M splits as D₊ ⊕ D₋ (real and anti-real parts). Of the 8
classes in an A₄-fixed line tensor F₃² (addendum 4), two are real (±L₊), two anti-real (±L₋), and four are swapped in
pairs by `c`. And any F₃-linear map fixing L fixes −L, so `c` selects at most the pair ±L, never the sign. So the
real structure gives a canonical *pair* (the real line) but not +L versus −L. The orientation bit stays outside it: it is the
swap of ω and ω² under `c`, the same Z/2 as addendum 13, now seen as `c` acting on μ₃, not on L.

Status: negative by structure, conditional on the two assumptions above (the ℚ-model with commuting S₅, and
`c` inverting μ₃). Not computed from the explicit curve; the second bullet that exactly two of eight are real follows
from the matrix form and not from enumeration. No ruling, no N row closed.
