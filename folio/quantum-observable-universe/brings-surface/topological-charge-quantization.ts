import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:topological-charge-quantization",
  title: "Quantization of topological charge",
  uses: [
    "def:unit-particle-state",
    "def:rigid-dualizing-complex",
  ],
  tags: [
    "topological-charge",
    "residue",
    "quantization",
    "algebraic-residue",
  ],
  cites: ["yekutieli2015"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "No Lean encoding: the former predicate `Res_ξ ≫ Φ = Φ` on free morphisms held trivially at `Res_ξ = 𝟙`, so it was retired to fsh-guts (owner card 2026-12-11, \"Apply all\"). The missing objects (the Reeb residue operator on the Frobenius–Hopf aether and the observer trace on differential forms) are tracked in bean qou-88vm." },
  ],
});
