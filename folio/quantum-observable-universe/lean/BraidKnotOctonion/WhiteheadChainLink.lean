import BraidKnotOctonion.WhiteheadChainComponents
import BraidKnotOctonion.WhiteheadChainTrace

/-!
# van der Veen's formula is the coloured Jones polynomial of the Whitehead chain

`W_{a,b,c,d}` is the closure of a composition of `|a|` full twists, `b` belts, `c` clasps and `d` mirror
clasps, in any order. Its diagram is `chainCode w`, for a list `w` of tangles with these numbers.

* `framedValue D c`: the state sum of the coloured `U_q(sl₂)` model on the diagram `D`, with framing zero
  on every component: `θ^{-w(D)} ⟨D⟩`, `w(D)` the sum of the signs of the crossings of a component with
  itself.
* `framedValue_chain`, over every commutative ring in which `s² - s⁻²` and `[2m]!` are units: it is the
  quantum trace of `lemma1_ring`, up to the sign `(-1)^{m(c+d)}`.
* `framedValue_eq_chainJones`: over `ℂ` it is `[N]` times van der Veen's formula `chainJones`, with
  `N = m + 1`, whenever the chain has a belt and a clasp. In particular it does not depend on the order of
  the tangles. So `chainJones` is the coloured Jones polynomial of the diagram, normalised to `1` on the
  unknot, and at a root of unity, where `[N] = 0`, it is the value of that Laurent polynomial.

The sign of `a` is the source's: a positive twist has two negative crossings in the convention of
`Crossing.pos`, and multiplies the summand `n` by `t^{n(n+1)}`. Compared with
Figure 1 of the source the picture is turned by a half turn about the vertical axis, and the belt has the
opposite orientation. The value does not change: the belt has framing zero, linking number zero with the
two strands together, and self-dual colours.

-- Ref: [vanderveen2008] van der Veen, AGT 8 (2008) 603–624, Definition 1, Lemma 1 and its proof
-/

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 200000

namespace QOU.Mass.QuantumSl2.WhiteheadChain

open Finset PLDiagram
open scoped TensorProduct
open QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg QOU.Mass.QuantumSl2.LinkDiagramRing

variable {k : ℕ}

/-- The number of tangles of the kind `τ`. -/
def num (w : Fin k → Tangle) (τ : Tangle) : ℕ := #{i | w i = τ}

theorem prod_num {M : Type*} [CommMonoid M] (f : Tangle → M) (w : Fin k → Tangle) :
    ∏ i, f (w i) = f (.twist true) ^ num w (.twist true) * f (.twist false) ^ num w (.twist false)
      * f .belt ^ num w .belt * f (.clasp true) ^ num w (.clasp true) * f (.clasp false) ^ num w (.clasp false) := by
  induction k with
  | zero => simp [num]
  | succ k ih =>
    have hn : ∀ τ, num w τ = (if w 0 = τ then 1 else 0) + num (fun i => w i.succ) τ := fun τ => by
      simp only [num, card_filter, Fin.sum_univ_succ]
    rw [Fin.prod_univ_succ, ih fun i => w i.succ]
    simp only [hn, pow_add]
    cases h : w 0 with
    | twist b => cases b <;> simp <;> ac_rfl
    | belt => simp; ac_rfl
    | clasp b => cases b <;> simp <;> ac_rfl

theorem sum_num (f : Tangle → ℤ) (w : Fin k → Tangle) :
    ∑ i, f (w i) = num w (.twist true) * f (.twist true) + num w (.twist false) * f (.twist false)
      + num w .belt * f .belt + num w (.clasp true) * f (.clasp true) + num w (.clasp false) * f (.clasp false) := by
  have h := congrArg Multiplicative.toAdd (prod_num (M := Multiplicative ℤ) (fun τ => Multiplicative.ofAdd (f τ)) w)
  simpa only [toAdd_prod, toAdd_mul, toAdd_pow, toAdd_ofAdd, nsmul_eq_mul] using h

theorem cnt_eq_num (w : Fin k → Tangle) : cnt w k = num w (.clasp false) + num w (.clasp true) := by
  have h : ((cnt w k : ℕ) : ℤ) = ∑ i, (if (w i).isClasp then 1 else 0) := by
    simp [cnt]
  rw [sum_num (fun τ => if τ.isClasp then 1 else 0) w] at h
  simp only [Tangle.isClasp, if_true, Bool.false_eq_true, if_false, mul_zero, mul_one] at h
  omega

