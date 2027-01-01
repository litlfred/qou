import { proof } from "../../schema/builders";

export default proof({
  label: "prf:nuclear-groebner-reduction",
  title: "Proof of Unique nuclear normal form via Gröbner reduction in $H_n(q)$",
  uses: ["prop:nuclear-groebner-reduction", "meqou-foundations:def:hecke-normal-form"],
  cites: ["bokut2001", "bergman1978",
    "kangleeleeoh2002",
  ],
  authorNotes: [
    { kind: "note", date: "2026-11-21", body: "Moved out of the prose by the voice-leak drain (qou-d4kh, W14b, 2026-11-21): the three steps are machine-checked in the Lean package `ugb` (unital Gröbner bases)." },
    { kind: "note", date: "2026-11-20", body: "Lean names relocated from the prose (voice drain, qou-d4kh). The failure of the three defining families at A = 4 is `NotAGSBasis.hecke_not_gs_basis_four`. The completed system is a GS basis for every A: `heckeCompleted_isGrobnerShirshovBasis`. Termination is `reduction_well_founded` (#8582). The Diamond Lemma is `Diamond.reductionUnique` (#8612). It replaces the former `local_confluence` axiom, which was inconsistent, and concludes uniqueness up to `CoeffEq`. The block's Lean sibling states existence of a reduced form only (`nuclear_groebner_reduction`)." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): \"The three steps are machine-checked in the unital-Gröbner-bases development.\" The checking lives in the `ugb` Lean package (`UGB/GrobnerShirshov/`); the companion paper's prose does not carry these proofs, so the sentence was removed rather than redirected." },
  ],
});
