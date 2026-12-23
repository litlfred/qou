import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:kesten-amenability",
  title: "Amenability is equality of the norm and the dimension",
  tags: ["kesten", "amenability", "fusion-graph", "compact-quantum-group"],
  lean: {
    ref: "qou:QOU.FluidDynamics.kesten_amenability",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:kesten-amenability"],
  cites: ["kesten1959", "popa1994", "banica1998-quantum-subfactors"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Proved in full (`kesten_amenability`; bean qou-kest). Cheeger's inequality is in `MathlibExt/WeightedGraph/Cheeger.lean` over any ordered field; the norm, the mean, groups, the half-line and Banica's Theorem 6.1 are in `QOU/Transcendental/MathlibExt/Kesten/`. Axioms propext, Classical.choice, Quot.sound." },
  ],
});
