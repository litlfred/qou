# Fundamental named choices N1, N46, N26, N5, N32: what reduces and what stays (2026-12-13)

Preregistration: [2026-12-13-fundamental-named-choices-preregistration.md](2026-12-13-fundamental-named-choices-preregistration.md) (committed before the work below). Epic `qou-4iop`; beans `qou-pe7z` (N1), `qou-916b` (N46), `qou-p9vd` (N26), `qou-mqag` (N5), `qou-051k` (N32).

**Bottom line.** None of the five retires. One new Lean result (N46 is exactly a least-rank principle), one citation route for N46 to published mathematics, and three recorded checks (N1, N32, N5), all scope (a). No register row, block, number or `q₀` is changed here. Register wording goes through the thread "Close the N-table choices" and the owner.

## Literature first

- **Fibre functors.** Bichon, *The representation category of the quantum group of a non-degenerate bilinear form*, Comm. Algebra 31 (2003): every invertible `E ∈ GL_n` with `tr(E⁻¹Eᵗ) = −(q + q⁻¹)` gives a fibre functor on the Temperley–Lieb category, in every rank `n ≥ 2`. So the axioms do not fix the rank (already cited in the N46 row).
- **Growth of discrete quantum groups.** Banica and Vergnioux, *Growth estimates for discrete quantum groups*, arXiv:math/0611232v3 (read 2026-12-13; I believe it appeared in Infin. Dimens. Anal. Quantum Probab. Relat. Top. 12 (2009) 321–340, not checked against the journal). Proposition 2.1: polynomial growth implies amenability in the discrete quantum group sense. Theorem 4.1(1): the free orthogonal quantum group `A_o(n)` with `n ≥ 3` has exponential growth. `A_o(2)` has the invariants of `C(SU(2))`, whose growth is polynomial (their Theorem 2.1). `A_o(F)` with `F ∈ GL_n` is Bichon's `B(E)`, the quantum group reconstructed from a rank-`n` fibre functor.
- **Mirror, duals, CPT.** As in the 2026-12-07 antiparticle audit: Jones 1987, Reshetikhin–Turaev 1990, Turaev 1994, Lusztig 1993, Streater–Wightman 1964.
- **Pure braids.** Artin's presentation of the pure braid group; `P₂ = ⟨σ₀²⟩`. No outside source treats the constituent rule or the lepton ladder (2026-12-05 dependency audit).

## N46: a least-rank principle, and its published name

**Lean, new.** [`QOU/BraidsAndKnots/FibreRankMinimality.lean`](../../folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/FibreRankMinimality.lean), on top of `FibreRankGrowth.lean`. Over `ℤ`, no `q`, no measured value:

- `admissible_iff_two_le`: the Clebsch–Gordan rank sequence of `n` is non-negative exactly when `n ≥ 2`;
- `isLeastRank_iff_eq_two`: the least admissible rank is `2`;
- `polyBounded_iff_isLeastRank`: for a non-negative rank sequence, polynomial growth (N46) holds exactly when the fibre rank is the least admissible rank;
- `three_admissible_not_least`: rank three is admissible, not least, and not polynomially bounded, so the principle is neither vacuous nor forced.

So N46 can be stated as **"the fibre functor is the smallest one"**, in the same form as the corpus's other minimality rules (shortest pure word in N26, least two-photon exponent in former N3). It is a restatement: Bichon's functors exist in every rank, so nothing in the axioms picks the least.

**Published name.** Since the fusion rules are those of `SU(2)`, the Banica–Vergnioux growth of the reconstructed discrete quantum group is polynomial exactly when the fundamental rank `n` is `2` (their Theorem 4.1 for `n ≥ 3`, `C(SU(2))` for `n = 2`), so N46 is, in their setting, polynomial growth of the discrete dual, and it implies amenability (their Proposition 2.1). Gap, stated plainly: their setting is a compact quantum group (a Hopf `*`-algebra with a Haar state); N46 is stated algebraically, before any `*`-structure, and in this paper unitarity at rank two is a consequence (`prop:transcription-fibre-rank-two` item 2), not an input. So the citation names the property; it does not replace the algebraic statement.

**Options for the register (for the "Close the N-table choices" thread, not decided here).** (a) keep the row as is; (b) add one sentence: "equivalently, the fibre rank is the least admissible rank (`polyBounded_iff_isLeastRank`); in the compact-quantum-group setting this is polynomial growth of the discrete dual in the sense of Banica–Vergnioux". The count does not change either way.

