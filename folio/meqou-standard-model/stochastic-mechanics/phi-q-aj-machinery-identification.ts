import { remark } from "../../schema/builders";

export default remark({
  label: "rem:phi-q-aj-machinery-identification",
  renamedFrom: ["conj:phi-q-aj-machinery-identification", "prop:phi-q-aj-machinery-identification"],
  title: "A reading: $\\Phi_q$ and $\\mathrm{Li}_2^q$ as two saddles of the AJ recursion",
  lean: {
    ref: "qou:QOU.BraidKnot.PhiQAJMachineryIdentification.phi_q_li2_q_unified_via_aj",
    validation: "not_checked",
  },
  uses: [
    "meqou-foundations:thm:bar-involution-cosymmetry-folding",
    "conj:dim-master-pentagon",
    "rem:dilog-saddle-regime",
  ],
  cites: [
    "garoufalidis2004",
    "faddeev1995",
    "kashaev1997",
    "murakami-murakami2001",
    "champanerkar2003",
    "arxiv-hep-th-0306165v1",
    "dimofte-gukov2010",
    "hikami2006",
    "takata2004",
  ],
  tags: [
    "aj-conjecture",
    "phi-q-faddeev",
    "li-2-q-rogers",
    "quantum-a-polynomial",
    "minimal-archimedean",
    "conditional-class-3b-cond",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Kind conjecture -> remark on the owner card tap 2027-01-01 19:27:13Z, \"Yes, seven; N46 one waits\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMPyPu1Uriaj5NtVuDurG8f2), under the one-rule relabelling of the same day; old text in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-mass-loose/`: \"saddle-point regime of the AJ machinery\" is not defined, and the statement rests on two conjectures (the DIM master pentagon and the bar folding), so it is a reading. The cited sources stay. No number changed." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): forward-link [details note](#rem:phi-q-aj-machinery-identification-details)" },
    { kind: "status", date: "2026-12-01", body: "Demoted from proposition to conjecture: uses `conj:quantum-langlands-dual` (owner: propagation runs both ways). Flip back when `conj:quantum-langlands-dual` is proved." },
  ],
});
