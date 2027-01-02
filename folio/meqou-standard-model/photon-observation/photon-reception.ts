import { definition } from "../../schema/builders";

export default definition({
  label: "def:photon-reception",
  title: "Reception of a photon",
  tags: ["photon", "observation", "pairing", "receptor"],
  defines: ["photon-reception"],
  lean: { ref: "qou:MathlibExt.PhotonReception.filter", validation: "not_checked" },
  uses: ["meqou-foundations:def:categorical-pairing", "def:photon", "meqou-foundations:def:categorical-time"],
  authorNotes: [
    { kind: "note", date: "2026-12-28", body: "Owner 2026-12-28 20:44Z, verbatim: \"We have the pairing of the photon with a particle as in measurement. We also need the flip of that which is the passive reception of a photon by a detector.\" The Lean declaration is the filter; the reception is diracPairing with its two arguments exchanged." },
  ],
});
