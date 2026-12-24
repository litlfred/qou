import Mathlib.Tactic
import QOU.Nuclear.ProductionBindingHypotheses

/-!
# QOU.Nuclear.NuclearBindingConjectures — tests of the nuclear binding conjectures

Audit `docs/audits/2026-12-04-nuclear-binding-conjecture-tests.md` (owner, 2026-12-04: "send
siblings to work conjectures. they may be wrong/need restatment").

Everything here is unconditional and generic over a commutative ring (ordered where an order is
used); the production share `cap3Strand d = min(1, 3·d⁻¹)` uses `Ring.inverse`. Fractions are
cleared into whole-number units
(owner ruling 2026-12-07: no fractions). No measured value enters a proof.

1. **Port cap budget** (`conj:three-strand-port-cap`). The conjecture gives each vertex the share
   `cap3Strand d = min(1, 3/d)` and each simplex the *geometric mean* of its vertices' shares,
   and says no nucleon hands out more than three bonds' worth. The vertex claim is proved
   (`total_share_le_three`). For the edge weights the claim fails: a geometric mean of two
   unequal shares is strictly larger than the smaller one (`geomean_gt_left`), so a degree-`d`
   nucleon whose neighbours all have a larger share hands out strictly more than `3`
   (`geomean_breaks_budget`). The `min` rule keeps the budget on every graph
   (`min_rule_budget`) and is the pointwise largest symmetric rule that does
   (`min_rule_maximal`).
2. **Spectral measure** (`conj:linear-spectral-measure`). `ℳ₁(x) = (1 + x)/(1 − x)³` is the
   Hilbert series of the quadric cone `k[a, b, c, d]/(ad − bc)`, the associated graded of
   `𝒪(SL₂)` in generator degree: its degree-`n` dimension `C(n+3, 3) − C(n+1, 3)` is
   `(n + 1)² = dim End(V_n)` (`quadric_cone_hilbert_function`), and
   `(1 − x)⁴ ℳ₁(x) = 1 − x²` (`spectralM1_mul_one_sub_pow_four`). So the argument `x` weighs one
   generator (one strand); `x = q⁻¹` is one meridian step per strand.
3. **One pp pair in a uniform sphere** (`uniform-sphere r₀^FCC` charge geometry). The
   `Z(Z − 1)` Coulomb law `(3/5)·Z(Z − 1)/R` is `Z(Z − 1)/2` pairs at `6/(5R)` each
   (`uniform_sphere_pair_coefficient`), so the one pp pair of ³He carries `6/5`, not `3/5`
   (`he3_single_pair_coefficient`). Both are stated in units of `1/5` (and `1/10`), so no
   fraction appears.
4. **Preformation as an upper bound** (`S_αα = 1`). If the width is `Γ = S·Γ_WKB` with a
   formation probability `0 ≤ S ≤ 1`, then `Γ ≤ Γ_WKB` (`width_le_wkb`); a measured width above
   the WKB width therefore refutes the WKB inputs, not `S` (`no_preformation_of_width_gt`).
-/

namespace QOU.Nuclear.NuclearBindingConjectures

open QOU.Nuclear.CKMWebPortCapAndModeSum

/-! ## 1. Port cap budget -/

section PortCap

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- A nonnegative geometric mean `w` (`w² = a·b`) of `0 < a < b` is strictly above `a`. -/
theorem geomean_gt_left {a b w : K} (ha : 0 < a) (hab : a < b) (hw : 0 ≤ w)
    (hw2 : w * w = a * b) : a < w := by
  by_contra h
  push_neg at h
  have h1 : w * w ≤ a * a := mul_le_mul h h hw ha.le
  have h2 : a * a < a * b := mul_lt_mul_of_pos_left hab ha
  linarith

/-- **The geometric-mean rule breaks the three-port budget.** A nucleon of degree `d > 0` with
the capped share `a = 3/d`, all of whose `d` neighbours have a larger share `b`, hands out
`d·√(a · b) > 3` on its edges. Stated with the share cleared of its denominator (`d·a = 3`):
`3 < d·b` says `a < b`, and `d·w² = 3·b` says `w² = a·b`. -/
theorem geomean_breaks_budget {d b w : K} (hd : 0 < d) (hb : 3 < d * b) (hw : 0 ≤ w)
    (hw2 : d * (w * w) = 3 * b) : 3 < d * w := by
  have h : (d * w) * (d * w) = 3 * (d * b) := by linear_combination d * hw2
  nlinarith [mul_nonneg hd.le hw]

/-- **The `min` rule keeps the budget.** A nucleon with share `a`, `n` edges and `n·a ≤ 3`
hands out at most `3` whatever its neighbours' shares `b i`. -/
theorem min_rule_budget {n : ℕ} {a : K} (b : Fin n → K) (hbud : (n : K) * a ≤ 3) :
    ∑ i, min a (b i) ≤ 3 := by
  calc ∑ i, min a (b i) ≤ ∑ _i : Fin n, a := Finset.sum_le_sum (fun i _ => min_le_left _ _)
    _ = (n : K) * a := by simp
    _ ≤ 3 := hbud

/-- **The geometric-mean rule keeps the global budget.** `√(a·b) ≤ (a + b)/2` for `a, b ≥ 0`, so
summed over edges the geometric-mean weights are at most `½ Σ_v d_v · share(v) ≤ 3A/2`, the
global bound of `prop:ckm-web-port-cap-and-mode-sum` (which is stated for the arithmetic mean). -/
theorem geomean_le_arith {a b w : K} (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hw2 : w * w = a * b) : 2 * w ≤ a + b := by
  nlinarith [sq_nonneg (a - b), sq_nonneg (2 * w - (a + b))]

/-- **Bond port count and the complete graph.** With `6` fundamental ports per nucleon and `p`
ports per bond, the complete graph `K_A` fits iff `p·(A − 1) ≤ 6`. Strand pairs (`p = 2`) stop
at `A = 4` (exact saturation, ⁴He); one port per bond (`p = 1`, W6) admits `K_5`, `K_6`, `K_7`. -/
theorem strand_pair_stops_at_four : 2 * (4 - 1) = 6 ∧ ¬ 2 * (5 - 1) ≤ 6 := by decide

theorem one_port_admits_seven : 1 * (7 - 1) ≤ 6 ∧ ¬ 1 * (8 - 1) ≤ 6 := by decide

end PortCap

/-! The two statements below are about the production share `cap3Strand d = min(1, 3/d)`
(`CKMWebPortCapAndModeSum`), which is defined over an ordered field. -/

section PortCapShare

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **The `min` rule is the largest rule that keeps the budget.** Let `w` be a symmetric edge
rule such that a nucleon of unit degree `d > 0` and share `3·d⁻¹` never hands out more than `3`
when all its neighbours have share `b` (`d · w(3·d⁻¹, b) ≤ 3`). Then on two capped shares
`w(3·d⁻¹, 3·d'⁻¹) ≤ min(3·d⁻¹, 3·d'⁻¹)`. The inverse is `Ring.inverse` (owner ruling
2026-12-07: no fractions). -/
theorem min_rule_maximal (w : K → K → K) (hsymm : ∀ x y, w x y = w y x)
    (hbud : ∀ d b : K, 0 < d → IsUnit d → d * w (3 * Ring.inverse d) b ≤ 3) {d d' : K}
    (hd : 0 < d) (hu : IsUnit d) (hd' : 0 < d') (hu' : IsUnit d') :
    w (3 * Ring.inverse d) (3 * Ring.inverse d') ≤
      min (3 * Ring.inverse d) (3 * Ring.inverse d') := by
  have key : ∀ e b : K, 0 < e → IsUnit e → w (3 * Ring.inverse e) b ≤ 3 * Ring.inverse e := by
    intro e b he hue
    have hb := hbud e b he hue
    have ei : e * Ring.inverse e = 1 := Ring.mul_inverse_cancel e hue
    have hi := ring_inverse_pos hue he
    have h2 := mul_le_mul_of_nonneg_left hb hi.le
    have h3 : Ring.inverse e * (e * w (3 * Ring.inverse e) b) = w (3 * Ring.inverse e) b := by
      rw [← mul_assoc, mul_comm (Ring.inverse e) e, ei, one_mul]
    rw [h3] at h2
    linarith [mul_comm (Ring.inverse e) 3]
  refine le_min (key d _ hd hu) ?_
  rw [hsymm]
  exact key d' _ hd' hu'

/-- The production vertex share at a unit degree `d ≥ 3` is `3·d⁻¹`, so the two lemmas above
apply to it: `cap3Strand d = 3·d⁻¹`. -/
theorem cap3Strand_of_three_le {d : K} (hu : IsUnit d) (hd : 3 ≤ d) :
    cap3Strand d = 3 * Ring.inverse d := by
  have hd0 : 0 < d := by linarith
  unfold cap3Strand
  rw [if_neg (not_le.mpr hd0)]
  have ei : d * Ring.inverse d = 1 := Ring.mul_inverse_cancel d hu
  have hi := ring_inverse_pos hu hd0
  exact min_eq_right (by nlinarith)

end PortCapShare

/-! ## 2. The cubic spectral pole is a Hilbert series -/

/-- The degree-`n` part of `k[a, b, c, d]/(ad − bc)` has dimension
`C(n+3, 3) − C(n+1, 3) = (n + 1)²`, the dimension of `End(V_n)` (Peter–Weyl). -/
theorem quadric_cone_hilbert_function (n : ℕ) :
    (n + 3).choose 3 = (n + 1).choose 3 + (n + 1) ^ 2 := by
  induction n with
  | zero => decide
  | succ n ih =>
    have e1 : (n + 1 + 3).choose 3 = (n + 3).choose 2 + (n + 3).choose 3 :=
      Nat.choose_succ_succ (n + 3) 2
    have e2 : (n + 1 + 1).choose 3 = (n + 1).choose 2 + (n + 1).choose 3 :=
      Nat.choose_succ_succ (n + 1) 2
    have e3 : (n + 3).choose 2 = (n + 2).choose 1 + (n + 2).choose 2 :=
      Nat.choose_succ_succ (n + 2) 1
    have e4 : (n + 2).choose 2 = (n + 1).choose 1 + (n + 1).choose 2 :=
      Nat.choose_succ_succ (n + 1) 1
    rw [e1, e2, e3, e4, ih, Nat.choose_one_right, Nat.choose_one_right]
    ring

/-- `(1 − x)⁴ ℳ₁(x) = 1 − x²`: `ℳ₁` is the Hilbert series of a quadric hypersurface in four
variables (numerator `1 − x²` over `(1 − x)⁴`). -/
theorem spectralM1_mul_one_sub_pow_four {K : Type*} [CommRing K] {x : K} (hx : IsUnit (1 - x)) :
    (1 - x) ^ 4 * QOU.MassTheory.MTower.SpectralLoopCurrent.spectralMultiplierM1 x = 1 - x ^ 2 := by
  unfold QOU.MassTheory.MTower.SpectralLoopCurrent.spectralMultiplierM1
  have h := Ring.mul_inverse_cancel ((1 - x) ^ 3) (hx.pow 3)
  linear_combination (1 - x) * (1 + x) * h

/-! ## 3. One proton pair in a uniform sphere -/

/-- The `Z(Z − 1)` uniform-sphere Coulomb coefficient `(3/5)·Z(Z − 1)` is `Z(Z − 1)/2` pairs at
`6/5` each (in units of `α ħc / R`). Stated in units of `1/10`, so no fraction appears:
`2 · 3·Z(Z − 1) = Z(Z − 1) · 6`. -/
theorem uniform_sphere_pair_coefficient {K : Type*} [CommRing K] (Z : K) :
    2 * (3 * (Z * (Z - 1))) = (Z * (Z - 1)) * 6 := by
  ring

/-- ³He (`Z = 2`) has one pp pair, whose uniform-sphere coefficient is `6/5`, twice `3/5`
(in units of `1/5`: `3 · 2(2 − 1) = 6 = 2 · 3`). -/
theorem he3_single_pair_coefficient {K : Type*} [CommRing K] :
    3 * ((2 : K) * (2 - 1)) = 6 ∧ (6 : K) = 2 * 3 := by
  constructor <;> norm_num

/-! ## 4. Preformation as an upper bound -/

section Preformation

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- If `Γ = S·Γ_WKB` with `0 ≤ S ≤ 1` and `Γ_WKB ≥ 0`, then `Γ ≤ Γ_WKB`. -/
theorem width_le_wkb {S Γwkb Γ : K} (hS1 : S ≤ 1) (hW : 0 ≤ Γwkb) (hΓ : Γ = S * Γwkb) :
    Γ ≤ Γwkb := by
  rw [hΓ]
  nlinarith

/-- A width above the WKB width admits no formation probability `S ≤ 1`: the WKB inputs
(radius, barrier, assault rate), not `S`, are what such a width refutes. -/
theorem no_preformation_of_width_gt {Γwkb Γ : K} (hW : 0 ≤ Γwkb) (hgt : Γwkb < Γ) :
    ¬ ∃ S : K, S ≤ 1 ∧ Γ = S * Γwkb := by
  rintro ⟨S, hS1, hΓ⟩
  have := width_le_wkb hS1 hW hΓ
  linarith

end Preformation

/-! ## 5. Conjecture carriers for the four rows with no paper conjecture yet

Each is a `Prop`-valued or data class with no instance (§3b-cond). -/

/-- **Conjecture (no instance): uniform-sphere FCC charge geometry** (`conj:uniform-sphere-fcc-charge`).
The protons of a nucleus of mass number `A ≥ 1` are spread uniformly over a ball whose volume is `A`
FCC Wigner–Seitz cells of nearest-neighbour distance `ℓ` (cell volume `ℓ³/√2`); `κ` stands for
the ball-volume factor `4π/3` (a label; no transcendental is evaluated here). The Coulomb energy
is the `Z(Z − 1)` uniform-sphere law `E_C·R = (3/5)·Z(Z − 1)` in units of `αħc`, stated cleared of
its denominator: `5·E_C·R = 3·Z(Z − 1)`. The lengths, the radius `R` and the energy `coulomb` are
parameters, so an instance is a claim about them, not a choice of them. The laws are asked for
`A ≥ 1` only: at `A = 0` the radius is zero and no energy satisfies them
(`UniformSphereVersusSites.no_law_at_zero`). -/
class UniformSphereFccCharge (K : Type*) [CommRing K] (κ ℓ r0 sqrt2 : K) (R : ℕ → K)
    (coulomb : ℕ → ℕ → K) : Prop where
  sqrt2_sq : sqrt2 * sqrt2 = 2
  fcc_cell : κ * r0 ^ 3 * sqrt2 = ℓ ^ 3
  radius_cube : ∀ A : ℕ, 1 ≤ A → R A ^ 3 = r0 ^ 3 * A
  coulomb_eq : ∀ Z A : ℕ, 1 ≤ A → 5 * (coulomb Z A * R A) = 3 * ((Z : K) * ((Z : K) - 1))

/-- Under the conjecture, the one pp pair of ³He has `E_C · R = 6/5` (units `αħc`), that is
`5·E_C·R = 6`. -/
theorem UniformSphereFccCharge.he3 {K : Type*} [CommRing K] {κ ℓ r0 sqrt2 : K} {R : ℕ → K}
    {coulomb : ℕ → ℕ → K} (h : UniformSphereFccCharge K κ ℓ r0 sqrt2 R coulomb) :
    5 * (coulomb 2 3 * R 3) = 6 := by
  rw [h.coulomb_eq 2 3 (by norm_num)]; push_cast; norm_num

/-- **Conjecture (no instance): the α-cluster formation probability is at most one**
(`conj:alpha-preformation-unity`, restated as a bound by the owner, 2026-12-04). The width of an
α-cluster channel is `S·Γ_WKB` with `0 ≤ S ≤ 1`; `S = 1` is the largest value, and the quasi-spin
rule `S = κ W_p W_n` is a refinement inside the bound. -/
class AlphaPreformationUnity (K : Type*) [CommRing K] [LinearOrder K] where
  S : K
  Γwkb : K
  Γ : K
  width_eq : Γ = S * Γwkb
  S_nonneg : 0 ≤ S
  S_le_one : S ≤ 1

/-- Under the conjecture the width never exceeds the WKB width. -/
theorem AlphaPreformationUnity.width_le {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    [h : AlphaPreformationUnity K] (hW : 0 ≤ h.Γwkb) : h.Γ ≤ h.Γwkb :=
  width_le_wkb h.S_le_one hW h.width_eq

/-! ### Per-nucleon port budget (min rule) -/

/-- **Conjecture (no instance): the per-nucleon port budget** (`conj:per-nucleon-port-budget`;
owner card 2026-12-04, "Add it as a Conditional row"). Each nucleon has three strand-pair ports,
so no nucleon hands out more than three bonds' worth, and a simplex carries the smallest of its
vertices' shares: `simplexWeight s = min_{v ∈ s} cap3Strand(deg v)`. By `min_rule_maximal` this is
the largest symmetric rule that keeps the per-nucleon budget. -/
class PerNucleonPortBudget (K : Type*) [CommRing K] [LinearOrder K] (edgeWeight : K → K → K) :
    Prop where
  edge_eq : ∀ d d' : K, edgeWeight d d' = min (cap3Strand d) (cap3Strand d')

/-- Under the budget, a nucleon of degree `n` hands out at most `3` on its edges, whatever its
neighbours' degrees (`n · cap3Strand n ≤ 3` for every `n ≥ 0`). -/
theorem PerNucleonPortBudget.budget {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] {w : K → K → K} [h : PerNucleonPortBudget K w] {n : ℕ}
    (d' : Fin n → K) :
    ∑ i, w n (d' i) ≤ 3 := by
  simp_rw [h.edge_eq]
  exact min_rule_budget _ (mul_cap3Strand_le_three (Nat.cast_nonneg n))

/-- **Conjecture (no instance): the ruled-trace deuteron bond** (`conj:ruled-trace-deuteron-bond`).
The deuteron binding is `unit · L`, with `L` the log ratio of the free and bound canonical traces
for the γγ bond `V(2)^{⊗3}` (`bondSpin = 2`, `bondStrands = 3`), and the unit is the ruled
tower factor `E₀ = m_e/(q(q − 1))/(1 − ħ_q²)`. -/
class RuledTraceDeuteronBond (K : Type*) [CommRing K] where
  q : K
  me : K
  hbar : K
  bondSpin : ℕ
  bondStrands : ℕ
  bond_eq : bondSpin = 2 ∧ bondStrands = 3
  unit : K
  unit_eq : unit * (q * (q - 1)) * (1 - hbar ^ 2) = me
  L : K
  B2 : K
  B2_eq : B2 = unit * L

/-- The ruled tower unit `m_e/(q(q − 1))` and the adopted unit `m_e/f`,
`f = q²(q² − 1)/(q⁴ + 1)` (owner, 2026-12-04, U-1), differ by the factor
`q(q + 1)/(q⁴ + 1)`: `(m_e/(q(q−1))) / (m_e/f) = q(q+1)/(q⁴+1)`. Stated cleared of its
denominators, over a commutative ring: the tower unit `u₁` (`u₁·q(q − 1) = m_e`) and the adopted
unit `u_f` (`u_f·q²(q² − 1) = m_e·(q⁴ + 1)`) satisfy `u₁·(q⁴ + 1) = u_f·q(q + 1)`. Only `q` and
`q − 1` need be units. -/
theorem tower_unit_over_U1 {K : Type*} [CommRing K] (q me u1 uf : K) (hq : IsUnit q)
    (hq1 : IsUnit (q - 1)) (h1 : u1 * (q * (q - 1)) = me)
    (hf : uf * (q ^ 2 * (q ^ 2 - 1)) = me * (q ^ 4 + 1)) :
    u1 * (q ^ 4 + 1) = uf * (q * (q + 1)) := by
  apply (hq.mul hq1).mul_right_cancel
  linear_combination (q ^ 4 + 1) * h1 - hf

/-- **Conjecture (no instance): the colour-fidelity bond premise** (`ident:colour-fidelity-bond-premise`).
In cell G every bond is the same piece, so the binding is piece-local: `B(A) = (A − 1)·b`. -/
class ColourFidelityBondPremise (K : Type*) [CommRing K] where
  b : K
  B : ℕ → K
  piece_local : ∀ A : ℕ, 1 ≤ A → B A = ((A : K) - 1) * b

/-- Under the premise the chart-free ratios are forced: `B₃ = 2B₂` and `B₄ = 3B₂`. -/
theorem ColourFidelityBondPremise.ratios {K : Type*} [CommRing K] [h : ColourFidelityBondPremise K] :
    h.B 3 = 2 * h.B 2 ∧ h.B 4 = 3 * h.B 2 := by
  rw [h.piece_local 3 (by norm_num), h.piece_local 4 (by norm_num), h.piece_local 2 (by norm_num)]
  push_cast
  constructor <;> ring

end QOU.Nuclear.NuclearBindingConjectures