## N1: the vertex is unique up to the conjugacy gauge; the support stays chosen

Combining two existing sorry-free files: `PhotonSupportAndMinimalNeutral.neutral_two_letter` (the shortest non-trivial neutral words are exactly `σ_i^ε σ_j^{−ε}`, `i ≠ j`) and `PhotonVertexConjugacyGauge.vertex_isConj_inv`, `vertex_isConj_mirror`, `vertex_isConj_rotate` (all four are conjugate to `V = σ₀σ₁⁻¹` in `B₃`). So **`V` is, up to conjugacy, the unique shortest non-trivial neutral word**. No new Lean was needed; the two facts sit in separate files and neither the register nor `def:photon` states them together.

What stays chosen in N1: that a photon is `1` plus the Bruhat interval below the vertex, `span{1, σ₀, σ₁, V} = (R + Rσ₀)(R + Rσ₁)` (2026-12-05 audit, checked there), rather than, say, `1 + xV` alone or a longer word. Neutrality then fixes the weights (former N2). Scope (a); N1 stays counted.

**Update 13:35Z (preregistration claim 10, passed).** The support is no longer an
independent list. `QOU/StandardModel/PhotonSupportFromVertex.lean` (sorry-free,
lean-direct exit 0, axioms propext, Classical.choice, Quot.sound) proves, in every
algebra with the `H₃(q)` relations over any commutative ring:
`Vσ₁ = σ₀`, `σ₀V = hV + σ₁⁻¹`, `σ₀Vσ₁ = hσ₀ + 1`, and the two spans agree
(`bimodule_spans_support`, `support_in_bimodule`). So `F₁` is exactly the
`(R[σ₀], R[σ₁])`-sub-bimodule generated by `V`. Letters on the wrong side leave
`F₁` (`b_mul_V_not_mem_F1`, `V_mul_a_not_mem_F1`). This is the parabolic fact
`H_{s₀}H_{s₁} = span{T_w : w ∈ {e, s₀, s₁, s₀s₁}}` (Geck–Pfeiffer 2000 §4.4).
What N1 still chooses: that the photon is the bimodule generated by its vertex
under its own letters, each acting on its own side. N1 shrinks from "vertex plus a
support" to "vertex plus one closure rule"; it is not retired.

## N32: CPT does not supply it (recorded)

The CP image has the bar mass, `m(CP β)(q) = m(β)(q⁻¹)` (`AntiparticleCPImageMass.massCP_eq_bar`). Adding time reversal does not help: word reversal preserves the Markov trace (`MarkovTraceSymmetries.markov_reverse`), and in a ribbon category orientation reversal with dual colours preserves the invariant (Turaev 1994, I.2), so the full CPT image of a word has the same mass as its mirror, the bar image. At real `q₀ ≠ ±1` it differs from the particle's mass on every chiral ledger word (electron ratio `q⁶`). The only ways to equal masses are to read the antiparticle at `q⁻¹` (N32) or to change the mass functional to a bar-symmetric one for every particle, which moves every scored number and is not proposed. N32 stays counted. Nothing new beyond the 2026-12-07 and 2026-12-12 audits; the T step is the one addition.

## N5: the pairing `m = g + 1` is not exponent conservation (negative, scope (a))

Test: does the decay `W⁻ → ℓ⁻ ν̄` conserve the braid exponent (writhe) under the ladder words? Lepton of generation `g`: `σ₀^{2g}` (writhe `2g`); antineutrino `σ₀⁻¹` (writhe `−1`); boson paired by the genus shift: `T(2, 2g+2) = σ₀^{2g+2}` (writhe `2g + 2`). Sum of products `2g − 1 ≠ 2g + 2` for every `g`; with the charge-conjugate channel `W⁺ → ℓ⁺ ν` it is `−2g + 1`. The neutral bosons `Z, H → ℓ ℓ̄` have product writhe `0` against `2g + 2 > 0`. So writhe is not conserved under the pairing and does not select it. With the three-strand electron word `σ₀σ₁σ₀` (writhe `3`, the positive stabilisation of `σ₀²`) the count is `3 − 1 = 2` against `4`, so the conclusion does not depend on the stabilisation. Genus is not additive under these decays either. The genus shift stays a new pairing premise, as the 2026-12-12 census says; counting it would add a row, not remove one. N5 stays counted.

