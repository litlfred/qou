import { definition } from "../../schema/builders";

export default definition({
  label: "def:photon",
  title: "Photon (natural operator of a passing pair, up to scale and braid conjugation)",
  tags: ["photon", "hecke-algebra", "colored-photon", "gamma-gamma", "definition"],
  defines: ["photon", "photon-passage", "bare-photon"],
  uses: ["def:copies-operator"],
  lean: { ref: "qou:QOU.StandardModel.PhotonNatural.Photon", validation: "leanok" },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body:
        "**Owner instruction 2026-12-28** (18:26:18Z, thread \"Define the photon from the pilot wave\"): *\"formalize and lean prove therse. update defintions. can we also state them in terms of some volume form?\"* The photon is defined as a natural operator on three copies of a particle. The four-term element γ(φ) with its class in H₃(R,q), and the rulings of 2026-11-20 and 2026-12-15 on it, are now `def:photon-chart` (owner card tap 18:31:58Z, option *\"One section after the definitions\"*). Lean `QOU.StandardModel.PhotonNatural` (`mixed`, `Photon`, `photon_eq_iff`).",
    },
  ],
});
