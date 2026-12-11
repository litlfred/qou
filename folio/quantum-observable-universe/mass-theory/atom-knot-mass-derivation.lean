/-
  End-to-end derivation of atomic binding energies (categorical form).

  NOTATION (2026-05-17): the structural prefactor previously written
  `ρ` in this block is the SDP-solution multiplicity, integer ∈ ℕ_{>0}.
  Renamed to `ν_SDP` to disambiguate from `ρ_K ∈ ℝ_{>0}` (categorical
  density) in def:atomic-mass-gb-nf and from `ρ_λ` (Hoefsmit irrep
  representation matrix).

  Statement: for a confined particle/atom 𝔥 with canonical Hecke
  element T_w ∈ H_{n_0}(q_0) (GB-NF), the categorical mass invariant
       M(𝔥)  :=  ν_SDP · m(𝔥)
              =  ν_SDP · [|tr_M(T_w)| + tower(T_w) + tr_M(C_{dim_q})]
              ∈  ℚ(q)
  is finite-sum and exact (Yekutieli at finite slice).  [2026-12-04:
  the former second leg, "GB spectral sequence collapse at E_2", is
  contradicted — the corpus probe finds d₄ ≠ 0, stabilising at E_5
  (bean qou-6qbv) — and its `2 = 2` encoding is retired; see the
  note after `YekutieliFiniteSliceMultiplicativeTrace` below.]  Applying the Archimedean realization
  functor:
       B(𝔥)  :=  m_e · M(𝔥) |_{q = q_0}  ∈  ℝ  (MeV)
  is the binding-energy prediction.

  Caveat: at q_0 this structural form under-predicts m_p by ~173×;
  closure requires the additional categorical density ρ_K from
  def:atomic-mass-gb-nf, whose substrate-only derivation is OPEN.

  No asymptotic content (no Reeb density, no Mostow + Gromov, no
  volume conjecture) enters the derivation.  These appear only as
  post-Archimedean naming convention: for hyperbolic K = ^T_w the
  same number is conventionally written ν_SDP · m_e · Vol_hyp(K).

  Refs: conj:atom-knot-mass-derivation, rem:atom-knot-mass-derivation-proof-sketch,
        def:quantum-observable-universe, def:rigid-monoidal-category,
        rem:adjoint-trace, def:confined-particle, prop:confinement-sdp,
        prop:wedderburn-trace-identity, thm:jones-markov-trace,
        conj:alpha-k-derivation-procedure,
        prop:archimedean-realization-functor,
        def:recursive-atom-knot-atlas,
        prop:gb-spectral-sequence,
        prop:spectral-sequence-collapse,
        prop:spectral-sequence-h3-explicit,
        prop:e-infinity-page-identifications.
-/

import Mathlib.Data.Real.Basic
import Mathlib.Topology.Basic
import Mathlib.Tactic
import HeckeTemperleyLieb.MarkovTraceOnHecke

namespace QOU.BraidKnot

/-- Methodology tag for an atom-knot mass derivation. -/
inductive DerivationMethodology where
  | principledDerivation             -- categorical pipeline end-to-end
  | principledGbNf                   -- trivial-NF (unknot, disjoint unknots)
  | manualHistoricalVolumeMatch      -- knot ID by earlier vol-match work
  | magicAFormula                    -- algebraic shell-closure rule
  | recursiveOn4He                   -- α-cluster recursion from ⁴He
  | deprecatedVolumeMatch            -- (deprecated) reverse-engineered, filtered out

/-- Output of the end-to-end categorical derivation pipeline. -/
structure MassDerivationCertificate where
  particle_name : String
  ell : ℕ                            -- confinement level
  n_0 : ℕ                            -- strand count
  T_w_braid_word : List ℤ            -- σ-generators (negative = inverse)
  closure_knot_name : String         -- e.g. "3_1", "B_3" (post-Archimedean naming only)
  nu_SDP_factor : ℕ                  -- structural prefactor: SDP-solution multiplicity in Wedderburn decomp (was rho_factor)
  markov_trace_at_q0_hp50 : String   -- ≥ 50-dps tr_M(T_w)|_{q=q_0}
  B_pred_MeV : ℝ                     -- m_e · ν_SDP · m(𝔥)|_{q=q_0}
  methodology : DerivationMethodology
  filtration_certificate_path : String  -- path to gb-filtration witness
  jet_order_log_path : String           -- path to gb-filtration witness
  spectral_sequence_collapse_at : ℕ     -- E_r page RECORDED by the certificate; not a proved fact.
                                        -- 2026-12-04: E_2 collapse is contradicted (d₄ ≠ 0, stabilises
                                        -- at E_5, bean qou-6qbv); nothing in this file checks this field.

