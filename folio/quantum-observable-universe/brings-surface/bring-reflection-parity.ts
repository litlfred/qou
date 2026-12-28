import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-reflection-parity",
  title: "Reflection parity of the harmonics of Bring's surface",
  lean: { ref: "qou:QOU.BraidKnotOctonion.BringReflection.bring_reflection_parity_every_item" },
  uses: ["prop:bring-harmonic-types", "lem:bring-map-euler-characteristic", "prop:bring-weierstrass-point-orbits"],
  cites: ["edge1978", "riera-rodriguez-1992", "beardon1983"],
  tags: ["brings-surface", "harmonics", "representation-theory", "maass", "reflection", "combinatorial-map"],
  proofs: ["prf:bring-reflection-parity"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.BraidKnotOctonion.BringReflection.bring_reflection_parity_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21277." },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Fill-lean wave (bean qou-aguv, partial): the automorphism group of the Bring map is proved to be S5 x <c> (`map_automorphisms` in QOU/BringsSurface/BringMapAutomorphisms.lean: every dart permutation commuting with sigma and alpha is a left multiplication, every orientation-reversing one is x -> g x T), and it is the first conjunct of `reflection_parity_statement`. Still cited (riera-rodriguez-1992): that the conformal automorphisms of Bring's curve are exactly the orientation-preserving map automorphisms, i.e. Aut(curve) = S5.",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Result-completeness drain (owner standing rule 2026-12-11, rule 2): the hidden input is stated. The full isometry group $S_5 \\times \\langle c\\rangle$ rests on the conformal automorphism group being $S_5$, now cited to Riera–Rodríguez 1992 (who cite González–Rodríguez); the step from there is index-two. Complex conjugation is no longer asserted to equal $c$. lean.ref now names the bundle `reflection_parity_statement` (`QOU/BringsSurface/BringReflectionParityStatement.lean`), which covers items 1–4 (item 4 through `parity_types_from_quotient_spectra`); the old ref covered only the $H^1$ sentence. Formalising the cited input (conformal automorphism group $S_5$) is bean `qou-aguv`.",
    },
    {
      kind: "status",
      date: "2026-11-28",
      body:
        "Bean `qou-u81q`, the recommended next step after `prop:bring-harmonic-types`. Lean, sorry-free, axioms `propext`, `Classical.choice`, `Quot.sound` only: `QOU/BringsSurface/BringReflectionParity.lean`; the Laplace reading (`parity_types_from_quotient_spectra`) is in `QOU/Transcendental/BringsSurface/BringMaassTypes.lean`. Cell counts are computed over all 120 darts by `decide`. No eigenvalue is computed or used.",
    },
  ],
});
