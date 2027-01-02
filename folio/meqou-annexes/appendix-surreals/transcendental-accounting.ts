import { remark } from "../../schema/builders";

export default remark({
  label: "rem:transcendental-accounting",
  title:
    "Transcendental-period register: every period in the paper, indexed by Goncharov depth",
  interprets: "rem:algebraic-core-survives",
  uses: [
    "meqou-geometry-and-mass:rem:chirality-period-pairing",
    "meqou-geometry-and-mass:rem:bring-embeddable-knots",
    "meqou-standard-model:prop:vol-through-tau",
  ],
  cites: [
    "kontsevich1995",
    "zagier1986",
    "bloch2000",
    "suslin1991",
    "thurston1978",
    "neumann-zagier1985",
    "kashaev1997",
    "murakami-murakami2001",
    "kashaev-tirkkonen2014",
    "livingston-moore-knotinfo",
    "seifert1935",
    "zhao2008-mpl-roots-of-unity",
  ],
  tags: [
    "transcendental-accounting",
    "goncharov-period-filtration",
    "wall-crossing",
    "post-archimedean",
    "q-rational-structure",
    "S5-galois-orbit",
    "ledger",
  ],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The orbit-sum identity proved by [`bring-trilog-zeta5-depth-3.witness.json`](https://github.com/litlfred/qou/blob/main/computations/bring-trilog-zeta5-depth-3.witness.json)" },
    {
      kind: "status",
      body: "**Tabulation block.** Aggregates existing paper content under a\nsingle Goncharov-depth ledger. Adds two new structural observations:\n(1) equal coloured Jones polynomials in every colour give equal volume,\nconditional on the volume conjecture (restated 2026-12-31 by owner card\n\"A All colours (Recommended)\"; the one-colour form is false, 5_1 / 10_132),\n(2) the $S_5$-equivariant 4-dim depth-3 period space at $\\zeta_5$.\nNeither is a new theorem; both are open structural claims awaiting\na sharp formulation.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): This is the dual ledger to [The algebraic core of QOU lifts to any real-closed field](#rem:algebraic-core-survives). That ledger enumerates the algebra that survives the archimedean wall; this one enumerates the transcendentals that appear on the other side." },
  ],
});