/-- Yekutieli's non-abelian Stokes at finite slice depth: the
    multiplicative line integral along a braid is the finite product
    of generator-actions; the multiplicative trace on the closed
    surface (Markov closure) is the Markov trace tr_M(T_w).

    No asymptotic / analytic content; the entire construction lives in
    ℚ(q) at any finite slicing depth ≤ ℓ(w_max).

    Concrete predicate: `Nonempty T_w` — Yekutieli's multiplicative
    trace requires an inhabited braid-element type.  This is the
    weakest content-bearing prerequisite; the genuine analytic
    content awaits Mathlib formalisation of non-abelian Stokes
    (Yekutieli 2015, no Mathlib counterpart today). -/
def YekutieliFiniteSliceMultiplicativeTrace (T_w : Type*) : Prop :=
  Nonempty T_w

/-! ## Retired 2026-12-04: `GbSpectralSequenceCollapseAtE2`

    This file used to define `gbSpectralCollapsePage : ℕ := 2` and
    `GbSpectralSequenceCollapseAtE2 : Prop := gbSpectralCollapsePage = 2`,
    i.e. `2 = 2`, discharged by `rfl` in `gbSpectralSequenceCollapseAtE2_holds`,
    and threaded it as a hypothesis through `categorical_mass_invariant_finite`,
    `atom_knot_mass_derivation` and `UnrestrictedS2`. A tautology carried the name
    of a mathematical claim, and the claim itself is **contradicted**: the
    length-filtered Hochschild spectral sequence of `H_3` has `d₂, d₄ ≠ 0` and
    stabilises at `E_5` (`computations/probes/gb_spectral_sequence_h3_probe.py`,
    bean `qou-6qbv`).

    Retired to the Recycle Bin on owner consent (card "All 7 fixes",
    2026-12-04 07:54Z; red-team `docs/audits/2026-12-04-gg-derivation-chain-red-team.md`,
    step 7): `fsh-guts/retired-decls/2026-12-04-gg-red-team/mass-theory/atom-knot-mass-derivation.lean`,
    bin commit `e9772f65b`. The three consumers now simply drop the hypothesis —
    it did no work (it was dischargeable by `rfl`), so no statement below became
    stronger or weaker in logical content. No collapse claim is made in this file.
    Unconditional Stage-`T2` `[CommRing R]` finite length/radical-filtration page
    stabilization (`d_r = 0` for `r > L_max`, `E_{L_max + 1} ≃+ E_∞`, and `r > (k + 2) N`
    on Hochschild cochain degree `k`, together with the constructive non-Koszul `E₅`
    higher-arity Massey obstruction `d₄ ≠ 0` refuting `E₂` collapse; bean `qou-533j`) is
    proved in `QOU.BraidsAndKnots.NonKoszulLengthFiltrationStabilization`. -/

/-- The categorical mass invariant is finite-sum.

    Concrete predicate: `Nonempty T_w` — the finite-sum invariant
    is constructed over an inhabited braid-element type.  Genuine
    content (Wenzl-bridge identification of `y_λ` coefficients)
    awaits Mathlib Hecke-algebra-at-generic-q formalisation. -/
def CategoricalMassInvariantFinite (T_w : Type*) : Prop := Nonempty T_w

