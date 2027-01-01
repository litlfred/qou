import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:suslin-bloch-group",
  title: "Suslin's theorem on $K_3$ and the Bloch group, for rings with many units",
  lean: { ref: "qou:MilnorSymbol.exists_suslinEquiv", validation: "leanok" },
  uses: ["meqou-geometry-and-mass:thm:suslin-k3-bloch-group"],
  proofs: ["prf:suslin-bloch-group"],
  cites: ["suslin1991", "loday1976"],
  tags: ["bloch-group", "k-theory", "suslin", "milnor-symbol"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Proved in Lean with no hypothesis left (beans qou-ksu3 and qou-k3ms, PRs 20380, 20414, 20442, 20457 and 20510). `MilnorSymbol.exists_suslinEquiv` states the isomorphism with its value on $H_3(\\mathrm{GL}_2(R); \\mathbb{Z})$; `MilnorSymbol.mkQ_symbol` identifies the symbols modulo products with the classes of $a \\wedge b \\wedge c$. Many units is the class `ManyUnits`." },
    { kind: "caveat", date: "2026-12-27", body: "The Lean product on rational K-groups is `KProduct.kProd`, defined on primitive classes by the tensor product of matrices. That it is Loday's product on the homotopy groups of $B\\mathrm{GL}(R)^+$ is not formalised." },
  ],
});
