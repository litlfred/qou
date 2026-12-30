import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:binding-series-one-body-order",
  title: "Finite-rank periods with a polynomial $q$-difference kernel have at most one non-zero term",
  uses: [],
  lean: { ref: "qou:QCalculus.PolynomialKernel.binding_series_every_item" },
  tags: ["binding", "many-body", "q-difference", "recurrence", "jet-order-filtration"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QCalculus.PolynomialKernel.binding_series_every_item (QCalculus/BindingSeriesEveryItem.lean); before, it named periods_monomial only. New in Lean: the form G = c x^k with R = q^k, and the two examples that show that each condition alone allows many series. Axioms propext, Classical.choice, Quot.sound at most. Issue #21388." },
    {
      kind: "note",
      date: "2026-12-27",
      body: "(Superseded 2026-12-28.) Follow-on of bean qou-mf2v. Lean: QCalculus/PolynomialKernelMonomial.lean, over any integral domain with q non-zero and not a root of unity. const_rel_monomial is the statement for a constant-coefficient relation, rational_solution_monomial the one for a rational power series. It applies to conj:binding-manybody-eq-jet-filtration, whose anchors are non-zero at n = 2 and n = 4. The degree comparison is item 1 of prop:q-difference-rational-obstruction-and-hypertranscendence with A = 1; the new step is that a constant kernel leaves one term. Literature: elementary, no source needed.",
    },
  ],
});
