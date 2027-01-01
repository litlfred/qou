import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:majorana-condensate-scale",
  title:
    "Majorana mass scale of the full-twist $B - L$ condensate in the seesaw clause",
  lean: {
    ref: "qou:QOU.StandardModel.MajoranaCondensateScale.MajoranaCondensateScalePremise",
    validation: "not_checked",
  },
  uses: [
    "meqou-foundations:def:aether-parameter",
    "meqou-foundations:prop:hecke-relations-from-braiding",
    "meqou-foundations:prop:full-twist-twists",
    "prop:even-strand-generation",
  ],
  cites: [
    "minkowski1977",
    "elias-hogancamp-full-twists",
    "arrieta-diaz2026-a5cp-hecke-seesaw",
  ],
  tracking: ["qou-mrsc"],
  tags: [
    "appendix",
    "standard-model",
    "neutrino",
    "seesaw",
    "hecke-algebra",
    "open-problem",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Primary conjecture, no instance. Named premise for clause 1 of ident:bring-a4-seesaw-pmns-weinberg-lock, on owner card 2026-12-18 18:36Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQMMbYNrmfBmhmaJjH5jACVkx, verbatim option 'Hecke H2, keep Majorana'). Tracked by bean qou-mrsc. Lean: class `MajoranaCondensateScalePremise` in `QOU/StandardModel/MajoranaCondensateScale.lean`, with the proved consequence `seesaw_under_scale_premise` and the proved limits `full_twist_eigen_plus`, `full_twist_eigen_minus`, `full_twist_pow_eigen_plus`, `full_twist_pow_eigen_minus`, `twist_eigen_majorana_no_hierarchy`, `seesaw_scale_exponent_free` (axioms ⊆ {propext, Quot.sound}, no sorry). The exponent k = 14 used in rem:bring-a4-seesaw-pmns-comparison is a fit (owner ruling 2026-12-15), not an instance of this class. Audit docs/audits/2026-12-18-sm-conditional-pmns.md §8.",
    },
  ],
});
