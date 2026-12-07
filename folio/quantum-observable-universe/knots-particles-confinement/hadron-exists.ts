import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-08-08",
      body:
        "**Lean sibling proves a degenerate witness.** `QOU.Hadron.exists` is " +
        "`Nonempty Hadron`, discharged by two `unknot` constituents at " +
        "`θ = φ = 0`. The statement above asserts the stability condition " +
        "$\\mathfrak{E}_{\\mathrm{cross}}(\\mathfrak{H}_p) < 0$; the `Hadron` " +
        "structure carries no crossing-energy field, so that condition is " +
        "*unstatable* against the type rather than merely unproved. The repair " +
        "is to give `Hadron` the field first, then discharge existence with the " +
        "intended Borromean-plus-Hopf-gluon witness — both steps blocked on the " +
        "Hecke NF reduction infrastructure. Class A + narrative audit: " +
        "`docs/audits/2026-08-08-narrative-lean-equivalence-nonempty-kernels.md`.",
      see: "docs/audits/2026-08-08-narrative-lean-equivalence-nonempty-kernels.md",
    },
    {
      kind: "status",
      date: "2026-12-07",
      body:
        "Lean now states the stability condition: `QOU.HadronStability.hopf_witness` " +
        "computes E_cross(σ₁⁻²) = −2q⁻¹ < 0 over any ordered field with q > 0, and " +
        "`crossingEnergy_neg_of_all_negative` gives E_cross < 0 for every nonempty word " +
        "with only negative crossings. `QOU.Hadron.exists` (the degenerate Nonempty witness) is kept.",
    },
  ],
  label: "prop:hadron-exists",
  uses: ["def:hadron", "def:crossing-energy"],
  title: "Existence of hadrons",
  lean: { ref: "qou:QOU.HadronStability.hopf_witness",
    validation: "not_checked",
  },
  proofs: ["prf:hadron-exists"],
  tags: ["existence", "hadron"],
});
