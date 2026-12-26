import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lepton-number-from-quark-blindness",
  title: "Lepton number on the even half is forced by quark blindness; the Z/16 class ties singlets to generations",
  lean: { ref: "qou:QOU.StandardModel.AnomalyLeptonNumber.quark_blind_iff" },
  uses: ["prop:matter-half-from-parity", "prop:weyl-fermion-count-mod-sixteen", "prop:anomaly-free-neutral-forces-hypercharge"],
  cites: ["kobayashi-maskawa1973"],
  tags: ["appendix", "standard-model", "lepton-number", "anomaly", "z16"],
  proofs: ["prf:lepton-number-from-quark-blindness"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster A). Covers AnomalyInvertibleClassLeptonNumber. Over Q. Conditional on matter = Lambda^even(V + W*) (N35) and on a bridge from braid words to basis states (open). FrameworkContentAnomalyFree is a class with no instance. The invertible-theory classification and the Z/16 class of one generation are cited (Freed-Hopkins arXiv:1604.06527; Garcia-Etxebarria-Montero arXiv:1808.00009; Wang arXiv:2006.16996), not formalised. Sorry-free." },
  ],
});
