import { proof } from "../../schema/builders";

export default proof({
  label: "prf:jones-mobius-diagonal",
  title: "Proof of Jones polynomial as the diagonal of the categorical Möbius kernel",
  uses: ["lem:jones-mobius-diagonal"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "The proof takes C(rho) = tr_M(rho(beta_K)) and E_cat = T_reg - C as explicit hypotheses (Lean `jones_eq_mobius_contact`, no context class) and composes the rearrangement `markov_eq_mobius_contact` with `jones_markov_trace_commRing` (uniqueness of the Markov trace family; V = [2]^{n-1} q^{-2w} tr_M on closed braids when q - q^{-1} is not a zero divisor). The hypothesis forces q^{-2e}[2]_q^{n-1}(T_reg - E_cat) to be isotopy invariant; the raw difference T_reg - E_cat is the unnormalised trace and changes under stabilisation." },
  ],
});
