import { proof } from "../../schema/builders";

export default proof({
  label: "prf:mass-tower-coefficient-stratification",
  of: "prop:mass-tower-coefficient-stratification",
  renamedFrom: ["prf:mass-tower-coefficient-stratification-sketch", "rem:mass-tower-coefficient-stratification-sketch"],
  title: "Proof that each mass-tower coefficient is read off on its own stratum",
  uses: ["meqou-foundations:prop:orthogonal-idempotent-stratified-functional"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Full proof of the restated proposition (bean qou-skf0); it replaces the sketch towards the former conjecture." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): the CODATA-2018 muon pin recorded in `wedderburn-strata-witness.json`)" },
  ],
});