section Trace

variable {R : Type*} [CommRing R] {s si : R} (hsi : s * si = 1) (m : ℕ)

local notation "Ř" => rCheck s si hsi m

/-- **The coloured state sum with framing zero on every component**, for a diagram `D` whose components
are named by `c`. -/
noncomputable def framedValue {E C : Type*} [Fintype E] [DecidableEq E] [DecidableEq C] (D : Code E) (c : E → C) : R :=
  zpowOf s si hsi (-((m : ℤ) * (m + 2) * selfWrithe D c)) * value (rModelOf s si hsi m) D

/-- It does not depend on the names of the components. -/
theorem framedValue_eq {E C C' : Type*} [Fintype E] [DecidableEq E] [DecidableEq C] [DecidableEq C'] {D : Code E}
    {c : E → C} {c' : E → C'} (h : IsCompLabel D c) (h' : IsCompLabel D c') :
    framedValue hsi m D c = framedValue hsi m D c' := by
  rw [framedValue, framedValue, selfWrithe_eq h h']

/-- The scalar of a tangle on the string through `w_j`. -/
noncomputable def tangleEig (j : ℕ) : Tangle → R
  | .twist true => zpowOf s si hsi (2 * (m : ℤ) * (m + 2) + -(4 * ((m : ℤ) - j) * ((m : ℤ) - j + 1)))
  | .twist false => zpowOf s si hsi (-(2 * (m : ℤ) * (m + 2)) + 4 * ((m : ℤ) - j) * ((m : ℤ) - j + 1))
  | .belt => beltEig hsi m j
  | .clasp true => (-1) ^ m * claspBarEig hsi m j
  | .clasp false => (-1) ^ m * claspEig hsi m j

variable (hu : IsUnit (s ^ 2 - si ^ 2)) (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m)))
include hu hfact

theorem tangleOp_onStr (τ : Tangle) :
    OnStr (s := s) (si := si) m (tangleOp hsi m τ) (fun j => tangleEig hsi m j τ) := by
  have hz : ∀ z : ℤ, zpowOf s si hsi (-z) * zpowOf s si hsi z = 1 := fun z => by
    rw [← zpowOf_add, neg_add_cancel]; simp [zpowOf]
  match τ with
  | .twist true =>
    have h := (TwistKnot.twist0Inv_onStr hsi m hu hfact).smul m (zpowOf s si hsi (2 * (m : ℤ) * (m + 2)))
    have e : zpowOf s si hsi (2 * (m : ℤ) * (m + 2)) • TwistKnot.twist0Inv hsi m = Ring.inverse Ř * Ring.inverse Ř := by
      rw [TwistKnot.twist0Inv, smul_smul, mul_comm, hz, one_smul]
    rw [e] at h
    intro j i hj
    rw [tangleOp, h j i hj]; simp only [tangleEig, zpowOf_add]
  | .twist false =>
    have h := (twist0_onStr hsi m hu hfact).smul m (zpowOf s si hsi (-(2 * (m : ℤ) * (m + 2))))
    have e : zpowOf s si hsi (-(2 * (m : ℤ) * (m + 2))) • twist0 hsi m = Ř * Ř := by
      rw [twist0, smul_smul, hz, one_smul]
    rw [e] at h
    intro j i hj
    rw [tangleOp, h j i hj]; simp only [tangleEig, zpowOf_add]
  | .belt => exact beltT_onStr hsi m hu hfact
  | .clasp true => exact (claspXbar_onStr hsi m hu hfact).smul m _
  | .clasp false => exact (claspX_onStr hsi m hu hfact).smul m _

theorem compOp_onStr : ∀ {k : ℕ} (w : Fin k → Tangle),
    OnStr (s := s) (si := si) m (compOp m fun i => tangleOp hsi m (w i)) (fun j => ∏ i, tangleEig hsi m j (w i))
  | 0, _ => fun j i _ => by simp [compOp]
  | k + 1, w => fun j i hj => by
    rw [compOp, ((compOp_onStr fun i => w i.succ).mul m (tangleOp_onStr hsi m hu hfact (w 0))) j i hj]
    beta_reduce
    rw [Fin.prod_univ_succ, mul_comm]

