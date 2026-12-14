import { definition } from "../../schema/builders";

export default definition({
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Owner rulings 2026-12-07 (approved on cards): the antiparticle is the CP image, the mirror word (P) with the dual weights (C); this supersedes the 2026-12-05 Route A note below. Equal particle and antiparticle masses are the readout rule N32. Record: docs/audits/2026-12-07-antiparticle-cp-image.md." },
    { kind: "status", date: "2026-12-05", body: "Owner card answer 08:41Z 2026-12-05 (msg via thread 'Close and group the N1–N29 items'), verbatim \"Route A: weights flip\": the antiparticle is the dual-weight map (T3 ↦ −T3, word unchanged); crossing reversal is time reversal. Record: docs/audits/2026-12-05-borromean-vs-positive-quark-crossings.md." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "def:categorical-proton",
  defines: ["categorical-proton"],
  title: "Proton (categorical)",
  tags: ["proton", "hadron", "baryon", "color-tube", "knot", "categorical"],
  lean: { ref: "qou:QOU.LiftingDescent.Torsion.CategoricalProton",
    validation: "not_checked",
  },
  uses: ["def:down-quark", "def:antiparticle"],
  cites: ["leitner2026"],
  computation: {
    engine: "python",
    script: "computations/codata_masses.py",
    witness: "computations/codata-masses.witness.json",
    status: "verified",
  },
});
