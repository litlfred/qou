import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:dashen-chiral-mass-extraction",
  lean: {
    "ref": "qou:QOU.StandardModel.WeinbergOperatorRgAndChiralQuarkRatio.weinberg_dashen_chiral_quark_extraction",
    "validation": "trivial"
  },
  title: "Chiral quark-mass extraction with the electromagnetic shift cancelled",
  uses: [
    "thm:weinberg-dim5-rg-and-chiral-ckm-alpha"
  ],
  cites: [
    "dashen1969",
    "weinberg1977-quark-masses",
    "gasser-leutwyler1982"
  ],
  proofs: [
    "prf:dashen-chiral-mass-extraction"
  ],
  tags: [
    "appendix",
    "standard-model",
    "chiral-perturbation-theory",
    "quark-masses"
  ],
  authorNotes: [
    {
      "kind": "note",
      "date": "2026-12-29",
      "body": "Item 3 of `thm:weinberg-dim5-rg-and-chiral-ckm-alpha` before the split of the owner card of 2026-12-29 (RT-3 rank 3, bean qou-da6d). The four squared meson masses are polynomials defined in the statement; their reading as leading-order chiral meson masses with an electromagnetic shift is the cited Dashen--Weinberg convention, not derived. Marked trivial: the content is a ring identity."
    }
  ],
});