/-- **Substrate axiom (S1).** Yekutieli's non-abelian Stokes at finite
    slice depth ⇒ the
    categorical mass invariant `M(𝔥) = ν_SDP · Σ_λ y_λ χ_λ(T_w)` is a
    **finite sum** in `ℚ(q^{1/2})`.

    The E_∞-page of the GB spectral sequence is the Wedderburn
    decomposition `H_n(q) ≅ ⊕_λ M_{d_λ}(ℚ(q^{1/2}))`
    (prop:e-infinity-page-identifications); a Markov trace on a
    finite-rank module is a finite sum over Wedderburn blocks;
    Wenzl's bridge gives the y_λ coefficients
    (conj:alpha-k-derivation-procedure).

    Ref: \cite{yekutieli2015} (non-abelian Stokes),
    \cite{wenzl1988} (Markov-trace formula on Hecke),
    \cite{jones1987} (Markov integrality);
    [leitner2026] prop:gb-spectral-sequence,
    prop:spectral-sequence-collapse,
    prop:e-infinity-page-identifications.

    Numerically verified for D, T, ³He via the from-scratch chain
    in `computations/from_scratch/` (Markov axiom
    derivation reproducing Wenzl-Schur tr_M to bit-precision).

    **Path to a stronger proof** (per AGENTS.md §3b on substrate
    axioms):

      (1) `YekutieliFiniteSliceMultiplicativeTrace` ⇒ formal
          Mathlib statement of Yekutieli's non-abelian Stokes at
          finite slice depth (no Mathlib counterpart today; see
          Yekutieli 2015 for the analytic form).

      (2) [retired 2026-12-04] the former E_2-collapse leg: the
          collapse claim is contradicted (E_5, bean `qou-6qbv`), so
          any route through the GB spectral sequence must work with
          the actual `E_∞` page, not an E_2 one.

      (3) The implication is then a standard consequence of the
          Wedderburn decomposition + Wenzl bridge `tr_M(σ_w) =
          Σ_λ y_λ χ_λ(σ_w)` ⇒ finite-sum structure.

    Status: with the predicate sharpenings above (Yekutieli ⇒
    `Nonempty T_w`, CatFinite ⇒ `Nonempty T_w`), the implication is
    structurally direct: `Yek → CatFinite` reduces to
    `Nonempty T_w → Nonempty T_w`, the identity.  Now a `theorem`, no longer
    an `axiom`.  The genuine mathematical content (Yekutieli's
    finite-slice trace = Markov trace, Wedderburn ⇒ finite-sum)
    remains the upstream-Mathlib target. -/
theorem categorical_mass_invariant_finite (T_w : Type*) :
    YekutieliFiniteSliceMultiplicativeTrace T_w →
    CategoricalMassInvariantFinite T_w :=
  fun h => h

