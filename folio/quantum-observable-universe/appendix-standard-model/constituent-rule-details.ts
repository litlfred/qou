import { remark } from "../../schema/builders";

export default remark({
  label: "rem:constituent-rule-details",
  title: "The constituent rule: reasons and words",
  uses: [
    "def:braid-depth",
    "def:strand-force",
    "def:held-by-a-force",
    "def:elementary-strand",
    "def:independent-strands",
    "prop:independent-strands-meet",
    "def:standard-model",
    "prop:photon-vertex-cube-commutator",
    "def:mass-tower-colour-fidelity",
    "thm:borromean-pure-braid-uniqueness-and-neutron-orientation",
    "thm:lepton-seifert-cutoff-and-boson-bar-plancherel-order",
  ],
  tags: ["appendix", "standard-model", "named-choice", "constituent"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Holds the text moved from row N26 of the named choices, with the reasons in front. Owner card taps by Carl 2026-12-29 19:22:56Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMErafNYEnonXPLnYSPXhRgX) and 19:28:47Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMHZYDLv9mMkEpAYqFATGMwa). The statements on forces, on the colour singlet and on eigenvalues are by hand; the two traces were computed with exact fractions, the colour-1 costs in floating point. Lean for the mass-direction sentence: QOU.StandardModel.N5N26KoideEquipartitionAndMassDirectionBridge." },
  ],
});
