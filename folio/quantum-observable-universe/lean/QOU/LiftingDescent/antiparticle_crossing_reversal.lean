import QOU.Core.MarkovTraceClaim
import Mathlib.Algebra.Group.Basic
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.Ring
import QOU.BraidsAndKnots.TwoTimeReversals
import Mathlib.Tactic.Group

/-!
# QOU.Torsion.antiparticle_crossing_reversal

**Canonical declaration** for content block referenced by
`qou:QOU.Torsion.antiparticle_crossing_reversal`.

This module states the manuscript claim over a context class so the `lean.ref` URI resolves to a real, compiling declaration in the `qou` Lake package (§3b-conditional). See the declaration docstring below for what the term discharges versus what is carried as a context-class axiom.
-/

namespace QOU.Torsion


/-- Abstract context for the `antiparticle_crossing_reversal` claim — manuscript-themed
    typed fields below; `holds` carries the residual `Prop` claim. -/
class AntiparticleCrossingReversalContext extends QOU.Shared.MarkovTraceContext where
  /-- Crossing energy of a hadron, valued in the inherited coefficient ring
      `R` of the parent Markov-trace context: the crossing energy is read off
      the Hecke crossing coefficients, so it is a Laurent expression in `q`
      and the bar-involution `q ↔ q⁻¹` acts on it inside `R`. -/
  E_cross : R
  /-- Crossing energy of the corresponding antihadron. -/
  E_cross_anti : R
  /-- Crossing energy evaluated under `q ↔ q⁻¹` swap. -/
  E_cross_bar : R
  /-- Braid type (for the mirror operation). -/
  Braid : Type
  /-- Braid representative of a hadron and its mirror image. -/
  β_hadron : Braid
  β_anti : Braid
  /-- Mirror involution `σ ↦ σ⁻¹` on braids. -/
  mirror : Braid → Braid
  /-- Coulomb charge of a hadron and its antihadron. -/
  Q_charge : R
  Q_charge_anti : R
  /-- Topological (relational) mass of a hadron and its antihadron.  This is
      the *relational* mass — a knot-type invariant, not an archimedean MeV
      value — so it too lives in `R`. -/
  m_topological : R
  m_topological_anti : R
  /-- Proposition: antiparticle crossing reversal holds. -/
  crossing_reversal_holds : Prop
  /-- Hypothesis that crossing reversal is active. -/
  reversal_active : crossing_reversal_holds
  /-- Manuscript sub-claim (i) — Crossing reversal defines the
      antihadron via the braid-mirror involution: `β_anti = mirror β`. -/
  impl_crossing_reversal_defines :
    crossing_reversal_holds →
    β_anti = mirror β_hadron ∧ ∀ b : Braid, mirror (mirror b) = b
  /-- Manuscript sub-claim (ii) — Crossing energy sign reversal under
      `q ↔ q⁻¹`: `E_cross(𝔋^σ) = −E_cross(𝔋)|_{q ↔ q⁻¹}`. -/
  impl_crossing_energy_sign :
    haveI := ringR; crossing_reversal_holds → E_cross_anti = - E_cross_bar
  /-- Manuscript sub-claim (iii) — Coulomb charge reversal:
      `Q(𝔋^σ) = −Q(𝔋)`. -/
  impl_coulomb_charge_reversal :
    haveI := ringR; crossing_reversal_holds → Q_charge_anti = - Q_charge
  /-- Manuscript sub-claim (iv) — Topological mass invariance: the mirror
      preserves the knot type so `m_topological(𝔋^σ) = m_topological(𝔋)`. -/
  impl_topological_mass_invariance : crossing_reversal_holds → m_topological_anti = m_topological

/-- **Content statement** (from manuscript):

Let $T_{2,3}$ be the left trefoil (the electron generator) and
$T_{2,3}^{\sigma}$ its mirror image (all crossings reversed).

    The Lean encoding below states the manuscript claim over a context class and discharges it from the class's fields (§3b-conditional). The declaration type-checks as a complete term; the substantive mathematical content is carried by the context-class axioms, and a full derivation from substrate primitives remains pending. -/
