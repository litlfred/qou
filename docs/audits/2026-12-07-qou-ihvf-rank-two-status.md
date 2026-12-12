# qou-ihvf: where rank two of the fibre stands (2026-12-07)

Bean `qou-ihvf` (critical, milestone `qou-nt00`), issue litlfred/qou#12554. Read on branch `claude/n-table-next-2026-12-07`, at main `779a1e3f18`. This audit changes no existing file. It adds one Lean file, and it drafts the rewordings below for the owner to approve.

## Verdict

- **Done-when (b) is met.** The owner made rank two a named choice: card 2026-12-07 17:12Z, answer *"A: Growth (G) named choice, PR"*, recorded in `docs/coordination/owner-rulings.md` row 19. Register row **N46** (`conj:fibre-polynomial-growth`) says that the axioms do not fix the rank, that given N46 the rank is two, and that N46 replaces fibre-rank naturality as the stated hypothesis.
- **Done-when (a) is not met, and the axioms as written cannot meet it.** Bichon's fibre functors of every rank `n ≥ 2` satisfy them (`docs/audits/2026-12-07-rank-two-gap-growth-route.md` §1).
- **Rank two is proved from N46** in sorry-free Lean over `ℤ`, with no `q`. Two steps are not formalised:
  - that a fibre functor gives an additive, multiplicative rank. This is the standard rank of free modules.
  - the Clebsch–Gordan rule of the Temperley–Lieb category. In Lean it is the hypothesis structure `ClebschGordan`.
- **What remains is labelling.**
  - 12 sentences still call rank two forced or derived without "given N46". 5 more are only conditional and should name N46.
  - 3 `lean.ref` pointers still name theorems that take `C(n,2) = 1`, or the class `RankNaturality`, as a hypothesis.
  - The owner must decide whether the cone of about 546 provable blocks is labelled through the graph (the `uses` edge to `conj:fibre-polynomial-growth`) or block by block.

## 1. Is rank two derived from N46 on main, and is the Lean real?

| Block | Lean behind it | Real proof? | Hypothesis that still carries the count |
|---|---|---|---|
| `conj:fibre-polynomial-growth` (N46) | `QOU/BraidsAndKnots/FibreRankGrowth.lean`: `polyBounded_iff_eq_two`, `eq_two_of_polyBounded`, `eq_succ_of_two`, `two_pow_le_of_three_le`, `fibreRanks_of_clebschGordan`, `rank_two_of_clebschGordan`, `rankNaturality_of_polyBounded` | Yes. Sorry-free, with axioms `propext`, `Classical.choice` and `Quot.sound`. Recompiled here lean-direct (exit 0). | None. N46 itself is the hypothesis `PolyBounded`. The recurrence enters as `FibreRanks`, or as `ClebschGordan` plus `RankDatum`. |
| `prop:transcription-fibre-rank-two` | `lean.ref` is `QOU.Core.FunctorialModels.rank_two_and_emergent_unitarity` | For item 1 it proves only the arithmetic `n.choose 2 = 1 ↔ n = 2`. Item 1 has no hypothesis field, and the identification of the specialised volume quotient with `Λ²_S(Sⁿ)` is not formalised. Item 2 (unitarity) is a full proof. | Item 3, rank two from N46, is proved in `FibreRankGrowth`, but the block's `lean.ref` does not point there. |
| `lem:volume-from-rigidity` | `lean.ref` is `QOU.volume_from_rigidity_conditional`, in the sibling `quantum-observable-universes/volume-from-rigidity.lean` (`validation: not_checked`). It takes `[RankNaturality n s 1]`. `QOU/Core/volume_from_rigidity.lean` keeps the field `exterior_rank_eq_one : exteriorSquareDim (rank V) = 1` of `SymplecticSelfDualContext`. | The step "Λ²V ≅ 1 gives n = 2" is still a hypothesis: the count `C(n,2) = 1`. The canonical instance sets `rank _ := 2`, a constant, so it witnesses consistency and nothing more. | Yes. The field `exterior_rank_eq_one`, or `RankNaturality`. |
| `thm:su2-emergence` | `lean.ref` is `QOU.su2_emergence_rank_forced` (`Core/SU2EmergenceRankForced.lean`) | The subgroup half is a real proof. The rank half is `(exteriorSquareDim_eq_one_iff N).mp hvol`. | Yes. `hvol : exteriorSquareDim N = 1` is the count, taken as an input. |

