import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:gauge-self-coupling-trace-number",
  title: "On a three-strand Hecke pair every listed gauge self-coupling word has trace an explicit multiple of one trace number",
  lean: { ref: "qou:QOU.StandardModel.GaugeSelfCouplingBracket.generator_triple" },
  uses: ["conj:gauge-hecke-realization", "prop:gauge-hecke-braid-three-faithful"],
  tags: ["gauge-self-coupling", "hecke-algebra", "cyclic-trace", "three-strand"],
  proofs: ["prf:gauge-self-coupling-trace-number"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster M part 2). Covers GaugeSelfCouplingValue (namespace GaugeSelfCouplingBracket). Commutative ring, any algebra over it. . Sorry-free, no measured value." },
  ],
});
