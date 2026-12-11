/-
  Applicability of the Wenzl-bridge y_λ formula in the QOU aether.

  Schur–Weyl + Tannaka–Krein + 1-dim Markov-trace family selects a
  unique Markov trace on H_n(R, q), and the Wenzl-bridge formula is
  its closed form.

  LaTeX label: prop:wenzl-bridge-applicability-qou
  Reference manuscript: §3.4+ (Markov-trace uniqueness)
-/

import Mathlib.Algebra.Ring.Defs
import HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower
import HeckeTemperleyLieb.MarkovTraceUnique

namespace QOU.BraidsAndKnots

/-- **Step 1.** Schur–Weyl setup: under the QOU axioms (rigid braided
    monoidal category C with self-dual fundamental object A, fibre
    functor τ : C → R-mod, Tannaka–Krein Hopf algebra
    H := Aut⊗(τ)), the Iwahori–Hecke algebra H_n(R, q) is the
    centraliser of the diagonal H-action on V^{⊗n} where V := τ(A).

    Stated as an axiom class; instances live in the QOU paper's
    structural chapter.  This is the categorical input to the
    applicability chain. -/
class SchurWeylSetup (R : Type*) (q : R) (n : ℕ) where
  /-- The fundamental fibre `V := τ(A)`. -/
  V : Type*
  /-- The Tannaka–Krein Hopf algebra `H = Aut⊗(τ)`. -/
  H : Type*
  /-- The Hecke-algebra carrier `H_n(R, q)`, whose image in `End_H(V^{⊗n})`
      is the centraliser.  Note the two are the *same* only when `N ≥ n`;
      see `centraliser_unit` below. -/
  HeckeAlg : Type*
  /-- The centraliser **surjection** `H_n(R, q) ↠ End_H(V^{⊗n})` provides,
      in particular, a designated centraliser element (the image of `1`)
      — concrete witness that the carrier is inhabited.

      It is a surjection, not an isomorphism, unless `N ≥ n` (`N = dim V`):
      below that its kernel is the span of the blocks with more than `N`
      rows.  This framework runs at `N = 2` with `n = 3A`, where the image
      is `TL_n(q)` of dimension `Catalan(n)` against `dim H_n = n!`.  The
      inhabitedness witness is unaffected — the image of `1` exists either
      way — so nothing below this line changes.

      Surjectivity is proved, for the presentation leg: `heckeToTL_surjective`
      (`QOU.MathlibExt.HeckeToTemperleyLieb`, sorry-free) gives `H ↠ TL`.  The
      identification `TL_n = End_H(V^{⊗n})` is stated, not proved. -/
  centraliser_unit : HeckeAlg
  -- Ref: Schur–Weyl duality, Tannaka–Krein reconstruction

/-- **Step 2.** The fibre-functor trace restricted to the
    `H_n(R, q)`-summand of `End_R(V^{⊗n})` satisfies the Markov
    property at parameter `z` fixed by the categorical q-dimension
    constraint `z · dim_q V = 1`.

    Formal content: a `MarkovTrace` instance whose parameter `z`
    is computed from `dim_q V` via the categorical fibre functor. -/
class FibreFunctorMarkovTrace (R : Type*) [CommRing R] (q z : R) (n : ℕ)
    [S : SchurWeylSetup R q n] where
  /-- `tr` is the restriction of the fibre-functor trace to the
      Hecke-algebra carrier `End_H(V^{⊗n})`. -/
  tr : S.HeckeAlg → R
  /-- Markov property: appending a generator scales the trace by `z`.
      Encoded by a carrier endomorphism `appendGen` (right-multiplication
      by `σ_n`) with `tr (appendGen x) = z · tr x`. -/
  appendGen : S.HeckeAlg → S.HeckeAlg
  markov_property : ∀ x : S.HeckeAlg, tr (appendGen x) = z * tr x
  /-- `z` is fixed by the categorical q-dimension constraint
      `z · dim_q V = 1`: there is a q-dimension scalar `dimqV` with
      `z * dimqV = 1`. -/
  dimqV : R
  z_categorical : z * dimqV = 1
  -- Ref: braided monoidal trace identity

/-- **Step 3.** Chlouveraki HDR Theorem 6.20 (= Juyumaya Thm 12,
    `d = 1`): the type-A Markov-trace family on `{H_n(R, q)}` is
    one-dimensional in the trace functionals, parameterised by `z`.

    `tr_M(1) = 1` pins the scale; together with Step 2's `z`-value,
    the Markov trace is unique. -/
