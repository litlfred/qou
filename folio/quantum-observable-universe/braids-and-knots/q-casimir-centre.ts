import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-casimir-centre",
  title: "The centre of $\\mathcal{U}_q(\\mathfrak{su}(2))$ is the polynomial ring in the $q$-Casimir",
  lean: { ref: "qou:QOU.UqSl2.center_qCasimir",
    validation: "not_checked",
  },
  uses: ["prop:q-casimir-exists", "def:q-casimir"],
  proofs: ["prf:q-casimir-centre"],
  tags: ["casimir", "centre", "quantum-group", "central-element"],
});
