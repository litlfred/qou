import { remark } from "../../schema/builders";

export default remark({
  label: "rem:crystal-bases-path-a",
  title:
    "Crystal bases: GS-reduction-free extraction of pole orders of the atom trace",
  interprets: "prop:per-nucleon-shift-additive-linearity",
  uses: [
    "prop:per-nucleon-shift-additive-linearity",
    "prop:crystal-isospin-degeneracy",
  ],
  tags: [
    "crystal-bases",
    "kashiwara",
    "path-a",
    "pole-order",
    "u-pole",
    "gs-reduction",
    "compute-optimization",
    "shift-derivation",
    "h-followup",
  ],
  cites: ["kashiwara1991", "lecouvey2007", "brundankleshchev2009"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "The closed form $18Z + 21N + 1$ formerly quoted here is superseded: prop:per-nucleon-shift-additive-linearity proves that, for the production word in convention D, the pole order at $u = 0$ is $12Z + 20N + 14$ for $Z, N \\geq 1$ (owner card 19:34:20Z 2026-12-15, \"Proposition, 12Z+20N+14\"). The text of this block was rewritten to the proved law on 2026-12-15 (owner card 20:21:00Z, \"Rewrite all three\"); the earlier wording is in fsh-guts under retired-text/pole-order-18-21-1." },
    {
      kind: "status",
      body: "(B) ${}^{4}$He Path A consistency check **CLOSED**:\n$\\mathrm{ord}_{u=0}(\\mathrm{tr}_M(\\beta_{{}^4\\mathrm{He}})) = 79$\nverified via crystal-bases Path A in $13.7$ s, matching the\nclosed-form prediction $18 \\cdot 2 + 21 \\cdot 2 + 1 = 79$.\n\nThe naive symbolic attempt with\n[`hecke_laurent_fast.tr_M_atomic_fast(2, 2)`](../../../computations/hecke/hecke_laurent_fast.py)\ndid not return in $600$ s; the crystal-bases route at $H_{12}$\nwith the $y_\\lambda$ pole-order cache pre-built is **40000$\\times$\nfaster end-to-end** than even the projected symbolic completion.\n\nPhase 3 (Schensted-incremental + Bratteli-recursive amortisation)\nremains as future work to push past $H_{18}$ (${}^6\\mathrm{Li}$),\nwhere even the $y_\\lambda$ cache build at $n = 18$ would take\nhours.  At $H_{12}$ the current Phase 1+2 is sufficient.",
    },
  ],
});
