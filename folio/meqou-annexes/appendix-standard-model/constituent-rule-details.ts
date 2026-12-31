import { remark } from "../../schema/builders";

export default remark({
  label: "rem:constituent-rule-details",
  title: "The constituent rule: reasons and words",
  uses: [
    "meqou-foundations:def:braid-depth",
    "meqou-foundations:def:strand-force",
    "meqou-foundations:def:held-by-a-force",
    "meqou-foundations:def:elementary-strand",
    "meqou-foundations:def:independent-strands",
    "meqou-foundations:prop:independent-strands-meet",
    "meqou-standard-model:def:standard-model",
    "meqou-standard-model:prop:photon-vertex-cube-commutator",
    "meqou-standard-model:def:mass-tower-colour-fidelity",
    "meqou-standard-model:thm:borromean-pure-braid-uniqueness-and-neutron-orientation",
    "meqou-standard-model:thm:lepton-seifert-cutoff-and-boson-bar-plancherel-order",
    "meqou-foundations:sec:introduction-named-choices",
    "meqou-standard-model:def:categorical-meson",
    "meqou-standard-model:def:confined-particle",
    "meqou-standard-model:def:electron-knot",
    "meqou-standard-model:def:flavoured-quantum-observable-universe",
    "meqou-standard-model:def:hadron-braids",
    "meqou-standard-model:def:labelled-mass-trace",
    "rem:lepton-word-gauge-ledger",
    "meqou-standard-model:def:photon",
  ],
  tags: ["appendix", "standard-model", "named-choice", "constituent"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Holds the text moved from row N26 of the named choices, with the reasons in front. Owner card taps by Carl 2026-12-29 19:22:56Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMErafNYEnonXPLnYSPXhRgX) and 19:28:47Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMHZYDLv9mMkEpAYqFATGMwa). The statements on forces, on the colour singlet and on eigenvalues are by hand; the two traces were computed with exact fractions, the colour-1 costs in floating point. Lean for the mass-direction sentence: QOU.StandardModel.N5N26KoideEquipartitionAndMassDirectionBridge." },
  ],
});
