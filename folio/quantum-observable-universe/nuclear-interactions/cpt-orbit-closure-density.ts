import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:cpt-orbit-closure-density",
  title:
    "CPT-saturation as Type-B fold-orbit closure: deriving $\\rho_F \\in \\{m_e, 2m_e\\}$ from crystal structure",
  lean: {
    ref: "qou:QOU.ParticleInteractions.cpt_orbit_closure_density",
    validation: "not_checked",
  },
  uses: [
    "rem:frobenius-packing-density",
    "conj:symmetric-crystal-pair-production",
  ],
  cites: [
    "kashiwara1991",
    "lecouvey2007",
    "brundankleshchev2009",
    "khovanovlauda2009",
    "kassel1995",
  ],
  tags: [
    "cpt",
    "type-b-fold",
    "orbit-closure",
    "frobenius-packing",
    "chirality",
    "wedderburn",
    "crystal-basis-shortcut",
  ],
  authorNotes: [
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: TAUTOLOGICAL. ρ_F is *defined* by `if CPTSat then 2m_e else m_e` and the \"theorem\" is `if_pos`/`if_neg` of that definition. The claim that this is \"derived from crystal structure\" is not encoded.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
  ],
});
