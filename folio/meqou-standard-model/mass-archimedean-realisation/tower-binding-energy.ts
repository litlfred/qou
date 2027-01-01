import { remark } from "../../schema/builders";

export default remark({
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Reclassified from a proposition to a remark: its only support is a fit or a comparison with measured data, so it is not proved (owner card 2026-12-07, thread \"Write mass-theory narrative proofs\")." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "rem:tower-binding-energy",
  title:
    "Nuclear binding energy from the $3$-channel brane tower",
  tags: [
    "binding-energy",
    "brane-tower",
    "wedderburn",
    "three-channel",
    "partition-function",
    "zero-fitting",
    "analytic-continuation",
  ],
  lean: { ref: "qou:QOU.ParticleInteractions.towerBinding",
    validation: "not_checked",
  },
  // Was rem:hecke-charge-mass-duality, which the text never cites; that
  // remark reached the then open conj:hecke-mass-trace. The formula evaluates the
  // product quantum dilogarithm Phi_q (pole at |V| = q, named in the text),
  // which the disambiguation definition fixes. Retargeted 2026-11-20 (owner,
  // option 2 of the W11b ask on #8526; bean qou-tm3c).
  uses: [
    "meqou-geometry-and-mass:def:quantum-dilogarithm-disambiguation",
  ],
});
