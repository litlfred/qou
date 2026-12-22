import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:universal-calculus-karoubi",
  title: "The universal one-forms split off in the Karoubi envelope",
  lean: { ref: "qou:QOU.DynamicsOfTheVacuum.OmegaOne.omega_one_karoubi" },
  uses: ["def:quantum-universe", "def:higher-forms"],
  tags: ["differential-forms", "karoubi", "universal-calculus", "jet-rigid"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Lean (sibling `.lean`, no sorry, axioms: propext only): for any preadditive monoidal category and any unital multiplication μ on A, p = 𝟙 − μ ≫ λ⁻¹ ≫ (η ▷ A) is idempotent, p ≫ μ = 0, and f ≫ μ = 0 iff f ≫ p = f (omega_one_karoubi); the split-epi core is kerIdem_idem / kerIdem_comp / comp_eq_zero_iff, and kerKaroubi is the Karoubi object. Vol I plan, new-math item 1." },
  ],
});
