# N-table: the four held reductions (N30→N34, N9+N26, N34+N35, N36), 2026-12-07

Owner, 2026-12-07: *"keep trying to close gaps"*. The owner retired N29 and N31 and held four reductions "for more checking", because their confidence was medium or medium-low. This audit closes the specific gap behind each one. It builds on the [words and orientation audit](2026-12-07-n-table-words-orientation.md) (N9, N26) and the [colour and flavour audit](2026-12-07-n-table-colour-flavour.md) (N30, N34, N35/N36). Milestone `qou-nt00`.

**Nothing in the register, in any block, in any number or in `q₀` is changed here.** Each section ends with the exact question for the owner's card. No measured value enters any statement or proof. The photon is `1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹`, and the electron is `σ₀σ₁σ₀ ∈ B₃`. The antiparticle is the CP image (mirror plus dual weights), and N32 is a named readout at `q⁻¹`. None of these is used beyond its statement.

## Summary

| Held reduction | Gap that kept confidence down | Result | New Lean | Confidence before → after | Recommended card option |
|---|---|---|---|---|---|
| (a) N30 into N34 | Was "the singlet channel" forced, or a further choice? | Given N34's volume form, the singlet reading is the **unique** multiplicative colour factor. The unrestricted trace is not multiplicative unless `(q²+1)²(q⁴+1) = 0` (exact obstruction). What remains is "a colour factor is read on a one-dimensional channel", which is what "colour (gauge) object" means. | `ColourSingletUniqueCharacter` | medium → **medium-high** | Merge, with that sentence moved into N34 |
| (b) N9 + N26 | (i) Does N35/N36 use N9 for more than the name? (ii) The three-strand non-split case needs `μ̄(123)` | (i) **Name only.** In N35/N36 a "quark" is an even-subset state (a colour–isospin strand *pair*), not N9's strand. N9's weight clause is used substantively elsewhere (labelled mass, nucleon sectors, N33). (ii) **Closed.** Every pure 3-braid word of length ≤ 6 with pairwise `lk = 0` is the identity or has `μ̄(123) = ±1`. The non-identity ones of length 6 are exactly the four vertex cubes `V³`, the first of which is the baryon word. | `ThreeStrandPureBraidMilnor` | medium-low → **medium-high** (rule); the weight clause needs a home | Merge "strand = component" and "unknot" into the pure-braid rule; keep the weight clause as part of the labelled-mass labelling; drop the N35/N36 → N9 edge |
| (c) N34 + N35 | Is "rank three" really the same datum as "5 strands"? | **Yes, and stronger.** `Λ³W ≅ 1` already says rank three (`C(k,3) = 1 ⇔ k = 3`). With `Λ²V ≅ 1` this gives `5`. N34's volume form, N35's count and the `ℤ/16` minimality are three equivalent forms of one condition. This holds only in the `W ⊕ V` reading: in the `W ⊠ V` reading there is no `5`. | `ColourVolumeFormStrandCount` | medium → **high** (math), **medium-high** (merge, because of the reading) | Merge: N35's count becomes a consequence of N34 |
| (d) N36 to a cited premise | Which pair classes are forced, stated precisely | **Forced:** W–W pairs inside a colour singlet (all three pairs, from N34 plus the braid relation), and bonded V–V pairs (`BondWordFermiChannel`). **Convention:** mixed W–V pairs (Klein). **Left:** the two-strand pair content of a generation, `Λ²5` against `Sym²5` (the slots `u^c ∈ Λ²W`, `e^c ∈ Λ²V`, and the sextet that is excluded). That is exactly Pauli's principle. | `MatterPairChannelClasses` | medium → **high** (that the remainder is exactly Pauli) | Move to a cited premise (Pauli 1940; spin–statistics) |

If every recommendation is taken, then N30, N35's separate count and N26's separate statement retire, and N36 becomes cited. Counting stays with the parent.

## New Lean

