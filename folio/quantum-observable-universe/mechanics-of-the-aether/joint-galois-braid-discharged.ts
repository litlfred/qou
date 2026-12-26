import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:joint-galois-braid-discharged",
  title:
    "Joint motivic-Galois $\\times$ braid action commutes on cells with a central factorisation",
  lean: {
    ref: "qou:QOU.BringsSurface.JointGaloisBraidDischarged.centralCell_galois_braid_commute",
    validation: "not_checked",
  },
  uses: ["conj:joint-galois-braid-action"],
  cites: [],
  tags: [
    "joint-action",
    "discharged",
    "general-case",
    "centrality",
    "bar-transposition",
    "graded-mikusinski",
    "theorem-level",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "Status unchanged. Removed `conj:joint-galois-braid-figure-8-verified` from uses: the commutation is proved from the stated central-factorisation and conjugation hypotheses; the figure-eight case is a special case, not an input." },
    { kind: "note", date: "2026-12-07", body: "Lean ref moved from joint_action_discharged (conditional on the class JointGaloisBraidDecomposition, whose fields are not the statement's hypotheses) to centralCell_galois_braid_commute, which takes hypotheses 1 and 2 directly: a central idempotent e, a central Galois image, a scalar factor r, and conjugation by a unit beta. It is unconditional over any commutative ring R and R-algebra H." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration joint_action_discharged proves the commutation from an injective product decomposition on which the two actions move separate factors, carried as fields of JointGaloisBraidDecomposition; the existence of that decomposition for H_q^(n,K) is not formalised." },
    {
      kind: "note",
      date: "2026-11-28",
      body: "**`[CommRing R]` `TensorProduct` bifunctoriality & central-idempotent discharge (`9tyj`, §7c `0 Real.*`).** `lean/QOU/BringsSurface/JointGaloisBraidDischarged.lean` is now wired into `QOU.lean` with matching namespace `QOU.BringsSurface.JointGaloisBraidDischarged`, proving unconditionally (`0 sorry`) over any `[CommRing R]`: (1) `tensorBifunctor_galois_braid_commute` & `tensorCell_galois_braid_commute` on full `M ⊗[R] N` via `TensorProduct.map_comp` (and `tensorPermJointGaloisBraidAction` realising `JointGaloisBraidAction n` on `M ⊗[R] (Fin n → R)`); (2) `braidConjAct_central_smul` and `centralCell_galois_braid_commute` formalising Manuscript Steps 1–3 ($\\beta$-conjugation on $r \\cdot e_{\\lambda_K} \\in Z(H_{n_K}(q))$ composed with $e_{\\lambda_K} \\mapsto e_{\\lambda_K'}$); alongside the §3b-cond `JointGaloisBraidDecomposition` theorem `joint_action_discharged`.",
    },
  ],
});