**Answer.** On main, rank two is derived from N46 with a real Lean proof, `FibreRankGrowth`. The `lean.ref` of the two hub blocks, `lem:volume-from-rigidity` and `thm:su2-emergence`, still names theorems that take `C(n,2) = 1` (or `RankNaturality`) as an input. The bridge `rankNaturality_of_polyBounded` exists, but on main nothing composes it with those theorems.

## 2. Discharging `C(rank V, 2) = 1` from N46: new Lean (this audit)

The new file is `folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/FibreRankGrowthDischarge.lean`. It uses ring-first arithmetic over `ℤ` and `ℕ`, with no fractions, no `q` and no real numbers. Its only `ℂ` is inherited from the matrix statement of `su2_emergence_rank_forced`.

| Declaration | Statement |
|---|---|
| `natRank_eq_two_of_polyBounded` | `FibreRanks (n : ℤ) d`, non-negative, `PolyBounded d` give `n = 2` for `n : ℕ` |
| `exteriorSquareDim_eq_one_of_polyBounded` | the same hypotheses give `QOU.exteriorSquareDim n = 1`, the field of `SymplecticSelfDualContext` |
| `choose_two_eq_one_of_polyBounded` | the same hypotheses give `QOU.BraidsAndKnots.exteriorSquareDim n = 1` (`n.choose 2`), the `hvol` of `su2_emergence_rank_forced` |
| `symplecticSelfDualContextOfGrowth` | builds `SymplecticSelfDualContext` with `exterior_rank_eq_one` proved from N46 rather than supplied |
| `volume_from_rigidity_of_growth` | a skew pairing is alternating, and N46 gives `n = 2 ∧ C(n,2) = 1`. This replaces `volume_from_rigidity_conditional` and needs no `RankNaturality`. |
| `su2_emergence_of_growth` | `N = 2 ∧ G ⊆ SU(N)`, with `hvol` discharged from N46 |
| `rank_two_and_ranks_of_clebschGordan` | Clebsch–Gordan with an abstract rank datum, plus N46, gives `rank V₁ = 2` and `rank V_k = k + 1` |
| `growth_hypotheses_satisfiable` | non-vacuity: the sequence `k + 1` meets the recurrence, non-negativity and N46. (`rank_three_not_polyBounded` on main already shows that N46 is load-bearing.) |

**Compile.** `/tmp/apcp_scripts/build.sh QOU.BraidsAndKnots.FibreRankGrowthDischarge`, run with `LEAN_NUM_THREADS=1 nice -n 19` and the given `LEAN_PATH`. It exits 0 and builds its whole import cone (`FibreRankGrowth`, `Core.volume_from_rigidity`, `Core.SU2EmergenceRankForced` and their dependencies) in about 42 s.
- `#print axioms` on all eight declarations gives `[propext, Classical.choice, Quot.sound]`.
- The file contains no `sorry` and no new `axiom`.
- `scripts/strangler-ratchet-diff.py --base HEAD --warn` reports no crossing for this file. It does report one crossing in another agent's untracked `QOU/Nuclear/UndeclaredChoicesD2cu.lean`, which this audit did not touch.

