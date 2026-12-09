import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:reeb-turing-completeness-classical",
  title:
    "Classical Turing-completeness of steady Euler / Reeb flows (Cardona–Miranda–Peralta-Salas–Presas)",
  lean: {
    ref: "qou:QOU.Information.ReebTuringClassical",
    validation: "not_checked",
  },
  uses: [],
  cites: ["cardona2021", "cardona2023"],
  provedIn: {
    cite: "cardona2021",
    locator:
      "main theorem (Turing-complete Reeb flow on a closed contact 3-manifold with undecidable trajectory reachability); Riemannian 3-sphere steady-Euler realization in cardona2023",
  },
  tags: [
    "reeb-flow",
    "euler-flow",
    "turing-completeness",
    "contact-geometry",
    "undecidability",
    "information-theory",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Lean ref repointed from the drifted name QOU.InformationTheory.ReebTuringClassical to QOU.Information.ReebTuringClassical. That theorem proves only the computational step, that the halting predicate on program codes is not a computable predicate (Mathlib ComputablePred.halting_problem). The flow-theoretic content, the Etnyre–Ghrist correspondence and the Turing-complete Reeb flow, is a cited published theorem [cardona2021, cardona2023] and is not formalised." },
    {
      kind: "note",
      date: "2026-07-25",
      body:
        "Split out of rem:reeb-turing-completeness so the proved q=1 result is a proposition, distinct from the conjectural q-deformed lift (conj:quantum-computational-universality). Lean carrier is an external-theorem sorry (-- Ref: cardona2021); not re-formalised.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): The quantum observable universe lifts it to arbitrary substrate parameter $q$ ([quantum computational universality](#conj:quantum-computational-universality)), where the universality of the $q$-deformed Reeb flow becomes **conjectural**; only the $q = 1$ limit stated here is established." },
  ],
});
