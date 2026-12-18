import { proof } from "../../schema/builders";

export default proof({
  label: "prf:mass-tower-coefficient-stratification-sketch",
  sketch: true,
  of: "conj:mass-tower-coefficient-stratification",
  renamedFrom: ["prf:mass-tower-coefficient-stratification", "rem:mass-tower-coefficient-stratification-sketch"],
  title: "Mass-tower coefficients $(\\lambda_V, \\lambda_S, \\lambda_{\\mathrm{pair}}, \\alpha_k)$ as Wedderburn-block projections",
  uses: ["conj:mass-tower-coefficient-stratification"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Sketch, not a proof (bean qou-skf0 triage, 2026-12-18). It is a consequence of `conj:unified-curvature-rank-mass-formula` and becomes a proof when that conjecture is proved." },
    { kind: "status", date: "2026-12-01", body: "Was a proof block; the block it argued for is now `conj:mass-tower-coefficient-stratification` (owner: propagation runs both ways), so the argument is recorded as an interpretive sketch, not a proof." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): the CODATA-2018 muon pin recorded in `wedderburn-strata-witness.json`)" },
  ],
});
