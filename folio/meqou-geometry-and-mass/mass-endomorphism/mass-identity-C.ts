import { remark } from "../../schema/builders";

export default remark({
  label: "rem:mass-identity-C",
  renamedFrom: ["def:mass-identity-C"],
  interprets: "prop:mass-identity-kz-every-coupling",
  lean: { ref: "qou:QOU.Torsion.MassIdentityC", validation: "not_checked" },
  title: "Archimedean realisation: traced multiplicative integral of the KZ connection",
  tags: ["archimedean", "mass", "multiplicative-integral", "kz-connection"],
  uses: [
    "def:mass-identity",
    "def:kz-connection-sl2",
    "prop:mass-identity-kz-every-coupling",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Reworded to the traced loop integral of the KZ connection (owner cards 2026-12-31, \"A Draft the replacement (Recommended)\" and \"A Approve (Recommended)\"). The equality with def:mass-identity is prop:mass-identity-kz-every-coupling, Lean QOU.Mass.BridgeAMultiplicativeIntegral.exists_tendsto_massClass_all (via tendsto_massClass_all, which holds for every signed word), with hypotheses V = C^2, q = e^{2 pi i kappa}, (1 + q^2) wi = 1, w 0 = 1, w 1 = q^2; its limit is the framing-corrected trace, and the division by [2]^c is not in the Lean. The surface integral of (nabla_A q, L wedge F+) is not recovered by this realisation. Made a remark interpreting the proposition and moved after it (owner card 2026-12-31, \"A Remark (Recommended)\"). The coupling shift is written nu, so that c is only the number of components, as in def:mass-identity.",
    },
    {
      kind: "caveat",
      date: "2026-12-31",
      body: "The sibling Lean file mass-identity-C.lean (structure ArchimedeanMassData and the refutations not_nonabelian_stokes, not_categorical_equals_multiplicative_integral, not_mass_is_holonomy) records the surface-integral reading and does not formalise this block. The proved content of this block is the Lean declaration named in the status note.",
      see: "docs/audits/2026-09-06-q-analysis-uniqueness-axioms-are-false.md",
    },
  ],
});