-- Ref: [leitner2026] quantum-observable-universe/archimedean-universe/antiparticle-crossing-reversal.ts
theorem antiparticle_crossing_reversal [ctx : AntiparticleCrossingReversalContext] :
    (ctx.β_anti = ctx.mirror ctx.β_hadron ∧
     ∀ b : ctx.Braid, ctx.mirror (ctx.mirror b) = b) ∧
    (haveI := ctx.ringR; ctx.E_cross_anti = - ctx.E_cross_bar) ∧
    (haveI := ctx.ringR; ctx.Q_charge_anti = - ctx.Q_charge) ∧
    ctx.m_topological_anti = ctx.m_topological :=
  ⟨ctx.impl_crossing_reversal_defines ctx.reversal_active,
   ctx.impl_crossing_energy_sign ctx.reversal_active,
   ctx.impl_coulomb_charge_reversal ctx.reversal_active,
   ctx.impl_topological_mass_invariance ctx.reversal_active⟩


namespace AntiparticleMirror

/-- A braid word: letters `(i, ε)` stand for `σᵢ` (`ε = true`) or `σᵢ⁻¹`. -/
-- Ref: [leitner2026] knots-particles-confinement/antiparticle-crossing-reversal-proof.md
abbrev BraidWord := List (ℕ × Bool)

/-- The mirror `σᵢ^ε ↦ σᵢ^{−ε}`, letters kept in order. -/
-- Ref: [leitner2026] knots-particles-confinement/antiparticle-crossing-reversal-proof.md
def mirrorWord (w : BraidWord) : BraidWord := w.map fun l => (l.1, !l.2)

/-- Evaluate a braid word in any group with chosen generator images. -/
-- Ref: [leitner2026] knots-particles-confinement/antiparticle-crossing-reversal-proof.md
def evalWord {G : Type*} [Group G] (g : ℕ → G) (w : BraidWord) : G :=
  (w.map fun l => if l.2 then g l.1 else (g l.1)⁻¹).prod

/-- Braid inversion is the mirror followed by word reversal (time reversal):
    `β⁻¹ = (β^σ)^R` in any group
    (item 1, word part; trace agreement then follows from word-reversal
    invariance of the Markov trace, `prop:t-from-trace-cyclicity`). -/
-- Ref: [leitner2026] knots-particles-confinement/antiparticle-crossing-reversal-proof.md
theorem evalWord_inv {G : Type*} [Group G] (g : ℕ → G) (w : BraidWord) :
    (evalWord g w)⁻¹ = evalWord g (mirrorWord w).reverse := by
  induction w with
  | nil => simp [evalWord, mirrorWord]
  | cons l w ih =>
    simp only [evalWord, mirrorWord, List.map_cons, List.prod_cons, mul_inv_rev,
      List.reverse_cons, List.map_append, List.prod_append, List.map_reverse] at ih ⊢
    rw [ih]
    cases l.2 <;> simp

/-- On a palindrome (e.g. the electron `σ₀σ₁σ₀`) mirror and braid inversion agree as words. -/
-- Ref: [leitner2026] knots-particles-confinement/antiparticle-crossing-reversal-proof.md
theorem mirrorWord_reverse_of_palindrome (w : BraidWord) (hw : w.reverse = w) :
    (mirrorWord w).reverse = mirrorWord w := by
  unfold mirrorWord; rw [← List.map_reverse, hw]

/-- Crossing energy `𝔈 = n₊ q − n₋ q⁻¹` (`def:crossing-energy`), `q` a unit. -/
-- Ref: [leitner2026] knots-particles-confinement/antiparticle-crossing-reversal-proof.md
def crossingEnergy {R : Type*} [CommRing R] (q : Rˣ) (np nm : ℕ) : R :=
  (np : R) * q - (nm : R) * ((q⁻¹ : Rˣ) : R)

