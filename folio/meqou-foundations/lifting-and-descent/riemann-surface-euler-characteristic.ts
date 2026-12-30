import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:riemann-surface-euler-characteristic",
  title: "The Euler characteristic of a compact Riemann surface",
  lean: { ref: "qou:MathlibExt.RiemannSphere.euler_genus", validation: "leanok" },
  uses: ["lem:riemann-hurwitz"],
  proofs: ["prf:riemann-surface-euler-characteristic"],
  tracking: ["qou-chgn"],
  tags: ["riemann-surface", "euler-characteristic", "genus", "holomorphic-differentials", "singular-homology"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Lean: `MathlibExt.RiemannSphere.euler_genus` (`QOU/Transcendental/MathlibExt/RiemannSphere/EulerGenus.lean`), for every `CompactRiemannSurface` and every commutative Artinian ring, with standard axioms. The genus is `ReyesCaroccaCorrected.genus`, the dimension of the space of holomorphic 1-forms. The truncated alternating sum of lengths is constant from some degree on, and this constant is the Euler characteristic." },
  ],
});
