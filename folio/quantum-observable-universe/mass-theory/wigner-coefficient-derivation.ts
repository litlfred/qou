import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:wigner-coefficient-derivation",
  renamedFrom: ["prop:wigner-coefficient-derivation"],
  tracking: ["qou-nvth"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Kind changed proposition -> conjecture (owner card 2026-12-11, \"Apply all\"): the step from tr_M(T^2) to the coefficient [5]_q! m_e is missing (the argument itself says so) and the Lean only unfolds the definition. The former proof sketch is the remark rem:wigner-coefficient-derivation-argument. Tracking bean qou-nvth.",
    },
    { kind: "status", date: "2026-12-11", body: "Restated as a conjecture (result-completeness standing rule 1, bean qou-nvth): the Lean wignerCoefficient only unfolds the definition [1][2][3][4][5] m_e, and the narrative proof itself leaves open the step from tr_M(T^2) to [5]_q! m_e; the identification of the BW Wigner coefficient is a physical claim conditional on conj:q-integer-mass-formula. The argument is kept as rem:wigner-coefficient-derivation-argument." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration wigner_coefficient proves that wignerCoefficient 5 unfolds to $[1]_q[2]_q[3]_q[4]_q[5]_q\\,m_e$; that this is the coefficient of the Wigner term of the mass formula is not formalised." },
    {
      kind: "caveat",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`): `2026-08-24-undecided-carrier-witnesses.lean` inhabits the local `QIntegerMassFormula` `Prop` carrier via `r := 0, value := 0`.",
      see: "docs/audits/2026-08-24-undecided-carrier-witnesses.lean",
    },
    { kind: "caveat", date: "2026-10-11", body: "**Not derived, and in tension with a proved result.** Until 2026-11-21 the theorem `wigner_coefficient` was discharged by `wigner_coefficient_axiom` (deleted that day; see the next note), an axiom asserting $|[5]_q!\\,m_e - 68.896|/68.896 < 0.03$ at the superseded muon-era $q_0$: an empirical comparison inside a formal proof. The level $k = 5$ is asserted. Under convention D no self-conjugate shape of $5$ has at most two rows (`no_selfConj_two_row_of_five_le`, sorry-free), so a level-5 self-conjugate shadow price vanishes (`qou-a5jk`, `qou-w06d`). Bean `qou-wg3c`." },
    { kind: "caveat", date: "2026-11-21", body: "**Axiom removed.** `wigner_coefficient_axiom` (the 3 % bound against the fitted 68.896 MeV at the retired CODATA-2018 muon pin $q_0 = 1.109978595554181$) is deleted. `wigner_coefficient` now proves only the product expansion $[5]_q!\\,m_e = [1]_q[2]_q[3]_q[4]_q[5]_q\\,m_e$, sorry-free. The identification with the Bethe--Weizsäcker Wigner term stays conjectural, and the proof's step from the Casimir trace to $[5]_q!$ is asserted, not derived. Round-trip audit pass 2, C12." },
  ],
  title: "Wigner coefficient $[5]_q! \\cdot m_e$ from Frobenius reciprocity",
  lean: { ref: "qou:QOU.BraidKnot.wigner_coefficient", validation: "not_checked" },
  uses: [
    // Declared by the .md banner and bound in the Lean (wigner_coefficient_conditional at :81 binds [inst : QIntegerMassFormula]),
    // but absent here and unreachable in the uses[] graph at any depth
    // until 2026-08-30 — the dependency was recorded in prose only
    // (bean `qou-s3zd`). Not transitively reachable, so not redundant.
    "conj:q-integer-mass-formula","prop:wedderburn-trace-identity"
  ],
  tracking: ["qou-nvth"],
  tags: ["wigner", "isospin", "casimir", "quantum-factorial", "frobenius-reciprocity"],
});
