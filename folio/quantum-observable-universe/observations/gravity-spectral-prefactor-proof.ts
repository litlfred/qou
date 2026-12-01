import { remark } from "../../schema/builders";

export default remark({
  label: "rem:gravity-spectral-prefactor-sketch",
  renamedFrom: ["prf:gravity-spectral-prefactor"],
  interprets: "conj:gravity-spectral-prefactor",
  title: "Argument sketch for Catalan's $G$ as the universal-residue prefactor of the unified mass formula",
  uses: ["conj:gravity-spectral-prefactor"],
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "Was a proof block; the block it argued for is now `conj:gravity-spectral-prefactor` (owner: propagation runs both ways), so the argument is recorded as an interpretive sketch, not a proof." },
  ],
});