All files are under `folio/quantum-observable-universe/lean/QOU/StandardModel/`. None has `sorry`, a new `axiom` or `native_decide`. They are not yet in any import list or block. Commands and axioms are in [§ Build](#build).

| File | Headline theorems | Axioms |
|---|---|---|
| [`ColourSingletUniqueCharacter.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/ColourSingletUniqueCharacter.lean) | `char_gen_eq`, `char_val_cases`, `char_val_eq`, `word_mul_singlet`, `colourFactor_eq`, `colourFactor_unique`, `singlet_not_trivial`, `markov_not_character` | propext, Quot.sound |
| [`ThreeStrandPureBraidMilnor.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/ThreeStrandPureBraidMilnor.lean) | `vertexCube_eq_borromean`, `vertexCube_pureLkZero`, `vertexCube_nontrivial`, `vertexCube_mu`, `short_pure_lkZero_trivial`, `length_six_classification`, `upto_six_dichotomy` | none (`decide +kernel`) |
| [`ColourVolumeFormStrandCount.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/ColourVolumeFormStrandCount.lean) | `choose_three_eq_one_iff`, `choose_two_eq_one_iff`, `count_of_volume_forms`, `three_premises_coincide`, `seven_no_degree_three_volume`, `box_reading_no_five` | ⊆ propext, Classical.choice, Quot.sound |
| [`MatterPairChannelClasses.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/MatterPairChannelClasses.lean) | `common_eigen`, `eigen_val_cases`, `mixed_channel_torsion`, `outer_pair`, `baryon_pairs_forced`, `mixed_block_dim` | ⊆ propext, Quot.sound |

---

## (a) N30 into N34: the colour factor read on the colour singlet

**Literature.**
- One-dimensional representations of the Hecke algebra `H_n(q)`. A character sends every generator to the same root of `x² = (q − q⁻¹)x + 1`, so it is `q` (the trivial, symmetric one) or `−q⁻¹` (the sign, antisymmetric one). See Jones, *Hecke algebra representations of braid groups and link polynomials*, Ann. of Math. 126 (1987) 335 (`jones1987`), and Kassel–Turaev, *Braid Groups*, §4.1 (`kassel2008`).
- Observables of a gauge object are its invariants: Doplicher–Haag–Roberts (`doplicher-haag-roberts1971`) and Doplicher–Roberts, Invent. Math. 98 (1989) 157 (`doplicher-roberts1989`). The colour-singlet hypothesis is Greenberg 1964 (`greenberg1964`).
- For `SL₃`, the invariant of `W^{⊗3}` is the determinant, which lies in `Λ³W` (classical invariant theory).

**What was missing.** The [colour–flavour audit](2026-12-07-n-table-colour-flavour.md) §1 argued in words that N30 adds only *which* channel is read. It had no statement that, once N34 is given, no other reading is compatible with the trace. That left open whether "singlet" was a second choice.

**What is proved** (`ColourSingletUniqueCharacter`). The setting is a commutative ring `R`, a unit `q` with `q·qi = 1`, and an `R`-algebra `A` with Hecke generators `g₀, g₁` satisfying the braid relation.
1. *There are two candidate factors.* Every `R`-algebra map `χ : A → R` has `χ g₀ = χ g₁` (`char_gen_eq`). This needs no domain hypothesis, only the invertibility of the generators. The common value satisfies `(χg − q)(χg + qi) = 0` (`char_val_cases`). Under the named hypothesis `NoZeroDivisors R`, it is `q` or `−qi` (`char_val_eq`).
2. *N34 selects the sign channel, and the factor is then unique.* N34's volume form is reached through the antisymmetriser, which is the cable symmetriser at `−q⁻¹` (`ColourWeightFromTrace.alt_hqh`, `tr_singlet`). For any `P` with `gᵢP = −qi·P`, every braid word acts by `word w · P = signChar w • P`, with `signChar w = (−q⁻¹)^{n₊}(−q)^{n₋}` (`word_mul_singlet`). This is the register's baryon factor. Every linear `T`, the Markov trace included, then reads `T(word w · P) = signChar w · T(P)` (`colourFactor_eq`). If `P` has no `R`-torsion (a named hypothesis), any factor `F` with `word w · P = F(w) • P` equals `signChar` (`colourFactor_unique`). The trivial channel cannot hold the singlet: if both held on one vector, `[2]•P = 0` (`singlet_not_trivial`).
3. *Exact obstruction.* Suppose `z = tr g` and `z·[3] = q³` (the `sl₃` parameter), and the full trace were multiplicative on a generator, `(z − q)(z + qi) = 0`. Then `(q² + 1)²(q⁴ + 1) = 0` (`markov_not_character`), over any commutative ring. So, away from the primitive 4th and 8th roots of unity, the unrestricted Reshetikhin–Turaev reading of the colour sub-braid is **not** a colour factor of this kind. A one-dimensional channel has to be named, and given N34 there is only one.

**What remains.** One sentence: "the colour factor is multiplicative, that is, read on a one-dimensional channel (`Hom(1, −)`)". This is the DHR meaning of calling `W` a *colour* (gauge) object, and N34 already uses the word "colour". The meson value `q^{−16/3}` (the evaluation channel of `W ⊗ W̄`, a ribbon twist) is not covered by this file. There the channel is unique because `Hom(1, W ⊗ W̄)` is one-dimensional by duality, but that is not formalised.

**Confidence.** It was medium; it is now **medium-high**. Uniqueness and the obstruction are proved. The merge depends only on writing the multiplicativity sentence into N34.

**Owner question (card).** Merge N30 into N34? N34 would then read: "`W` is a colour (gauge) object: volume form `Λ³W ≅ 1`, non-self-dual, and a hadron's colour factor is read on a one-dimensional channel (DHR)". The baryon factor becomes a Reading (`colourFactor_unique`, `markov_not_character`). The options:
- **A**, merge (recommended);
- **B**, keep N30 as its own row, citing `ColourSingletUniqueCharacter` in its text;
- **C**, keep N30 and also ask for the meson twist to be formalised first.

If the owner says nothing, nothing changes (B in effect).

---

## (b) N9 with N26: one pure-braid constituent rule

**Literature.**
- Artin's representation `B_n → Aut(F_n)` is faithful: Artin, *Theorie der Zöpfe*, Abh. Math. Sem. Hamburg 4 (1925) 47; Birman 1974, ch. 1 (`birman1974`). Pure braids and closures: Birman, §1.4.
- Milnor's `μ̄` invariants. For the closure of a pure braid they are the Magnus coefficients of the longitudes. With every pairwise linking number zero, `μ̄(123)` is an integer, and it is nonzero for the Borromean rings: Milnor, *Link groups*, Ann. of Math. 59 (1954) 177 (`milnor1954`); Habegger–Lin, J. AMS 3 (1990) 389 (`habegger-lin1990`); Murasugi, Trans. AMS 124 (1966) 94.
- `μ̄` with indices on both sides of a splitting sphere vanishes, so `μ̄(123) ≠ 0` means non-split (Milnor 1954).
- Fewest crossings among three-component non-split links gives the 3-chain, not the Borromean rings (Rolfsen 1976, `rolfsen`). This is why the rule has to prescribe pairwise linking.
- Georgi–Glashow `5 = 3 ⊕ 2` and the quark doublet `W ⊗ V ⊂ Λ²5` (`baez-huerta2010`).

### (b-i) Does N35/N36 use N9 for more than the name?

**Method.** I grepped every block and Lean file that cites `named-choice-n9`, mentions "N9", or uses a quark strand. I then read the N35/N36 chain block by block and import by import.

**Blocks citing N9:** `intro-named-choices` (the rows N9, N26, N33, N35/N36, N42, and the retired N4 and N10), `intro-eightfold-status` (via N42 and the eightfold rows) and `intro-sm-26-parameters` (via N42, and the quark-mass row through N33). No block outside the introduction cites N9 directly.

**The N35/N36 chain** is `prop:hecke-sign-channel-is-fermi` → `prop:fermi-pair-wedge` → `prop:neutral-lepton-fixes-charges`, then `prop:even-strand-generation`, `prop:slot-from-even-shape`, `prop:strand-slot-separates-gen1` and `BondWordFermiChannel`. Its Lean is `EightfoldWay/{HeckeSignChannelIsFermi, FermiPairWedge, NeutralLeptonFixesCharges, SlotFromEvenShape, StrandSlotSeparatesGen1}` and `StandardModel/BondWordFermiChannel`.
- None of these files imports a quark-strand file.
- The word "quark" in them means one of two things:
  - an **even subset** `S ⊆ {0,…,4}` meeting the colour strands once or twice (`SlotFromEvenShape.IsQuark`);
  - an element of the eight-state type `Gen1Quark` (`ChiralityIndependentOfCrossing`), with its Georgi–Glashow slot.
- In that reading the left quarks `u, d` are the wedges `{c,3}, {c,4}`, a colour strand *paired* with an isospin strand. This is not N9's single strand carrying a weight of `V`.
- `HeckeSignChannelIsFermi`, `FermiPairWedge` and `BondWordFermiChannel` never mention quarks.

**Verdict on the edge: name only.** N35/N36 depends on N9 only through the word "quark", and in fact means a different object by it. The same holds for N42's "rests on N9": its chain is `NeutralLeptonFixesCharges`, which uses the weights of `5 = C ⊕ V`.

**Where N9 is used for more than its name.** Its weight clause, "a strand carries a weight `T₃ = ±½` of `V`", is used substantively in the labelled-mass and nucleon chain:
- `def:labelled-mass-trace` (a quark strand is `W ⊠ V`);
- `def:up-quark` and `def:down-quark` (pivotal line `K = q^{−2T₃}`);
- N33's sectors `udd`/`uud`;
- Lean such as `Nuclear/QuarkWeightTrace` (three quark strands, each a `U_q(sl₂)` weight), `Nuclear/NucleonDownQuarkStrand`, `Nuclear/FlavourC1LabelledTrace`, `BraidsAndKnots/QuarkStrandConsequences` and the retired N4 (`NamedChoiceReductions`).

So the weight clause cannot be absorbed into N35. It is the labelled-mass labelling of a strand, and it is consistent with the colour–flavour audit's flag that the labelled mass uses `W ⊠ V` while the Fermi wedge uses `W ⊕ V`.

### (b-ii) The three-strand non-split case

**What was missing.** The [words audit](2026-12-07-n-table-words-orientation.md) (N26, "Not done") noted that the pure-braid rule on three strands needs a non-split condition, and that `StrandComponentLedger` cannot see one: the Borromean word has all pairwise `lk = 0`.

**What is proved** (`ThreeStrandPureBraidMilnor`, by `decide +kernel`, no axioms at all).
- The Artin action on `F₃` is implemented with exact free reduction. From it the file reads the longitudes `λⱼ` (with `β(xⱼ) = λⱼxⱼλⱼ⁻¹`), the linking numbers (degree-one Magnus coefficients) and `μ̄(123)` (the `X₀X₁` coefficient of `λ₂`).
- `vertexCube_*`: the four cubes `V³` of the four neutral vertices `σ₀σ₁⁻¹, σ₀⁻¹σ₁, σ₁σ₀⁻¹, σ₁⁻¹σ₀` are pure, have every pairwise `lk = 0`, are not the identity, and have `μ̄(123) = 1, 1, −1, −1`. The first is the ledger's `borromean` word (`vertexCube_eq_borromean`, by `rfl`).
- `short_pure_lkZero_trivial`: every word of length `< 6` that is pure with pairwise `lk = 0` is the identity braid. By Artin's theorem its closure is the three-component unlink, which is split.
- `length_six_classification`: among all `4⁶ = 4096` words of length 6, the pure, pairwise-`lk = 0`, non-identity ones are **exactly** the four vertex cubes.
- `upto_six_dichotomy`: every pure, pairwise-`lk = 0` word of length `≤ 6` is either the identity (split) or has `μ̄(123) = ±1` (non-split).

An exact enumeration in Python with the same definitions, which is not Lean, extends the dichotomy to length 8:

| Length | Pure | Pure, `lk = 0` | Identity | `μ̄ = +1` | `μ̄ = −1` |
|---|---|---|---|---|---|
| 2 | 8 | 4 | 4 | 0 | 0 |
| 4 | 96 | 28 | 28 | 0 | 0 |
| 6 | 1408 | 248 | 244 | 2 | 2 |
| 8 | 22016 | 2556 | 2412 | 72 | 72 |

(Odd lengths have no pure words.) The script is a direct transcription of the Lean `act`, `longitude`, `mag1`, `mag2` and `isTrivial`.

**Consequence.** On three strands the rule "one strand per constituent; the shortest pure braid with the prescribed pairwise linking, non-split" with pairwise linking `0` returns the vertex cube, which is the baryon word (the former N3, derived from N1/N2). So the three-strand case is a theorem and not a further choice. Word length bounds the crossing number but is not equal to it; the statement is about braid words, which is what the rule is about. "Unknot" for each strand was already derived (`borromean_restrict_single`).

**Confidence.** It was medium-low. It is now **medium-high** for the rule (both open checks are done). The remaining question is where to put N9's weight clause.

**Owner question (card).** Adopt one **pure-braid constituent rule**: "one strand per constituent; a hadron or lepton word is the shortest pure braid with the prescribed pairwise linking, non-split". It replaces N26 and the constituent and unknot clauses of N9, and the three-strand case is recorded as a theorem (`length_six_classification`, `upto_six_dichotomy`). N9's weight clause ("a quark strand carries a weight of `V`") then:
- **A**, moves into `def:labelled-mass-trace` as the definition of the strand label `W ⊠ V`, and the N35/N36 → N9 and N42 → N9 edges are dropped as nominal (recommended);
- **B**, stays as a slim N9 row ("quark strand label `W ⊠ V`"), with the merge of N26 only;
- **C**, keep both rows as they are, recording the new Lean in their text.

If the owner says nothing, nothing changes (C in effect). Separately, the edges N35/N36 → N9 and N42 → N9 are nominal under every option.

---

## (c) N34 with N35: one count premise

**Literature.**
- The exterior power `Λʲ` of a free module of rank `k` is free of rank `C(k, j)`: Bourbaki, *Algèbre*, ch. III, §7.8, cited from memory and not in `references.bib`. So `ΛᵏX ≅ 1` is the volume form of a rank-`k` object, and `Λ³W ≅ 1` makes `W` rank three, as `Λ²V ≅ 1` makes `V` rank two. The block `def:flavoured-quantum-observable-universe` says the same in words ("the volume constraint `Λ³W ≅ 1` forces `n = 3`").
- `5 = 3 ⊕ 2` and `S(U(3) × U(2))` as the structure group of the splitting: Georgi–Glashow 1974 and Baez–Huerta 2010 (`baez-huerta2010`).
- The `ℤ/16` anomaly and the least anomaly-free chiral strand count: García-Etxebarria–Montero 2019 (`garciaetxebarria2018`), and `ColourRankZ16Chirality`.

**What was missing.** The colour–flavour audit §4 stated "rank `W` = 3 is the same datum as 5 strands, given rank `V = 2`", but did not state precisely in what sense the data coincide, nor which of the two is the primitive one.

**What is proved** (`ColourVolumeFormStrandCount`, natural-number arithmetic).
- `choose_three_eq_one_iff`: `C(k, 3) = 1 ⇔ k = 3`. `choose_two_eq_one_iff`: `C(k, 2) = 1 ⇔ k = 2`.
- `count_of_volume_forms`: the volume forms of `W` and `V` give `rank W + rank V = 5`.
- `three_premises_coincide`: for `n ≥ 2` strands with weak rank two, three conditions are equivalent: "`C(n−2, 3) = 1`" (N34's volume form on the colour block), "`n = 5`" (N35's count) and "`n` is the least chiral count free of the `ℤ/16` anomaly" (`isLeast_five`).
- `seven_no_degree_three_volume`: `7` passes the anomaly test, but its colour block has no degree-three volume form. The anomaly test alone does not pick 5; the volume form does.
- `box_reading_no_five`: in the `W ⊠ V` reading a strand has dimension `rank W · rank V`, which is even, so the count 5 does not arise.

**Finding.** The direction is the reverse of the held proposal. N34's volume form already **is** "rank three". With the derived rank two of `V`, N35's count `5` is then a *consequence* of N34; it is not a separate premise to merge with N34's rank. Bring's `S₅` (`prop:strand-count-from-bring`) and the `ℤ/16` minimality become consistency checks of the same number. This holds in the `⊕` reading, where a strand is either a colour strand or an isospin strand (the Fermi-wedge chain). In the `⊠` reading (labelled mass) the number 5 has no meaning, so the row must say which reading it means. That is the flag of the colour–flavour audit §5.

**Confidence.** It was medium. It is now **high** for the mathematics, and **medium-high** for the merge, because the merged row has to name the `⊕` reading.

**Owner question (card).** Merge N35's content into N34: "`W` has a volume form in degree three and is non-self-dual (the `SU(3)` datum); the generating object `5 = W ⊕ V` and its count follow (`count_of_volume_forms`, `three_premises_coincide`)". `W` versus `W̄` is recorded as a convention, like N37. The options:
- **A**, merge, naming the `⊕` reading (recommended);
- **B**, merge, and also cite Bring `S₅` and `isLeast_five` as consistency checks;
- **C**, keep both rows.

If the owner says nothing, nothing changes (C in effect).

---

## (d) N36 as a cited premise

**Literature.**
- Spin and statistics: Pauli 1940; Guido–Longo, CMP 172 (1995) 517; DHR statistics (`doplicher-haag-roberts1971`).
- Hecke symmetries and their quantum exterior and symmetric algebras, and the super-type alternatives `GL(m|n)`: Gurevich, Leningrad Math. J. 2 (1991) 801.
- The Klein transformation that removes commutation-versus-anticommutation between *different* fields: Araki, J. Math. Phys. 2 (1961) 267; Streater–Wightman, *PCT, Spin and Statistics, and All That*, §4-4.
- None of Pauli, Guido–Longo, Gurevich, Araki or Streater–Wightman is in `references.bib`; all are cited from memory.

**What was missing.** The colour–flavour audit §6 gave the forced classes in words, and its W–W argument used "the symmetric algebra has no `SL_k` invariant" without Lean.

**What is proved** (`MatterPairChannelClasses`, over a module `M` of a commutative ring, with `g₀, g₁ ∈ End_R(M)`, the braid relation and the Hecke relation).
- `common_eigen`: if `g₀x = a·x` and `g₁x = b·x`, then `ab(a − b)·x = 0`. `mixed_channel_torsion`: one adjacent pair in `−q⁻¹` and the next in `q` force `[2]·x = 0`.
- `baryon_pairs_forced`: let `x` be in the `−q⁻¹` channel of the pair `(0,1)` (N34: the volume form is the antisymmetriser) and an eigenvector of `g₁` (the singlet line is one-dimensional), and let `x` have no `R`-torsion (named). Then `g₁` acts by `−q⁻¹`, and so does the outer crossing `g₁g₀g₁⁻¹` (`outer_pair`). **All three W–W pairs of a colour singlet are in `−q⁻¹`, from N34 and the braid relation alone, without N36.** This replaces the symmetric-algebra argument with a short ring-level one.
- `mixed_block_dim`: the colour–weak block has dimension `3·2 = 6` in both `Λ²(W ⊕ V)` (`3 + 6 + 1 = 10`) and `Sym²(W ⊕ V)` (`6 + 6 + 3 = 15`).

**Precise statement of the classes.**

| Pair class | Status | Reason |
|---|---|---|
| W–W, the three pairs of a colour singlet (baryon) | **Forced** | `baryon_pairs_forced` (N34 and the braid relation) |
| V–V, bonded (the nucleon–nucleon bond word) | **Forced** | `BondWordFermiChannel` (the cup–cap ruling of 2026-12-07) |
| W–V, mixed | **Convention** | The content is the same `W ⊗ V` in either channel (`mixed_block_dim`); at `q = 1` the choice is a Klein transformation |
| The two-strand pair content of one generation, `Λ²5` against `Sym²5`: the W–W slot `u^c ∈ Λ²W` (against the colour sextet `Sym²W`), the V–V slot `e^c ∈ Λ²V` (against the triplet `Sym²V`), and unbound identical pairs in general | **Left: Pauli** | Not forced. Cubic-trace cancellation does not exclude `Sym²5` (`prop:fermi-pair-wedge` item 4: `270c = 30a` has solutions), and the super-type Hecke symmetries are an algebraic alternative |

**Confidence.** It was medium. It is now **high** that the remainder is exactly the exclusion principle for the two-strand content of a generation.

**Owner question (card).** Move N36 to a **cited premise** (Pauli 1940; Guido–Longo 1995), recording the forced classes as Readings (`baryon_pairs_forced`, `BondWordFermiChannel`) and the mixed class as a Klein convention? The options:
- **A**, cited premise (recommended);
- **B**, keep N36 as a counted choice, worded as "the pair content of a generation is `Λ²5`", with the table above in its text.

If the owner says nothing, nothing changes (B in effect).

---

## Build

These were compiled lean-direct against the restored `qou-v4-24-0` Mathlib oleans, with `LEAN_NUM_THREADS=1 nice -n 19` and `LEAN_PATH=/tmp/apcp_out:/tmp/cpwork/out:/tmp/wo_out:$(cat /tmp/leanws/lp.txt)`. The commands were `/tmp/apcp_scripts/build.sh QOU.StandardModel.<Module>` for each module, and a direct `lean -j1 QOU/StandardModel/<Module>.lean -o /tmp/apcp_out/...` for three of them. The helper compiled `StrandComponentLedger` and `ColourRankZ16Chirality` into `/tmp/apcp_out` first, because Lean resolves the `QOU` root in the first `LEAN_PATH` entry that contains it.

| Module | Exit | Time |
|---|---|---|
| `QOU.StandardModel.StrandComponentLedger` (dependency) | 0 | 3 s |
| `QOU.StandardModel.ColourRankZ16Chirality` (dependency) | 0 | 4 s |
| `QOU.StandardModel.ColourSingletUniqueCharacter` | 0 | 5 s |
| `QOU.StandardModel.ThreeStrandPureBraidMilnor` | 0 | ≈ 110 s (kernel enumeration of 4⁶ words) |
| `QOU.StandardModel.ColourVolumeFormStrandCount` | 0 | 3 s |
| `QOU.StandardModel.MatterPairChannelClasses` | 0 | 5 s |

`#print axioms` on every headline theorem gives a subset of `{propext, Classical.choice, Quot.sound}`. The `ThreeStrandPureBraidMilnor` theorems depend on no axioms. `lake build QOU` was not run, and no aggregator import was added.

## Not done

- The meson colour factor `q^{−16/3}` (the evaluation channel of `W ⊗ W̄`) as a uniqueness statement.
- The dichotomy of (b) in Lean beyond length 6. Length 8 is a Python enumeration only.
- `Λʲ` of a free rank-`k` module has rank `C(k, j)`: this Mathlib build has no finrank lemma for exterior powers, so (c) uses the binomial form and cites Bourbaki.
- Pauli 1940, Guido–Longo 1995, Gurevich 1991, Araki 1961, Streater–Wightman, Murasugi 1966, Artin 1925 and Bourbaki *Algèbre* III are not in `references.bib`. Their entries must be checked before any of this enters a block.