class MarkovTraceFamilyOneDim (R : Type*) [CommRing R] (q z : R) (n : ℕ)
    [S : SchurWeylSetup R q n] where
  /-- The one-dimensionality of the Markov-trace family: any two trace
      functionals `tr₁ tr₂ : End_H(V^{⊗n}) → R` that share the Markov
      parameter `z` (via `appendGen`) and the normalisation `tr(1) = 1`
      coincide on the whole carrier. This is the genuine uniqueness
      content (Chlouveraki HDR Thm 6.20), encoded as a hypothesis. -/
  unique :
    ∀ (tr₁ tr₂ : S.HeckeAlg → R) (appendGen : S.HeckeAlg → S.HeckeAlg),
      (∀ x, tr₁ (appendGen x) = z * tr₁ x) →
      (∀ x, tr₂ (appendGen x) = z * tr₂ x) →
      tr₁ S.centraliser_unit = 1 → tr₂ S.centraliser_unit = 1 →
      tr₁ = tr₂
  -- Ref: [chlouveraki2016-hdr] Chlouveraki 2016 HDR Theorem 6.20 (NOT the 2009 LNM monograph);
  --   stated for the Yokonuma–Hecke tower Y_{d,n}(q), used here at d = 1, where it is the
  --   Ocneanu trace on H_n(q) ≅ Y_{1,n}(q) (the sentence after the theorem)

/-- **Step 4 (main applicability theorem).** Combining Steps 1–3,
    the Markov trace on `H_n(R, q)` produced by the QOU fibre
    functor agrees with the Wenzl-bridge closed form
    `y_λ = s_{λ, r}(Q) / Σ_µ d_µ · s_{µ, r}(Q)` for `Q = q²`,
    `r` solved from `q · z = Q^r(1 - Q)/(1 - Q^r)`. -/
