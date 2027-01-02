import { proof } from "../../schema/builders";

export default proof({
  label: "prf:one-quantum-gives-five-tiles",
  title: "Proof that one kind of exchanged quantum gives a phase times five tiles",
  uses: ["prop:one-quantum-gives-five-tiles"],
});
