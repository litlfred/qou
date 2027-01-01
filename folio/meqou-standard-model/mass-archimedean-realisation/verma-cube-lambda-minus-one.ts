import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:verma-cube-lambda-minus-one",
  lean: { ref: "qou:MathlibExt.AskeyWilsonTridiagonal.tridiagonal_at_endpoint" },
  title: "The braided exterior cube of the slot Verma module vanishes",
  uses: ["prop:mtower-verma-origin", "rem:mtower-verma-reading"],
  proofs: ["prf:verma-cube-lambda-minus-one"],
  cites: ["berenstein-zwicknagl2008", "askey-wilson1979", "gasper-rahman-2004", "koekoek-lesky-swarttouw2010", "terwilliger2001", "zhedanov1991"],
  tags: ["mass-tower", "verma-module", "braided-exterior-algebra", "q-racah"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Added on Carl's card answer \"Paper and Lean PR\" (2026-12-29 08:00Z, thread \"Narrow the mass tower's unknowns\"), card question \"Open a math PR proving the exterior cube vanishes at λ = −1, every depth, generic q?\". Audit docs/audits/2026-12-27-verma-exterior-cube-every-depth.md (independent recheck and referee review recorded there); bean qou-vm1x. Lean `MathlibExt.AskeyWilsonTridiagonal` checks the step from the commutation of B with B²A − ηBAB + AB² + ρA (a consequence of the Askey–Wilson relation) to tridiagonality at λ = −1 and λ = n (lean-direct, 0 errors, axioms propext/Classical.choice/Quot.sound). Lean `MathlibExt.QRacahJacobiData` (Lean 4.35, 0 errors, axioms propext/Quot.sound) checks, with denominators cleared over any commutative ring, that the q-Racah data solve both Askey–Wilson recursions, that the reflection λ ↦ n−1−λ, j ↦ n−j fixes the eigenvalues, diagonal entries and off-diagonal products, and that a three-term recurrence fixes its solution. The Askey–Wilson relation is an exact computer-algebra identity (probe askey_wilson_relations_check.py, independent matrix check askey_wilson_independent_check.py); the Sears step and the theorem of Berenstein and Zwicknagl are cited. Fixed real q can fail: see rem:verma-cube-fixed-q-exceptions." },
  ],
});