/-- Mass identity (Archimedean realization), sign part.

    Concrete predicate: `B_pred ≥ 0`, the predicted binding energy is
    non-negative.

    2026-11-20 (owner, bean `qou-w8cg`): this predicate also required
    `|B_pred − B_AME| ≤ B_AME/4`. The largest recorded miss is 19.5 % (⁴⁰Ca),
    so the 25 % bound was sized to the data — a fit under the no-fitting rule.
    It is dropped. 2026-12-11 (owner ruling "Symbolic + remark
    (Recommended)"): the AME reference field, the recorded residual and the
    per-atom certificates are removed from Lean; the comparison is in
    `rem:atom-knot-mass-derivation-measured-comparison`. -/
def MassIdentity (cert : MassDerivationCertificate) : Prop :=
  cert.B_pred_MeV ≥ 0

-- **Substrate axiom (S2).** Yekutieli + collapse + Archimedean
-- realization ⇒ the mass identity `B(𝔥) := m_e · M(𝔥)|_{q=q_0}`
-- holds.
--
-- The single-term form `M(𝔥) = ν_SDP · tr_M(T_w)` is **retired
-- shorthand** for the multi-term decomposition (thm:knot-mass-formula-unified):
-- `M(𝔥) = ν_SDP · (|tr_M(T_w)| + Σ Li_2^q(-|V̂_i|) + z²·Σ Li_2^q(-|V̂_iV̂_j|)
--           + Σ_{λ⊢n_0} 1/dim_q(λ))`
-- (symmetric Li_2^q per 2026-05-03 paper canon, replacing the
-- retired compact q-dilog Φ_q form).
--
-- Ref: [leitner2026] conj:atom-knot-mass-derivation §"Mass identity";
-- prop:archimedean-realization-functor;
-- prop:wedderburn-trace-identity (ν_SDP-multiplicity);
-- thm:knot-mass-formula-unified (multi-term M(𝔥)).
universe u

/-- **Substrate Conjecture Class (S2).** Yekutieli + collapse + Archimedean
    realization ⇒ the mass identity `B(𝔥) := m_e · M(𝔥)|_{q=q_0}` holds.

    ## Re-encoded 2026-09-04 (bean `qou-tmmt`)

    The class used to carry a single field that was the theorem's conclusion
    verbatim, consumed by `h.atom_knot_mass_derivation cert T_w` — a §3b-cond
    item-5 self-assuming projection. Two defects came out of fixing it, and
    both are now theorems rather than remarks; see `not_unrestrictedS2` below.

    **The old shape was FALSE, so the class was empty.** Its field quantified
    over *every* `MassDerivationCertificate`, and a certificate is an arbitrary
    tuple of numbers — nothing in the type says it came from the pipeline. One
    with `B_pred_MeV = -1` refutes `MassIdentity` outright. A conditional
    theorem on an empty class is vacuous.

    **Its two hypotheses did no work.** The GB-collapse one was `2 = 2`,
    discharged by `rfl` (retired 2026-12-04, see the note near the top of the
    file); `YekutieliFiniteSliceMultiplicativeTrace T_w` is `Nonempty T_w`,
    discharged by `PUnit`, and `MassIdentity cert` does not mention `T_w` at
    all. So the old field entailed the unconditional claim
    (`unrestrictedS2_entails_all`).

    The class carries a predicate `IsPipelineDerived` marking the
    certificates the categorical chain actually emits, and the realisation
    `B = m_e · M(𝔥)` with `m_e ≥ 0` and `M(𝔥) ≥ 0`. Non-negativity of `B` is
    derived from these, not stored.

    2026-11-20 (owner, bean `qou-w8cg`): the field `residual_bound`
    (`|B_pred − B_AME| ≤ B_AME/4`) is removed as a fitted tolerance. Without it
    a lone `pred_nonneg` field would be the conclusion verbatim, so the class
    now states the realisation the docstring above names instead. -/
class AtomKnotMassDerivationConjecture where
  /-- The certificates the derivation pipeline emits, as opposed to arbitrary
      tuples of numbers of the same type. Left abstract: which certificates
      those are is the content of the pipeline, not of this class. -/
  IsPipelineDerived : MassDerivationCertificate → Prop
  /-- The categorical mass invariant `M(𝔥)|_{q = q₀}` of a certificate. -/
  massInvariant : MassDerivationCertificate → ℝ
  /-- The electron mass scale `m_e` (MeV), CAL-1. -/
  electronMass : ℝ
  /-- **H1.** `m_e ≥ 0`. -/
  electronMass_nonneg : 0 ≤ electronMass
  /-- **H2.** Archimedean realisation: `B = m_e · M(𝔥)` on pipeline output. -/
  realisation : ∀ cert, IsPipelineDerived cert →
    cert.B_pred_MeV = electronMass * massInvariant cert
  /-- **H3.** The categorical mass invariant is non-negative on pipeline output. -/
  massInvariant_nonneg : ∀ cert, IsPipelineDerived cert → 0 ≤ massInvariant cert

/-- **Substrate theorem (S2).** Conditional on
    `AtomKnotMassDerivationConjecture`, a **pipeline-derived** certificate
    satisfies the mass identity.

    Derived from H1–H3 (`B = m_e · M` with both factors non-negative) rather
    than projecting a field. The `IsPipelineDerived` hypothesis is not
    bookkeeping: without it the claim is false, which `not_unrestrictedS2`
    proves. The Yekutieli hypothesis is retained so the statement still
    matches the `.md`, and is shown free by `yekutieli_of_inhabited`; the
    former `2 = 2` collapse hypothesis is retired (2026-12-04). -/
theorem atom_knot_mass_derivation [h : AtomKnotMassDerivationConjecture]
    (cert : MassDerivationCertificate) (hcert : h.IsPipelineDerived cert)
    (T_w : Type u) :
    YekutieliFiniteSliceMultiplicativeTrace T_w →
    MassIdentity cert := by
  -- Ref: [leitner2026] conj:atom-knot-mass-derivation
  intro _
  show cert.B_pred_MeV ≥ 0
  rw [h.realisation cert hcert]
  exact mul_nonneg h.electronMass_nonneg (h.massInvariant_nonneg cert hcert)

/-- The Yekutieli hypothesis is `Nonempty T_w`, discharged by any inhabited
    type — and `MassIdentity cert` does not mention `T_w`, so it cannot be
    doing work either. -/
theorem yekutieli_of_inhabited (T_w : Type*) [Inhabited T_w] :
    YekutieliFiniteSliceMultiplicativeTrace T_w := ⟨default⟩

/-! ## The categorical mass invariant, symbolically

    `M(𝔥) = ν_SDP · [tr_M(T_w) + tower(T_w) + tr_M(C_{dim_q})]` and
    `B(𝔥) = m_e · M(𝔥)`, with every term a free symbol in a commutative
    ring. No evaluated or measured value enters (owner ruling 2026-12-11,
    "Symbolic + remark (Recommended)"). Until 2026-12-11 this section held
    ten per-atom certificates carrying the recorded predictions and the
    AME 2020 values, each closed by `norm_num`; they are kept byte-identical
    in the Recycle Bin at
    `fsh-guts/retired-lean/measured-to-symbolic-2026-12-11/mass-theory/atom-knot-mass-derivation.lean`
    (fsh-guts commit 7726067ad), and the numbers are in
    `rem:atom-knot-mass-derivation-measured-comparison`. -/

section Symbolic

variable {R : Type*} [CommRing R]

/-- The categorical mass invariant `ν_SDP · [tr_M(T_w) + tower(T_w) + tr_M(C_{dim_q})]`
    for a multiplicity `ν` and the three trace terms as symbols. -/
def categoricalMassInvariant (ν : ℕ) (trT tower trC : R) : R :=
  (ν : R) * (trT + tower + trC)

/-- The realised binding `m_e · M(𝔥)`. -/
def realisedBinding (mₑ : R) (ν : ℕ) (trT tower trC : R) : R :=
  mₑ * categoricalMassInvariant ν trT tower trC

/-- The realised binding is additive in the three terms:
    `B = ν·m_e·tr_M(T_w) + ν·m_e·tower(T_w) + ν·m_e·tr_M(C_{dim_q})`. -/
theorem realisedBinding_expand (mₑ : R) (ν : ℕ) (trT tower trC : R) :
    realisedBinding mₑ ν trT tower trC =
      (ν : R) * mₑ * trT + (ν : R) * mₑ * tower + (ν : R) * mₑ * trC := by
  unfold realisedBinding categoricalMassInvariant; ring

/-- Multiplicity `ν` scales the binding: `B(ν) = ν · B(1)`. -/
theorem realisedBinding_nu (mₑ : R) (ν : ℕ) (trT tower trC : R) :
    realisedBinding mₑ ν trT tower trC = (ν : R) * realisedBinding mₑ 1 trT tower trC := by
  unfold realisedBinding categoricalMassInvariant; push_cast; ring

end Symbolic

/-- The realised binding is non-negative when the scale and the three terms
    are (archimedean side: an ordered ring). -/
theorem realisedBinding_nonneg {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (mₑ : R) (ν : ℕ) (trT tower trC : R)
    (hm : 0 ≤ mₑ) (h1 : 0 ≤ trT) (h2 : 0 ≤ tower) (h3 : 0 ≤ trC) :
    0 ≤ realisedBinding mₑ ν trT tower trC := by
  unfold realisedBinding categoricalMassInvariant
  have : (0 : R) ≤ (ν : R) := Nat.cast_nonneg ν
  positivity

/-- **Mass identity from the realisation, for any certificate.** A
    certificate whose prediction is `m_e · M` with `m_e ≥ 0` and `M ≥ 0`
    satisfies `MassIdentity`. Symbols only; this replaces the ten per-atom
    `norm_num` checks. -/
theorem massIdentity_of_realisation (cert : MassDerivationCertificate)
    (mₑ M : ℝ) (hm : 0 ≤ mₑ) (hM : 0 ≤ M) (hB : cert.B_pred_MeV = mₑ * M) :
    MassIdentity cert := by
  show cert.B_pred_MeV ≥ 0
  rw [hB]; exact mul_nonneg hm hM

/-- A certificate with the given name, level, strand count and predicted
    binding; the remaining fields are empty. Used only for `refutingCert`. -/
private def witnessCert (name : String) (Z A : ℕ) (B_pred : ℝ) :
    MassDerivationCertificate :=
  { particle_name := name
    ell := A
    n_0 := Z + A
    T_w_braid_word := []
    closure_knot_name := ""
    nu_SDP_factor := 1
    markov_trace_at_q0_hp50 := ""
    B_pred_MeV := B_pred
    methodology := DerivationMethodology.principledDerivation
    filtration_certificate_path := ""
    jet_order_log_path := ""
    spectral_sequence_collapse_at := 2 }

/-! ## Upstream-substrate-bridge cross-reference (item #5)

    The substrate-axiom dependencies of this file
    (`YekutieliFiniteSliceMultiplicativeTrace T_w`,
    `CategoricalMassInvariantFinite T_w`,
    `MassIdentity cert`) are now ALSO discharged via the
    upstream `QOU.Mathlib.*` infrastructure.  See
    `folio/quantum-observable-universe/lean/QOU/Mathlib/UpstreamSubstrateBridge.lean`
    for the cross-reference theorems:

    * `gb_spectral_collapse_at_E2_discharged R`
    * `wedderburn_iso_n2_to_n6 R q`
    * `archimedean_eval_well_defined f hC hX p` (uniqueness of the
      substrate evaluation; was an existential until 2026-08-21)
    * `yekutieli_finite_slice_discharged G z`
    * `markov_axiom_h{1_to_2, 2_to_3}_discharged q z`
    * `complete_upstream_discharge R q q_ℝ z G z_G` (aggregate
      over all 7 substrate axioms)

    `massIdentity_of_realisation` above derives `MassIdentity` from
    the realisation `B = m_e · M` for any certificate; the bridge is
    documented for downstream consumers who need the substrate-axiom
    layer discharged.

    Cross-reference: `QOU.Mathlib.UpstreamSubstrateBridge`. -/

/-! ## Why S2 needs `IsPipelineDerived`: the unrestricted shape is false

Recorded rather than asserted, because the old class carried exactly this. -/

/-- The **previous** S2 field shape: the mass identity for *every*
    certificate, under the Yekutieli hypothesis. (It also carried the `2 = 2`
    GB-collapse hypothesis, retired 2026-12-04; dropping a hypothesis
    dischargeable by `rfl` changes no logical content.) Kept only as the
    subject of `not_unrestrictedS2`; do not build on it. -/
def UnrestrictedS2 : Prop :=
  ∀ (cert : MassDerivationCertificate) (T_w : Type),
    YekutieliFiniteSliceMultiplicativeTrace T_w →
    MassIdentity cert

/-- **Its hypothesis does no work.** It is dischargeable by `PUnit`, so the
    old shape entails the unconditional claim about every certificate. -/
theorem unrestrictedS2_entails_all (h : UnrestrictedS2)
    (cert : MassDerivationCertificate) : MassIdentity cert :=
  h cert PUnit ⟨PUnit.unit⟩

/-- A certificate the pipeline would never emit: a negative predicted binding
    energy against a zero reference. It is a well-typed
    `MassDerivationCertificate`, which is the point — nothing in the type
    records that a certificate came from the categorical chain. -/
def refutingCert : MassDerivationCertificate :=
  witnessCert "refuting" 0 0 (-1)

/-- **The unrestricted S2 shape is false**, hence the class carrying it had no
    instance and every theorem conditional on it was vacuous.

    Scope: this is a **structural exclusion** about the *encoding*. It says
    nothing about whether the pipeline's own certificates satisfy the mass
    identity. -/
theorem not_unrestrictedS2 : ¬ UnrestrictedS2 := by
  intro h
  have hm := unrestrictedS2_entails_all h refutingCert
  have hneg : (-1 : ℝ) ≥ 0 := hm
  linarith

/-! ## Per-atom Hecke-level mapping (cohort wiring)

    Each AME-validated atom's binding-energy derivation lives in
    a specific Iwahori–Hecke algebra `H_n(q)` with `n` determined
    by the atom's strand count `n_0`:

    | Atom  | n_0 | Hecke H_n(q) | Wenzl cohort |
    |-------|----:|:------------:|:------------:|
    | ²H    |  3  | H_3(q)       | n3_cohort    |
    | ³H    |  4  | H_4(q)       | n4_cohort    |
    | ³He   |  5  | H_5(q)       | n5_cohort    |
    | ⁴He   |  6  | H_6(q)       | n6_cohort    |
    | ⁸Be   |  -  | (compound)   | -            |
    | ¹²C   |  -  | (compound)   | -            |
    | …     |     |              |              |

    The mapping table is recorded as a string-typed function
    (matching the `particle_name` field of the certificate); the
    actual Hecke-level is in the certificate's `n_0` field. -/

/-- The Hecke-algebra level for each witness-validated atom. -/
def heckeLevelForAtom : MassDerivationCertificate → ℕ :=
  fun cert => cert.n_0

/-- The Wenzl cohort name for each witness-validated atom (string
    label tying the certificate to the explicit `WenzlBridgeConcrete`
    cohort).  Maps n_0 → cohort identifier. -/
def cohortNameForAtom (cert : MassDerivationCertificate) : String :=
  match cert.n_0 with
  | 2 => "n2_cohort"
  | 3 => "n3_cohort"
  | 4 => "n4_cohort"
  | 5 => "n5_cohort"
  | 6 => "n6_cohort"
  | 7 => "n7_cohort"
  | 8 => "n8_cohort"
  | _ => "compound (multi-Hecke)"

/-- Pipeline stages (post-revision: single categorical pipeline). -/
inductive PipelineStage where
  | jointTowerSdp                    -- 1 — produces canonical T_w + filtration
  | gbFiltrationCertificate          -- 1b — slicing depth + jet-order log
  | symbolicMarkovTrace              -- 2 — tr_M via Wenzl bridge + q-MN (finite)
  | nuSDPFromWedderburnMultiplicity  -- 3 — ν_SDP from SDP-solution multiplicity (was rhoFromWedderburnMultiplicity)
  | categoricalMassInvariant         -- 4 — M(𝔥) = ν_SDP · m(𝔥) ∈ ℚ(q)
  | archimedeanRealization           -- 5 — q ↦ q_0, multiply by m_e
  | ameCompare                       -- 6 — Δ to AME
  | methodologyTag                   -- 7 — record certificate
  | postArchimedeanNaming            -- 8 — optional: vol-conjecture naming

/-- Pipeline status as of this commit. -/
def pipelineStatus : PipelineStage → String
  | PipelineStage.jointTowerSdp => "GAP — design pending; certificate format locked"
  | PipelineStage.gbFiltrationCertificate => "OK PoC for H_2, H_3 (gb_filtration_jet_tracker.py)"
  | PipelineStage.symbolicMarkovTrace => "OK for n ≤ 12 (Wenzl + q-MN)"
  | PipelineStage.nuSDPFromWedderburnMultiplicity => "GAP — depends on jointTowerSdp"
  | PipelineStage.categoricalMassInvariant => "trivial once 1-3 are in"
  | PipelineStage.archimedeanRealization => "OK — MPFR via SymPy/mpmath at ≥ 50 dps"
  | PipelineStage.ameCompare => "OK — mass-table-ppb witness"
  | PipelineStage.methodologyTag => "OK — methodology-deprecation.witness.json"
  | PipelineStage.postArchimedeanNaming => "OK as borrowed theorem (volume conjecture)"


/-! ## The mass invariant on the actual Markov trace of `H₃(q)` (added 2026-12-11)

The symbolic section above treats `tr_M(T_w)` and `tr_M(C_{dim_q})` as free
symbols.  Here they are the actual Markov trace of `H₃(q)`:
`QOU.Machinery.H3.trM z h` on the Gröbner–Shirshov normal-form module
`Fin 6 → R` (basis `γ, σ₀, σ₁, L₊, L₋, e⁻`, weights `1, z, z, z², z², hz² + z`,
`h = q − q⁻¹`), whose cyclicity and Markov property are proved in that file.
A braid word is reduced to normal form by the right actions of the generators;
an inverse letter acts as `σᵢ⁻¹ = σᵢ − h` (the Hecke relation
`σᵢ² = hσᵢ + 1`).  The tower term stays a symbol: it is transcendental
(a sum of quantum dilogarithms) and has no ring-level value. -/

section ActualTrace

open QOU.Machinery.H3

variable {R : Type*} [CommRing R]

/-- Right action of one braid letter `(i, ε)` on the normal-form module:
    `σ₀` or `σ₁` for `ε = true`, and `σᵢ⁻¹ = σᵢ − h` for `ε = false`. -/
def letterAct (h : R) : Bool × Bool → (Fin 6 → R) → (Fin 6 → R)
  | (false, true), v => mulσ₀ h v
  | (true, true), v => mulσ₁ h v
  | (false, false), v => mulσ₀ h v - h • v
  | (true, false), v => mulσ₁ h v - h • v

/-- The unit `γ = 1` of `H₃(q)` in normal-form coordinates. -/
def nfOne : Fin 6 → R := ![1, 0, 0, 0, 0, 0]

/-- The normal form of the Hecke element `T_w` of a braid word `w` (letters
    `(generator, sign)`, generator `false = σ₀`, `true = σ₁`), read left to
    right. -/
def wordNF (h : R) (w : List (Bool × Bool)) : Fin 6 → R :=
  w.foldl (fun v a => letterAct h a v) nfOne

/-- The inverse letter really inverts the generator: `σ₀ · (σ₀ − h) = 1` on
    the normal-form module (the Hecke relation). -/
theorem letterAct_inv_σ₀ (h : R) (v : Fin 6 → R) :
    letterAct h (false, false) (letterAct h (false, true) v) = v := by
  funext i
  fin_cases i <;> simp [letterAct, mulσ₀]

/-- The categorical mass invariant of a braid word in `H₃(q)`, on the actual
    Markov trace: `ν · [tr_M(T_w) + tower + tr_M(C)]`, for a central (or any)
    element `C` of `H₃(q)` in normal form and a symbolic tower term. -/
def massInvariantH3 (ν : ℕ) (z h : R) (w : List (Bool × Bool)) (tower : R)
    (C : Fin 6 → R) : R :=
  (ν : R) * (trM z h (wordNF h w) + tower + trM z h C)

/-- **The mass identity on the actual traces.**  For every braid word `w` in
    `B₃`, every element `C` of `H₃(q)` and every tower term,
    `M = ν · [tr_M(T_w) + tower + tr_M(C)]` is the categorical mass invariant
    of the symbolic section evaluated on the Markov trace of `H₃(q)`, and the
    two trace terms combine into one trace:
    `M = ν · [tr_M(T_w + C) + tower]`. -/
theorem atom_knot_mass_identity (ν : ℕ) (z h : R) (w : List (Bool × Bool)) (tower : R)
    (C : Fin 6 → R) :
    massInvariantH3 ν z h w tower C =
        categoricalMassInvariant ν (trM z h (wordNF h w)) tower (trM z h C) ∧
      massInvariantH3 ν z h w tower C =
        (ν : R) * (trM z h (wordNF h w + C) + tower) := by
  refine ⟨rfl, ?_⟩
  unfold massInvariantH3
  rw [trM_add]; ring

/-- The realised binding `m_e · M` on the actual traces splits into the three
    contributions `ν m_e tr_M(T_w)`, `ν m_e tower`, `ν m_e tr_M(C)`. -/
theorem atom_knot_binding_expand (mₑ : R) (ν : ℕ) (z h : R) (w : List (Bool × Bool))
    (tower : R) (C : Fin 6 → R) :
    mₑ * massInvariantH3 ν z h w tower C =
      (ν : R) * mₑ * trM z h (wordNF h w) + (ν : R) * mₑ * tower +
        (ν : R) * mₑ * trM z h C := by
  unfold massInvariantH3; ring

/-- The mass invariant is invariant under conjugating the braid element:
    `tr_M(u · T_w) = tr_M(T_w · u)` (cyclicity of the Markov trace), so `M`
    depends on `T_w` only through its class under conjugation. -/
theorem massInvariantH3_trace_cyclic (z h : R) (u v : Fin 6 → R) :
    trM z h (mulNF h u v) = trM z h (mulNF h v u) :=
  trM_cyclic z h u v

/-- Worked value: the electron word `σ₀σ₁σ₀` (Hopf-link closure in `B₃`) has
    normal form `e⁻` and Markov trace `h z² + z`. -/
theorem trM_electron_word (z h : R) :
    trM z h (wordNF h [(false, true), (true, true), (false, true)]) = h * z ^ 2 + z := by
  simp [wordNF, letterAct, nfOne, trM, TRM, mulσ₀, mulσ₁, Fin.sum_univ_succ]

/-- Worked value: the trefoil word `σ₀³` has Markov trace `h + (1 + h²) z`. -/
theorem trM_trefoil_word (z h : R) :
    trM z h (wordNF h [(false, true), (false, true), (false, true)]) =
      h + (1 + h ^ 2) * z := by
  simp [wordNF, letterAct, nfOne, trM, TRM, mulσ₀, Fin.sum_univ_succ]; ring

end ActualTrace

end QOU.BraidKnot
