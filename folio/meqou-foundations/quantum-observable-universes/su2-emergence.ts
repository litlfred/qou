import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:su2-emergence",
  // Was `qou:QOU.RankOneGaugeData` — no declaration of that name exists
  // anywhere in the Lean tree, and the canonical resolver returns unresolved.
  // Before folio-assistant PR #121 it fell back to the import-only library
  // root `QOU.lean`, where every checker audited a list of import lines and
  // passed vacuously, which is why the dangling ref survived.
  // `QOU.SU2Emergence` (`lean/QOU/QuantumObservableUniverse/VolumeForm.lean`)
  // carries this theorem's own `\label{thm:su2-emergence}`, which is the
  // evidence — the ref's own name was not.
  //
  // Repointing makes the declaration auditable; it does not make it strong.
  // See the authorNote below and `qou-n1dj`.
  // REPOINTED 2026-08-26 (bean `qou-v1h5`). Was `qou:QOU.SU2Emergence`, the
  // contentless `structure` the authorNote below dissects. It now points at a
  // theorem that DERIVES both conclusions: the rank from the volume constraint
  // (`exteriorSquareDim_eq_one_iff`, itself sorry-free) and the subgroup from
  // the two element-wise constraints. Sorry-free, `#print axioms` clean
  // (propext / Classical.choice / Quot.sound only), verified `lean`-direct
  // against its real import cone.
  // REPOINTED 2026-12-08: the statement is headed "derived through
  // conj:fibre-rank-naturality", so the ref is the rank-naturality route
  // `QOU.su2_emergence_of_rankNaturality` (same file); the classical-count
  // variant `QOU.su2_emergence_rank_forced` is kept as its companion.
  // REPOINTED 2026-12-27: the rank comes from the axioms (thm:channel-ranks),
  // so the ref is `QOU.su2_emergence_of_chiral` (same file).
  // REPOINTED 2027-01-02: that theorem assumes a Noetherian vacuum algebra, which the page
  // does not; `QOU.su2_emergence_of_fundamental_strand` (same file) uses the strand axioms only.
  lean: { ref: "qou:QOU.su2_emergence_of_fundamental_strand", validation: "leanok" },
  title: "Emergence of the gauge group",
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "The Lean now has the hypotheses of the page: a fundamental strand of degree two (N0, N1, N2, W2, W3) and a free fibre over any commutative ring with involution. `QOU.su2_emergence_of_fundamental_strand` takes the rank from `MathlibExt.Noether.fundamental_strand_degree`. The former ref `QOU.su2_emergence_of_chiral` used the field `vacuumNoetherian`, hence a Noetherian ring; it is kept. The claim that a strand of degree k is the exact threshold is deleted, and the sentence on the coordinate Hopf algebra is restricted to degree two. Owner card answer 2027-01-02, relayed by the swarm manager. Still assumed: that G acts by the stated matrices." },
    { kind: "status", date: "2026-12-28", body: "Bean qou-yoqw: the two single-field classes named in the note of 2026-08-16 were retired. The lemmas they stood for are proved: `QOU.StandardModel.su2_emergence_volume_determinant_of_preserves` over any commutative ring, `QOU.su2_emergence_dagger_unitarity` over any commutative ring with involution." },
    { kind: "status", date: "2026-12-27", body: "The rank is no longer a hypothesis. Owner card tap 2026-12-27 01:02Z, verbatim \"Replace the conjecture\" on \"Replace the conjecture on channel ranks by a proved theorem?\". The former hypotheses (1) volume and (3) rank naturality are replaced by the axioms of the universe and a free fibre of finite rank; the matrices are over any commutative ring with an involution, and G is any group of tensor automorphisms that satisfies (2), because the full group of points is not unitary away from the symmetric braiding. Lean: QOU.su2_emergence_of_chiral, with two-strand chirality as a hypothesis, since the Lean structure does not carry it. The realisation hypothesis (2) stays. Supersedes the notes below on conj:fibre-rank-naturality, which is retired." },
    { kind: "note", date: "2026-12-19", body: "Named choice N46 (`conj:fibre-polynomial-growth`) now has the carrier class `FibrePolynomialGrowth N d` (owner card answer 2026-12-19, \"Yes, add the carrier class\"). `FibrePolynomialGrowth.rankNaturality` turns an instance into the `RankNaturality N s 1` hypothesis this theorem takes, and `FibrePolynomialGrowth.eq_two` gives `N = 2` directly. lean.ref is unchanged." },
    { kind: "note", date: "2026-12-08", body: "lean.ref now names `QOU.su2_emergence_of_rankNaturality` (class hypothesis `RankNaturality N s 1`, the route the statement and proof take); `QOU.su2_emergence_rank_forced` is the companion stated with the classical count. The split real form SL(2,ℝ) moved from the statement to a marked remark, since it is not formalised." },
    { kind: "status", date: "2026-12-07", body: "**Derived given named choice N46** (`conj:fibre-polynomial-growth`, owner card 2026-12-07). Polynomial growth of the fibre ranks gives `n = 2`; at `n = 2`, with the rank-one antisymmetric channel of the volume axiom, the rank-naturality condition holds (Lean `QOU.BraidsAndKnots.FibreRankGrowth.rankNaturality_of_polyBounded`), so the argument here, stated under rank-naturality, applies. Supersedes the 2026-12-06 Conditional note." },
    { kind: "status", date: "2026-12-06", body: "**Conditional on `conj:fibre-rank-naturality`.** The rank conjunct `N = 2` uses the classical count of the antisymmetric channel. The Lean theorem `su2_emergence_of_rankNaturality` (Core/SU2EmergenceRankForced.lean) carries it as the class hypothesis `RankNaturality N s 1`; the subgroup conjunct is unchanged. Nothing here is Derived; no instance of the rank-naturality class is asserted for the framework. See litlfred/qou#12554." },
    {
      kind: "note",
      date: "2026-11-20",
      body:
        "Lean pointers moved out of the prose (voice drain, epic `qou-d4kh`). [`SU2EmergenceRankForced.lean`](../../quantum-observable-universe/lean/QOU/QuantumObservableUniverse/SU2EmergenceRankForced.lean) carries the statement above as `QOU.su2_emergence_rank_forced`, together with the rank-free subgroup half `QOU.mem_specialUnitary_of_unitary_of_det_one` and the non-vacuity check `QOU.su2_emergence_rank_hypothesis_is_load_bearing`. The rank is sourced from `QOU.BraidsAndKnots.exteriorSquareDim_eq_one_iff`; the subgroup half composes `QOU.su2_emergence_combined`.",
    },
    { kind: "note", date: "2026-10-11", body: "Relocated from the block prose by the paper-voice commentary audit: stating the two conclusions as one conjunction is deliberate — an earlier formulation derived \"which subgroup\" and reported it as though it had also derived \"which rank\". `QOU.su2_emergence_rank_forced` is sorry-free." },
    {
      kind: "note",
      date: "2026-08-16",
      body:
        "**What the Lean declaration does and does not say (bean `qou-n1dj`).** " +
        "`QOU.SU2Emergence` has three fields: an abstract `gaugeGroupType`, an " +
        "action `ext_sq_action` on `Λ²V`, and `det_one : ∀ g, ext_sq_action g = " +
        "𝟙 exteriorSquare`. It states that a group acts trivially on the " +
        "exterior square. It does not mention SU(2), and it does not mention " +
        "the rank of the fundamental object — `exteriorSquare` is an " +
        "unconstrained parameter. The two supporting lemmas " +
        "(`SU2EmergenceVolumeDeterminant`, `SU2EmergenceDaggerUnitarity`) are " +
        "single-field classes restating their own conclusions, with docstrings " +
        "recording that the witness is pending a categorical-determinant " +
        "formalisation in Mathlib. " +
        "This matters downstream because the mass channel's trace-convention " +
        "argument cites this theorem for `dim V = 2`. The prose proof takes " +
        "that rank as an input to both sub-lemmas (each concludes `G ⊆ " +
        "SL(2, ℂ)` / `G ⊆ U(2)` with the 2 already present), and the Lean " +
        "carries no rank content, so the citation does not supply it. " +
        "`QOU.BraidsAndKnots.VolumeConstraintForcesFibreTwo` re-sources that " +
        "hypothesis from the categorical volume constraint of " +
        "`def:quantum-observable-universe` instead.",
    },
    {
      kind: "status",
      date: "2026-08-26",
      body:
        "**Repaired (bean `qou-v1h5`).** The note above stands as the record " +
        "of what was wrong; this records what was done about it. The block " +
        "now states a theorem with its hypotheses explicit, and `lean.ref` " +
        "points at `QOU.su2_emergence_rank_forced` " +
        "(`SU2EmergenceRankForced.lean`), which derives BOTH conclusions " +
        "rather than assuming either: `N = 2` from the volume constraint via " +
        "`exteriorSquareDim_eq_one_iff`, and `G ⊆ SU(N)` from unitarity plus " +
        "`det = 1`. The second half is stated at general `n` " +
        "(`mem_specialUnitary_of_unitary_of_det_one`) precisely to make " +
        "visible that it carries no rank content — which is the conflation " +
        "the prose proof made. Non-vacuity is " +
        "`su2_emergence_rank_hypothesis_is_load_bearing`: at `N = 3` the " +
        "volume hypothesis fails while the subgroup half still applies, so " +
        "the rank conjunct is doing work. All sorry-free and axiom-clean. " +
        "**Still assumed, and now said in the statement rather than left " +
        "implicit:** that `Aut^⊗(τ)` IS such a matrix set. This narrows the " +
        "gap from 'rank and subgroup both assumed' to 'the realisation is " +
        "assumed'; it does not close it.",
    },
    {
      kind: "status",
      date: "2026-09-06",
      body:
        "**The display sibling carried a third vacuous statement, now a " +
        "theorem.** `su2-emergence.lean` held `axiom su2_emergence` for " +
        "`∃ sd : SpinDecomposition …, sd.fundamentalObj = " +
        "data.qou.fundamentalObj`. That is vacuously true: " +
        "`SpinDecomposition` has three free fields and two equations " +
        "satisfiable by taking `simpleObj` constant, so the whole statement " +
        "closes by `rfl`. Unlike a false axiom nothing unsound followed " +
        "from it -- and unlike a false axiom it could stand indefinitely, " +
        "cited as Tannaka-Krein reconstruction, since looking for a " +
        "counterexample finds none. The old docstring described the " +
        "consequence as *simple objects indexed by half-integer spin " +
        "labels with dim = 2j + 1*; `SpinDecomposition` carries no " +
        "simplicity condition, no injectivity of `simpleObj` and no " +
        "dimension field, so none of that was in the statement. The block " +
        "itself already points at `QOU.su2_emergence_rank_forced` and is " +
        "unaffected.",
      see: "docs/audits/2026-09-06-q-analysis-uniqueness-axioms-are-false.md",
    },
  ],
  uses: ["thm:channel-ranks", "def:quantum-observable-universe", "def:fundamental-object", "def:strand-degree", "prop:fundamental-strand-degree", "def:frobenius-pairing"],
  proofs: ["prf:su2-emergence"],
  examples: ["ex:su2-emergence"],
  tags: ["emergence", "gauge-group", "su2"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/su2-emergence-0.svg", blockIndex: 0, hash: "ff77986f66d2" },
    { mime: "image/svg+xml", url: "rendered/su2-emergence-1.svg", blockIndex: 1, hash: "e6bb15a051f3" },
  ],

});
