import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:anick-koszul-homological-and-cubic-braid-unification",
  title:
    "Anick--Koszul quadratic diagonal collapse, non-Koszul nil-Coxeter and $q$-Serre obstructions, and cubic-braid spectral quantization",
  lean: {
    ref: "qou:QOU.GrobnerShirshov.AnickKoszulUnification.anick_koszul_homological_and_cubic_braid_package",
  },
  uses: [
    "prop:gb-spectral-sequence",
    "meqou-foundations:def:hecke-normal-form",
    "meqou-foundations:def:aether-parameter",
    "meqou-foundations:def:brings-surface",
  ],
  cites: [
    "bergman1978",
    "shirshov1962",
    "bokut2001",
    "polishchuk-positselski2005",
    "weibel1994",
    "geckpfeiffer2000",
  ],
  proofs: ["prf:anick-koszul-homological-and-cubic-braid-unification"],
  tags: [
    "grobner-shirshov",
    "koszul-duality",
    "anick-resolution",
    "nil-coxeter",
    "temperley-lieb",
    "jucys-murphy",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Machine-checked over any commutative ring `R` and associative ring `A` (`0 sorry`, standard Lean axioms `[propext, Classical.choice, Quot.sound]`, zero `[Field]` or `Matrix` binders) in `QOU/GrobnerShirshov/AnickKoszulUnification.lean` (`anick_koszul_homological_and_cubic_braid_package`, alongside `nc3_anick_d_sq_zero`, `nc3_anick_contracting_homotopy`, and `q3_koszul_d_sq_zero`). Kept strictly particle-free in Volume IB (`mass-endomorphism`); witness-backed bidegree tables and physical sector readings live in Volume III (`rem:anick-koszul-homological-and-cubic-braid-comparison`).",
    },
  ],
});
