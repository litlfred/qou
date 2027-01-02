import { identification } from "../../schema/builders";

export default identification({
  label: "ident:mass-endomorphism-tower",
  title:
    "Proton--electron mass endomorphism tower ($z = q^3/(q^2+1)$, $\\mathrm{Li}_2^q$): a conjectured mass formula, positive under a genuine norm and bounded dilogarithm",
  lean: { ref: "qou:QOU.MassEndomorphism.MassEndomorphismTowerConj",
    validation: "validated",
  },
  // rem:kashaev-volume-density dropped from uses[] 2026-11-20 (owner choice, bean qou-tm3c):
  // not cited in the statement or proof. A remark carries no premise; the edge only put this block
  // downstream of a conjecture.
  uses: [
    "rem:photon-channel-wedderburn-chain",
    "meqou-geometry-and-mass:def:quantum-bloch-group",
    "rem:mass-endomorphism-jet-tower",
    "meqou-geometry-and-mass:def:quantum-dilogarithm-disambiguation",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/habiro/habiro_exact_mass_endomorphism.py",
    witness: "computations/habiro/habiro-exact-mass-endomorphism.witness.json",
    status: "experimental",
  },
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-07",
      body: "Open: this two-term form is the production formula's conjecture; the derived replacement is def:mass-tower-colour-fidelity. Refuted and underived parts are listed in the caveat. Register: docs/audits/2026-11-30-mtower-open-flags.md.",
    },
    {
      kind: "caveat",
      date: "2026-12-07",
      body: "**Why a conjecture.** REFUTED: (i) that $z^2$ for pairs follows from the Markov-trace factorisation. The grouped two-slot cumulant vanishes identically, so $z^2$ is the disconnected moment, and the connected pair term has coefficient 1 (Lean `QOU.SchurWeyl.MTowerF2.markovWeights_two_slot_factor`, `QOU.MTower.F2Exact.ursell_pair_coefficient_one`). (ii) Invariance: the per-generator $\\hat V_i$ is not conjugation-invariant, so the formula is not well defined on a vortex (a conjugacy class) (F3, `f3_presentation_invariance_probe.out.txt`); it is not invariant under the Markov moves (F5, `f5_stabilization_audit_probe.out.txt`). UNDERIVED: (iii) the descended term $|\\prod \\hat V_i|$; (iv) applying $\\mathrm{Li}_2^q$ to $|\\hat V_i|$ (a choice; the functional-calculus alternative is undefined on the proton's standard-block spectrum); (v) the flow integral by which the derivation sketch introduces $\\mathrm{Li}_2^q$, rather than deriving it from def:mass-identity. Lean carrier: `MassEndomorphismTowerConj` (instance-free class, §3b) and the conditional `mass_pos_of_conj`; `mass_endomorphism_positive` proves positivity of the expression under its hypotheses. Source: F11 audit §I10, `docs/audits/2026-11-30-mtower-consistency-audit.md`.",
    },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Li_2^q here is not derived from def:mass-identity. What the Markov tower does derive, and what stays open, is in sec:mtower-derivation-status, ending with rem:mtower-derivation-gap.",
    },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration mass_endomorphism_positive proves that the three-term mass expression is positive when its $q$-dilogarithm sums are non-positive and the product term is positive; that this expression evaluates the mass of a vortex is not formalised.",
    },
    {
      kind: "refined-framing",
      date: "2026-12-07",
      body: "`MassPositivityHyp` carries a bound ρ and assumes Li_2^q(−x) ≤ 0 only on [0, ρ), since the series Σ z^n/(n [n]_q) has a finite radius. Both theorems take `ArgumentsBelow`: every single and pair norm fed to Li_2^q is below ρ. The radius and the sign on [0, ρ) are hypotheses, not computed or proved.",
    },
    {
      kind: "note",
      date: "2026-12-07",
      body: "**Which trace and which weights.** The producer `computations/habiro/habiro_exact_mass_endomorphism.py` uses the regular-representation reading of the descended term (each V_i^full a Wedderburn-weighted sum over the three n = 3 blocks), not the Jones–Markov trace, with weights dim_q(λ)²/[3]_q! (symmetric q-dimension, dim_q((2,1)) = [2]_q) normalised to sum 1. The Lean sibling is trace- and weight-agnostic (V_i is data); its pair sum runs over all pairs i < j, matching the boxed formula.",
    },
    {
      kind: "refined-framing",
      date: "2026-12-07",
      body: "Lean (sorry-free; axioms propext, Classical.choice, Quot.sound): `mass_endomorphism_nonneg` and `mass_endomorphism_positive` show the mass formula is ≥ 0 (> 0 when the descended trace term is > 0) under `MassPositivityHyp`, a non-negative Frobenius norm plus the bounded dilogarithm sign condition. The Markov parameter is `markovZD q = q^3/(q^2+1)`; Li_2^q is abstract bounded data. The numerical proton–electron ratio is not a Lean claim; it is the compute witness (`habiro_exact_mass_endomorphism.py`).",
      see: "docs/audits/2026-08-15-owner-ruling-convention-d-proton-color.md",
    },
    {
      kind: "refined-framing",
      date: "2026-12-07",
      body: "The descended term |∏ V_i^full| is the regular-representation trace (the trace of left multiplication, def:hecke-mass-element), not the Jones–Markov trace tr_M; at q_0 they differ by about 10 % for the proton. The production pipeline uses the bounded symmetric −Li_2^q(−|V_i|).",
      see: "docs/audits/2026-06-22-zhabiro-bounded-rogers-continuation-direction.md",
    },
    {
      kind: "note",
      date: "2026-12-07",
      body: "**§7c base-ring note (order-tier specialisation).** This block's Lean file **already implements the §7c split explicitly** and the order-sensitive half is the point of the block. `QOU.MassEndomorphism.Pre` is pre-archimedean and generic (`{R : Type u} [Field R]`, with the `q`-dilogarithm and Frobenius norm as abstract `R -> R` data); the order-tier positivity theorems (`mass_endomorphism_nonneg` / `mass_endomorphism_positive`) are specialised to an ordered field (`[Field R] [LinearOrder R] [IsStrictOrderedRing R]`) because the non-negativity `0 <= massPoly` genuinely needs the ordering. That order typeclass is forced by the statement rather than chosen.",
    },
  ],
});
