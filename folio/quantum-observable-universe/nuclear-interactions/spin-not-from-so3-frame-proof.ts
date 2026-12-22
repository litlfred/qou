import { proof } from "../../schema/builders";

export default proof({
  label: "prf:spin-not-from-so3-frame",
  title: "Proof that spin one half is not produced by the SO(3) frame action",
  uses: ["prop:spin-not-from-so3-frame"],
});
