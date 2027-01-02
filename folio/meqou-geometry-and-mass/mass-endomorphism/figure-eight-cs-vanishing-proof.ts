import { proof } from "../../schema/builders";

export default proof({
  label: "prf:figure-eight-cs-vanishing",
  renamedFrom: ["prf:figure-eight-chern-simons-zero"],
  title: "Proof that $\\mathrm{CS}(4_1) = 0$ modulo $\\pi^2$",
  of: "prop:figure-eight-cs-vanishing",
  uses: ["prop:figure-eight-cs-vanishing", "prop:neumann-exact-constant"],
});