## N26: status only

No new attack. As worded now (one strand per constituent; shortest pure braid with the prescribed pairwise linking whose closure is non-split), the three-strand zero-linking case is a theorem (in the row) and the two-strand case reduces to `P₂ = ⟨σ₀²⟩`. What is chosen is the rule itself; it has no outside source. Stays counted.

## What changes

Nothing in the register, blocks or numbers. New file: `FibreRankMinimality.lean`. Verification is stated in the PR.

## G9 `charge_Q`: identification or choice (added 2026-12-13 13:20Z)

Preregistered in the addendum to
`2026-12-13-fundamental-named-choices-preregistration.md` (claims 7 to 9).

### What the scorecard says, and what is true

`computations/scorecard_epistemic_status.py` labels `charge_Q` Derived with the
text "Q = writhe/2 with the fixed coupling c = 1/2". The witness
`computations/u1-hypercharge-assignment.witness.json` gives nucleon writhes
p = +1, n = −1. Half of these is ±1/2, which is the third isospin component
T₃, not the electric charge (+1, 0). The witness itself records this:
`match_Q` false, `match_I3` true. So the formula "Q = writhe/2" does not give
the scored values; it gives T₃.

### What does give (+1, 0)

The Gell-Mann–Nishijima relation 2Q = 2T₃ + Y with 2T₃ := w and the baryon
hypercharge Y_B = 3·Y_Q = 1. In the corpus Y_B comes from two conditions:

- photon stabiliser on the doublet vacuum: −1 + Y_V = 0, so Y_V = 1;
- determinant (anomaly) condition 2Y_V + 3Y_W = 0, so 3Y_W = −2;
- hence 3(Y_W + Y_V) = 1.

Lean: `QOU/StandardModel/NucleonChargeFromStabiliser.lean` (sorry-free;
lean-direct exit 0; axioms propext, Classical.choice, Quot.sound):
`hypercharges_of_stabiliser`, `nucleon_charges` (Qp = 1, Qn = 0 over any
commutative ring where 2 is cancellable), `writhe_half_is_not_charge`, and
`hypotheses_satisfiable` (in ZMod 5, so the hypotheses are consistent).

### Sorting the inputs (owner's distinction, 12:48Z)

| Input | Kind | Why |
|---|---|---|
| 2T₃ := writhe of the inter-nucleon channel | identification | a term definition naming a topological count; nothing to prove |
| electric charge := stabiliser generator T₃ + Y/2 | identification | the standard definition of Q in an SU(2)×U(1) model |
| vacuum is the doublet's lower component | choice N12 | another vacuum gives another stabiliser |
| rank-2 fibre (doublet) | choice N46 | reduced to a least-rank principle (`FibreRankMinimality.lean`) but still chosen |
| determinant condition 2Y_V + 3Y_W = 0 | choice N34 | the shared W and the det = 1 reading |
| sign of the writhe | convention N37 | flips p ↔ n labelling only |

### Status

`charge_Q` is **Conditional** on N12, N34, N46 (N37 a sign convention), with
two identifications. It is not Derived: the Lean proves the implication, not
the premises. The words "Q = writhe/2" should read "T₃ = writhe/2, and
Q = T₃ + Y/2 with Y from the stabiliser and determinant conditions", and
`def:coulomb-charge` names T₃ as "charge". Both changes are content changes and
go to the owner on a card; this audit edits neither. PR 14074 owns the
scorecard file, so the relabel is passed to that thread.

The input "writhe of the nucleon" is itself read off the inter-nucleon linked
channel (pp +2, nn −2), not off the Borromean word, whose writhe is 0. That
reading is part of the first identification.

## N46 by coamenability, using only the integral ∫_A (added 13:15Z)

Owner, 2026-12-13: "do so on coamenable", "but we don't have C*? we just have the ∫_A",
"ok. go with that. see what we can make conditional on this in N table".

### Literature

- Banica (1996): the fusion rules of the free orthogonal quantum group `A_o(F)`, `F ∈ GL_n`,
  are those of `SU(2)` for every `n ≥ 2`. So the moments of the fundamental character are
  `∫_A χ^{2k} = dim Hom(1, u^{⊗2k}) = Cat_k` (non-crossing pairings), the same for all `n`.