/-- Item 2: the mirror swaps `n₊, n₋`, and `𝔈(𝔥^σ) = −𝔈(𝔥)|_{q ↔ q⁻¹}`. -/
-- Ref: [leitner2026] knots-particles-confinement/antiparticle-crossing-reversal-proof.md
theorem crossingEnergy_mirror {R : Type*} [CommRing R] (q : Rˣ) (np nm : ℕ) :
    crossingEnergy q nm np = -crossingEnergy q⁻¹ np nm := by
  unfold crossingEnergy; rw [inv_inv]; ring

/-- Twice the Coulomb charge, `2Q = n₊ − n₋` (`def:coulomb-charge`); doubled so
    that no division by `2` is needed. -/
-- Ref: [leitner2026] knots-particles-confinement/antiparticle-crossing-reversal-proof.md
def twiceCoulombCharge {R : Type*} [CommRing R] (np nm : ℕ) : R := (np : R) - nm

/-- Item 3: the mirror negates the Coulomb charge. -/
-- Ref: [leitner2026] knots-particles-confinement/antiparticle-crossing-reversal-proof.md
theorem twiceCoulombCharge_mirror {R : Type*} [CommRing R] (np nm : ℕ) :
    twiceCoulombCharge (R := R) nm np = -twiceCoulombCharge np nm := by
  unfold twiceCoulombCharge; ring

/-- `2Q` multiplies the symmetric weight `q + q⁻¹`; the crossing count
    `n₊ + n₋`, which the mirror fixes, multiplies `q − q⁻¹`. -/
-- Ref: [leitner2026] knots-particles-confinement/antiparticle-crossing-reversal-proof.md
theorem crossingEnergy_channels {R : Type*} [CommRing R] (q : Rˣ) (np nm : ℕ) :
    2 * crossingEnergy q np nm
      = twiceCoulombCharge np nm * ((q : R) + ((q⁻¹ : Rˣ) : R))
        + ((np : R) + nm) * ((q : R) - ((q⁻¹ : Rˣ) : R)) := by
  unfold crossingEnergy twiceCoulombCharge; ring

/-- **Antiparticle crossing reversal**, items 1–3 of
    [`prop:antiparticle-crossing-reversal`], over any commutative ring. Item 4
    (volume of the mirror complement) is the classical fact that an
    orientation-reversing homeomorphism of `S³` preserves hyperbolic volume; it
    is cited, not formalised here. Replaces `antiparticle_crossing_reversal`,
    whose conjuncts were context-class fields. -/
-- Ref: [leitner2026] knots-particles-confinement/antiparticle-crossing-reversal-proof.md
theorem antiparticle_crossing_reversal_of_words {R : Type*} [CommRing R] :
    (∀ {G : Type} [Group G] (g : ℕ → G) (w : BraidWord),
        (evalWord g w)⁻¹ = evalWord g (mirrorWord w).reverse) ∧
    (∀ w : BraidWord, w.reverse = w → (mirrorWord w).reverse = mirrorWord w) ∧
    (∀ (q : Rˣ) (np nm : ℕ), crossingEnergy q nm np = -crossingEnergy q⁻¹ np nm) ∧
    (∀ np nm : ℕ, twiceCoulombCharge (R := R) nm np = -twiceCoulombCharge np nm) ∧
    (∀ (q : Rˣ) (np nm : ℕ), 2 * crossingEnergy q np nm
      = twiceCoulombCharge np nm * ((q : R) + ((q⁻¹ : Rˣ) : R))
        + ((np : R) + nm) * ((q : R) - ((q⁻¹ : Rˣ) : R))) :=
  ⟨fun g w => evalWord_inv g w, mirrorWord_reverse_of_palindrome,
    crossingEnergy_mirror, twiceCoulombCharge_mirror, crossingEnergy_channels⟩

/-! ## Items 1–3 of the statement, with the trace and conjugacy parts -/

/-- The proton's Borromean word `(σ₀σ₁⁻¹)³` in `B₃`. -/
-- Ref: [leitner2026] knots-particles-confinement/antiparticle-crossing-reversal.md (item 3)
def protonWord : BraidWord := [(0, true), (1, false), (0, true), (1, false), (0, true), (1, false)]