**What this changes, and what it does not.** Given N46, `lem:volume-from-rigidity` and `thm:su2-emergence` can point at theorems with no `C(n,2) = 1` input, so the hypothesis they carry becomes N46 itself. Under N46, however, the rank comes from growth alone. `Λ²V ≅ 𝟙` is then consistent with the rank (`C(2,2) = 1`) but no longer its source. The narrative "the volume axiom forces rank two" should therefore read "N46 forces rank two; the volume axiom is the rank-one antisymmetric channel at that rank". The rewordings in §4 follow this reading.

Repointing a `lean.ref` edits an existing block. The changes are therefore listed in §4 (L1 to L3) for the owner rather than made here. No `.jsonld` was regenerated, because no block changed.

## 3. Literature

Bichon (2003, `bichon2003`) builds, for every `n ≥ 2` and every `E ∈ GL_n` with `tr(E⁻¹Eᵀ) = −(q + q⁻¹)`, a Hopf algebra `B(E)` that is monoidally equivalent to `O_q(SL₂)`. So `Rep U_q(sl₂)` has fibre functors of every rank `n ≥ 2`, and Etingof–Ostrik (2004) show that these are all of them. Hence no axiom stated inside the category can fix the rank.

Kazhdan–Wenzl (1993, `kazhdanwenzl1993`) classify tensor categories with `SL(N)` fusion rules by `q` and a twist, and Tuba–Wenzl (2001) do the same for the orthogonal and symplectic (BMW) types. These are classifications of categories, not of fibre functors. Here they supply the fusion ring, hence the Clebsch–Gordan recurrence `d_{k+2} = n d_{k+1} − d_k` that every fibre functor's rank must satisfy, and they say nothing about which `n` occurs.

Gelfand–Kirillov dimension (Krause–Lenagan) measures polynomial growth of a filtered algebra. Walton–Wang (2016, `walton-wang2016`) and Chirvasitu–Walton–Wang (2019, `chirvasitu-walton-wang2019`, Ex. 3.10) show that `GKdim B(E) < ∞` exactly when `n = 2`, where `GKdim = 3`. This is the published form of N46 ⇔ rank two, and it is what the Lean recurrence argument re-proves on ranks.

Bichon–De Rijdt–Vaes (2006) bound unitary fibre functors by `n ≤ |q + q⁻¹|`. That route depends on the value of `q`, so it is not usable without a measured value in a proof. Its "used in" link in the register is now stale (fix R3).

A related known fact, not checked against the publisher record and not in `folio/references/`: Banica's free orthogonal quantum groups `O⁺_F` are non-amenable for `n ≥ 3` (Banica 1997; growth estimates in Banica–Vergnioux 2009). This would let N46 also be read as coamenability.

## 4. Wording fixes for the owner

These are content changes: the parent should ask the owner before applying them. Each fix gives the current sentence and a proposed sentence.

### Required: these call rank two forced or derived without N46 (12)

