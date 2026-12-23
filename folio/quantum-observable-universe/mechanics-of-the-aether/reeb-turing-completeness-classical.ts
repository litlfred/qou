import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:reeb-turing-completeness-classical",
  title:
    "Classical Turing-completeness of steady Euler / Reeb flows (Cardona–Miranda–Peralta-Salas–Presas)",
  lean: {
    ref: "qou:QOU.InformationTheory.turing_complete_flow",
    validation: "leanok",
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
  tracking: ["qou-oudp"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Lean (bean qou-oudp): QOU.InformationTheory.turing_complete_flow proves a real flow without rest points on a compact metrizable space, with a closed cross-section whose first-return map simulates a universal Turing machine and whose reachability problem is not computable; every finite machine is simulated the same way (reaches_haltRegion_iff). QOU.InformationTheory.IsRotationalBeltrami.reeb and .wedge_eq prove the Beltrami-to-Reeb direction of the Etnyre-Ghrist dictionary as algebra. Still cited, not formalised: the realisation of the return map by a Reeb flow on a closed contact 3-manifold (cardona2021, Theorems 4.1, 6.2 and 7.1), and the converse direction of the dictionary (Theorem 3.2). Mathlib has no contact forms and no area-preserving extension theorem. The lean.ref moves here from QOU.Information.ReebTuringClassical, which only restates the halting problem." },
    { kind: "note", date: "2026-12-22", body: "Statement corrected: the earlier text gave the Reeb correspondence for every non-vanishing steady Euler field and through a conformal change of metric. cardona2021, Theorem 3.2, has it for non-vanishing rotational Beltrami fields, and through a reparametrisation." },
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
