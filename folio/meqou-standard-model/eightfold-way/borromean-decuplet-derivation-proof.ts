import { proof } from "../../schema/builders";

export default proof({
  label: "prf:borromean-decuplet",
  title: "Proof of the Borromean decuplet as the symmetric Schur--Weyl channel",
  uses: ["prop:borromean-decuplet", "meqou-foundations:prop:three-fold-quantum-schur-weyl-channels"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Hypercharge convention (owner card 2026-12-25, \"Q = T₃ + Y everywhere\"; docs/audits/2026-12-25-hypercharge-pdg-convention.md). Flavour hypercharge Y renamed Y_s." },
  ],
  lean: { ref: "qou:QuantumWeight.QWt.decuplet_every_item" },
});
