import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-chgn. `lean.ref` is now `QOU.Archimedean.genus_of_euler_char` (`QOU/Transcendental/MassTheory/GenusFromEulerCharacteristic.lean`). It is about a compact Riemann surface and its singular homology, over every non-zero commutative Artinian ring, and assumes only the Euler characteristic. The former target `genus_maximal_descent` took $\\chi = 2(1-g)$ and Hurwitz's inequality as hypotheses. The bound $252$ is replaced by the sharp bound $120$ (`RiemannSurfaceField.card_biholo_genus_four`)." },
    { kind: "caveat", date: "2026-11-21", body: "Lean conjunct (ii) used to return the Hurwitz hypothesis unchanged; it now derives $|\\mathrm{Aut}| \\le 252$ at $g = 4$. The phrase \"maximal genus consistent with the Hurwitz bound\" is withdrawn: the bound holds for every $g \\ge 2$ (round-trip audit pass 2, C16)." },
  ],
  label: "prop:genus-maximal-descent",
  lean: { ref: "qou:QOU.Archimedean.genus_of_euler_char",
    validation: "leanok",
  },
  title: "Genus of the one-complex-dimensional descent",
  tags: ["archimedean-universe", "genus", "riemann-roch", "euler-characteristic", "automorphism-group"],
  uses: [
    "def:archimedean-condition",
    "rem:brings-curve",
    "meqou-foundations:thm:riemann-surface-euler-characteristic",
    "prop:genus-four-large-actions",
    "prop:bring-holomorphic-differentials",
  ],
  tracking: ["qou-chgn"],
  proofs: ["prf:genus-maximal-descent"],
});
