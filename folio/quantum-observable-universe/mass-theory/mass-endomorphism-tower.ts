import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:mass-endomorphism-tower",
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
    "def:quantum-bloch-group",
    "rem:mass-endomorphism-jet-tower",
    "conj:quantum-dilogarithm",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/habiro/habiro_exact_mass_endomorphism.py",
    witness: "computations/habiro/habiro-exact-mass-endomorphism.witness.json",
    status: "experimental",
  },
  authorNotes: [
    { kind: "note", date: "2026-11-30", body: "Open flags as work items (owner directive 2026-11-30: \"acknowledge inconsistencies or open questions where appropriate in the text. And make sure they are also work items.\"): this two-term form is still the production formula's conjecture; the derived replacement is def:mass-tower-colour-fidelity (PR #10538, provisionally adopted). Refuted/underived parts are listed in the caveat above. Its binding magnitude and the derived form's binding are tracked in bean qou-splp; the derivation epic is qou-mfx2. Register: docs/audits/2026-11-30-mtower-open-flags.md." },
    { kind: "caveat", date: "2026-11-30", body: "**Conjecture, not proposition (owner, 2026-11-30: \"be honest in paper. if needs to be a conj. make it so\"; and option 1 \"Minimal correction (Recommended)\" for the false sentence).** REFUTED: (i) that $z^2$ for pairs follows from the Markov-trace factorisation. The grouped two-slot cumulant vanishes identically, so $z^2$ is the disconnected moment, and the connected pair term has coefficient 1 (Lean `QOU.SchurWeyl.MTowerF2.markovWeights_two_slot_factor`, `QOU.MTower.F2Exact.ursell_pair_coefficient_one`). (ii) Invariance: the per-generator $\\hat V_i$ is not conjugation-invariant, so the formula is not well defined on a vortex (a conjugacy class) (F3, `f3_presentation_invariance_probe.out.txt`); it is not invariant under the Markov moves (F5, `f5_stabilization_audit_probe.out.txt`). UNDERIVED: (iii) the descended term $|\\prod \\hat V_i|$; (iv) applying $\\mathrm{Li}_2^q$ to $|\\hat V_i|$ (a choice; the functional-calculus alternative is undefined on the proton's standard-block spectrum); (v) the flow integral by which the derivation sketch introduces $\\mathrm{Li}_2^q$, rather than deriving it from def:mass-identity. Lean carrier: `MassEndomorphismTowerConj` (instance-free class, §3b) and the conditional `mass_pos_of_conj`; `mass_endomorphism_positive` (positivity of the expression under its hypotheses) is unchanged. The boxed formula and the production code are unchanged. Source: F11 audit §I10, `docs/audits/2026-11-30-mtower-consistency-audit.md`." },
    { kind: "status", date: "2026-11-30", body: "Derivation status (F9, epic qou-mfx2; owner ruling 2026-11-30 \"Record the gap as open\"): $\\mathrm{Li}_2^q$ here is not derived from def:mass-identity. What the Markov tower does derive, and what stays open, is in sec:mtower-derivation-status, ending with rem:mtower-derivation-gap." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration mass_endomorphism_positive proves that the three-term mass expression is positive when its $q$-dilogarithm sums are non-positive and the product term is positive; that this expression evaluates the mass of a vortex is not formalised." },
    {
      kind: "refined-framing",
      date: "2026-11-20",
      body:
        "**Positivity is now stated on a bounded domain (owner ruling D1, 2026-11-20).** " +
        "`MassPositivityHyp` used to assume Li_2^q(-x) <= 0 for every x >= 0. This block's " +
        "own series sum z^n/(n [n]_q) has a finite radius, so no function equal to it can " +
        "satisfy that. The hypothesis now carries a bound rho and assumes the sign only on " +
        "[0, rho). Both theorems add `ArgumentsBelow`: every single and pair norm fed to " +
        "Li_2^q is below rho. The radius and the sign on [0, rho) remain hypotheses; neither " +
        "is computed or proved here. lean-direct exit 0; axioms propext, Classical.choice, " +
        "Quot.sound.",
    },
    {
      kind: "note",
      date: "2026-11-20",
      body:
        "**Which trace and which weights (bean qou-j11h, from #2481).** " +
        "Read from the producer `computations/habiro/habiro_exact_mass_endomorphism.py`: " +
        "the descended term is the regular-representation reading (each V_i^full is a " +
        "Wedderburn-weighted sum over the three n=3 blocks), not the Jones-Markov trace. " +
        "The weights are q-deformed `dim_q(lambda)^2/[3]_q!` with the symmetric " +
        "q-dimension (`dim_q((2,1)) = [2]_q`), then divided by their sum so they add to 1. " +
        "They are not the classical `d_lambda^2/|S_3|` that item (1) of the 2026-06-22 note " +
        "names; item (3) of that note is the one that matches the code. This is a record of " +
        "what the producer does, not a ruling on which weights the proposition should use " +
        "(the Molien ruling covers Phi_k only). The Lean sibling is trace- and weight-agnostic: " +
        "V_i is data. On 2026-11-20 its pair sum was changed from adjacent pairs to all pairs " +
        "i<j, to match this block's boxed formula and the producer; the two agree for at most " +
        "two generators. lean-direct exit 0; both theorems use only propext, Classical.choice " +
        "and Quot.sound.",
    },
    {
      kind: "refined-framing",
      date: "2026-08-29",
      body:
        "**Re-formalized (convention D + Li_2^q; bean qou-p046).** The prior " +
        "`proton_electron_ratio` theorem carried a provably-FALSE `sorry`: " +
        "`frobeniusNorm : R -> R` was an arbitrary unconstrained function, so at " +
        "n=0 the mass reduced to `frobeniusNorm(1)` (empty product = 1, empty " +
        "sums = 0), and `frobeniusNorm := fun _ => -1` refutes the claimed " +
        "`q > 1 -> massPoly > 0`. That theorem is REMOVED and replaced by two " +
        "PROVED, sorry-free results — `mass_endomorphism_nonneg` and " +
        "`mass_endomorphism_positive`: the mass formula is >= 0 (and > 0 when its " +
        "descended trace term is > 0) under an explicit `MassPositivityHyp` — a " +
        "genuine (non-negative) Frobenius norm plus the bounded-Rogers dilog sign " +
        "`Li_2^q(-x) <= 0` for x >= 0. Two further legacy defects were fixed in " +
        "the same pass: (1) the Markov parameter `markovParamPoly v = " +
        "1/(v + v^-1) = sqrt(q)/(q+1)` was EXCISED convention C — replaced by " +
        "`markovZD q = q^3/(q^2+1)` (convention D, owner ruling 2026-08-15); " +
        "(2) the Faddeev `quantumDilogPoly q z = 1 - q^-1 z` (the `Phi_q` " +
        "truncation, refuted 2026-06-18 for isospin-symmetry incompatibility and " +
        "mirror-nucleus pathologies) was replaced by an ABSTRACT bounded " +
        "`Li_2^q : R -> R` passed in as data — matching the .md's abstract " +
        "`Li_2^q`, with no series formalised. The Lean now matches the .md boxed " +
        "formula (descended term minus the two `Li_2^q` sums, `z^2` pair weight, " +
        "convention D). Verified `lean`-direct exit 0, axiom-clean " +
        "(propext, Classical.choice, Quot.sound; no `sorryAx`). The numerical " +
        "proton-electron ratio is NOT a Lean claim — it stays the compute " +
        "witness (`habiro_exact_mass_endomorphism.py`).",
      see: "docs/audits/2026-08-15-owner-ruling-convention-d-proton-color.md",
    },
    {
      kind: "refined-framing",
      date: "2026-06-22",
      body:
        "**Trace-convention + dilog reconciliation (z-Habiro thread).** " +
        "Reconciled against the channel-level audit (PR #2481) and the " +
        "Phi_q-wire refutation verdict (2026-06-18). (1) The descended term " +
        "|prod V_i^full| is the REGULAR-REPRESENTATION (Wedderburn) trace " +
        "tr_reg = sum_lambda (d_lambda^2/|S_3|) chi_lambda — the trace of the " +
        "left-multiplication endomorphism (def:hecke-mass-element) — NOT the " +
        "Jones-Markov trace tr_M = prod V_i^std (they differ ~10% at q_0: " +
        "tr_reg ~ 0.960 vs tr_M ~ 1.065 for the proton); the term-1 label is " +
        "corrected in the body. (2) The boxed proposition and the production " +
        "pipeline (canonical_plus_multibrane, tower_mode=li2q) use the bounded " +
        "symmetric -Li_2^q(-|V_i|); the explanatory term-bullets, the Application " +
        "section, and the block title still display the SUPERSEDED Faddeev Phi_q " +
        "(the root-of-unity face — it blows up to 1e2-1e6 at the physical " +
        "|V_i^full| and is diagnostic-only). Updating those displays to li2q " +
        "awaits an mp recompute. (3) Weights are the q-deformed (dim_q)^2/[3]_q! " +
        "per the production code, not the classical d_lambda^2/|S_3|. See the " +
        "bounded-Rogers-continuation direction doc + the 2026-06-18 verdict.",
      see: "docs/audits/2026-06-22-zhabiro-bounded-rogers-continuation-direction.md",
    },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "**§7c base-ring note (order-tier specialisation).** " +
        "This block's Lean file **already implements the §7c split " +
        "explicitly** and the order-sensitive half is the point of the block. " +
        "`QOU.MassEndomorphism.Pre` is pre-archimedean and generic (`{R : " +
        "Type u} [Field R]`, with the `q`-dilogarithm and Frobenius norm as " +
        "abstract `R -> R` data); the order-tier positivity theorems " +
        "(`mass_endomorphism_nonneg` / `mass_endomorphism_positive`) are " +
        "specialised to an ordered field (`[Field R] [LinearOrder R] " +
        "[IsStrictOrderedRing R]`) because the non-negativity `0 <= massPoly` " +
        "genuinely needs the ordering. That order typeclass is forced by the " +
        "statement rather than chosen. See the 2026-08-29 note for the removal " +
        "of the earlier `ℝ`-side `proton_electron_ratio` sorry (which this " +
        "note previously described).",
    },
  ],
});
