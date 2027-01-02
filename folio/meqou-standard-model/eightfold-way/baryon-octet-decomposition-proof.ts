import { proof } from "../../schema/builders";

export default proof({
  label: "prf:baryon-octet-decomposition",
  lean: { ref: "qou:QOU.Eightfold.OctetWeightDegeneracy.octet_degeneracy_only_at_origin" },
  title: "Proof of the baryon octet decomposition and its weight degeneracy",
  uses: ["prop:baryon-octet-decomposition", "meqou-foundations:prop:three-fold-quantum-schur-weyl-channels"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Hypercharge convention (owner card 2026-12-25, \"Q = T₃ + Y everywhere\"; docs/audits/2026-12-25-hypercharge-pdg-convention.md). Flavour hypercharge Y renamed Y_s (strong hypercharge) in the weight coordinates (2I_3, Y_s)." },
  ],
});
