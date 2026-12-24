import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:reeb-turing-completeness-classical",
  title: "Reeb flows on the 3-sphere are Turing complete",
  lean: {
    ref: "qou:QOU.InformationTheory.reeb_turing_completeness",
    validation: "leanok",
  },
  uses: [],
  cites: ["cardona2021"],
  tags: [
    "reeb-flow",
    "euler-flow",
    "turing-completeness",
    "contact-geometry",
    "undecidability",
    "information-theory",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Every item is now proved in Lean, in full (bean qou-reeb): QOU.InformationTheory.reeb_turing_completeness states the four items together. Items 1 and 2 are ManifoldForms.ManifoldForm.IsRotationalBeltrami.reeb_eq and exists_beltrami_of_contact, on any smooth 3-manifold without boundary (item 2: sigma-compact, Hausdorff). Item 3 is MathlibExt.SliceFlow.exists_reeb_simulation, item 4 is QOU.InformationTheory.exists_reeb_reachability_not_computable. The provedIn pointer and the tracking bean are gone, because nothing is cited any more. In Lean the contact forms of items 3 and 4 are smooth 1-forms on C^2 whose restriction to the unit sphere is a contact form; they are not restated as forms on the sphere as an abstract manifold." },
    { kind: "note", date: "2026-12-23", body: "Statement rewritten to say exactly what is proved. Items 1 and 2 are now for every smooth 3-manifold without boundary instead of closed ones. The old second paragraph was a reading of the framework, not a part of the theorem, and it stays in rem:reeb-turing-completeness: 'This is a *theorem* — the classical anchor. The categorical Reeb derivation xi_q recovers exactly this contact Reeb vector field at q = 1, which is why the classical result applies verbatim to the aether's internal clock.'" },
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
