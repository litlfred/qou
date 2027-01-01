import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ccg-crossed-module-structure",
  title: "Proof of the crossed-module structure",
  uses: ["lem:ccg-crossed-module-structure"],
  cites: ["yekutieli2014-descent"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean declaration `QOU.LiftingDescent.scalar_crossed_module` formalises this computation for the units of any algebra $A$ over a commutative ring $S$, with $\\partial(a) = a \\cdot \\mathbf{1}$: the image of $\\partial$ is central, and axioms (i) and (ii) hold for the trivial action." },
  ],
});
