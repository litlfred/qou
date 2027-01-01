import { proof } from "../../schema/builders";

export default proof({
  label: "prf:faddeev-kashaev-pentagon-quantum-plane",
  of: "prop:faddeev-kashaev-pentagon-quantum-plane",
  title: "Proof of the Faddeev–Kashaev pentagon in the corpus normalisation",
  uses: ["prop:faddeev-kashaev-pentagon-quantum-plane"],
  cites: ["kirillov1995"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"The Lean proof follows the same three steps. `gradeScale_qmul` shows that the rescaling respects the normal-ordered product. `gradeScale_eSeries` carries it through powers and through $e_p$. `pentagon_rescaled` applies it to `kirillov_theorem_I`, and the corpus form is the instance $c = p$. Everything is over a commutative ring, with Kirillov's invertibility hypothesis and no other input. $\\square$\"" },
  ],
  citedSteps: [{ cite: "kirillov1995", locator: "§2.5, Thm. I" }],
});
