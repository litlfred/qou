import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:binding-series-one-body-order",
  title: "Finite-rank periods with a polynomial $q$-difference kernel have at most one non-zero term",
  uses: [],
  lean: { ref: "qou:QCalculus.PolynomialKernel.periods_monomial" },
  tags: ["binding", "many-body", "q-difference", "recurrence", "jet-order-filtration"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-27",
      body: "Follow-on of bean qou-mf2v. Lean: QCalculus/PolynomialKernelMonomial.lean, over any field with q non-zero and not a root of unity. const_rel_monomial is the statement for a constant-coefficient relation, rational_solution_monomial the one for a rational power series. It applies to conj:binding-manybody-eq-jet-filtration, whose anchors are non-zero at n = 2 and n = 4. Literature: the argument compares the poles of G(x) and G(qx), a standard step for rational solutions of q-difference equations; the proof is self-contained.",
    },
  ],
});
