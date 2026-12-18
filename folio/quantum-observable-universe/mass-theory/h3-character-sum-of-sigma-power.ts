import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:h3-character-sum-of-sigma-power",
  title: "The $H_3$ characters of $\\sigma_1^n$ and their Plancherel-weighted sum",
  uses: ["def:hecke-normal-form"],
  proofs: ["prf:h3-character-sum-of-sigma-power"],
  lean: { ref: "qou:QOU.BraidKnot.LeptonBringSurfaceH3.h3_character_sum_of_sigma_power" },
  cites: ["hoefsmit1974", "wenzl1988"],
  tags: ["hecke-algebra", "h3", "wedderburn", "seminormal-form", "characters", "plancherel"],
  authorNotes: [
    { kind: "status", date: "2026-12-16", body: "The algebra of ident:lepton-bring-surface-h3-3channel, split out as a proposition (owner card tap 2026-12-16T11:03Z, \"Yes, one draft math PR\" on \"Start the math PR that splits the 3 mixed identification blocks?\", thread \"Add an Identification block kind\"). Lean: mass-theory/lepton-bring-surface-h3-3channel.lean (`hecke_ab_correct`, `q_root`, `neg_qinv_root`, `chi_sym_pow`, `chi_alt_pow`, `chi_std_pow`, bundled as `h3_character_sum_of_sigma_power` for arbitrary weights), over any commutative ring with q and [3]_q! units. That σ₁ acts on Young's seminormal basis by q and −q⁻¹ is cited (Hoefsmit), not formalised." },
  ],
});
