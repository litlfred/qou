import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:psd-trace-orthogonality",
  renamedFrom: ["conj:psd-trace-orthogonality"],
  title: "No Wedderburn block of a nuclear braid is both trace-dominant and PSD-dominant",
  lean: { ref: "qou:QOU.MassTheory.DominantBlocks.dominant_blocks_every_item", validation: "leanok" },
  uses: ["def:dominant-blocks", "meqou-geometry-and-mass:prop:two-row-schur-weyl-markov-decomposition"],
  proofs: ["prf:psd-trace-orthogonality"],
  cites: [],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.MassTheory.DominantBlocks.dominant_blocks_every_item (QOU/MassTheory/DominantBlocksEveryItem.lean); before, it named part (b) for the nuclear braid only. Axioms propext, Classical.choice, Quot.sound at most. Issue #21304." },
    { kind: "status", date: "2026-12-27", body: "Restated and proved (bean qou-0d7z). The trace-dominant block, the PSD-dominant block and the nuclear braid are now defined in def:dominant-blocks; the disjointness is `nucleus_traceOrthogonal` (general form `BlockLowerBound.traceOrthogonal`), the trace-dominant block is `BlockLowerBound.isTraceDominant_iff`, and part (c) is `NucleonPSDDominant.nucleon_isPSDDominant_iff`. The former clause that PSD-dominant partitions have three rows or more is false: part (c) gives (2,1) for one nucleon, and exploratory float runs at q = 1.10998 give two rows also for the deuteron (5,1) and helium-3 (8,1), three rows for the triton (6,2,1) and helium-4 (9,2,1). The runs of 2026-05-25 below used an earlier word. The oddness of the number of crossings matters: for the six-letter Borromean word at q = 1 the braid acts as 1 on every block, so every block is PSD-dominant. The shorter atom word of def:atom-word has 7A - 1 crossings and is covered by part (b) for even A only." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"**Lean statement.** `emptyDecomp A` takes both shape families empty and the separation bound equal to $10^{2A-3}$, and meets every field of `PSDTraceOrthogonalDecomp A`. `psdTraceOrthogonalityHolds_vacuous` says the conjecture carrier `PSDTraceOrthogonalityHolds` is inhabited with no Hecke-algebra input. So the Lean class records no content; a faithful version must define the two families from $|y_\\lambda(q)|$ and the PSD obstruction (conjecture audit M2, 2026-11-28).\"" },
    { kind: "note", date: "2026-12-07", body: "Tracking: bean qou-cj05 holds the open work on this conjecture (result-completeness case (b), issue #13032)." },
    {
      kind: "note",
      date: "2026-11-28",
      body: "Conjecture audit M2 (docs/audits/2026-11-28-conjecture-audit-M2.md): verdict VACUOUS-LEAN. The carrier is met by two empty families (theorem psdTraceOrthogonalityHolds_vacuous); the md disjointness is immediate from row counts, and the growth claim rests on two points at q0 (A = 4, 6).",
    },
    {
      kind: "status",
      date: "2026-05-25",
      body:
        "**Empirically verified across A=4 (⁴He) and A=6 (⁶Li) via the " +
        "Lanczos LinearOperator probe** on canonical T_w. At A=4 the PSD-" +
        "dominant pair (4,4,4)/(3,3,3,3) contributes 0.030% / 0.0002% of " +
        "|tr_M_partial|. At A=6 the PSD-dominant (3,3,3,3,2,2,2) has " +
        "y_λ ≈ −7.85×10⁻¹⁵ vs trace-dominant [17,1] y_λ ≈ +7.08×10⁻⁶ — " +
        "a 9 OOM separation. **Note (2026-05-25):** the *specific* PSD-" +
        "dominant shape varies with A — at A=4 it is the (A,A,A) " +
        "rectangle; at A=6 it is multi-step (3,3,3,3,2,2,2) (post-Probe 4c " +
        "falsification of the rectangular-form conjecture). The " +
        "shape-class-disjointness is what's conjectured to be universal, " +
        "NOT the specific dominant shape.",
    },
    {
      kind: "note",
      date: "2026-05-25",
      body:
        "Sign pattern: the 3 deepest PSD-dominant shapes at A=6 all have " +
        "NEGATIVE y_λ. They would *subtract* from any positive χ " +
        "contribution. This encodes the bar-anti-symmetric content of " +
        "the σ_avg crossings structurally — these blocks are the " +
        "carriers of the obstruction, not the carriers of the mass.",
    },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "**§7c base-ring note.** The Lean sibling is otherwise entirely " +
        "combinatorial — `Partition n` is a subtype of `List ℕ`, and " +
        "`numRows` / `maxRow` are `ℕ`-valued. Its single `ℝ` is " +
        "`etaLowerBound : ℝ` on the `PSDTraceOrthogonalDecomp` class, which " +
        "carries the **empirical magnitude separation** " +
        "`η(A) := max|y_trace| / |y_PSD|` (η(4) ≈ 1.6×10⁵, η(6) ≈ 9×10⁸, from " +
        "the Lanczos probes recorded above). That is a measured ratio bounded " +
        "below — a quantity that is both experimental and order-theoretic, so " +
        "`ℝ` by two independent §7c rows. The shape-class disjointness the " +
        "conjecture actually asserts needs no base ring at all.",
    },
  ],
  tags: [
    "tier:S",
    "atom-braid",
    "wedderburn-decomposition",
    "markov-trace",
    "psd-cone",
    "hecke-algebra",
  ],
});
