import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cl3-zeta5-orbit-sum-identity",
  title: "Proof of Cl$_3$(2$\\pi$/5) + Cl$_3$(4$\\pi$/5) = $-$(12/25)$\\zeta$(3) — depth-3 reduces to a 1-dim antisymmetric generator",
  uses: ["prop:cl3-zeta5-orbit-sum-identity"],
});
