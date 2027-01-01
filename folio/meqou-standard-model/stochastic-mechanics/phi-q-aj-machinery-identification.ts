import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:phi-q-aj-machinery-identification",
  renamedFrom: ["prop:phi-q-aj-machinery-identification"],
  title: "$\\Phi_q$ / $\\mathrm{Li}_2^q$ machinery is the AJ-conjecture machinery",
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
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): forward-link [details note](#rem:phi-q-aj-machinery-identification-details)" },
    { kind: "status", date: "2026-12-01", body: "Demoted from proposition to conjecture: uses `conj:quantum-langlands-dual` (owner: propagation runs both ways). Flip back when `conj:quantum-langlands-dual` is proved." },
  ],
});
