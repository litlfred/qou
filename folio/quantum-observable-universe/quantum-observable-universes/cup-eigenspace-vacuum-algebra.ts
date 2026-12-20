import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cup-eigenspace-vacuum-algebra",
  title: "The cup eigenspace is the line Rη at every rank, and the vacuum algebra is the quantum symmetric algebra",
  proofs: ["prf:cup-eigenspace-vacuum-algebra"],
  lean: {
    ref: "qou:CupEigenspace.cup_eigenspace_vacuum_algebra",
    validation: "leanok",
  },
  uses: [
    "def:quantum-observable-universe",
    "def:fundamental-object",
    "conj:fibre-rank-naturality",
    "prop:transcription-fibre-rank-two",
  ],
  tags: ["vacuum-algebra", "braiding", "eigenspace", "noetherian"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Owner 19:52Z 2026-12-18, verbatim \"prove all assertions in lean (dispatch siblings as needed)\", on the coordinator's reading \"3(b) holds exactly when the cup relation fills one eigenspace of the quadratic braiding, and that happens only when n = 2\" (owner 19:50Z: \"spectral non-degeneracy?\"). Corrected: for the snake braiding σ = a + b·e the cup eigenspace is Rη at every rank, so simplicity does not single out n = 2; the classical-count reading is item 4. Lean: MathlibExt/CupEigenspace.lean (mem_cupEigen_iff, mem_otherEigen_iff, isCompl_span_ker, smul_eta_injective, twoSidedIdeal_span_range_eq (item 3 ideals), eOp_comp_eOp, sigma_eta, sigma_of_ker, range_sigma_sub_eq_span, multiplicity_three_one_iff, choose_two_eq_one_iff, one_lt_choose_two, isNoetherianRing_of_augmentation). Audit docs/audits/2026-12-18-cup-eigenspace-vacuum-algebra.md." },
  ],
});
