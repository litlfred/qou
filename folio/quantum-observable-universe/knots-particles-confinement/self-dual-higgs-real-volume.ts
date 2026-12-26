import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:self-dual-higgs-real-volume",
  title:
    "The self-dual Higgs ($4_1$) has a real complex volume ($\\mathrm{CS}=0$)",
  cites: [
    "witten2011",
    "neumann-zagier1985",
    "neumann-reid",
    "nguyen-tran-2021",
    "koelink-stokman-2003",
    "neumann2004",
    "kashaev1997",
    "murakami-murakami2001",
    "murakami-murakami-okamoto-takata-yokota2002",
  ],
  lean: {
    ref: "qou:QOU.Knot.SelfDuality.figure_eight_self_dual_real_volume",
  },
  proofs: ["prf:self-dual-higgs-real-volume"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "That the figure-eight knot is isotopic to its mirror image is `QOU.MathlibExt.PL.GeomBraid.figureEight_amphichiral`, for knots in space. This replaces the citation of Rolfsen's table." },
    {
      kind: "status",
      date: "2026-12-26",
      body: "Statement reworded on the owner taps of 2026-12-26 (13:12:03Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQM4ZtW16ujmMHUm2HxYRrynC; 14:17:20Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQM65R8QtkHasmi3fmeLxMZG1): 4₁ is the Higgs mass mechanism. Former wording: \"(the Higgs mass-scale motif)\". No mathematical change.",
    },
    {
      kind: "refined-framing",
      date: "2026-12-07",
      body: "Restated on the owner's card of 2026-12-07 (\"Fix the derivation, then prove\"). The old text derived CS(4₁) = 0 from J_N symmetry with \"Consequently\", a step that needs the volume conjecture. CS(4₁) = 0 now comes from amphichirality (orientation reversal negates CS mod π²) together with Neumann's computed value. The decay-face and saddle sentences moved to rem:self-dual-higgs-real-volume-reading.",
    },
    {
      kind: "note",
      date: "2026-11-24",
      body: "Bean qou-njry (and Finding F6 in `docs/audits/2026-11-21-expo-cite-xcheck-findings.md`): `rolfsen` and `witten2011` (§5.3) source that 4₁ is amphichiral, whereas `neumann-reid` (§3.2, Prop. 3.4) is cited strictly for the necessary arithmetic consequence that an amphicheiral hyperbolic orbifold has conjugation-closed trace field and invariant quaternion algebra.",
    },
    {
      kind: "note",
      date: "2026-07-05",
      body:
        "OWNER RULING (2026-07-05) — 'Higgs' HERE means the mass-generation " +
        "MECHANISM / muon scale, NOT the 125-GeV Higgs boson. The self-dual " +
        "figure-eight 4₁ with real Neumann–Zagier complex volume is the mass " +
        "mechanism motif (m_μ/m_e = Vol(4₁)/ℏ_q²). The Higgs BOSON H is a " +
        "distinct object: the electroweak-slot link T(2,8) = the A₊ (bar-even, " +
        "scalar) part of the Hoefsmit slot σ₅⁸ (its A₋ bar-odd part being the " +
        "U(1)_Y gauge boson B) — see " +
        "`ident:electroweak-higgs-torus-link-triplet` + " +
        "`thm:ew-triplet-charge-spin-from-involution`. Do not conflate the " +
        "self-dual mass-mechanism 4₁ with the EW-slot Higgs boson T(2,8).",
    },
  ],
  tags: [
    "figure-eight",
    "higgs",
    "amphichiral",
    "self-duality",
    "complex-volume",
    "chern-simons",
    "aj-conjecture",
    "askey-wilson",
    "keystone",
  ],
});
