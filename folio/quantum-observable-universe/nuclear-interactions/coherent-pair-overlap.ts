import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:coherent-pair-overlap",
  title: "Adding a pair to a shell of $\\Omega$ pair orbitals: the squared overlap is $k(\\Omega - k + 1)$",
  lean: { ref: "qou:QOU.Nuclear.AlphaSeniorityPreformation.coherent_pair_overlap_sq_commRing" },
  proofs: ["prf:coherent-pair-overlap"],
  uses: ["lem:quasi-spin-seniority-energy", "prop:seniority-alpha-preformation-and-qalpha-split"],
  cites: ["racah1943", "kerman1961"],
  tags: ["alpha-decay", "preformation", "seniority", "pairing"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, alpha cluster). Lean, sorry-free: `AlphaSeniorityPreformation.fockInner_symPairVec_self`, `pairCreate_symPairVec`, `coherent_pair_overlap_sq_commRing` (a), `omega_mul_orbitalCreate_eq_pairCreate` (b); normalised forms `coherent_pair_overlap_sq_field`, `single_orbital_overlap_sq_field`." },
  ],
});