| # | Block (file:line) | Current | Proposed |
|---|---|---|---|
| R1 | `introduction/intro-classification.md:8` | `\| Rank two of the transcription functor $\tau$ \| unitarity of $\tau$ \| forced \| [rank two from unitarity](#prop:transcription-fibre-rank-two) \|` | `\| Rank two of the transcription functor $\tau$ \| polynomial growth of the fibre, :refterm[N46]{#named-choice-n46} \| derived given a named choice \| [rank two](#prop:transcription-fibre-rank-two), item 3 \|` |
| R2 | `introduction/intro-named-choices.md:63` (derived table) | `:refterm[N34]{#named-choice-n34}, with rank two derived` | `:refterm[N34]{#named-choice-n34}, with rank two derived given :refterm[N46]{#named-choice-n46}` |
| R3 | `introduction/intro-named-choices.md:77` (cited premises) | `The unitary fibre functors are those of \cite{bichon-derijdt-vaes2006}, used in [rank two from unitarity](#prop:transcription-fibre-rank-two).` | `The unitary fibre functors are those of \cite{bichon-derijdt-vaes2006}; their bound $n \le \lvert q + q^{-1}\rvert$ depends on the value of $q$ and is not used. Rank two is carried by :refterm[N46]{#named-choice-n46}, and unitarity at rank two is proved without this premise ([rank two](#prop:transcription-fibre-rank-two), item 2).` |
| R4 | `introduction/intro-math-highlights.md:13` | `[Classical specialisation forces fibre rank two](#prop:transcription-fibre-rank-two), with rational unitarity and no square roots` | `[Polynomial growth of the fibre forces rank two](#prop:transcription-fibre-rank-two) (given N46, with no $q$), with rational unitarity and no square roots` |
| R5 | `quantum-observable-universes/emergence-intro.md:3` | `A symplectically self-dual simple object of an $R$-linear :refterm[rigid monoidal category]{#rigid-monoidal-category} has rank two, with the volume form … This emergence requires only the axioms, independent of analytic input.` | `A symplectically self-dual simple object of an $R$-linear :refterm[rigid monoidal category]{#rigid-monoidal-category} carries a volume form $\epsilon \colon \Lambda^2 V \to \mathbf{1}$ produced by factorisation through evaluation. Its rank is not fixed by the axioms, since symplectically self-dual objects of every even rank exist; given :refterm[N46]{#named-choice-n46}, polynomial growth of the fibre, it is two. No analytic input enters.` (The lemma itself already says that the alternating condition alone does not fix the rank, so the current intro contradicts it.) |
| R6 | `braids-and-knots/why-b3.md:1` | `The volume axiom forces the gauge group to be a quantum form of $\mathrm{SU}(2)$ ([SU(2) emergence](#thm:su2-emergence)), independently of …` | `Given :refterm[N46]{#named-choice-n46} (rank two), the volume axiom makes the gauge group a quantum form of $\mathrm{SU}(2)$ ([SU(2) emergence](#thm:su2-emergence)), independently of …` |
| R7 | `brings-surface/genus-filtration-derivation-chain.md:13` | `The QOU volume axiom $\Lambda^2 V \cong \mathbf{1}$, together with the dagger condition and $\det = 1$, forces $\dim V = 2$ and $G \subseteq \mathrm{SU}(2)$ — with no Euler characteristic, …` | `Named choice :refterm[N46]{#named-choice-n46} gives $\dim V = 2$, and the volume axiom $\Lambda^2 V \cong \mathbf{1}$ with the dagger condition and $\det = 1$ then gives $G \subseteq \mathrm{SU}(2)$ — with no Euler characteristic, …` |
| R8 | `quantum-observable-universes/su2-emergence.md:24` | `What the axioms do determine is the coend of the transcription functor on the subcategory generated by $V$, with the cup and cap of the volume form: it is $\mathcal{O}_q(\mathrm{SU}(2))$ as a bialgebra. This gives the hypothesis-free form of the emergence statement: …` | `Given :refterm[N46]{#named-choice-n46}, the coend of the transcription functor on the subcategory generated by $V$, with the cup and cap of the volume form, is $\mathcal{O}_q(\mathrm{SU}(2))$ as a bialgebra; for a fibre of rank $n \ge 3$ it would be Bichon's $\mathcal{B}(E)$, monoidally equivalent but not isomorphic \cite{bichon2003}. This gives the matrix-free form of the emergence statement: …` (The current text calls this form hypothesis-free, but the coend depends on the fibre rank.) |
| R9 | `quantum-universes/quantum-universe-axiom-motivation.md:19` | `… on models of a :refterm[quantum observable universe]{#quantum-observable-universe}, from which both fibre rank two and positive-definite unitarity follow algebraically.` | `… on models of a :refterm[quantum observable universe]{#quantum-observable-universe}; with named choice :refterm[N46]{#named-choice-n46} the fibre has rank two, and positive-definite unitarity then follows algebraically.` |
| R10 | `eightfold-way/eightfold-open-problems.md:20` | `**postulated**: the framework supplies $\dim V = 2$ and no $q$ raises the row cap, …` | `**postulated**: the framework supplies $\dim V = 2$ (given :refterm[N46]{#named-choice-n46}) and no $q$ raises the row cap, …` |
| R11 | `eightfold-way/eightfold-open-problems.md:100-101` | `$N \neq 3$ follows from non-degeneracy of the fibre's volume form ($\Lambda^2 V \cong \mathbf{1}$ forces $N = 2$), without …` | `$N \neq 3$ follows from the rank of the fibre ($N = 2$ given :refterm[N46]{#named-choice-n46}, consistent with $\Lambda^2 V \cong \mathbf{1}$), without …` |
| R12 | `eightfold-way/flavoured-quantum-observable-universe.md:22-24` | `the volume constraint $\Lambda^3 W \cong \mathbf{1}$ forces $n = 3$, exactly as $\Lambda^2 V \cong \mathbf{1}$ forces $\dim V = 2$;` | `the volume constraint $\Lambda^3 W \cong \mathbf{1}$ is consistent only with $n = 3$ under the classical count, as $\Lambda^2 V \cong \mathbf{1}$ is with $\dim V = 2$ (for $V$ the rank is carried by :refterm[N46]{#named-choice-n46}, for $W$ by the datum :refterm[N34]{#named-choice-n34});` |