/-- **The coloured Jones polynomial of a Whitehead chain is the quantum trace of its operators**, over a
commutative ring. The tangles of `w` may come in any order. If `w` has a clasp, `lab w` names the components
(`isCompLabel_chain`). -/
theorem framedValue_chain (w : Fin k → Tangle) :
    framedValue hsi m (chainCode w) (lab w)
      = (-1) ^ (m * (num w (.clasp false) + num w (.clasp true))) * LinearMap.trace R _ (kk s si m
        * (twistZ hsi m (num w (.twist false) - num w (.twist true)) * beltT hsi m ^ num w .belt
          * (zpowOf s si hsi (if num w (.clasp false) + num w (.clasp true) = 1 then 2 * (m : ℤ) * (m + 2) else 0)
              • claspX hsi m) ^ num w (.clasp false)
          * (zpowOf s si hsi (if num w (.clasp false) + num w (.clasp true) = 1 then -(2 * (m : ℤ) * (m + 2)) else 0)
              • claspXbar hsi m) ^ num w (.clasp true))) := by
  have hqi : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hsi, one_pow]
  have h1 := trace_kK_of_string hqi hu m (hint_2m m hu hfact) _ _ fun j i hj _ =>
    compOp_onStr hsi m hu hfact w j i hj
  have h2 := trace_kK_of_string hqi hu m (hint_2m m hu hfact) _ _ fun j i hj _ =>
    ((((twistZ_onStr hsi m hu hfact (num w (.twist false) - num w (.twist true))).mul m
      ((beltT_onStr hsi m hu hfact).pow m (num w .belt))).mul m
      (((claspX_onStr hsi m hu hfact).smul m (zpowOf s si hsi
        (if num w (.clasp false) + num w (.clasp true) = 1 then 2 * (m : ℤ) * (m + 2) else 0))).pow m
        (num w (.clasp false)))).mul m
      (((claspXbar_onStr hsi m hu hfact).smul m (zpowOf s si hsi
        (if num w (.clasp false) + num w (.clasp true) = 1 then -(2 * (m : ℤ) * (m + 2)) else 0))).pow m
        (num w (.clasp true)))) j i hj
  rw [framedValue, value_chainCode hsi m hu hfact]
  refine (congrArg _ h1).trans (Eq.trans ?_ (congrArg _ h2.symm))
  rw [mul_sum, mul_sum]
  refine sum_congr rfl fun j _ => ?_
  have hsw : selfWrithe (chainCode w) (lab w) = 2 * num w (.twist true) - 2 * num w (.twist false)
      + (if num w (.clasp false) + num w (.clasp true) = 1 then
          2 * (num w (.clasp true) : ℤ) - 2 * num w (.clasp false) else 0) := by
    rw [selfWrithe_chainCode, sum_num (selfW (cnt w k)) w, cnt_eq_num]
    simp only [selfW, if_true, Bool.false_eq_true, if_false]
    split_ifs <;> ring
  rw [prod_num (tangleEig hsi m j) w, hsw]
  simp only [tangleEig, mul_pow, TwistKnot.zpowOf_pow]
  rw [← pow_mul, ← pow_mul, mul_add m, pow_add]
  set P := beltEig hsi m j ^ num w .belt * claspBarEig hsi m j ^ num w (.clasp true)
    * claspEig hsi m j ^ num w (.clasp false) * qintOf (s ^ 2) (si ^ 2) (2 * (m - j) + 1)
    * ((-1) ^ (m * num w (.clasp true)) * (-1) ^ (m * num w (.clasp false))) with hP
  set e1 : ℤ := -((m : ℤ) * (m + 2) * (2 * num w (.twist true) - 2 * num w (.twist false)
      + (if num w (.clasp false) + num w (.clasp true) = 1 then
          2 * (num w (.clasp true) : ℤ) - 2 * num w (.clasp false) else 0))) with he1
  calc _ = (zpowOf s si hsi e1
        * zpowOf s si hsi ((2 * (m : ℤ) * (m + 2) + -(4 * ((m : ℤ) - j) * ((m : ℤ) - j + 1))) * num w (.twist true))
        * zpowOf s si hsi ((-(2 * (m : ℤ) * (m + 2)) + 4 * ((m : ℤ) - j) * ((m : ℤ) - j + 1)) * num w (.twist false)))
        * P := by rw [hP]; ring
    _ = (zpowOf s si hsi (4 * ((m : ℤ) - j) * ((m : ℤ) - j + 1) * (num w (.twist false) - num w (.twist true)))
        * zpowOf s si hsi ((if num w (.clasp false) + num w (.clasp true) = 1 then 2 * (m : ℤ) * (m + 2) else 0)
          * num w (.clasp false))
        * zpowOf s si hsi ((if num w (.clasp false) + num w (.clasp true) = 1 then -(2 * (m : ℤ) * (m + 2)) else 0)
          * num w (.clasp true))) * P := by
        congr 1
        simp only [← zpowOf_add]
        congr 1
        rw [he1]
        split_ifs <;> ring
    _ = _ := by rw [hP]; ring

