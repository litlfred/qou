import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:aeon-boundary-inheritance",
  title: "Adjacent aeons share their boundary datum when it is continuous at the horizon (CCC-2)",
  lean: {
    ref: "qou:QOU.AeonInheritance.Sharp.aeon_boundary_inheritance",
    validation: "not_checked",
  },
  uses: ["def:aeon", "def:aeon-boundary", "def:aeon-adjacency", "def:cmb-boundary-datum"],
  cites: ["penrose2010"],
  tags: ["ccc", "aeon", "conformal-cyclic-cosmology", "penrose", "jet-horizon"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Split from prop:qou-is-ccc, whose statement carried CCC-2 as a conjectural item, under the owner standing rule of 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", case (1): no proof, so a conjecture with a tracking bean (qou-e9sy). The Lean docstring of QOU.qou_is_ccc already recorded that CCC-2 needs a CMB-of-aeon construction beyond the JetHorizon structure." },
    { kind: "status", date: "2026-12-27", body: "Was conj:aeon-boundary-inheritance. The boundary datum is now defined along an approach inside one aeon (def:aeon-boundary). With that definition the identity is proved when A_k is continuous at the horizon, and is false without that hypothesis (bean qou-e9sy)." },
  ],
});
