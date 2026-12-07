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
  ],
  cites: ["jerison-lee1987", "lee1986"],
  proofs: ["prf:gravity-trace-equation-dim3"],
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "Status unchanged. Removed `rem:gravitational-coupling-routes` from uses: the remark is cited in the Reading paragraph after the statement; the trace equation holds for every coupling kappa (Lean `critical_iff`), and the remark carries `conj:gravitational-coupling-fefferman` into the cone (owner: propagation runs both ways)." },
    { kind: "status", date: "2026-12-01", body: "Status unchanged. Removed `conj:gravitational-coupling-fefferman` from uses: the trace equation holds for every coupling kappa; the conjecture is cited as the question the proposition does not settle." },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "Lean (`gravity-trace-equation-dim3.lean`) proves the algebraic core: the scaling of the gauge and weight densities, the first variation of the pointwise integrand, the pointwise and integrated critical-point equivalences. The Jerison–Lee transformation law, integration by parts on $M$, and the fundamental lemma of the calculus of variations are cited, not formalised.",
    },
  ],
  tags: ["gravity", "fefferman-metric", "cr-yamabe", "webster-curvature", "trace-equation"],
});
