import { remark } from "../../schema/builders";

/**
 * Conjectural bridge from the S₅-isotypic decomposition of L²(M, Ω) to the
 * Askey scheme of orthogonal polynomials.
 *
 * The global states are indexed by partitions of 5. The claim is about what
 * they look like LOCALLY: projected into coordinate patches near the cone's
 * singularities, they should approximate the classical orthogonal families —
 * Bessel in the radial regime, Hermite where the local geometry is quadratic.
 *
 * Conjectural. No local model has been computed, and nothing downstream
 * depends on it.
 */
export default remark({
  label: "rem:tetraplectic-askey-localisation",
  renamedFrom: ["conj:tetraplectic-askey-localisation"],
  interprets: "def:bring-cone-tetraplectic-structure",
  title:
    "Local Askey-scheme approximation of the $S_5$-isotypic states on the Bring cone",
  uses: ["def:bring-cone-tetraplectic-structure"],
  cites: ["foth2002", "koekoek-lesky-swarttouw2010"],
  tags: [
    "tetraplectic",
    "askey-scheme",
    "orthogonal-polynomials",
    "bring-cone",
    "open-problem",
    "conjectural-framing",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Made a remark by owner card (relayed by swarm manager #2), verbatim option \"A Yes, one rule (Recommended)\" (\"The workers apply it. I check each text and land it on a green check, then show you a list of what changed.\"). Was conj:tetraplectic-askey-localisation; it was framing with no definition of the projection or of approximation. The Lean carrier TetraplecticAskeyLocalisationClass (a free three-term recurrence, asserting nothing about the cone) was removed; a copy of the file is in the Recycle Bin." },
    { kind: "status", date: "2026-12-31", body: "Lean v4.35.0 Stage-T2 formalization (`QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.TetraplecticAskeyLocalisationClass`, `0` global instances, `fake_retirements = 0`) with proved `S_5` Wedderburn dimension identity `s5_wedderburn_dimension_sum_120`." },
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: NOT-A-CONJECTURE (framing, self-declared). Hermite profiles near a non-degenerate quadratic minimum and Bessel profiles near a radial singularity are generic for any smooth potential, so \"aligned with the Askey scheme specifically\" has no content beyond that unless the λ-index is matched to the Askey parameters, which is not stated.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
    {
      kind: "status",
      date: "2026-08-24",
      body:
        "**Framing, not a result, and nothing in the corpus consumes it.** " +
        "Promoted from the exposition `bring_tetraplectic.md` §2, which " +
        "already labelled it a conjecture. Making it checkable would mean " +
        "writing the local model at one singularity of $C(\\mathcal{B})$ and " +
        "computing the leading behaviour of one isotypic component there — " +
        "not done.",
    },
  ],
});
