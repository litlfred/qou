import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:mass-volume-factorization",
  title:
    "Mass-volume factorization of the categorical mass endomorphism",
  tags: [
    "tier:S",
    "mass-endomorphism",
    "hyperbolic-volume",
    "density",
    "frobenius-packing",
    "jsj-decomposition",
    "categorical-action",
  ],
  lean: { ref: "qou:QOU.ParticleInteractions.MassVolumeFactorization",
    validation: "not_checked",
  },
  // `rem:frobenius-packing-density` removed 2026-08-15 to break an editorial
  // cycle. That remark declares `interprets: "conj:mass-volume-factorization"`
  // — it exists to interpret this conjecture — so requiring it here made the
  // conjecture a prerequisite of its own interpretation. `interprets` carries
  // the relation in the direction that is true.
  uses: [
    "prop:thurston-volume-additivity",
    "rem:kashaev-volume-density",
  ],
  cites: ["thurston1978", "murakami-murakami2001"],
  computation: {
    engine: "closed-form",
    script: "computations/d_density_derivation.py",
    witness: "computations/d-density-derivation.witness.json",
    status: "verified",
  },
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-12-07",
      body: "**Superseded (bean `qou-z4ti`).** This block is built on the scalar density $\\rho_q = 1/\\hbar_q^2$, which the mass endomorphism tower supersedes (see the banner and the 2026-11-28 deprecated note). The statement is kept as written, pending a restatement decision by the owner.",
    },
    {
      kind: "deprecated",
      date: "2026-11-28",
      body: "Conjecture audit M2 (docs/audits/2026-11-28-conjecture-audit-M2.md): verdict FALSE. For the electron Vol(Hopf) = 0 would give m_e = 0, but def:mass-identity gives m_e = [4]/q^3 != 0; per-isotope fit with two Lean axioms and a trivial instance using CODATA m_e; md already says superseded. Kept for the record; not to be reworked on its old basis.",
    },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "**§7c base-ring note (archimedean specialisation).** " +
        "The Lean module `mass-theory/mass-volume-factorization.lean` " +
        "carries `volume : K → ℝ` (a hyperbolic volume) and `mass : K → ℝ` together in one factorisation. " +
        "The `ℝ` is therefore forced by the statement itself rather than " +
        "chosen, so the block sits on the archimedean side of the §7c wall " +
        "by construction.",
    },
  ],

});
