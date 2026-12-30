import { theorem } from "../../schema/builders";

export default theorem({
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: MathlibExt.SymmetricSignCharacter.pontryagin_dual_coxeter_character_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21299." },
    { kind: "note", date: "2026-12-10", body: "lean.ref is `pontryagin_dual_coxeter_character`: for $n \\geq 2$, $S_n^{\\mathrm{ab}} \\simeq \\mathbb{Z}^\\times$ via the sign (`abelianizationPermEquivSign`, from `commutator_perm_eq_alternatingGroup`, valid for every $n$), every character $S_n^{\\mathrm{ab}} \\to \\mathbb{C}^\\times$ is trivial or the sign, and the sign character is non-trivial. Replaces the 2026-11-29 caveat. Not formalised: the identification with the bar-involution $\\mathbb{Z}/2$ in the statement's last sentence." },
  ],
  label: "thm:pontryagin-dual-coxeter-character",
  title:
    "Pontryagin self-duality on abelianised Coxeter group $S_n^{\\mathrm{ab}} \\cong \\mathbb{Z}/2$",
  lean: {
    ref: "qou:MathlibExt.SymmetricSignCharacter.pontryagin_dual_coxeter_character_every_item",
    validation: "not_checked",
  },
  uses: [
    "def:hecke-normal-form",
    "def:bar-involution",
  ],
  cites: [
    "pontryagin1934",
    "hewitt-ross1979",
  ],
  tags: [
    "pontryagin",
    "duality-d20",
    "abelianised-coxeter",
    "character-measure",
    "low-priority",
    "non-abelian-restriction",
    "closure-tier-a",
    "phase-1-discharge",
  ],
});