/-- The half twist `Δ = σ₀σ₁σ₀` swaps the two generators by conjugation:
    `Δ σ₀ Δ⁻¹ = σ₁` and `Δ σ₁ Δ⁻¹ = σ₀`, given the braid relation. -/
-- Ref: [kassel2008] Kassel & Turaev, Braid Groups, GTM 247, §1.3 (the Garside element)
theorem halfTwist_conj {G : Type*} [Group G] (a b : G) (hab : a * b * a = b * a * b) :
    (a * b * a) * a * (a * b * a)⁻¹ = b ∧ (a * b * a) * b * (a * b * a)⁻¹ = a := by
  have h0 : (a * b * a) * a = b * (a * b * a) :=
    calc (a * b * a) * a = (b * a * b) * a := by rw [hab]
      _ = b * (a * b * a) := by simp only [mul_assoc]
  have h1 : (a * b * a) * b = a * (a * b * a) :=
    calc (a * b * a) * b = a * (b * a * b) := by simp only [mul_assoc]
      _ = a * (a * b * a) := by rw [hab]
  exact ⟨mul_inv_eq_of_eq_mul h0, mul_inv_eq_of_eq_mul h1⟩

/-- **The proton word is conjugate to its mirror** in any quotient of the free group on
    `σ₀, σ₁` satisfying the braid relation (so in `B₃`): `c (σ₀σ₁⁻¹)³ c⁻¹ = (σ₀⁻¹σ₁)³`
    with `c = σ₀⁻¹ Δ`. -/
-- Ref: [leitner2026] knots-particles-confinement/antiparticle-crossing-reversal.md (item 3)
theorem proton_mirror_conj {G : Type*} [Group G] (g : ℕ → G)
    (hbr : g 0 * g 1 * g 0 = g 1 * g 0 * g 1) :
    ∃ c : G, c * evalWord g protonWord * c⁻¹ = evalWord g (mirrorWord protonWord) := by
  obtain ⟨h0, h1⟩ := halfTwist_conj (g 0) (g 1) hbr
  set Δ := g 0 * g 1 * g 0
  refine ⟨(g 0)⁻¹ * Δ, ?_⟩
  have hinv : Δ * (g 1)⁻¹ * Δ⁻¹ = (g 0)⁻¹ := by
    have : Δ * (g 1)⁻¹ * Δ⁻¹ = (Δ * g 1 * Δ⁻¹)⁻¹ := by group
    rw [this, h1]
  have e : evalWord g protonWord = (g 0 * (g 1)⁻¹) ^ 3 := by
    simp [evalWord, protonWord, pow_succ, mul_assoc]
  have key : Δ * evalWord g protonWord * Δ⁻¹ = (g 1 * (g 0)⁻¹) ^ 3 := by
    rw [e, ← conj_pow]
    congr 1
    calc Δ * (g 0 * (g 1)⁻¹) * Δ⁻¹ = (Δ * g 0 * Δ⁻¹) * (Δ * (g 1)⁻¹ * Δ⁻¹) := by group
      _ = g 1 * (g 0)⁻¹ := by rw [h0, hinv]
  have em : evalWord g (mirrorWord protonWord) = ((g 0)⁻¹ * g 1) ^ 3 := by
    simp [evalWord, mirrorWord, protonWord, pow_succ, mul_assoc]
  have hc : (g 0)⁻¹ * Δ * evalWord g protonWord * ((g 0)⁻¹ * Δ)⁻¹
      = (g 0)⁻¹ * (Δ * evalWord g protonWord * Δ⁻¹) * g 0 := by group
  rw [em, hc, key]
  simp only [pow_succ, pow_zero, one_mul]
  group

/-- **`prop:antiparticle-crossing-reversal`, items 1–3.** Over any commutative ring `R`:

1. *(trace agreement)* on every Markov trace `t` of a Hecke family, for every strand count,
   the mirror word and the braid-inverted word take the same value
   (`QOU.BraidsAndKnots.TwoTimeReversals.markov_cpt_eq_mirror`, via word-reversal invariance,
   `prop:t-from-trace-cyclicity`); braid inversion is the group inverse; on palindromes such as
   the electron the mirror *is* the inverse word;
