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
      body: "Follow-on of bean qou-mf2v. Lean: QCalculus/PolynomialKernelMonomial.lean, over any integral domain with q non-zero and not a root of unity. const_rel_monomial is the statement for a constant-coefficient relation, rational_solution_monomial the one for a rational power series. It applies to conj:binding-manybody-eq-jet-filtration, whose anchors are non-zero at n = 2 and n = 4. The degree comparison is item 1 of prop:q-difference-rational-obstruction-and-hypertranscendence with A = 1; the new step is that a constant kernel leaves one term. Literature: elementary, no source needed.",
    },
  ],
});
