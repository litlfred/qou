import { remark } from "../../schema/builders";

export default remark({
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body:
        "Owner card tap 2026-12-07 17:59Z (\"PR + paper remark\"). Computations: `computations/probes/bring_surface_braids/`, `bring_q_geodesics/`, `bring_podles_parameter/`, `bring_skein_rep/`. The relations, the Casimir and the boundary centrality are Lean; the AW(3) match and the root-of-unity representation are exact computations; sigma = 0 as the equatorial Podles sphere is cited.",
    },
  ],
  label: "rem:bring-systole-torus-skein",
  title: "The skein algebra of Bring's systole torus and the equatorial Podleś sphere",
  lean: { ref: "qou:QOU.BringSystoleSkein.casimir", validation: "not_checked" },
  tags: ["brings-surface", "quantum-teichmuller", "skein-algebra", "podles-sphere", "askey-wilson"],
  uses: ["def:brings-surface"],
  cites: [
    "chekhov-fock1999",
    "bonahon-wong2011",
    "bullock-przytycki2000",
    "koornwinder2007aw3",
    "koornwinder1993",
    "podles1987",
  ],
});
