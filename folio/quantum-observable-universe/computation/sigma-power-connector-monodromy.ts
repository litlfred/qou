import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sigma-power-connector-monodromy",
  title: "The words $\\sigma_0^n\\sigma_1^{-1}$ against the half twist: one conjugator, their images, and their layerings",
  lean: { ref: "qou:QOU.Observations.TauConnectorMonodromy.connector_conj" },
  uses: ["rem:vol41-from-connector"],
  tags: ["braid-group", "punctured-torus-bundle", "ring-first"],
  proofs: ["prf:sigma-power-connector-monodromy"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-29",
      body: "Moved to Volume I from the general items of `prop:lepton-connector-monodromy` (items 1, 2, 6, 7 and the layering of item 5), so that Volume II applies it to the lepton words in one line (owner plan DR-3662, issue #21446, step 5). Lean: `QOU/Observations/TauConnectorMonodromy.lean` — `connector_conj`, `rho_pow_mul_inv`, `lep_succ`, `lep_connector_conj`, `rho_lep_connector`, `layer_gen_length`, `layer_tau_monodromy`, `layer_gen5_monodromy`, `layer_gen7_monodromy`, `layer_tau_allEdgesAssigned`, `layer_tau_facesMatch`, `layer_gen5_checks`. No Lean change; the file keeps its Volume II name until the Lean 4.35 port lands.",
    },
  ],
});