end Trace

end QOU.Mass.QuantumSl2.WhiteheadChain

namespace QOU.Knot.WhiteheadChain

open QOU.Knot.FigureEightVolume QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg
open QOU.Mass.QuantumSl2.WhiteheadChain (Tangle Edge chainCode num lab framedValue framedValue_chain IsCompLabel
  isCompLabel_chain cnt_eq_num framedValue_eq)

/-- **van der Veen's formula is the coloured Jones polynomial of the Whitehead chain.** Let `w` be any
composition of tangles with at least one belt and one clasp, and `W_{a,b,c,d}` its closure, with
`a` twists (counted with sign), `b` belts, `c` clasps and `d` mirror clasps. The state sum of the diagram
in the `N`-coloured `U_q(sl₂)` model, with framing zero on every component, is `[N] · chainJones`.

Cited result: arxiv-math-0611181v2#definition:1 -/
theorem framedValue_eq_chainJones {k : ℕ} {σ : ℂ} (hσ : σ ≠ 0) (m : ℕ) (hq2 : σ ^ 2 - (σ ^ 2)⁻¹ ≠ 0)
    (hint : ∀ i, 0 < i → i ≤ 2 * m + 1 → qint (σ ^ 2) i ≠ 0) (w : Fin k → Tangle) (hb : 1 ≤ num w .belt)
    (hp : 1 ≤ num w (.clasp false) + num w (.clasp true)) {C : Type*} [DecidableEq C] (c : Edge w → C)
    (hc : IsCompLabel (chainCode w) c) :
    framedValue (sigma_mul_inv hσ) m (chainCode w) c
      = qint (σ ^ 2) (m + 1) * chainJones (σ ^ 2) (m + 1) (num w (.twist false) - num w (.twist true))
          (num w .belt) (num w (.clasp false)) (num w (.clasp true)) := by
  have hN : qint (σ ^ 2) (m + 1) ≠ 0 := hint _ (by omega) (by omega)
  have hf : ∀ z : ℤ, zpowOf σ σ⁻¹ (sigma_mul_inv hσ) (2 * z) = (σ ^ 2) ^ z := fun z => by
    rw [zpowOf_sigma hσ, zpow_mul]; rfl
  rw [framedValue_eq (sigma_mul_inv hσ) m hc (isCompLabel_chain w (by rw [cnt_eq_num]; exact hp)),
    framedValue_chain (sigma_mul_inv hσ) m (isUnit_sq_sub hq2) (isUnit_qfact hq2 hint) w,
    chainJones_eq_trace hσ m hq2 hint _ hb]
  have h1 : framing (σ ^ 2) (m + 1) (num w (.clasp false) + num w (.clasp true)) = zpowOf σ σ⁻¹ (sigma_mul_inv hσ)
      (if num w (.clasp false) + num w (.clasp true) = 1 then 2 * (m : ℤ) * (m + 2) else 0) := by
    unfold framing
    split_ifs
    · rw [mul_assoc, hf]; congr 1; push_cast; ring
    · simp [zpowOf]
  have h2 : framing (σ ^ 2)⁻¹ (m + 1) (num w (.clasp false) + num w (.clasp true)) = zpowOf σ σ⁻¹ (sigma_mul_inv hσ)
      (if num w (.clasp false) + num w (.clasp true) = 1 then -(2 * (m : ℤ) * (m + 2)) else 0) := by
    unfold framing
    split_ifs
    · rw [mul_assoc, ← mul_neg, hf, inv_zpow, ← zpow_neg]; congr 1; push_cast; ring
    · simp [zpowOf]
  rw [h1, h2]
  rw [mul_assoc ((-1 : ℂ) ^ _), mul_left_comm, mul_inv_cancel_left₀ hN]

end QOU.Knot.WhiteheadChain
