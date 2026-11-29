import { proposition } from "../../schema/builders";

/**
 * Route C of rem:gravitational-coupling-routes in contact dimension 3
 * (owner choice 2026-11-29, issue #10362): the pseudo-conformal
 * Euler–Lagrange equation of κ⁻¹E_W + S_q^(3) is the trace equation
 * R_θ = κ |f_θ|³.
 */
export default proposition({
  label: "prop:gravity-trace-equation-dim3",
  title: "Trace field equation in contact dimension $3$",
  lean: {
    ref: "qou:QOU.GravitySpacetime.TraceEquationDim3.critical_iff",
  },
  uses: [
    "def:q-yang-mills-levi",
    "rem:gravitational-coupling-routes",
    "conj:gravitational-coupling-fefferman",
  ],
  cites: ["jerison-lee1987", "lee1986"],
  proofs: ["prf:gravity-trace-equation-dim3"],
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "Lean (`gravity-trace-equation-dim3.lean`) proves the algebraic core: the scaling of the gauge and weight densities, the first variation of the pointwise integrand, the pointwise and integrated critical-point equivalences. The Jerison–Lee transformation law, integration by parts on $M$, and the fundamental lemma of the calculus of variations are cited, not formalised.",
    },
  ],
  tags: ["gravity", "fefferman-metric", "cr-yamabe", "webster-curvature", "trace-equation"],
});