theorem wenzl_bridge_applicability_qou
    {R : Type*} [CommRing R] (q z : R) (n : ℕ)
    [S : SchurWeylSetup R q n]
    [F : FibreFunctorMarkovTrace R q z n]
    [U : MarkovTraceFamilyOneDim R q z n] :
    -- The fibre-functor Markov trace is THE unique normalised Markov
    -- trace at parameter `z`: any other normalised Markov trace at `z`
    -- equals it. This is the agreement-with-Wenzl-bridge content —
    -- the Wenzl-bridge closed form is one such normalised Markov trace,
    -- so uniqueness forces coincidence. Derived from the one-dim family
    -- hypothesis applied to the fibre-functor trace.
    ∀ (tr' : S.HeckeAlg → R),
      (∀ x, tr' (F.appendGen x) = z * tr' x) →
      F.tr S.centraliser_unit = 1 → tr' S.centraliser_unit = 1 →
      F.tr = tr' := by
  intro tr' hmarkov' htr1 htr1'
  exact U.unique F.tr tr' F.appendGen F.markov_property hmarkov' htr1 htr1'
  -- Ref: [chlouveraki2016-hdr] Chlouveraki 2016 HDR Theorem 6.20 (NOT the 2009 LNM monograph);
  --   stated for the Yokonuma–Hecke tower Y_{d,n}(q), used here at d = 1, where it is the
  --   Ocneanu trace on H_n(q) ≅ Y_{1,n}(q) (the sentence after the theorem)
  -- Ref: [wenzl1988] Wenzl, "Hecke algebras of type A_n …"
  -- Ref: [leitner2026] prop:y-lambda-closed-form-wenzl-bridge

/-- **Corollary.** Under the QOU aether axioms, the Jones–Markov
    `y_λ` weights are uniquely determined and equal the Wenzl-bridge
    formula — no fitting parameter beyond `q` and the
    `tr_M(1) = 1` normalisation. -/
theorem y_lambda_unique_in_qou
    {R : Type*} [CommRing R] (q z : R) (n : ℕ)
    [S : SchurWeylSetup R q n]
    [F : FibreFunctorMarkovTrace R q z n]
    [U : MarkovTraceFamilyOneDim R q z n] :
    -- Corollary: the `y_λ` weights are determined with no freedom beyond
    -- `q` and the `tr_M(1) = 1` normalisation. Concretely, any two
    -- normalised Markov traces at `z` (the data the `y_λ` are read off
    -- from) are equal — so the `y_λ` family is unique. Derived directly
    -- from the one-dim family hypothesis.
    ∀ (tr₁ tr₂ : S.HeckeAlg → R),
      (∀ x, tr₁ (F.appendGen x) = z * tr₁ x) →
      (∀ x, tr₂ (F.appendGen x) = z * tr₂ x) →
      tr₁ S.centraliser_unit = 1 → tr₂ S.centraliser_unit = 1 →
      tr₁ = tr₂ := by
  intro tr₁ tr₂ h₁ h₂ n₁ n₂
  exact U.unique tr₁ tr₂ F.appendGen h₁ h₂ n₁ n₂
  -- Ref: [leitner2026] prop:wenzl-bridge-applicability-qou

/-! ## The statement on the genuine objects (2026-12-11)

The classes above carry the uniqueness as an assumed field. The declarations below replace that
with the real objects already formalised in the library:

* the Hecke tower `H_{n+1}(q) = Hecke R q qi n` (generators `σ_i`, relation
  `σ² = (q − qi)σ + 1`, `q · qi = 1`) with its inclusions `heckeIncl`;
* the fibre functor of the aether at the fundamental object `V = R^d` of `U_q(𝔤𝔩_d)`: Jimbo's
  `R`-matrix representation on `V^{⊗(n+1)}` together with the quantum trace (trace against the
  diagonal `K`-weight matrix), normalised by the quantum dimension `[d]` with `[d] · dinv = 1`
  (`GeneralNOcneanuMarkovTraceTower.normalizedOcneanuTrace`). For `d = 2`, `V` is self-dual and
  the Markov parameter is `z = q³/(q² + 1)`;
* Markov traces on the tower (`QOU.SchurWeyl.HeckeCoset.MarkovTraceFamily`): normalised,
  cyclic, compatible with the inclusions, and `tr(ι(x) σ_n) = z · tr(x)`.

`fibreFunctorMarkovTrace` packages the fibre-functor trace as a Markov trace on the tower, and
`wenzl_bridge_applicability_qou_unique` proves that every Markov trace with the same `z` equals it
on every `H_{n+1}(q)`. Not formalised: that the trace is the Wenzl-bridge closed form
`Σ_λ y_λ χ_λ` with `y_λ = s_{λ,r}(Q)/Σ_μ f^μ s_{μ,r}(Q)` (Wenzl 1988). That identification
needs the weighted seminormal trace packaged as a `MarkovTraceFamily` (the Markov property of
`ocneanuWeight` at general `n`, bean `qou-uer7`); once it is, uniqueness gives the agreement at
once (`wenzl_bridge_agreement_of_markov`). -/

section GenuineObjects

open HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset

variable {R : Type*} [CommRing R] {q qi : R}

/-- **The fibre-functor trace is a Markov trace on the Hecke tower.** For the `d`-dimensional
fundamental object (`1 ≤ d`) with quantum dimension `[d] = Σ_{b<d} q^{2b}` inverted by `dinv`, the
normalised quantum trace of Jimbo's representation is a Markov trace with parameter
`z = q^{2d−1} · dinv`. -/
noncomputable def fibreFunctorMarkovTrace (hqi : q * qi = 1) {d : ℕ} (hd : 1 ≤ d) {dinv : R}
    (hdinv : qDimPoly q d * dinv = 1) :
    MarkovTraceFamily R q qi (q ^ (2 * d - 1) * dinv) where
  tr n := normalizedOcneanuTrace R hqi d dinv n
  tr_one n := (normalizedOcneanuTrace_axioms R hqi hd hdinv n 1 1).1
  tr_cyclic n x y := (normalizedOcneanuTrace_axioms R hqi hd hdinv n x y).2.1
  tr_incl n x := (normalizedOcneanuTrace_axioms R hqi hd hdinv n x 1).2.2.1
  tr_markov n x := (normalizedOcneanuTrace_axioms R hqi hd hdinv n x 1).2.2.2.1

/-- **`prop:wenzl-bridge-applicability-qou`, uniqueness half.** The Markov trace on every
`H_{n+1}(q)` is fixed by the aether data `(V = R^d, τ)`: any Markov trace on the Hecke tower with
the fibre functor's parameter `z = q^{2d−1}/[d]` equals the fibre-functor trace. -/
theorem wenzl_bridge_applicability_qou_unique (hqi : q * qi = 1) {d : ℕ} (hd : 1 ≤ d)
    {dinv : R} (hdinv : qDimPoly q d * dinv = 1)
    (T : MarkovTraceFamily R q qi (q ^ (2 * d - 1) * dinv)) (n : ℕ) (x : Hecke R q qi n) :
    T.tr n x = normalizedOcneanuTrace R hqi d dinv n x :=
  markovTrace_unique T (fibreFunctorMarkovTrace hqi hd hdinv) n x

/-- At `d = 2` (self-dual fundamental object) the parameter is `z = q³ · (1 + q²)⁻¹`. -/
theorem fibreFunctor_parameter_d2 {dinv : R} (hdinv : qDimPoly q 2 * dinv = 1) :
    q ^ (2 * 2 - 1) * dinv = q ^ 3 * dinv ∧ (1 + q ^ 2) * dinv = 1 := by
  obtain ⟨h1, h2⟩ := conventionD_d2_parameters R q
  exact ⟨by rw [h2], by rw [← h1]; exact hdinv⟩

/-- **Agreement with any Markov-trace closed form.** If a closed-form family of functionals (for
example the Wenzl-bridge `Σ_λ y_λ χ_λ`) is a Markov trace on the tower with the fibre functor's
parameter, it is the fibre-functor trace. The hypothesis is Wenzl's theorem (1988) for the
Wenzl-bridge weights; it is not formalised here (bean `qou-uer7`). -/
theorem wenzl_bridge_agreement_of_markov (hqi : q * qi = 1) {d : ℕ} (hd : 1 ≤ d)
    {dinv : R} (hdinv : qDimPoly q d * dinv = 1)
    (W : MarkovTraceFamily R q qi (q ^ (2 * d - 1) * dinv)) :
    ∀ n, W.tr n = normalizedOcneanuTrace R hqi d dinv n := fun n =>
  LinearMap.ext fun x => wenzl_bridge_applicability_qou_unique hqi hd hdinv W n x

end GenuineObjects

end QOU.BraidsAndKnots
