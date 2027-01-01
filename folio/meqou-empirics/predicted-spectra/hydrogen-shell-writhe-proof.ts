import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hydrogen-shell-writhe",
  title: "Proof that the level word has writhe $n + 2$",
  uses: ["prop:hydrogen-shell-writhe"],
});
