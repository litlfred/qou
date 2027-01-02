import { definition } from "../../schema/builders";

export default definition({
  label: "def:photon-observation",
  title: "Observation of a particle by a photon",
  tags: ["photon", "observation", "pairing"],
  defines: ["photon-observation"],
  lean: { ref: "qou:MathlibExt.CategoricalPairing.diracPairing", validation: "not_checked" },
  uses: ["meqou-foundations:def:categorical-pairing", "def:photon", "meqou-foundations:rem:hecke-algebra-from-braiding"],
  authorNotes: [
    { kind: "note", date: "2026-12-28", body: "Owner card 2026-12-28 17:26Z (\"Open draft pull requests for the pairing page and chapters?\"), option verbatim \"All four, as drafts\". Owner 16:44Z, verbatim: \"phton+participle = observation\". The Lean declaration is the pairing itself; the photon is the instance fourTerm of its second argument." },
  ],
});
