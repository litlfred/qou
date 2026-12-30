import { proof } from "../../schema/builders";

export default proof({
  label: "prf:confinement-local-constancy",
  title: "Proof of local constancy of confinement level off $\\mathcal{B}$",
  uses: [
    "prop:confinement-local-constancy",
    "meqou-geometry-and-mass:prop:phase-boundary-variety",
    "meqou-geometry-and-mass:prop:shadow-price-continuity",
    "meqou-geometry-and-mass:rem:shadow-price-rationality",
    "def:confinement-level",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Lean `ConfinementLocalConstancy` (sorry-free) takes local constancy off B as its hypothesis `hl` and only unpacks it into an open set; it has no Z_K and does not derive the constancy from the energy order and block support. The narrative derives it from shadow-price continuity (Step 1) and continuity of the central idempotents (Step 2)." },
  ],
  lean: { ref: "qou:QOU.Transcendental.Confinement.LevelLocallyConstant.level_locally_constant",
    validation: "not_checked",
  },
});
