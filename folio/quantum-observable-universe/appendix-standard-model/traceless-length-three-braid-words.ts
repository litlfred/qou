import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:traceless-length-three-braid-words",
  title: "A reduced braid word of length three on three strands is traceless in the two-dimensional Hecke representation exactly when it is a half-twist word",
  lean: { ref: "qou:QOU.StandardModel.N26ElectronWordAndKoidePhaseBridge.n26_electron_half_twist_unique_traceless_len3" },
  uses: ["prop:hecke-relations-from-braiding"],
  tags: ["hecke-algebra", "braid-words", "half-twist", "trace"],
  proofs: ["prf:traceless-length-three-braid-words"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r clusters F-M). Covers N26ElectronWordAndKoidePhaseBridge (only its length-three trace statements; the Koide-phase and Klein readings in the module are not part of this block). Commutative ring with q q^-1 = 1 for the trace list; strictly ordered commutative ring with q > 1 for the iff. Sorry-free, no measured value." },
  ],
});
