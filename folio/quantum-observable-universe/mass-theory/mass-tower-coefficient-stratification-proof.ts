import { remark } from "../../schema/builders";

export default remark({
  label: "rem:mass-tower-coefficient-stratification-sketch",
  renamedFrom: ["prf:mass-tower-coefficient-stratification"],
  interprets: "conj:mass-tower-coefficient-stratification",
  title: "Argument sketch for Mass-tower coefficients $(\\lambda_V, \\lambda_S, \\lambda_{\\mathrm{pair}}, \\alpha_k)$ as Wedderburn-block projections",
  uses: ["conj:mass-tower-coefficient-stratification"],
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "Was a proof block; the block it argued for is now `conj:mass-tower-coefficient-stratification` (owner: propagation runs both ways), so the argument is recorded as an interpretive sketch, not a proof." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): the CODATA-2018 muon pin recorded in `wedderburn-strata-witness.json`)" },
  ],
});
