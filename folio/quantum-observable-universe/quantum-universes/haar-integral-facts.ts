import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:haar-integral-facts",
  title: "One-sided invariance of the Haar integral is enough",
  lean: { ref: "qou:MathlibExt.TimeSymmetric.integral_facts",
    validation: "leanok",
  },
  uses: ["def:rigid-monoidal-category", "def:quantum-universe"],
  cites: [],
  proofs: ["prf:haar-integral-facts"],
  tags: ["haar-integral", "hopf-algebra", "antipode", "braided"],
  authorNotes: [
    { kind: "note", date: "2026-12-29", body: "Lets axiom Haar of def:quantum-universe ask for left invariance only; right invariance and ∫∘S = ∫ were fields of the former Hopf–Haar data. Classical for Hopf algebras over a field (Larson–Sweedler, Sweedler); integrals of Hopf objects in rigid braided categories are treated in arXiv q-alg/9709020. The proof here uses neither rigidity nor invertibility of S." },
  ],
});