### Recommended: these say only "conditional" and should name N46 (5)

| # | Block | Current | Proposed |
|---|---|---|---|
| C1 | `quantum-observable-universes/volume-from-rigidity-proof.md:7` (last sentence) | `So the conclusion $\mathrm{rank}(V) = 2$ is conditional on rank-naturality.` | `So the conclusion $\mathrm{rank}(V) = 2$ is conditional on rank-naturality, which named choice :refterm[N46]{#named-choice-n46} implies; given N46 the rank is two by growth alone ([rank two](#prop:transcription-fibre-rank-two), item 3), and $\Lambda^2 V \cong \mathbf{1}$ is consistent with it.` |
| C2 | `quantum-observable-universes/su2-emergence-proof.md:9` | `The rank step is conditional on [`conj:fibre-rank-naturality`](#conj:fibre-rank-naturality); the Lean formalisation carries it as a class hypothesis on the channel ranks, …` | `The rank step is conditional on [`conj:fibre-rank-naturality`](#conj:fibre-rank-naturality), which named choice :refterm[N46]{#named-choice-n46} implies; given N46 the rank count is discharged, with no class hypothesis and no $\binom{N}{2} = 1$ input.` |
| C3 | `quantum-observable-universes/braiding-eigenvalue-extraction-proof.md:3` | `By [SU(2) emergence](#thm:su2-emergence) the fundamental object has rank two, …` | `By [SU(2) emergence](#thm:su2-emergence), given :refterm[N46]{#named-choice-n46}, the fundamental object has rank two, …` |
| C4 | `quantum-observable-universes/transcription-fibre-rank-two.ts` title (and `-proof.ts` title) | `Classical specialization forces fibre rank two and rational emergent unitarity` | `Fibre rank two from polynomial growth or classical specialization, and rational emergent unitarity` |
| C5 | `mass-theory/h3-markov-wenzl-weights-context.md:8` | `Independently, the Ocneanu parameter determines the fibre rank through $z \cdot [N]_q = q^N$, … and yields the integer rank $N = 2$ at $z = q^3/(q^2+1)$.` | `Conversely, the Ocneanu parameter determines the fibre rank through $z \cdot [N]_q = q^N$, … and returns $N = 2$ at $z = q^3/(q^2+1)$; this is a consistency check, since $z$ is selected at rank two, which is derived given :refterm[N46]{#named-choice-n46}.` |

### Lean pointer repoints, which are metadata of existing blocks (3)

