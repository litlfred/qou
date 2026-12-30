import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:covariant-laplacian-multiplicity",
  renamedFrom: ["conj:q-spectral-sobolev", "prop:q-spectral-sobolev"],
  proofs: ["prf:covariant-laplacian-multiplicity"],
  lean: { ref: "qou:MathlibExt.Covariant.covariant_multiplicity_every_item", validation: "leanok" },
  title: "A left-covariant Laplacian has eigenvalues of unbounded multiplicity",
  uses: [
    "meqou-foundations:rem:hodge-laplacian-relation",
    "meqou-foundations:rem:q-laplacian-interpretation",
    "def:q-fourier-model",
    "prop:q-fourier-model-spectral-sobolev",
    "prop:quantum-peter-weyl",
  ],
  cites: ["woronowicz1989"],
  tags: [
    "spectral-theory",
    "q-laplacian",
    "left-covariant",
    "multiplicity",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: MathlibExt.Covariant.covariant_multiplicity_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21258." },
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: Coalgebra.covariant_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21255." },
    { kind: "status", date: "2026-12-28", body: "Replaces the conjecture that the 1-forms with the q-Laplacian are unitarily equivalent to the q-Fourier model (bean qou-skf0, qou-9li9). For a left-covariant Laplacian on SU_q(2) the equivalence is false, because the model has multiplicities at most two. Parts (a) and (c) of the conjecture are proved in the model (prop:q-fourier-model-spectral-sobolev), part (b) is prop:q-integer-square-bounds. Lean: items 1 and 2 are `Coalgebra.covariant_apply` and `Coalgebra.covariant_multiplicity` in `MathlibExt/RingTheory/Coalgebra/CovariantMultiplicity.lean`; the paragraph on the q-Laplacian is not formalised." },
    { kind: "status", date: "2026-12-15", body: "Parts (a) and (c) are proved in the q-Fourier model (prop:q-fourier-model-spectral-sobolev, owner card tap 17:27:47Z 2026-12-15, issue #14939); the identification of the 1-forms with the model, is what stays open; quantum Peter-Weyl, now a cited proposition, does not by itself supply it." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): forward-link [the quantum Peter–Weyl theorem](#prop:quantum-peter-weyl) | forward-link [argument sketch](#prf:q-spectral-sobolev-sketch)" },
    { kind: "note", date: "2026-12-08", body: "Open; tracked by bean qou-9li9 (prove or refute)." },
    { kind: "caveat", date: "2026-12-08", body: "The Lean declaration `p1_spectral_sobolev` derives only the monotonicity and non-negativity of $\\mu_k = [k]_q^2$, taking the eigenvalue formula, the $q$-integer monotonicity and the Sobolev inequality as fields of an assumed context; the compact resolvent, the discrete spectrum, the two-sided bounds on $\\mu_k$, and the Sobolev embedding are not formalised." },
  ],
});
