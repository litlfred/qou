import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gravity-spectral-prefactor-sketch",
  sketch: true,
  of: "conj:gravity-spectral-prefactor",
  renamedFrom: ["prf:gravity-spectral-prefactor", "rem:gravity-spectral-prefactor-sketch"],
  title: "Catalan's $G$ as the universal-residue prefactor of the unified mass formula",
  uses: ["conj:gravity-spectral-prefactor", "def:deep-block-trace-mass", "prop:plancherel-term-7-rescaling", "thm:borromean-complement"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Sketch, not a proof (bean qou-skf0 triage, 2026-12-18). It is a consequence of `conj:binding-scale-catalan` and becomes a proof when that conjecture is proved." },
    { kind: "status", date: "2026-12-01", body: "Was a proof block; the block it argued for is now `conj:gravity-spectral-prefactor` (owner: propagation runs both ways), so the argument is recorded as an interpretive sketch, not a proof." },
  ],
});
