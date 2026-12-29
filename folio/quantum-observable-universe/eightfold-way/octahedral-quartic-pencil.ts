import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:octahedral-quartic-pencil",
  title: "The plane quartics with the symmetry of the cube, and no invariant pair of points",
  lean: {
    ref: "qou:QOU.EightfoldWay.OctahedralQuartics.octahedral_quartic_pencil",
  },
  cites: ["klein1884ikosaeder"],
  tags: ["eightfold", "klein-quartic", "invariant-theory"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-tnpg. lean.ref now names one theorem that states every item; no sorry, standard axioms only." },
    { kind: "status", date: "2026-12-27", body: "Issue #20709, bean qou-fnlf. Module QOU.EightfoldWay.OctahedralQuartics. Item 1: invariant_quartic, with fermat_eq and squares_eq; the converse is by inspection. Item 2: singular_pow, smooth_of_isUnit (every reduced ring), singular_neg_one, singular_neg_two, singular_two, quartic_two, quartic_neg_two; dq is the derivative by quartic_expand. Item 3: no_stable_pair, no_invariant_line. Sorry-free." },
  ],
});
