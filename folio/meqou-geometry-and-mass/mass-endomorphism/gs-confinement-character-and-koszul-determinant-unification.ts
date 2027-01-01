import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:gs-confinement-character-and-koszul-determinant-unification",
  title:
    "Koszul--Skein shift identities, Borromean $(2, 1)$ character factorization, ordered-ring determinant bound equivalence, and multi-threshold regime separation",
  lean: {
    ref: "qou:QOU.GrobnerShirshov.GSConfinementKoszulUnification.gs_confinement_character_and_koszul_determinant_package",
  },
  uses: [
    "prop:borromean-markov-trace-closed-form",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: ["jones1987", "hoefsmit1974", "murasugi1996", "polishchuk-positselski2005"],
  proofs: ["prf:gs-confinement-character-and-koszul-determinant-unification"],
  tags: [
    "koszul-duality",
    "grobner-shirshov",
    "borromean-character",
    "wedderburn-block",
    "ordered-ring",
    "quantum-integers",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Machine-checked over any strictly linearly ordered commutative ring `R` (`0 sorry`, standard Lean axioms `[propext, Classical.choice, Quot.sound]`, zero `[Field]` or `Matrix` binders) in `QOU/GrobnerShirshov/GSConfinementKoszulUnification.lean` (`gs_confinement_character_and_koszul_determinant_package`). Kept strictly particle-free in Volume IB (`mass-endomorphism`); 85-dps numerical evaluation across the four-level physical confinement ladder lives in Volume III (`rem:gs-confinement-character-and-koszul-determinant-comparison`).",
    },
  ],
});