- Kesten–Skandalis criterion, proved by Banica (1999); stated in Kyed (2008, arXiv 0704.1582,
  Thm 4.3–4.4): the quantum group is coamenable iff `n ∈ σ(Re χ)`, i.e. `‖χ‖ = n`. Kyed §7:
  `A_o(2)` is coamenable (Banica 1999a, 5.1).
- Banica–Vergnioux (2009, math/0611232): polynomial growth implies coamenability (Prop 2.1);
  `A_o(n)`, `n ≥ 3`, has exponential growth (Thm 4.1).

**Flag on ∫_A.** `‖χ‖ = lim (∫_A χ^{2k})^{1/2k}` and the equivalence with coamenability of the
C*-algebra use norms. With only `∫_A`, the moment-rate condition is taken as the definition
(the algebraic Kesten form); no analytic step is used. The moments themselves are algebraic:
`∫_A` is the projection onto invariants, and the invariants of `V^{⊗2k}` are counted by the
Temperley–Lieb hom-spaces (cited, not formalised here).

### Lean (`QOU/BraidsAndKnots/FibreCoamenability.lean`, sorry-free, lean-direct exit 0)

- `KestenCoamenable n :⇔ ∃ C m, ∀ k, n^{2k} ≤ C·(k+1)^m·Cat_k`, exact, no limits.
- `kestenCoamenable_iff_le_two`: holds iff `n ≤ 2` (via `4^k ≤ 2(k+1)²Cat_k ≤ 2(k+1)²4^k`).
- `kestenCoamenable_iff_eq_two`: with admissibility (`n ≥ 2`), iff `n = 2`.
- `kestenCoamenable_iff_polyBounded`: same rank as N46's growth.
- class `FibreKestenCoamenable n` (no instance) and `rank_eq_two`.

### What becomes conditional on coamenability (`FibreCoamenabilityDischarge.lean`, sorry-free)

| Result | Theorem | Needs only `n = 2`? |
|---|---|---|
| N46 growth itself | `polyBounded_of_coamenable` | yes; so every N46 result holds |
| Clebsch–Gordan ranks `k + 1` | `ranks_of_coamenable` | yes |
| `lem:volume-from-rigidity` | `volume_from_rigidity_of_coamenable` | yes |
| `thm:su2-emergence`, rank half | `su2_emergence_rank_of_coamenable` | yes |
| `dim g = n² − 1 = 3` | `gauge_dim_of_coamenable` | yes |
| G9 `charge_Q` | `nucleon_charges_of_coamenable` | yes for the rank; N12 and N34 stay. General `n` gives `3(Y_W+Y_V) = 3 − n` (`baryon_hypercharge_general`) |

Not wired here, with reason:
- **sin²θ_W = 3/8 boundary**: needs `T₃ = ±1/2` on the doublet, which is the rank-two `SU(2)`
  fundamental; it follows from `su2_emergence_rank_of_coamenable` plus the existing GUT trace
  count, but no Lean file states the trace count as a function of `n`, so there is nothing to
  rewire yet.
- **Riemann–Roch rank factor, genus-chain step 1, Gibbs pivotal spectrum**: located the
  Riemann–Roch file (`BringPrymRiemannRochGenerations.lean`); it takes no fibre-rank
  hypothesis, so the factor 2 there is not the fibre rank. The other two are not checked here.

### Status

