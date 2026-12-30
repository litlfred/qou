import { proof } from "../../schema/builders";

// Was prf:hook-weight-derivation-sketch. The block it argued for is now the conjecture
// conj:hook-weight-derivation (owner, #8526, 2026-11-21; bean qou-tm3c), so the
// argument is recorded as an interpretive sketch, not a proof (AGENTS.md §3b).
export default proof({
  label: "prf:hook-weight-derivation-sketch",
  renamedFrom: ["rem:hook-weight-derivation-sketch"],
  sketch: true,
  of: "conj:hook-weight-derivation",
  title: "Hook-weight conjecture",
  uses: ["conj:hook-weight-derivation"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Stays a sketch (bean qou-skf0, third pass). In Lean the value of beta_4 is a definition, so there is nothing to prove about it. That beta_4 is the coefficient of Phi_4 in a mass formula rests on conj:shell-transition-knot, and the factor 1/2 is a convention. A proof would need the mass formula first." },
    { kind: "note", date: "2026-12-23", body: "Bean qsb4: [2,2] is not a hook partition; the trace with weights w_λ is not the Markov trace at z = q^3/(q^2+1); the factor 1/2 is a convention. The character of [2,2] on a generator was given as [2]_q − 2; it is q − q^{-1}, so the reason given for the negative sign does not hold. The fit to measured masses is removed from the argument. Former text: \"Evaluated at the auxiliary loop parameter z_aux = 1/(q^{1/2}+q^{-1/2}) across Z = 1–20, adding this fourth channel shifts the mean mass-formula error from 0.074% to 0.072% (per-atom shifts: Be 0.192% → 0.108%, C 0.081% → 0.002%; at the canonical Markov parameter z = q^3/(q^2+1), the three-invariant baseline mean error across Z = 1–20 is 0.183%, see Comparison with semi-empirical mass formula).\"" },
    { kind: "status", date: "2026-12-18", body: "Sketch, not a proof (bean qou-skf0 triage, 2026-12-18). It relies on `conj:shell-transition-knot`; in addition the beta_4 scale is not derived." },
  ],
});
