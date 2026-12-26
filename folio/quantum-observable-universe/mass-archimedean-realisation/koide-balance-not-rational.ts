import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:koide-balance-not-rational",
  title: "No nonzero triple of root masses whose squares are rational, or rational in the deformation parameter and the volume, satisfies Koide's balance",
  lean: { ref: "qou:QOU.MassTheory.Backing.KoideRationalNoGo.koide_masses_not_rational" },
  uses: ["conj:lepton-equipartition"],
  tags: ["koide", "diophantine", "irrationality", "leptons"],
  proofs: ["prf:koide-balance-not-rational"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r clusters F-M). Covers KoideRationalNoGo (QOU.MassTheory.Backing) and N5KoideS3CirculantAndRadiativeStabilityBridge (only its integer statement; the radiative readings in that module are not part of this block). Commutative rings, ordered where signs matter. Sorry-free, no measured value." },
  ],
});
