import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:suslin-k3-bloch-group",
  renamedFrom: ["thm:suslin-bloch-group"],
  title: "Suslin's theorem relating rational $K_3(R)$ modulo symbols to the Bloch group $B(R) \\otimes \\mathbb{Q}$",
  lean: { ref: "qou:MilnorSymbol.exists_suslinEquiv", validation: "leanok" },
  proofs: ["prf:suslin-k3-bloch-group"],
  uses: [],
  cites: ["suslin1991", "loday1976"],
  tags: ["bloch-group", "k-theory", "suslin", "milnor-symbol", "commutative-ring"],
});
