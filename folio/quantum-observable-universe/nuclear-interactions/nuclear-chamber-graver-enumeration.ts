import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:nuclear-chamber-graver-enumeration",
  title: "Graver and Gröbner-fan enumeration of the cluster matrix",
  tracking: ["qou-tduc"],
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
    { kind: "status", date: "2026-12-11", body: "Lean fill (bean qou-tduc): the reduced-Gröbner-basis clause and shell confluence are proved (ToricConicOpt/NuclearChamberReducedGB.lean) and returned to prop:nuclear-chamber-groebner-basis as items 4 and 5. The Graver, circuit, universal Gröbner and fan counts stay conjectural." },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Split from prop:nuclear-chamber-groebner-basis (old item 1, the reduced-basis clause of item 2, and the confluence clause of item 4) under the owner standing rule of 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", case (1): no real proof, so a conjecture with a tracking bean (qou-tduc).",
    },
  ],
});
