import { proof } from "../../schema/builders";

export default proof({
  label: "prf:lusztig-vs-hermitian-bar",
  title: "Proof of Lusztig bar ($q \\mapsto q^{-1}$) vs Hermitian-$\\ast$ ($q \\mapsto \\overline{q}^{-1}$) on the complex Hecke algebra",
  uses: ["prop:lusztig-vs-hermitian-bar"],
});
