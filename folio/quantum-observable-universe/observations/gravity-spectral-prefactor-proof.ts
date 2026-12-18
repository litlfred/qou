import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gravity-spectral-prefactor-sketch",
  sketch: true,
  of: "conj:gravity-spectral-prefactor",
  renamedFrom: ["prf:gravity-spectral-prefactor", "rem:gravity-spectral-prefactor-sketch"],
  title: "Catalan's $G$ as the universal-residue prefactor of the unified mass formula",
  uses: ["conj:gravity-spectral-prefactor"],
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "Was a proof block; the block it argued for is now `conj:gravity-spectral-prefactor` (owner: propagation runs both ways), so the argument is recorded as an interpretive sketch, not a proof." },
  ],
});
