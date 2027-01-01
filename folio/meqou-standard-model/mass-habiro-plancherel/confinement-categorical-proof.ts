import { proof } from "../../schema/builders";

export default proof({
  sketch: false,
  label: "prf:confinement-categorical",
  title: "Proof of Confinement = spectral-sequence collapse (only Wedderburn-central observables survive)",
  uses: ["meqou-foundations:def:hecke-curvature-2-cocycle", "prop:confinement-categorical", "meqou-foundations:prop:orthogonal-idempotent-stratified-functional"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Reviewed as a full proof (bean qou-skf0, 2026-12-18): the QA sketch-candidate flag was checked; any deferred step is written out here, or the flagged wording is commentary outside the proof." },
    { kind: "note", date: "2026-11-24", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh): The Lean `confinement_categorical` follows exactly this route (`trace_unique`, `eq_scalar_of_commute`, `centreProj_central`, `trace_eq_residue_sum`). Witness references removed from prose: q-Dirac cell scanner witness ($D_q^2 = 0$) and Q-beta path A extended witness." },
  ],
});
