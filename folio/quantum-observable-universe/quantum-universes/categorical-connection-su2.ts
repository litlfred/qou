import { example } from "../../schema/builders";

export default example({
  interprets: "def:categorical-connection",
  label: "ex:categorical-connection-su2",
  lean: { ref: "qou:QOU.BraidKnot.SL2Flat.connection_every_item" },
  title: "Categorical connection as Maurer--Cartan form on $\\mathrm{SU}(2)$",
  tags: ["su2", "connection", "maurer-cartan"],
  uses: ["ex:quantum-universe-su2", "def:categorical-connection"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Bean qou-elxx. Lean: QOU/Transcendental/BraidKnotOctonion/FlatConnectionSU2.lean for differentiable paths; BraidKnotOctonion/SL2FlatConnection.lean over every commutative ring. The page now gives the reason for the trivial monodromy: g^{-1} is a parallel frame on the whole group (for a general flat connection simple connectedness is needed, connectedness is not enough)." },
  ],
});
