import Mathlib.Tactic

/-!
# QOU.Observations.ConditionalRowConjectures — five hypotheses of conditional scorecard rows

Conjecture carriers for five Conditional rows of the accuracy scorecard that had no paper
conjecture. Owner, 2026-12-04: "condtional needs conjecture in a paper and llinked in things like
accuracy dashboard... conditonallity should be clear"; the five drafts were adopted as written by
the owner's card tap the same day.

Each class is a primary conjecture (§3b-cond) with no instance; the theorems below take it as an
instance hypothesis. The file is generic over a ring or field and uses no measured value.

* `RuledTraceBond` — `conj:ruled-trace-deuteron-bond`
* `ColourFidelityBondPremise` — `conj:colour-fidelity-bond-premise`
* `SeifertIsGramJacobian` — `conj:seifert-gram-jacobian`
* `UniformSphereFccCharge` — `conj:uniform-sphere-fcc-charge`
* `AlphaPreformationUnity` — `conj:alpha-preformation-unity`
-/

namespace QOU.Observations.ConditionalRowConjectures

/-! ## Ruled trace of the γγ bond -/

/-- **Conjecture (no instance).** The γγ bond between two nucleons is the ruled word
`ruledWord` (the braid word `V(2)³ = (σ₂σ₃⁻¹)³`), and the binding of the bonded pair is its
convention-D Markov trace `tr` times the tower energy factor `tower`. -/
class RuledTraceBond {B R : Type*} [CommRing R] (tr : B → R) (bond ruledWord : B)
    (tower binding : R) : Prop where
  bond_eq : bond = ruledWord
  binding_eq : binding = tower * tr bond

theorem binding_eq_ruled {B R : Type*} [CommRing R] {tr : B → R} {bond ruledWord : B}
    {tower binding : R} [h : RuledTraceBond tr bond ruledWord tower binding] :
    binding = tower * tr ruledWord := by
  rw [h.binding_eq, h.bond_eq]

/-! ## Colour-fidelity binding under the bond premise -/

/-- Integer power over a commutative ring, with negative exponents through `Ring.inverse`.
Over a field it is the `zpow` `q ^ e`, also at `q = 0`, since `(q ^ m)⁻¹ = q⁻¹ ^ m`. -/
noncomputable def zpowR {K : Type*} [CommRing K] (q : K) (e : ℤ) : K :=
  if 0 ≤ e then q ^ e.toNat else Ring.inverse q ^ (-e).toNat

/-- Balanced quantum integer `[n]_q = ∑_{i<n} q^{n−1−2i}`. -/
noncomputable def qInt {K : Type*} [CommRing K] (q : K) (n : ℕ) : K :=
  ∑ i ∈ Finset.range n, zpowR q ((n : ℤ) - 1 - 2 * (i : ℤ))

/-- **Conjecture (no instance).** Under the bond premise `P`, with the normalised Markov state and
vacuum `0` (form S), the binding of a word is
`∑_{k=1}^{N} τ(P_k)·(f(1/R̂_k) − f(1))` with weights `τ(P_k) = [k+1]_q/[2]_q^k`. `Rhat k` is the
ratio `R̂_k` on the fixed word recorded in the witness (it is not conjugation-invariant at real
`q`, so the statement is on those words). -/
class ColourFidelityBondPremise {K : Type*} [CommRing K] (q : K) (f : K → K) (Rhat : ℕ → K) (N : ℕ)
    (tau : ℕ → K) (binding : K) : Prop where
  tau_eq : ∀ k, tau k = qInt q (k + 1) * Ring.inverse (qInt q 2 ^ k)
  binding_eq : binding = ∑ k ∈ Finset.Icc 1 N, tau k * (f (Ring.inverse (Rhat k)) - f 1)

/-- Under the premise, a word whose ratios are all `1` has zero binding: the vacuum is `0`. -/
theorem binding_zero_of_unit_ratios {K : Type*} [CommRing K] {q : K} {f : K → K} {Rhat : ℕ → K}
    {N : ℕ} {tau : ℕ → K} {binding : K} [h : ColourFidelityBondPremise q f Rhat N tau binding]
    (h1 : ∀ k, Rhat k = 1) : binding = 0 := by
  rw [h.binding_eq]
  apply Finset.sum_eq_zero
  intro k _
  simp [h1 k]

/-! ## Seifert pairing as the Chern–Simons Gram Jacobian -/

/-- **Conjecture (no instance).** The Jacobian `gramJac` of the Chern–Simons Gram form on `H¹` of
the genus-4 Bring surface (`b₁ = 8`) is the Seifert determinant ratio
`q⁸ / (Δ_{T(2,9)}(q)·Δ_{T(3,5)}(q))` of the `8×8` Seifert pairing. -/
class SeifertIsGramJacobian {K : Type*} [CommRing K] (q alexT29 alexT35 gramJac : K) : Prop where
  gram_eq : gramJac = q ^ 8 * Ring.inverse (alexT29 * alexT35)

theorem gramJac_mul_alexander {K : Type*} [CommRing K] {q alexT29 alexT35 gramJac : K}
    [h : SeifertIsGramJacobian q alexT29 alexT35 gramJac] (h1 : IsUnit alexT29)
    (h2 : IsUnit alexT35) :
    gramJac * alexT29 * alexT35 = q ^ 8 := by
  have hu := Ring.inverse_mul_cancel _ (h1.mul h2)
  rw [h.gram_eq]
  linear_combination q ^ 8 * hu

/-! ## Uniform-sphere charge at the FCC site volume -/

/-- **Conjecture (no instance).** A nucleus of mass number `A` carries its charge as a uniform
sphere of radius `R A = r₀·A^{1/3}`, with `r₀³·4π√2 = 3ℓ³`: the ball of radius `r₀` has the
volume `ℓ³/√2` of one FCC lattice site of bond length `ℓ`. `pi` and `s2` stand for `π` and `√2`. -/
class UniformSphereFccCharge {K : Type*} [CommRing K] (pi s2 ell r0 : K) (R : ℕ → K) : Prop where
  s2_sq : s2 ^ 2 = 2
  r0_cube : r0 ^ 3 * (4 * pi * s2) = 3 * ell ^ 3
  radius_cube : ∀ A : ℕ, R A ^ 3 = r0 ^ 3 * A

/-- Under the conjecture the charge ball of a nucleus has the volume of its `A` FCC sites:
`(4π/3)·R³·√2 = A·ℓ³`. -/
theorem ball_volume_eq_sites {K : Type*} [CommRing K] {pi s2 ell r0 : K} {R : ℕ → K}
    [h : UniformSphereFccCharge pi s2 ell r0 R] (A : ℕ) :
    4 * pi * s2 * R A ^ 3 = 3 * (A : K) * ell ^ 3 := by
  linear_combination (4 * pi * s2) * h.radius_cube A + (A : K) * h.r0_cube

/-! ## Full α preformation in ⁸Be -/

/-- **Conjecture (no instance).** In `⁸Be → 2α` the two α clusters are fully preformed: the width
is `S_αα` times the Gamow–Gurney–Condon WKB width, with `S_αα = 1`. -/
class AlphaPreformationUnity {K : Type*} [CommRing K] (S width widthWKB : K) : Prop where
  width_eq : width = S * widthWKB
  preformation_one : S = 1

theorem width_eq_wkb {K : Type*} [CommRing K] {S width widthWKB : K}
    [h : AlphaPreformationUnity S width widthWKB] : width = widthWKB := by
  rw [h.width_eq, h.preformation_one, one_mul]

end QOU.Observations.ConditionalRowConjectures
