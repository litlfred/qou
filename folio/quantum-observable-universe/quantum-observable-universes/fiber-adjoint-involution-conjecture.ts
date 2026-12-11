import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:fiber-adjoint-involution-conjecture",
  title: "The projective line is a coadjoint orbit in the adjoint object, and observability for irreducible gauge groups",
  uses: [
    "prop:fiber-adjoint-involution",
    "conj:fai-projector-coadjoint-orbit-conjecture",
    "def:frobenius-pairing",
    "def:projective-line-object",
    "thm:su2-emergence",
  ],
  tags: ["involution", "adjoint", "coadjoint-orbit", "conditional"],
  tracking: ["qou-3e6u"],
});
