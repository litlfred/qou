import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-braid-generators-generate",
  title: "The braid generators generate the Iwahori–Hecke algebra",
  uses: ["meqou-foundations:def:hecke-normal-form"],
  proofs: ["prf:hecke-braid-generators-generate"],
  lean: { ref: "qou:QOU.HeckeBraidSurjection.adjoin_σ_eq_top" },
  tags: ["hecke-algebra", "braid-group", "generators"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Split out of conj:hecke-anyonic-aether. Owner card tap 20:20:57Z 2026-12-15, verbatim option \"Do both\". Lean: `QOU.HeckeBraidSurjection.adjoin_σ_eq_top`; the factored quadratic is `QOU.SchurWeyl.Hecke.σ_quadratic_factored`; the inverses are `QOU.SchurWeyl.Hecke.σUnit`." },
  ],
});
