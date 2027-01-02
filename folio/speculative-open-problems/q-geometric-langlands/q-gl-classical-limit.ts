import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:q-gl-classical-limit",
  tracking: ["cj1f2"],
  title: "Classical limit of the $q$-Geometric Langlands correspondence",
  uses: ["conj:q-geometric-langlands", "prop:q-gl-torus-line", "thm:q-gl-betti-torus", "prop:linear-deformation-equivalence", "prop:normalised-linear-equivalence", "def:dq-module-bun-g", "prop:dq-module-support"],
  cites: ["arinkin-gaitsgory2015", "gaitsgory-raskin2024-glc1", "benzvi-nadler2016-betti", "bogdanova2026-quantum-betti"],
  tags: ["geometric-langlands", "classical-limit"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Proved for a torus: on the projective line in prop:q-gl-rank-one and prop:q-gl-torus-line, and in its topological form on a curve of any genus in thm:q-gl-betti-torus. The rest stays a conjecture, tracked by bean cj1f2: the family of equivalences for other curves and groups is conj:q-geometric-langlands, and for a group other than a torus its spectral side first needs a q-version of nilpotent singular support. The sketch prf:q-gl-classical-limit-sketch is retired: it took the limit of each ingredient and could not become a proof." },
    { kind: "status", date: "2026-12-27", body: "Restated (bean cj1f2). The earlier wording had quasi-coherent sheaves on the spectral side at q = 1 for every G; that equivalence fails for groups other than a torus (Arinkin-Gaitsgory, Section 1.1.1). The Lean reference to the class q_gl_classical_limit is removed, because that class has a trivial instance. The Hecke part is proved in Lean as clearedHeckeQuad_at_one." },
  ],
});
