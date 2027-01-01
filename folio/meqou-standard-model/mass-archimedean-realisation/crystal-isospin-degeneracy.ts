import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:crystal-isospin-degeneracy",
  renamedFrom: ["conj:crystal-isospin-degeneracy", "prop:crystal-isospin-degeneracy"],
  title:
    "Isospin mirror as the sign twist: $\\sigma_i \\mapsto -\\sigma_i^{-1}$ exchanges $\\lambda$ and $\\lambda'$",
  lean: {
    ref: "qou:QOU.BraidKnot.CentralIdempotentInvolution.hashMap_centralIdem",
  },
  proofs: ["prf:crystal-isospin-degeneracy"],
  uses: ["meqou-geometry-and-mass:thm:explicit-central-idempotent-cross-checks"],
  tags: ["isospin", "sign-twist", "conjugate-partition", "wedderburn", "tritium", "helium-3"],
  cites: ["kashiwara1991"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-15",
      body: "Restated and proved (issue #14953, PR #14954). Owner card tap 17:42:56Z 2026-12-15, verbatim option \"Restate as sign twist\" on \"Restate crystal isospin degeneracy as the sign twist that swaps λ and λ′?\" (thread \"Pull back the SM and eightfold-way conjectures\"). The former statement (S_crystal invariant under any partial letter inversion) held only because the crystal model sets σ and σ⁻¹ equal at q = 0; it and its sketch are in fsh-guts at retired-blocks/mass-theory/. Lean: `QOU.BraidKnot.CentralIdempotentInvolution.hashMap_centralIdem` (the sign twist is a K-algebra endomorphism, `hashMap`, and sends e_λ to e_λ′ for every λ). The old crystal-model carrier `crystal-isospin-degeneracy.lean` stays for its probe users.",
    },
  ],
});
