import { proof } from "../../schema/builders";

export default proof({
  label: "prf:mass-tower-coefficient-stratification",
  title: "Proof of Mass-tower coefficients $(\\lambda_V, \\lambda_S, \\lambda_{\\mathrm{pair}}, \\alpha_k)$ as Wedderburn-block projections",
  uses: ["prop:mass-tower-coefficient-stratification"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): the CODATA-2018 muon pin recorded in `wedderburn-strata-witness.json`)" },
  ],
});
