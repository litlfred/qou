import { definition } from "../../schema/builders";

export default definition({
  label: "def:mass-identity-C",
  lean: { ref: "qou:QOU.Torsion.MassIdentityC", validation: "not_checked" },
  title: "Archimedean realisation: nonabelian multiplicative integration",
  tags: ["archimedean", "mass", "multiplicative-integral", "yekutieli"],
  uses: [
    "ex:c-quantum-observable-universe",
    "def:mass-identity",
    "def:quantum-flatness",
  ],
  cites: [
    "yekutieli2015",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Reclassified from corollary to definition (owner approved, group B pass 2): the realisation of the categorical mass as a multiplicative integral is posited, not derived from def:mass-identity. The formula moved here from the former proof block prf:mass-identity-C (retired to fsh-guts); the Stokes reduction is stated conditionally on the Kapranov-Yekutieli hypotheses." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration MassIdentityC is a structure recording archimedean mass data, a CR-compatible cycle and a non-negative integrand as fields; the identification of the categorical mass with Yekutieli's nonabelian multiplicative integral is not formalised." },
    {
      kind: "status",
      date: "2026-09-06",
      body:
        "**The sibling `.lean` backed this corollary with two false " +
        "axioms.** `nonabelian_stokes` asserted " +
        "`mult_integral_norm = holonomy_norm` and " +
        "`categorical_equals_multiplicative_integral` asserted " +
        "`categorical_mass_norm = mult_integral_norm`, over an " +
        "`ArchimedeanMassData` that carries all three as independent real " +
        "fields -- its only relating field, `mass_nonneg`, constrains one " +
        "of them and says nothing about the others. Both fail at " +
        "`⟨0, 1, 0, le_refl 0⟩`, and so did `mass_is_holonomy`, the " +
        "theorem derived from them. All three are replaced by live " +
        "refutations. Yekutieli's nonabelian Stokes theorem is real and " +
        "the prose argument is the right one; what was wrong is that the " +
        "type mentions no path, no connection and no surface, so nothing " +
        "in it could ever have made the equality hold. Stating it needs " +
        "the norms DERIVED from a connection and a multiplicative " +
        "integral, which is a real formalisation and is not guessed at. " +
        "This block's `lean.ref` points at the library structure " +
        "`QOU.MassIdentityC`, not at the deleted theorem, so the ref is " +
        "unaffected.",
      see: "docs/audits/2026-09-06-q-analysis-uniqueness-axioms-are-false.md",
    },
  ],
});
