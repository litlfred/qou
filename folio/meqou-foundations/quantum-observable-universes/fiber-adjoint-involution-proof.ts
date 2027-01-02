import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fiber-adjoint-involution",
  title: "Proof of Fiber--adjoint-fiber involution",
  uses: [
    "prop:fiber-adjoint-involution",
    "lem:fai-projector-coadjoint-orbit",
    "thm:fai-projector-coadjoint-orbit-full",
    "def:frobenius-pairing",
    "lem:qou-exists-axiom-2",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \"This is [axiom 2](#lem:qou-exists-axiom-2).\" (forward link; lem:qou-exists-axiom-2 now links back to this step.)" },
  ],
});
