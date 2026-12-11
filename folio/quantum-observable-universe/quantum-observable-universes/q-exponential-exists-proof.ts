import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-exponential-exists",
  title: "Proof of existence of the $q$-exponential grouplike",
  uses: ["prop:q-exponential-exists"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean theorem `q_exponential_exists` proves the three items in this form, as four conjuncts (item 1 split into the flow equation and the counit), with `coef_mul_fac` for the relation $a_n[n]_q! = 1$ and `qbinom_mul_fac` with `qint_add` for the factorial identity; it takes $q$ and $q^{-1}$ as two elements of $R$ and never uses their product, so the argument holds for any pair." },
  ],
});
