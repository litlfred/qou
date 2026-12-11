import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:aeon-boundary-inheritance",
  title: "Boundary-data inheritance across adjacent aeons (CCC-2)",
  tracking: ["qou-e9sy"],
  uses: ["prop:qou-is-ccc", "def:aeon", "def:aeon-boundary", "def:cmb-boundary-datum"],
  cites: ["penrose2010"],
  tags: ["ccc", "aeon", "conformal-cyclic-cosmology", "penrose", "jet-horizon"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Split from prop:qou-is-ccc, whose statement carried CCC-2 as a conjectural item, under the owner standing rule of 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", case (1): no proof, so a conjecture with a tracking bean (qou-e9sy). The Lean docstring of QOU.qou_is_ccc already recorded that CCC-2 needs a CMB-of-aeon construction beyond the JetHorizon structure." },
  ],
});
