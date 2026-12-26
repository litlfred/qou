import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:writhe-zero-of-mirror-conjugate",
  title: "A braid conjugate to its mirror image has writhe zero",
  lean: { ref: "qou:QOU.Molecular.H2BondMirror.writhe_eq_zero_of_conj_mirror",
    validation: "not_checked",
  },
  uses: ["def:braid-group"],
  cites: ["artin1925", "kassel2008"],
  proofs: ["prf:writhe-zero-of-mirror-conjugate"],
  tags: ["braid-group", "writhe", "mirror", "conjugacy-invariant", "achirality"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QOU.Observations Lean module with no block (bean qou-qzlg, epic qou-qm2d). Module: lean/QOU/Observations/H2BondMirror.lean (namespace QOU.Molecular.H2BondMirror), no sorry and no axiom. The mirror homomorphism is mirror (from mirror_relators, which uses braid_rel and far_comm) with mirror_σ; part 1 is exponentSum_mirror; part 2 is writhe_eq_zero_of_conj_mirror (named by lean.ref); part 3 is sq_not_conj_mirror, and the conjugacy of V_i^3 with its mirror is mirror_vPow_three_conj from the group lemma conj_core. The writhe is QOU.MathlibExt.Braid.exponentSum (lean/HeckeTemperleyLieb/BraidGroup.lean), valued in Multiplicative ℤ, so the Lean conclusion exponentSum n b = 1 is writhe 0. BraidGroup n has generators indexed by Fin n and acts on n + 1 strands. The H₂-bond reading in the module docstring is interpretive and is left out of the statement." },
  ],
});
