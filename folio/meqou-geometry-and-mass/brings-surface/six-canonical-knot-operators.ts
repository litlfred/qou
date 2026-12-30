import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:six-canonical-knot-operators",
  authorNotes: [
    { kind: "caveat", date: "2026-12-29", body: "The Lean `six_canonical_knot_operators` is a finite case check: each table row is the footprint of its word, and the six footprints are distinct bijections of the three colour sectors. No homomorphism `B₃ → S₃` is constructed (only the braid relation on two length-three footprints is checked), and the q-Reeb-flow reading is the conditional hypothesis. Marked trivial under the owner ruling of 2026-12-22 (RT-3 rank 3, owner card 2026-12-29); bean qou-da6d." },
    { kind: "note", date: "2026-12-11", body: "lean.ref moved from boundary_perm_realises_S3 (a hand-written table of six permutations) to six_canonical_knot_operators, which also proves that each table row is the footprint of its canonical word computed letter by letter (wordPerm, with wordPerm_append: concatenation goes to composition; letterPerm_involutive and wordPerm_braid_relation: the footprint factors through B_3). That is Step 2 of the narrative proof, which the 2026-12-07 review found unchecked. The flow reading (Step 1, and the uniqueness of the trajectory through each point) stays the conditional hypothesis of the statement and is not in the Lean. Statement unchanged." },
  ],
  lean: {
    ref: "qou:QOU.CategoricalReeb.six_canonical_knot_operators",
    validation: "trivial",
  },
  title:
    "Six canonical knot operators as Reeb-flow trajectories ($S_3$ realisation)",
  tags: [
    "knot-operator",
    "reeb-flow",
    "s3-galois",
    "braid-group",
    "garside-element",
    "color-sectors",
  ],
  uses: [
    "def:q-reeb-flow-on-color-coords",
    "meqou-foundations:rem:rho-s3-holonomy-exposition",
    "meqou-foundations:conj:vertex-is-exceptional-divisor",
  ],
  proofs: ["prf:six-canonical-knot-operators"],
  computation: {
    engine: "python",
    script: "computations/reeb_flow_garside_closed_form_verification.py",
    witness: "computations/reeb-flow-garside-closed-form-verification.witness.json",
    status: "verified",
  },
});