2. *(crossing energy)* `𝔈(𝔥^σ) = −𝔈(𝔥)|_{q ↔ q⁻¹}`;
3. *(Coulomb charge)* `2Q` is the coefficient of `q + q⁻¹` in `2𝔈` and changes sign under the
   mirror; the proton word `(σ₀σ₁⁻¹)³` is conjugate to its mirror in `B₃`, hence takes the same
   value under every class function (in particular every trace).

Item 4 (volume / topological mass of the mirror) is not part of this declaration. -/
-- Ref: [leitner2026] knots-particles-confinement/antiparticle-crossing-reversal.md
theorem antiparticle_crossing_reversal_items_1_3 {R : Type*} [CommRing R] :
    -- item 1
    (∀ {N : ℕ} {a b : R} {A : Type} [Ring A] [Algebra R A] {s : ℕ → A},
      QOU.IwahoriHecke.JonesNormalForm.HeckeFamily N a b s →
      ∀ (z : R) (t : A →ₗ[R] R), t 1 = 1 → (∀ x y : A, t (x * y) = t (y * x)) →
      (∀ k, k < N → ∀ x ∈ Algebra.adjoin R (s '' Set.Iio k), t (x * s k) = z * t x) →
      ∀ (α β : Bool → R) (w : List (Fin N × Bool)),
        t (QOU.IwahoriHecke.MarkovTraceSymmetries.evalWord α β s
            (QOU.IwahoriHecke.MarkovTraceSymmetries.cpt w))
          = t (QOU.IwahoriHecke.MarkovTraceSymmetries.evalWord α β s
            (QOU.IwahoriHecke.MarkovTraceSymmetries.mirror w))) ∧
    (∀ {G : Type} [Group G] (g : ℕ → G) (w : BraidWord),
        (evalWord g w)⁻¹ = evalWord g (mirrorWord w).reverse) ∧
    (∀ w : BraidWord, w.reverse = w → (mirrorWord w).reverse = mirrorWord w) ∧
    -- item 2
    (∀ (q : Rˣ) (np nm : ℕ), crossingEnergy q nm np = -crossingEnergy q⁻¹ np nm) ∧
    -- item 3
    (∀ np nm : ℕ, twiceCoulombCharge (R := R) nm np = -twiceCoulombCharge np nm) ∧
    (∀ (q : Rˣ) (np nm : ℕ), 2 * crossingEnergy q np nm
      = twiceCoulombCharge np nm * ((q : R) + ((q⁻¹ : Rˣ) : R))
        + ((np : R) + nm) * ((q : R) - ((q⁻¹ : Rˣ) : R))) ∧
    (∀ {G : Type} [Group G] (g : ℕ → G), g 0 * g 1 * g 0 = g 1 * g 0 * g 1 →
      (∃ c : G, c * evalWord g protonWord * c⁻¹ = evalWord g (mirrorWord protonWord)) ∧
      ∀ {X : Type} (f : G → X), (∀ x y : G, f (x * y) = f (y * x)) →
        f (evalWord g (mirrorWord protonWord)) = f (evalWord g protonWord)) := by
  refine ⟨fun hs z t ht1 hcyc hmark α β w =>
      QOU.BraidsAndKnots.TwoTimeReversals.markov_cpt_eq_mirror hs z t ht1 hcyc hmark α β w,
    fun g w => evalWord_inv g w, mirrorWord_reverse_of_palindrome,
    crossingEnergy_mirror, twiceCoulombCharge_mirror, crossingEnergy_channels, ?_⟩
  intro G _ g hbr
  obtain ⟨c, hc⟩ := proton_mirror_conj g hbr
  refine ⟨⟨c, hc⟩, fun f hf => ?_⟩
  rw [← hc, hf, ← mul_assoc, inv_mul_cancel, one_mul]

end AntiparticleMirror

end QOU.Torsion
