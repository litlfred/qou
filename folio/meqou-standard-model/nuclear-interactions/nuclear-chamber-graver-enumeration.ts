import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:nuclear-chamber-graver-enumeration",
  title: "Graver and Gröbner-fan enumeration of the cluster matrix",
  lean: {
    ref: "qou:QOU.MathlibInfra.NuclearChamberGraver.nuclear_chamber_graver_enumeration_statement",
    validation: "not_checked",
  },
  proofs: ["prf:nuclear-chamber-graver-enumeration"],
  uses: ["prop:nuclear-chamber-groebner-basis"],
  cites: ["graver1975", "conti-traverso1991", "sturmfels-thomas1997"],
  computation: {
    engine: "mpmath",
    script:
      "computations/probes/lp_bootstrap_dual_gaps/chamber_gs_model_a_b_probe.py",
    witness:
      "computations/probes/lp_bootstrap_dual_gaps/chamber-gs-model-a-b.witness.json",
    status: "verified",
  },
  tags: ["toric-ideal", "groebner-fan", "graver-basis", "nuclear-binding"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Lean fill (bean qou-tduc): all four counts proved in ToricConicOpt/NuclearChamberGraver.lean (nuclear_chamber_graver_enumeration_statement; axioms propext, Classical.choice, Quot.sound; exact integer arithmetic, `omega` case splits and kernel `decide`). Restored from conj:nuclear-chamber-graver-enumeration to a proposition under the owner standing rule of 2026-12-11. The universal Gröbner basis and the fan chambers are formalised in fiber form (reduced bases of generic integer costs, chambers recorded by their reduced bases off the Graver hyperplanes); the passage to term orders and to the polyhedral fan is the standard dictionary of sturmfels-thomas1997, stated in the block." },
    { kind: "status", date: "2026-12-11", body: "Lean fill (bean qou-tduc): the reduced-Gröbner-basis clause and shell confluence are proved (ToricConicOpt/NuclearChamberReducedGB.lean) and returned to prop:nuclear-chamber-groebner-basis as items 4 and 5." },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Split from prop:nuclear-chamber-groebner-basis (old item 1, the reduced-basis clause of item 2, and the confluence clause of item 4) under the owner standing rule of 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", case (1): no real proof, so a conjecture with a tracking bean (qou-tduc).",
    },
  ],
});
