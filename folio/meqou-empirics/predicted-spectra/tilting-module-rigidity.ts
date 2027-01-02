import { remark } from "../../schema/builders";

export default remark({
  label: "rem:tilting-module-rigidity",
  renamedFrom: ["conj:tilting-module-rigidity", "lem:tilting-module-rigidity"],
  title: "Open question: tilting modules and the extreme points of the collapsed spectrahedron",
  tags: [
    "cemetery-group",
    "tilting-module",
    "rigidity",
  ],
  uses: ["meqou-standard-model:prop:spectrahedral-phase-collapse"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Relabelled conj:tilting-module-rigidity -> rem:tilting-module-rigidity under the owner's one-rule card of 2027-01-01 (relayed by swarm manager #2, verbatim option: \"A Yes, one rule (Recommended)\"); `renamedFrom` kept; the earlier text is in the Recycle Bin at fsh-guts/retired-readings/conjecture-relabel-2027-01-01/. The earlier statement used terms with no definition in the paper, and its Lean lemma took the implication as a class field over free Prop predicates, so it carried no information; the Lean sibling is retired to the same Recycle Bin folder and the block has no Lean reference. Bean qou-cjl3; evidence docs/audits/2027-01-01-conjecture-lot-ntable-worker.md." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Open conjecture, tracked by bean qou-uk58 (prove, cite as proved elsewhere, refute, or retire with the owner's consent).",
    },
    {
      kind: "caveat",
      date: "2026-12-09",
      body: "Relocated from inline **Status.** banner in tilting-module-rigidity.md (qou-lr2s): the statement does not yet fix which collapsed spectrahedron is meant, which category of tilting modules is taken, or the exact functorial sense in which those modules determine the extreme vertices; no proof is currently known.",
    },
  ],
});
