import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fermion-boson-knot-link",
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Split (owner card 2026-12-07, \"Split it\"): the proof now covers the component count only. The weight argument for the fermion/boson identification (odd $n$: one component with non-zero Reeb winding; even $n$: two antiparallel components whose torus weights cancel) and the spin-statistics reading moved to conj:fermion-boson-weight as its supporting argument." },
    { kind: "note", date: "2026-11-21", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: break each loop): **Quarks in this framework.** Quarks are **not** knots or links in the $T(2,n)$ family. They are unknots Borromean-linked in the exceptional divisor ([Borromean quark](#def:borromean-quark)). The Borromean link $\\mathcal{B}_3$ has **three** components. It is neither a knot (1) nor a standard link (2). Its statistics are determined by the overall baryon. The proton $\\mathcal{B}_3(u,u,d) \\oplus \\mathcal{L}_H$ is a composite fermion. When resolved via the Skein relation, its Borromean structure reduces to an odd number of knot components." },
  ],
  title: "Proof that the closure of $\\sigma_0^n \\in B_2$ is a knot for odd $n$ and a two-component link for even $n$",
  uses: ["prop:fermion-boson-knot-link"],
  lean: { ref: "qou:QOU.BraidsAndKnots.FermionBosonKnotLink.t2_knot_iff_odd_link_iff_even" },
});
