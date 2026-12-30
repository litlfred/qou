import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-tritangent-planes",
  title: "The tritangent planes of Bring's curve",
  lean: { ref: "qou:BringTritangentPlanes.tritangent_every_item" },
  uses: ["rem:brings-curve", "prop:bring-theta-characteristic-orbits", "prop:bring-weierstrass-point-orbits"],
  cites: ["braden-disney-hogg-2022"],
  tags: ["brings-surface", "algebraic-curve", "tritangent-planes", "theta-characteristics", "symmetric-group"],
  proofs: ["prf:bring-tritangent-planes"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: BringTritangentPlanes.tritangent_every_item (QOU/MathlibExt/RiemannHurwitz/BringTritangentComplete.lean); before, it named tritangents_eq only. Axioms propext, Classical.choice, Quot.sound at most. Issue #21321." },
    {
      kind: "status",
      date: "2026-12-27",
      body: "(Superseded 2026-12-28.) Bean `qou-tpc0`. Lean, sorry-free. (i) and (ii) are `tritangents_eq` and `tritangent_complete`; the orbit sizes and the Weierstrass points among the points of contact are `BringTritangentPlanes.tritangent_planes` in `MathlibExt/BringTritangentOrbits.lean`. (iii) is `RiemannRoch.IsBring.section_of_touches` and `RiemannRoch.IsBring.tritangent_theta` and (iv) is `RiemannRoch.IsBring.mem_tritangents`. The new declarations are in `QOU/MathlibExt/RiemannHurwitz/BringTritangentComplete.lean`.",
    },
  ],
});
