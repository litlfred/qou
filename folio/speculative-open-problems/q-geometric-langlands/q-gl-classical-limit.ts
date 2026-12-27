import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:q-gl-classical-limit",
  tracking: ["cj1f2"],
  proofs: ["prf:q-gl-classical-limit-sketch"],
  title: "Classical limit of the $q$-Geometric Langlands correspondence",
  uses: ["conj:q-geometric-langlands"],
  cites: ["arinkin-gaitsgory2015", "gaitsgory-raskin2024-glc1"],
  tags: ["geometric-langlands", "classical-limit"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Restated (bean cj1f2). The earlier wording had quasi-coherent sheaves on the spectral side at q = 1 for every G; that equivalence fails for groups other than a torus (Arinkin-Gaitsgory, Section 1.1.1). The Lean reference to the class q_gl_classical_limit is removed, because that class has a trivial instance. The Hecke part is proved in Lean as clearedHeckeQuad_at_one." },
  ],
});
