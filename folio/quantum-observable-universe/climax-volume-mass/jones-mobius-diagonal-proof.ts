import { proof } from "../../schema/builders";

export default proof({
  label: "prf:jones-mobius-diagonal",
  title: "Proof of Jones polynomial as the diagonal of the categorical Möbius kernel",
  uses: ["lem:jones-mobius-diagonal"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-07", body: "The proof takes C(rho) = tr_M(rho(beta_K)) as a hypothesis and derives the rest by rearrangement, matching Lean `markov_eq_mobius_contact` (fields `contact_is_markov`, `renormalization`; sorry-free). The hypothesis forces q^{-2e}[2]_q^{n-1}(T_reg - E_cat) to be isotopy invariant; the raw difference T_reg - E_cat is the unnormalised trace and changes under stabilisation." },
  ],
});
