import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:cohomologous",
  title: "Conjecture 2.2.5",
  lean: { ref: "leitner2005:Leitner2005.Thesis.prop_2_2_5", validation: "stub" },
  authorNotes: [
    { kind: "status", date: "2026-11-28", body: "Lean: statement formalized, proof pending. `prop_2_2_5` in `Leitner2005/Thesis/Pending.lean` (compiled 2026-11-28 with `lean` 4.24.0; the proof is `sorry`, so `#print axioms` shows `sorryAx`, and nothing here is claimed proved) states: for an alternating bracket and $2$ invertible in $k$, $\\tfrac12\\{\\ ,\\ \\}$ lifts to a deformation of order $n$ of $S\\mathfrak{g}$ iff $\\pi_<$ does. Tracking bean: qou-1fyi. Demoted from a proposition to a conjecture on the owner's 2026-12-12 ruling, until the Lean proof is written. The intended proof transports along $f = \\mathrm{id} - \\lambda\\varphi$ with $\\varphi$ from `lem_2_2_4` (erratum E2.9)." },
  ],
  tags: ["integration", "kks-bracket"],
  uses: ["lem:skewed-cohomologous", "def:deformation"],
  cites: ["leitner2005"],
});
