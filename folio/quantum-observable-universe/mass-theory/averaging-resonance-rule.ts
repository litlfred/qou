import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:averaging-resonance-rule",
  renamedFrom: ["thm:averaging-resonance-rule"],
  title:
    "Averaging-resonant rung selection: $k_{\\mathrm{res}}(n_{\\mathrm{total}}) = \\lfloor n_{\\mathrm{total}}/2 \\rfloor + \\mathbb{1}_{\\mathrm{wrap}}$",
  uses: [
    "def:bar-involution",
    "prop:pn-averaging-uniqueness",
  ],
  cites: [
    "wenzl1988",
    "jones1987",
  ],
  tags: [
    "averaging-resonance",
    "half-fill-cyclicity",
    "rung-selection",
    "bar-invariant",
    "level-selection-rule",
    "open-conjecture",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Kind changed theorem -> conjecture (owner card 2026-12-11, \"Apply all\"): no proof is given. The former Lean sibling only defined the formula `kRes n w = n/2 + w` and checked it at three recipes, and its default instance set the wrap indicator from `n_total` alone (wrap 1 at n = 9), which contradicts the statement for tritium (n = 9, wrap 0); it was retired to fsh-guts. The σ_avg-resonance of a rung is not defined in Lean; bean qou-0744 tracks defining it and proving the selection rule." },
  ],
});
