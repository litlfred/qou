import { proof } from "../../schema/builders";

export default proof({
  label: "prf:habiro-tail-archimedean-action",
  of: "prop:habiro-tail-archimedean-action",
  title: "Proof of the archimedean Habiro-tail action of $4_1$",
  uses: ["prop:habiro-tail-archimedean-action"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from reader prose during Tranche 12 voice drain (qou-6dtd): In Lean the factor identity $(1-e^{jt})(1-e^{-jt}) = -4\\sinh^2(jt/2)$ is proved with no hypotheses, by writing both sides in $e^{\\pm jt/2}$ and using $e^{jt/2}e^{-jt/2} = 1$. The three functional equations are fields of one class, proved in the instance `classicalDilog`, each stated only where it holds for the real dilogarithm (reflection for $0 < x < 1$, duplication for $-1 < x < 1$, Landen for $x > -1$; $\\psi \\in (0, 1)$ lies in all three ranges). The action $A_0$ is defined as $-4$ times Mathlib's interval integral of $s \\mapsto \\ln(2\\sinh s)$ over $[0, \\ln\\varphi]$, and its closed form $\\tfrac12\\ln^2\\varphi + \\tfrac12\\bigl(\\mathrm{Li}_2(\\varphi^{-2}) - \\pi^2/6\\bigr)$, the primitive step above, is a field of a second class, proved in the instance `logSinhIntegral` (2026-12-22). From these the golden-ratio value and $A_0 = \\pi^2/5$ are derived by the elimination above. The location of the minimal term and the Riemann-sum estimate explain why $A_0$ is the optimal-truncation action; they are given here and are not part of the formal statement. $\\square$" },
  ],
});
