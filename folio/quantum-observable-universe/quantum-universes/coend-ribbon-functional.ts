import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:coend-ribbon-functional",
  title: "The ribbon twist as a cocentral functional on the coend",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.CitedBorromeanConnectedSumAndCoendRibbon.coend_ribbon_functional_complete",
    validation: "leanok",
  },
  tags: ["coend", "co-ribbon", "reconstruction", "twist", "framing", "post-transcription"],
  uses: ["def:quantum-universe", "def:quantum-universe-model", "prop:full-twist-twists", "prop:self-dual-loop-sign"],
  cites: ["majid1995", "lyubashenko1995", "kassel1995"],
  provedIn: { cite: "majid1995", locator: "Ch. 9 (Representation theory, pp. 436-526: reconstruction of a dual-quasitriangular Hopf algebra from a braided fibre functor); Ch. 10 (braided groups, the coend in the category itself). Section numbers unverified." },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-16",
      body: "Lean (`qou-44y8`, `qou-pcit`): `QOU.BraidsAndKnots.CitedBorromeanConnectedSumAndCoendRibbon.coend_ribbon_functional_complete` formalises all four items of the proposition at Stage T2 over any `[CommRing R]` (zero `TensorProduct`/`Module`/`Matrix`, using finite Sweedler lists and universal `RBilin`/`RTrilin` evaluation on `SweedlerHopf R A`): (1) two-way convolution-algebra isomorphism $(A_\\tau \\to R, \\star, \\varepsilon) \\cong \\mathrm{End}(\\tau)$ on any projective `CoendTranscription`, plus equivalence between cocentrality $\\sum \\varphi(a_{(1)}) a_{(2)} = \\sum \\varphi(a_{(2)}) a_{(1)}$ and right $A_\\tau$-comodule naturality of $\\rho_X(\\varphi) = (\\mathrm{id}_X \\otimes \\varphi)\\circ \\delta_X$; (2) convolution invertibility $\\tau_\\theta \\star \\tau_{\\theta^{-1}} = \\varepsilon = \\tau_{\\theta^{-1}} \\star \\tau_\\theta$, unit normalisation $\\tau_\\theta(1) = 1$, and componentwise mutual inverse $\\theta_X \\circ \\theta_X^{-1} = \\mathrm{id}_X$; (3) balancing equivalence $\\theta_{X \\otimes Y} = c_{Y,X} \\circ c_{X,Y} \\circ (\\theta_X \\otimes \\theta_Y) \\iff \\tau_\\theta(ab) = \\sum r(b_{(1)}, a_{(1)})\\,r(a_{(2)}, b_{(2)})\\,\\tau_\\theta(a_{(3)})\\,\\tau_\\theta(b_{(3)})$ across all right comodules, together with contragredient duality $\\theta_{X^*} = (\\theta_X)^* \\iff \\tau_\\theta \\circ S = \\tau_\\theta$; (4) non-degenerate `EvalPairing` transfer $E(v, a) = \\tau_\\theta(a)$ proving centrality of $v$, $S(v) = v$, $\\Delta(v) = R_{21} R_{12}(v \\otimes v)$, and $\\varepsilon(v) = 1$; plus non-vacuity on the $\\mathbb{Z}/2\\mathbb{Z}$ super-co-ribbon Hopf algebra over every `[CommRing R]`. Axioms: propext, Quot.sound.",
    },
    { kind: "note", date: "2026-12-10", body: "Owner card 2026-12-10, verbatim option: \"Cited proposition + update frame/framing remark (Recommended)\". Citation result, no Lean (Mathlib has no coend reconstruction). The right coaction is used; a left coaction written as (iota_X x id)(coev_X x id) does not typecheck. The balancing formula was checked by hand in the convention stated in the block. Item (iv) convention: theta acts by the central ribbon element v, and u v^-1 is the pivotal element (Kassel Ch. XIV); the opposite convention replaces v by v^-1." },
  ],
});
