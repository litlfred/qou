import { definition } from "../../schema/builders";

export default definition({
  label: "def:n-v-tower-depth-ninety",
  renamedFrom: ["conj:n-v-tower-depth-ninety"],
  title: "Brane-tower depth from $m_e$ to $v$: the selected value $90$",
  cites: [],
  uses: ["meqou-standard-model:def:hecke-mass-element"],
  defines: [],
  tags: ["tier:E", "n-v", "electroweak", "tower-depth", "substrate-axiom"],
  lean: { ref: "qou:QOU.Observations.tower_depth_m_e_to_v_is_ninety" },
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Kind conjecture -> definition under the owner's one-rule card of 2027-01-01 (\"A Yes, one rule (Recommended)\": a choice becomes a definition) and the owner's card of 2027-01-01 16:52:05Z on this block (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM74SCekX9hU3DFztbkaTRYE, \"Yes, all five, one PR each\"). The value 90 was selected by the residual (audit 2026-11-28 chunk C: NOT-A-CONJECTURE (fit); VACUOUS-LEAN), so it is recorded as a Selected choice. No number changed. The Lean class is kept as the formal statement of the choice. Previous text in the Recycle Bin at fsh-guts/retired-blocks/one-rule-2027-01-01-dtg4/ (85a4efd16f). Bean qou-aw45." },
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
