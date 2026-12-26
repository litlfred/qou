import { remark } from "../../schema/builders";

export default remark({
  label: "rem:six-term-per-derivation-weights-argument",
  interprets: "conj:six-term-per-derivation-weights",
  title: "Argument for the six-term per-derivation weights (not a proof)",
  computation: {
    engine: "python",
    script: "computations/chi_convention_audit.py",
    witness: [
      "computations/codata-masses.witness.json"
    ],
    status: "verified",
  },
  uses: ["conj:six-term-per-derivation-weights"],
  authorNotes: [
    { kind: "note", date: "2026-12-23", body: "Moved out of the prose (bean qsb4): names of functions and constants in the evaluation script. Original wording: \"The assembly is implemented in the formal derivation as `assemble_per_derivation_weights(Z, N)` with hardcoded constants …\"; \"or the implementation is missing a coupling. Investigation pending.\"; \"The `_load_canonical_t6_MeV` helper currently returns 0 for A ≥ 5 atoms because the Habiro residue witness lacks data for them. Once populated, T_6 will start contributing to the heavier-atom predictions; expect ~few-keV-level corrections per atom based on the A ≤ 4 pattern.\"; \"Worth a focused look\"." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The `term4_frobenius_codim` evaluation gives the same value for bound and free configurations" },
  ],
});