| # | Block | Current `lean.ref` | Proposed |
|---|---|---|---|
| L1 | `lem:volume-from-rigidity` | `qou:QOU.volume_from_rigidity_conditional` (takes `RankNaturality`) | `qou:QOU.BraidsAndKnots.FibreRankGrowth.volume_from_rigidity_of_growth` |
| L2 | `thm:su2-emergence` | `qou:QOU.su2_emergence_rank_forced` (takes `hvol : C(N,2) = 1`) | `qou:QOU.BraidsAndKnots.FibreRankGrowth.su2_emergence_of_growth` |
| L3 | `prop:transcription-fibre-rank-two` | `qou:QOU.Core.FunctorialModels.rank_two_and_emergent_unitarity` (item 3 not covered) | keep it for item 2, and record `rank_two_and_ranks_of_clebschGordan` for item 3 (in the proof prose or an authorNote) |

### Side finding: a separate issue, not rank-two labelling

`eightfold-way/eightfold-open-problems.md:92-93` says *"The Descartes characteristic $\chi_{\mathrm{eu}}(M_0) = -6$ forces $\mathrm{SU}(2)$, hence $\dim V = 2$"*. The same block says at lines 43 and 58, and `prop:schur-weyl-eightfold` agrees, that χ = −6 *"is compatible with but does not uniquely force N = 2"*. The block contradicts itself.

## 5. The downstream cone

`uses` closure, computed by an ad hoc read-only script over the block `.ts` files; no KG cone tool exists in `scripts/`:

| Seed | Blocks downstream | Provable among them (theorem, proposition, lemma, corollary) |
|---|---|---|
| `thm:su2-emergence` | 3013 | 546 of 837 |
| `conj:fibre-polynomial-growth` | 3019 | 548 |
| `prop:transcription-fibre-rank-two` | 144 | 25 |

The bean's figure of 585 of 890 used the KG's own counting. The order of magnitude agrees.

Labelling on main:
- `conj:fibre-polynomial-growth` is in the `uses` of 10 blocks: `thm:su2-emergence`, its proof and its volume-determinant lemma, `lem:volume-from-rigidity` and its proof, `prop:transcription-fibre-rank-two`, `prf:braiding-eigenvalue-extraction`, `rem:genus-filtration-derivation-chain`, the three-Euler-characteristics block and `torus-ns-regular`.
- The six statement blocks carry a 2026-12-07 "Derived given named choice N46" authorNote; `prop:transcription-fibre-rank-two` carries its own N46 status note.
- The three proof blocks (`prf:su2-emergence`, `prf:volume-from-rigidity`, `prf:braiding-eigenvalue-extraction`) have the `uses` edge but no N46 note, and their prose says only "conditional on rank-naturality" (C1 to C3).
- The rest of the cone inherits N46 through the graph.

Of the 89 cone blocks that mention rank two without naming N46, a sentence-level scan finds that only R5 to R12 and C1 to C5 make a status claim. The others use `N = 2` as a setting, not as a claim.

**Open question for the owner:** is the transitive `uses` edge enough to label the cone? The alternative is a per-block note on about 546 provable blocks. The 2026-12-07 ruling on result blocks (proved, conjecture or citation) suggests the transitive edge, because "proved given a named choice" is the proved class, with the choice in the register.

## 6. Proposed bean status

**Not done yet; close it once the fix list is applied.**
- Settled: the owner's ruling (N46), the register row, the Lean derivation of rank two from N46, the discharge of `C(n,2) = 1` from N46 (this audit's Lean), and N46 labels on the hub blocks.
- Left, all on one owner card:
  1. approve R1 to R12 (required) and C1 to C5 (recommended);
  2. approve the repoints L1 to L3 and regenerate the KG `.jsonld` of the touched blocks (`kg-update`);
  3. decide how the cone is labelled (transitive edge, recommended, or per block).
- Not blocking: formalising that a fibre functor gives a `RankDatum` (rank of free modules over a nonzero commutative ring) and the Clebsch–Gordan rule of Temperley–Lieb at generic `q`. Both are standard. Either can go in a follow-up bean if the owner wants the chain closed in Lean end to end.
