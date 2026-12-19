import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:knot-operator-energy-exists",
  title: "Existence of the knot operator energy",
  lean: { ref: "qou:QOU.BraidKnot.knotOperatorEnergy_exists",
    validation: "not_checked",
  },
  uses: ["def:knot-operator-energy"],
  tags: ["existence", "knot-operator", "shadow-price", "lp-dual"],
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "The Lean declaration `knotOperatorEnergy_exists` (with `knotShadowPrice_exists`) proves the statement ring-first with no fraction: over a commutative ring, from $[k]_q!$ a unit, the hook-length relation $d_\\lambda P = t\\,[k]_q!$ with $t = q^{c_\\lambda}$ a unit and $[k]_q!\\,w_\\lambda = d_\\lambda^2$, it shows $d_\\lambda$ is a unit, that exactly one $u$ satisfies $[k]_q!\\,u = d_\\lambda - 1$, that this $u$ satisfies $[k]_q!\\,d_\\lambda u = [k]_q!\\,w_\\lambda - d_\\lambda$, and that the energy $|u|$ is one element of the image of the absolute value. The quantum hook-length formula itself enters as the hypothesis relation. The older record `KnotOperatorEnergy.exists` stays in the file and is no longer the linked declaration." },
  ],
});
