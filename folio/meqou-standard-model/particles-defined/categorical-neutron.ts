import { definition } from "../../schema/builders";

export default definition({
  authorNotes: [
    { kind: "note", body: "Lean: `QOU.StandardModel.Particles.neutronContent`, the three quarks of the Borromean braid with their strand weights; no ground ring and no measured value. The former sibling (a mass over ℝ evaluated at a numerical q₀) is in fsh-guts, retired-lean/knots-particles-confinement/2026-12-07 (owner card 2026-12-07, \"All three Lean fixes\")." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict):  ([Borromean quark](#def:borromean-quark))" },
  ],
  label: "def:categorical-neutron",
  defines: ["neutron", "categorical-neutron"],
  title: "Neutron (categorical)",
  tags: ["neutron", "hadron", "baryon", "color-tube", "knot", "categorical"],
  lean: { ref: "qou:QOU.StandardModel.Particles.neutronContent",
    validation: "not_checked",
  },
  uses: ["def:categorical-proton", "def:antiparticle"],
  computation: {
    engine: "python",
    script: "computations/codata_masses.py",
    witness: "computations/codata-masses.witness.json",
    status: "verified",
  },
});
