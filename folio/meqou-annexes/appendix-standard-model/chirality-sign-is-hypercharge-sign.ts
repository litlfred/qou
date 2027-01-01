import { proposition } from "../../schema/builders";

/**
 * Merges the two open signs (even vs odd matter part, alpha = +1/6 vs -1/6) into
 * one, and shows colour and electric charge cannot see it while hypercharge can.
 */
export default proposition({
  label: "prop:chirality-sign-is-hypercharge-sign",
  title: "The chirality sign is the hypercharge sign",
  uses: ["meqou-foundations:prop:split-bundle-levi-sign-involution", "prop:even-strand-generation", "prop:neutral-lepton-fixes-charges"],
  lean: {
    ref: "qou:QOU.EightfoldWay.ChiralitySignIsHyperchargeSign.chirality_sign_is_hypercharge_sign",
  },
  tags: ["appendix", "standard-model", "chirality", "hypercharge"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.EightfoldWay.ChiralitySignIsHyperchargeSign.chirality_sign_is_hypercharge_sign. Axioms propext, Classical.choice, Quot.sound at most. Issue #21117." },
    {
      kind: "status",
      date: "2026-11-28",
      body:
        "Sorry-free (`ChiralitySignIsHyperchargeSign.lean`). Consolidates two " +
        "signs into one; the remaining sign is not derived. Bean qou-h0zz.",
    },
  ],
});
