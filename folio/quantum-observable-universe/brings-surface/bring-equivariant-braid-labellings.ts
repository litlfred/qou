import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:bring-equivariant-braid-labellings",
  title: "Symmetric braid labellings of Bring's surface",
  uses: ["def:brings-surface", "def:braid-group"],
  cites: [
    "ivanov1992",
    "birman-lubotzky-mccarthy1983",
    "paris-rolfsen2000",
    "gonzalez-meneses-wiest2004",
    "birman-gebhardt-gonzalez-meneses2007",
  ],
  tags: ["bring-surface", "braid-group", "equivariance", "conjectural-framing"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-14",
      body: "Entered as a conjecture on owner instruction 2026-12-14 (\"That seems that we should put the block in conjecturally.\"). Part (a) has a written argument (docs/audits/2026-12-14-e4-reducible-centralisers.md §2, with the abelian case in docs/audits/2026-12-14-bring-theta-abelian-images.md) whose group-theoretic steps are proved in Lean (`MathlibExt/EquivariantReducibleImages.lean`, `MathlibExt/A5OrbitBound.lean`, sorry-free), but whose braid-group inputs (canonical reduction systems, centralisers, finite subgroups of B_n/Z) are cited, not formalised. The examples in (b) are an exact computation (n = 10, `computations/probes/bring_theta_vertex_e4_reducible/`) and a construction (n = 60, 90, 180). Part (c) is open. Tracking bean: qou-60sp.",
    },
  ],
});
