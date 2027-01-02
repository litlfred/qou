import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:helicity-asymptotic-linking",
  title: "Helicity is the mean asymptotic linking number, for fields on $\\mathbb{R}^3$",
  proofs: ["prf:helicity-asymptotic-linking"],
  lean: { ref: "qou:MathlibExt.AsymptoticLinking.asymptotic_linking", validation: "leanok" },
  uses: [],
  cites: ["khesin2003"],
  tags: ["helicity", "linking-number", "ergodic-theorem"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Lean: `QOU/Transcendental/MathlibExt/AsymptoticLinking/` (`KhesinTheoremR3.lean`). The flow (`exists_flow`), its volume preservation (`volume_preserving_flow`), the mean ergodic theorem for two flows (`exists_tendsto_avg₂`) and the Biot–Savart formula (`curl_bs`) are proved there. `#print axioms` shows only propext, Classical.choice, Quot.sound." },
  ],
});
