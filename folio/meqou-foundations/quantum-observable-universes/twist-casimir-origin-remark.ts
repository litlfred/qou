import { remark } from "../../schema/builders";

export default remark({
  label: "rem:twist-casimir-origin",
  title: "Origin of the twist exponent and the spin–spin jet",
  interprets: "prop:dirac-square-varying-parameter",
  cites: ["kassel1995", "egno2015", "chari1994guide"],
  uses: ["def:quantum-universe", "prop:twist-symmetric-power", "prop:dirac-square-varying-parameter"],
  tags: ["twist", "casimir", "sl2", "cartan", "pre-transcription", "heuristic"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-12",
      body:
        "Owner request 2026-12-12 (relayed): Lean-prove the twist/Casimir/Cartan assertions and restate 'Cartan subalgebra' in braided monoidal terms. Statuses and Lean names: docs/audits/2026-12-12-twist-casimir-cartan-braided-terms.md. Not machine-validated by the pipeline (platform clone not set up in the authoring container); registered after dirac-operator-origin-remark.",
    },
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «Proved from this alone (Lean, `QOU.PreTranscription`):» | «the twist is a scalar, `twist_scalar_of_scalarSimple` (Schur is the hypothesis `ScalarSimple`, supplied by Mathlib over an algebraically closed field);» | «$\\theta_{X \\otimes Y} = cd\\, M_{X,Y}$, `twist_tensor_scalar`, and» | «$cd\\,(M_{X,Y} \\circ \\iota) = e\\,\\iota$, `mono_on_summand`;» | «with $g_{X \\otimes Y} = g_X \\otimes g_Y$, `T0CentreWeights.Twist.ratio` and `Twist.mulGrading`; the twist itself» | «(natural endomorphisms of the identity, commutative, `centre_comm`) acts on a simple object: the weight (`IsWeight`, `exists_weight`) is unique and preserves unit, sum and composition (`isWeight_id`, `IsWeight.add`, `IsWeight.comp`).» | «in any ring with the $\\mathfrak{sl}_2$ relations, `T2Sl2Casimir.casimir_commutes_e`, `_f`, `_h`.» | «gives $2\\,\\mathrm{Cas}_{\\mathfrak{su}_2} = a(a+2)$, `T2SchurWeylK.suTwo_one_row`, and» | «with $d = \\lambda_1-\\lambda_2$, `suTwo_two_rows`, so» | «= 4\\,\\mathbf{J}_1 \\cdot \\mathbf{J}_2$, `casimir_diag`;» | «$K(a+b) = K(a)+K(b)+2ab$, `T3ThetaSeries.K_add`, in agreement with `T0TwistJetOrders.sl2_defect_top`.» | «$\\theta_{2j} = q^{2j(j+1)}$, `theta_add`, `theta_even`.» | «and is carried here as the conditional class `Sl2CasimirTwist`, which has no instance. Under it the monodromy on the top summand of $V_a \\otimes V_b$ is $u^{2ab} = q^{ab}$, `top_monodromy`.» | «$c(\\lambda + \\mu) = c(\\lambda) + c(\\mu) + 2(\\lambda, \\mu)$, `casimir_add_defect`.» | «stated without division (`K_add`, `jet_add`, `jet_one`, `jet_two`, `jet_three`); order one»" },
  ],
});
