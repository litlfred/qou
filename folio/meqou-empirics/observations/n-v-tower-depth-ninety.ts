import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:n-v-tower-depth-ninety",
  title: "Brane-tower depth from $m_e$ to $v$ equals $90$",
  cites: [],
  uses: ["meqou-standard-model:def:hecke-mass-element"],
  defines: [],
  tags: ["tier:E", "n-v", "electroweak", "tower-depth", "substrate-axiom"],
  lean: { ref: "qou:QOU.Observations.tower_depth_m_e_to_v_is_ninety" },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-aw45: what proves, refutes or supersedes this conjecture.",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "Conjecture audit 2026-11-28 (chunk C): **NOT-A-CONJECTURE (fit); VACUOUS-LEAN.** Depth has no operational definition; `BraneTower.depth` is a free function, so depth := 90 inhabits the class. \"L = 90 minimises the residual\" is a fit. Audit table: docs/audits/2026-11-28-conjecture-audit-C.md.",
    },
    {
      kind: "status",
      body: "**Conjectural.**  This is the **second** of the two substrate\naxioms in the\n[N_v derivation](#conj:n-v-leading-order-derivation) chain.\nCombined with the assumption that the prefactor is $|S_5| = 120$ it\ngives the leading-order closure $N_v = 120 \\cdot q_0^{90}$\n(residual $-0.58\\%$ vs CODATA Higgs VEV).",
    },
  ],
});
