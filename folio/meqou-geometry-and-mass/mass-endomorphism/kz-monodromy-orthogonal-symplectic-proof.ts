import { proof } from "../../schema/builders";

export default proof({
  label: "prf:kz-monodromy-orthogonal-symplectic",
  of: "prop:kz-monodromy-orthogonal-symplectic",
  title: "Proof: The Knizhnik–Zamolodchikov monodromy of the orthogonal and symplectic vector representations",
  uses: ["prop:kz-monodromy-orthogonal-symplectic", "meqou-foundations:prop:orthogonal-symplectic-bmw-kernel", "meqou-foundations:prop:birman-murakami-wenzl-relations-on-a-self-dual-strand"],
  lean: { ref: "qou:QOU.Mass.KohnoThm128.kohnoSo" },
});
