import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cemetery-group-emergence",
  title:
    "The cemetery group is closed under induction",
  lean: { ref: "qou:QOU.BraidKnotOctonion.KLRInductionCharacter.cemetery_group_modules_every_item" },
  uses: [
    "def:cemetery-group",
  ],
  cites: [
    "khovanovlauda2009",
  ],
  tags: [
    "tier:S",
    "cemetery-group",
    "decoupling",
    "homological-filter",
    "kill-switch",
    "computational-shortcut",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block for graded modules of the KLR algebra: QOU.BraidKnotOctonion.KLRInductionCharacter.cemetery_group_modules_every_item (the statement for characters alone is QOU.BraidsAndKnots.CemeteryGroupInduction.cemetery_group_every_item). Axioms propext, Classical.choice, Quot.sound at most. Issue #21232." },
    { kind: "status", date: "2026-12-23", body: "The induction character formula (Khovanov-Lauda 2009, Prop. 2.16, Lemma 2.20) is now proved in Lean over any commutative ring, from the KLR algebra by generators and relations and its basis theorem (MathlibExt.KLR). QOU.BraidKnotOctonion.KLRInductionCharacter.hasCharacter_ind: the character of an induced module is the quantum shuffle of the two characters; cemetery_module_left and cemetery_module_right: the cemetery group is closed under induction of modules. The citation stays for attribution. Bean qou-klsh." },
    { kind: "status", date: "2026-12-22", body: "Owner card 2026-12-22, verbatim \"Refine, then prove it\": with def:cemetery-group refined to tau vanishing on every residue sequence, the statement is proved for induction products on both sides. Lean: QOU.BraidsAndKnots.CemeteryGroupInduction (cemetery_ind_left, cemetery_ind_right; counterexample for the coarse kernel: coarse_kernel_not_closed). The induction character formula (Khovanov-Lauda 2009, Prop. 2.16, Lemma 2.20) is cited. The former crystal-path wording and the spectral-sum cutoff paragraph are in the fsh-guts bin (retired-blocks/knots-particles-confinement/2026-12-22-cemetery-refined); bean qou-mmes." },
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: VACUOUS-LEAN, depends on a false upstream. Fields `inCemetery`, `tauImage` are free; `inCemetery := fun _ => False` satisfies the class. Upstream crystal-graph-realization is false as stated.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
  ],
});