Coamenability is a principle (a premise on the symmetry), not Derived. It is equivalent, on
admissible ranks, to N46's polynomial growth (both pick `n = 2`), so it does not reduce the
number of named choices; it gives N46 a precedented name (Banica's coamenability, Kesten form)
in terms of `∫_A` alone. Any register wording change goes to the owner on a card.

### Categorical form (owner 13:05Z: "state ∫_A moment (Kesten) principle in categorical terms")

`∫_A χ^{2k} = dim Hom(𝟙, V^{⊗2k})`, a count inside the braided category, and its growth rate
is `FPdim V` (= 2 for Temperley–Lieb at every `q`, since the counts are `Cat_k`). A fibre functor
of rank `n` always gives `dim Hom(𝟙, V^{⊗2k}) ≤ n^{2k}`, so `FPdim V ≤ n`. The principle is the
reverse: **the fibre functor preserves Frobenius–Perron dimension, `dim F(V) = FPdim V`**.

Lean: class `FibrePreservesFPdim n m` in `FibreCoamenability.lean` (fields: admissible; `m k`
= the hom counts, equal to `Cat_k`; `m k ≤ n^{2k}`; and `n^{2k} ≤ C(k+1)^e·m k`), with
`kesten_of_FPdim` (it is the Kesten form), `rank_eq_two_of_FPdim`, and non-vacuity
`FPdim_hypotheses_satisfiable` at `n = 2`. Sorry-free.

Literature: in a fusion category (finitely many simples) the dimension function of any fibre
functor is a positive character of the Grothendieck ring, and FPdim is the only one, so every
fibre functor preserves FPdim automatically (Etingof–Nikshych–Ostrik 2005 §8; EGNO 2015 §3.3,
section numbers not checked against the text). Temperley–Lieb at generic `q` has infinitely
many simples, the uniqueness fails (Bichon's ranks `n ≥ 2` are all positive characters), and
the principle is the extra premise that singles out the FPdim one. So N46 reads: "the infinite
TL category behaves like a fusion category in this one respect".

## Particle up to conjugacy (owner 13:09Z: "maybe define photon up to these conjugations? what is impact downstream")

Proposal: a particle is a braid word up to conjugacy in `B_n` (its Markov class without
stabilisation), not a fixed word. Lean: `QOU/StandardModel/ParticleUpToConjugacy.lean` (generic
ring, sorry-free) and two theorems added to `QOU/StandardModel/HeckeH3Model.lean`.

### Unaffected (class functions)

- Anything read through a trace: `trace_conj` (any `τ` with `τ(xy) = τ(yx)` is constant on
  conjugacy classes). Masses via `tr_M` on a fixed `H_n`, characters `χ_λ`, link invariants of
  the closure.
- Writhe and every homomorphism to an abelian group (`hom_eq_of_isConj`, existing). So charge
  conjugation (inversion / mirror) stays a non-trivial involution on classes of nonzero writhe:
  the electron is not conjugate to its mirror (`electron_not_isConj_mirror`, existing). For the
  photon the class is self-conjugate (`vertex_isConj_inv`, existing): photon = antiphoton,
  which is the right statement.

### Affected (reads the open word, a frame)

- **The photon's support `F₁ = span{1, σ₀, σ₁, V}`.** Not conjugation-stable:
  `conj_vertex_not_mem_F1` (`σ₁Vσ₁⁻¹ = (1+h²)T₁₀ − hT₀₁₀ ∉ F₁`, over any nontrivial ring). The
  four-term photon is attached to a representative; under conjugation the whole element
  `γ ↦ gγg⁻¹` moves with its support (`PhotonSupportFromVertex` is covariant). So "photon up to
  conjugacy" means the orbit `{gγg⁻¹}`, and the weights `φ` are frame data.
- **Composites.** `conj_relation`: conjugating all factors by one unit keeps every product
  identity. `independent_conjugation_breaks_cube`: conjugating one of three vertex factors
  alone changes `V³`, so the Borromean factorisation `V³ = γ₊γ₋` and two-photon exchange hold
  only in one frame. A nucleus or hadron built from particle words is therefore defined up to
  SIMULTANEOUS conjugation, not factor by factor.
- **Chirality sandwich `Π_L X Π_R`, Yukawa / D words, gauge brackets, vertex placement
  (chain placement N59, tower placement).** All are products of several words placed on given
  strands. They are well defined on the class of the whole product under simultaneous
  conjugation; they are not functions of each factor's class. Where a single factor is replaced
  by another representative (e.g. `σ₀σ₁⁻¹` by `σ₁⁻¹σ₀`) inside a fixed product, the product can
  change class. Not re-checked file by file here.

### Stabilisation (particle = link) is too coarse

With Markov stabilisation the photon `σ₀σ₁⁻¹ ∈ B₃` destabilises to `σ₀ ∈ B₂` and then to the
empty braid on one strand: its closure is the unknot, the same as a single strand (the up-quark
reading). The electron becomes the Hopf link and the positive meson `σ₀²` the same Hopf link
(`electron_isConj_stabilised_meson`, existing). So "particle = link" identifies the photon with
a bare strand and the electron with the meson. Conjugacy without stabilisation keeps them apart
(different `n`, and for the electron/meson different strand counts). Also `tr_M` on `H_n`
changes under stabilisation by the Markov normalisation, so masses are not link invariants
without a writhe correction. (Markov moves: Kassel–Turaev §2.5; not formalised here.)

### Recommendation for the owner card

Define a particle as a conjugacy class in `B_n` (fixed `n`, no stabilisation); define a
composite as a word up to simultaneous conjugation; keep the four-term photon `γ` as the
element at the representative `V = σ₀σ₁⁻¹`, transported by conjugation. Nothing numeric moves
(all scored quantities are traces). Paper edits wait for the card.

## The FPdim principle on other rows (13:45Z)

Owner question, 13:22Z: *"how can we use to close other N table"*.

**Literature.** Etingof–Gelaki–Nikshych–Ostrik, *Tensor Categories*, §3.3 (FPdim). Gurevich 1991 (Hecke symmetries): non-standard Hecke symmetries exist whose underlying space is larger than the length of their exterior algebra. So, without a principle, the fibre rank of a type-`A_{N-1}` object is not fixed by its categorical type. This is the "free `N`" noted earlier for non-self-dual Hecke fundamentals. Section numbers are not checked against the source, and neither paper is ingested yet.

**Lean.** `QOU/BraidsAndKnots/FibreFPdimTypeA.lean` is lean-direct, sorry-free, with axioms `propext`, `Classical.choice`, `Quot.sound`. Contents:
- `rank_le_of_fp`: if `n^{2k} ≤ C(k+1)^e N^{2k}` for all `k`, then `n ≤ N`. The proof uses the Bernoulli bound `2(M+1)^{M+1} ≤ (M+2)^{M+1}`.
- Class `FibrePreservesFPdimTypeA N n m`, with no instance. Its fields:
  - `rank_ge`: `N ≤ n`, because the fibre carries `Λ^N W ≅ 𝟙`.
  - `homs_le`: `dim End(W^{⊗k}) ≤ N^{2k}`. This is the categorical input: pairs of standard tableaux with at most `N` rows.
  - `fp`: the principle in Kesten form.
- `rank_eq_of_FPdim`: `n = N`.
- `colour_rank_three`.
- `colour_gauge_channels`: `n² − 1 = 8`.
- `strand_count_five`: `n_W + n_V = 5`.
- `hypotheses_satisfiable`.

At `N = 2` it reproduces `rank_eq_two_of_FPdim`, which uses the exact Catalan counts.

| Row | What the principle fixes | What stays | Status |
|---|---|---|---|
| N34, colour rank 3 | The rank: once `W` has type `A₂` (`Λ³W ≅ 𝟙`, `Λ⁴W = 0`), its fibre rank is 3. The free `N` of non-standard Hecke symmetries is removed. | The type datum: why `A₂`, the volume form, non-self-duality, read as colour. | Rank: Conditional on the principle. Type: stays a choice. |
| N35 (folded into N34), count 5 | `5 = 3 + 2` follows from the two types `A₂ ⊕ A₁` (`strand_count_five`). | Why there is one colour object and one weak object. The `ℤ/16` minimality (`isLeast_five`) and Bring `S₅` remain the alternative reasons. | Conditional |
| Gauge channel counts | `8 = 3² − 1` and `3 = 2² − 1` | none | Conditional |
| `sin²θ_W(0) = 3/8` | The `Fin 5 = 3 + 2` setting of `NeutralLeptonFixesCharges.neutral_lepton_iff_three_eighths` is now justified by the ranks. | The neutral-lepton line (N42) and the sign (N37). | Conditional on the principle, N34 type, N42, N37 |
| F8 trace domain | Given the domain `5 = V ⊕ W*`, the value `a = 3/4` uses only the ranks. | The domain choice (owner Reading). | Number Conditional; domain unchanged |
| F6 multiplet counts | Dimensions once the multiplet types are named. | The types and the log-lengths. | Partial |
| N30 (colour singlet reading) | nothing: it is a choice of channel, not a rank | all | Unchanged |
| N12, N37 | nothing: sign and convention | all | Unchanged |
| F1–F5, F7, F9–F16 | nothing: these are coefficients, exponents and words, not ranks | all | Unchanged |

The named-choice count does not change. The principle replaces N46, and the rank halves of N34 and N35 had already been merged into one count premise. What changes is that one principle now carries every rank, at both `N = 2` and `N = 3`, instead of a separate rank datum per object.
