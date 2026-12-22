import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Data.Sign.Basic
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Hom.Set
import Mathlib.Order.Interval.Set.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Extending a sign-matching of the line by one polynomial

The core step of the Tarski–Seidenberg theorem, in the style of Cohen and Hörmander. Two families
of polynomials `F i`, `G i` over an ordered field `K` are matched by an order isomorphism `h` of
the line when `F i` at `x` and `G i` at `h x` always have the same sign. Given a match, a new pair
`f, g` can be added after a change of `h`, provided that

* the derivatives `f', g'` are matched by `h`;
* `f` at `x` and `g` at `h x` have the same sign at the roots `x` of the family and of `f'`;
* `f` and `g` have the same signs near `+∞` and near `-∞`.

Between two consecutive roots `f` is strictly monotone, so it has at most one root there, and `g`
has a root in the image interval. `exists_orderIso_move` moves one point to another inside an
interval and fixes the rest of the line. Finitely many such moves correct `h` (`Matches.extend`).

The field enters through `PolynomialIVT`: the intermediate value property and the monotonicity
criterion for polynomials. Every real closed field has both, and
`QOU.Transcendental.RealAlgebraic.Definable` checks them for `ℝ`.
-/

open Polynomial

namespace QOU.RealAlgebraic

/-- The two properties of the ordered field that the argument uses, for polynomials only. -/
structure PolynomialIVT (K : Type*) [Field K] [LinearOrder K] : Prop where
  /-- A polynomial that changes sign has a root between. -/
  exists_root : ∀ (p : K[X]) (a b : K), a < b → p.eval a < 0 → 0 < p.eval b →
    ∃ c, a < c ∧ c < b ∧ p.eval c = 0
  /-- A polynomial with positive derivative on an interval increases across it. -/
  lt_of_derivative_pos : ∀ (p : K[X]) (a b : K), a < b →
    (∀ x, a < x → x < b → 0 < p.derivative.eval x) → p.eval a < p.eval b

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The piecewise linear map that fixes everything outside `(c, d)` and sends `u` to `v`. -/
def bend (c d u v x : K) : K :=
  if x ≤ c then x else if x ≤ u then c + (x - c) * ((v - c) / (u - c))
  else if x < d then d - (d - x) * ((d - v) / (d - u)) else x

/-- Bending `u` to `v` and `v` back to `u` is the identity. -/
theorem bend_bend {c d u v : K} (hu : c < u) (hu' : u < d) (hv : c < v) (hv' : v < d) (x : K) :
    bend c d v u (bend c d u v x) = x := by
  have a1 : 0 < u - c := sub_pos.2 hu
  have a2 : 0 < d - u := sub_pos.2 hu'
  have a3 : 0 < v - c := sub_pos.2 hv
  have a4 : 0 < d - v := sub_pos.2 hv'
  by_cases h1 : x ≤ c
  · simp [bend, h1]
  have h1' : 0 < x - c := by linarith [not_le.1 h1]
  by_cases h2 : x ≤ u
  · have e : bend c d u v x = c + (x - c) * ((v - c) / (u - c)) := by simp [bend, h1, h2]
    have p1 : 0 < (x - c) * ((v - c) / (u - c)) := by positivity
    have p2 : (x - c) * ((v - c) / (u - c)) ≤ v - c := by
      rw [← mul_div_assoc, div_le_iff₀ a1, mul_comm]
      exact mul_le_mul_of_nonneg_left (by linarith) a3.le
    rw [e, bend, if_neg (by linarith), if_pos (by linarith)]
    field_simp
    ring
  by_cases h3 : x < d
  · have e : bend c d u v x = d - (d - x) * ((d - v) / (d - u)) := by simp [bend, h1, h2, h3]
    have h4 : 0 < d - x := by linarith
    have p1 : 0 < (d - x) * ((d - v) / (d - u)) := by positivity
    have p2 : (d - x) * ((d - v) / (d - u)) < d - v := by
      rw [← mul_div_assoc, div_lt_iff₀ a2, mul_comm]
      exact mul_lt_mul_of_pos_left (by linarith [not_le.1 h2]) a4
    rw [e, bend, if_neg (by linarith), if_neg (by linarith), if_pos (by linarith)]
    field_simp
    ring
  · have e : bend c d u v x = x := by simp [bend, h1, h2, h3]
    rw [e, bend, if_neg h1, if_neg (by linarith [not_lt.1 h3]), if_neg h3]

/-- The bend is strictly increasing. -/
theorem bend_strictMono {c d u v : K} (hu : c < u) (hu' : u < d) (hv : c < v) (hv' : v < d) :
    StrictMono (bend c d u v) := by
  have a1 : 0 < u - c := sub_pos.2 hu
  have a2 : 0 < d - u := sub_pos.2 hu'
  have a3 : 0 < v - c := sub_pos.2 hv
  have a4 : 0 < d - v := sub_pos.2 hv'
  obtain ⟨α, hα⟩ : ∃ α, α = (v - c) / (u - c) := ⟨_, rfl⟩
  obtain ⟨β, hβ⟩ : ∃ β, β = (d - v) / (d - u) := ⟨_, rfl⟩
  have pα : 0 < α := by rw [hα]; positivity
  have pβ : 0 < β := by rw [hβ]; positivity
  have eα : (u - c) * α = v - c := by rw [hα]; field_simp
  have eβ : (d - u) * β = d - v := by rw [hβ]; field_simp
  intro x y hxy
  simp only [bend, ← hα, ← hβ]
  have m1 : ∀ t, t ≤ u → (t - c) * α ≤ v - c := fun t ht => by
    rw [← eα]; exact mul_le_mul_of_nonneg_right (by linarith) pα.le
  have m2 : ∀ t, u < t → (d - t) * β < d - v := fun t ht => by
    rw [← eβ]; exact mul_lt_mul_of_pos_right (by linarith) pβ
  have m3 : ∀ t, c < t → 0 < (t - c) * α := fun t ht => mul_pos (by linarith) pα
  have m4 : ∀ t, t < d → 0 < (d - t) * β := fun t ht => mul_pos (by linarith) pβ
  have m5 : (x - c) * α < (y - c) * α := mul_lt_mul_of_pos_right (by linarith) pα
  have m6 : (d - y) * β < (d - x) * β := mul_lt_mul_of_pos_right (by linarith) pβ
  split_ifs with h1 h2 h3 h4 h5 h6 h7 h8 h9 <;>
    simp only [not_le, not_lt] at * <;>
    first
      | linarith
      | linarith [m1 x (by assumption), m2 y (by assumption)]
      | linarith [m3 y (by assumption)]
      | linarith [m2 y (by assumption)]
      | linarith [m1 x (by assumption)]
      | linarith [m4 x (by assumption)]

/-- Any point of an interval can be moved to any other by an order isomorphism of the line that
fixes the complement of the interval. -/
theorem exists_orderIso_move {c d u v : K} (hu : c < u) (hu' : u < d) (hv : c < v) (hv' : v < d) :
    ∃ k : K ≃o K, k u = v ∧ (∀ x, x ≤ c → k x = x) ∧ (∀ x, d ≤ x → k x = x) :=
  ⟨(bend_strictMono hu hu' hv hv').orderIsoOfRightInverse _ (bend c d v u)
      (bend_bend hv hv' hu hu'), by
    have : ¬ u ≤ c := not_le.2 hu
    have h : u - c ≠ 0 := (sub_pos.2 hu).ne'
    simp [bend, this, mul_div_cancel₀ _ h], fun x hx => by simp [bend, hx], fun x hx => by
    simp [bend, not_le.2 (hu.trans hu' |>.trans_le hx), not_le.2 (hu'.trans_le hx), not_lt.2 hx]⟩

/-- A polynomial without a root between `a` and `b` has the same sign at both. -/
theorem sign_eq_of_no_root (H : PolynomialIVT K) (p : K[X]) {a b : K}
    (h : ∀ x, min a b ≤ x → x ≤ max a b → p.eval x ≠ 0) :
    SignType.sign (p.eval a) = SignType.sign (p.eval b) := by
  wlog hab : a < b generalizing a b
  · rcases (not_lt.1 hab).eq_or_lt with e | e
    · rw [e]
    · exact (this (by rwa [min_comm, max_comm]) e).symm
  rw [min_eq_left hab.le, max_eq_right hab.le] at h
  have ha := h a le_rfl hab.le
  have hb := h b hab.le le_rfl
  rcases ha.lt_or_gt with h1 | h1 <;> rcases hb.lt_or_gt with h2 | h2
  · rw [sign_neg h1, sign_neg h2]
  · obtain ⟨c, h3, h4, h5⟩ := H.exists_root p a b hab h1 h2
    exact absurd h5 (h c h3.le h4.le)
  · obtain ⟨c, h3, h4, h5⟩ := H.exists_root (-p) a b hab (by simpa using h1) (by simpa using h2)
    exact absurd (by simpa using h5) (h c h3.le h4.le)
  · rw [sign_pos h1, sign_pos h2]

section Extend

variable {ι : Type*} {F G : ι → K[X]} {f g : K[X]} {R : Set K}

/-- `h` matches the family `F` with `G` and `f'` with `g'` everywhere, and `f` with `g` on `R`. -/
structure Matches (F G : ι → K[X]) (f g : K[X]) (R : Set K) (h : K ≃o K) : Prop where
  /-- The families are matched. -/
  rows : ∀ i x, SignType.sign ((F i).eval x) = SignType.sign ((G i).eval (h x))
  /-- The derivatives are matched. -/
  der : ∀ x, SignType.sign (f.derivative.eval x) = SignType.sign (g.derivative.eval (h x))
  /-- The new pair is matched at the marked points. -/
  at_marks : ∀ x ∈ R, SignType.sign (f.eval x) = SignType.sign (g.eval (h x))

/-- Around a point outside `R` there is an interval free of `R` at whose ends `f` and `g` match. -/
theorem exists_ends {h : K ≃o K} (hR : R.Finite) (hm : Matches F G f g R h)
    (top : ∃ B, ∀ x y, B < x → B < y → SignType.sign (f.eval x) = SignType.sign (g.eval y))
    (bot : ∃ B, ∀ x y, x < B → y < B → SignType.sign (f.eval x) = SignType.sign (g.eval y))
    {z : K} (hz : z ∉ R) :
    ∃ a b, a < z ∧ z < b ∧ (∀ x, a < x → x < b → x ∉ R) ∧
      SignType.sign (f.eval a) = SignType.sign (g.eval (h a)) ∧
      SignType.sign (f.eval b) = SignType.sign (g.eval (h b)) := by
  have left : ∃ a, a < z ∧ (∀ x, a < x → x ≤ z → x ∉ R) ∧
      SignType.sign (f.eval a) = SignType.sign (g.eval (h a)) := by
    rcases (R ∩ Set.Iio z).eq_empty_or_nonempty with he | hne
    · obtain ⟨B, hB⟩ := bot
      refine ⟨min (min z B) (h.symm B) - 1, ?_, fun x _ hx hxR => ?_, hB _ _ ?_ ?_⟩
      · linarith [min_le_left (min z B) (h.symm B), min_le_left z B]
      · rcases hx.eq_or_lt with rfl | hx
        · exact hz hxR
        · exact Set.eq_empty_iff_forall_notMem.1 he x ⟨hxR, hx⟩
      · linarith [min_le_left (min z B) (h.symm B), min_le_right z B]
      · have : min (min z B) (h.symm B) - 1 < h.symm B := by
          linarith [min_le_right (min z B) (h.symm B)]
        simpa using h.strictMono this
    · obtain ⟨a, ha, hmax⟩ := (hR.inter_of_left (Set.Iio z)).exists_maximalFor id _ hne
      refine ⟨a, ha.2, fun x hx hx' hxR => ?_, hm.at_marks a ha.1⟩
      rcases hx'.eq_or_lt with rfl | hx'
      · exact hz hxR
      · exact absurd (hmax ⟨hxR, hx'⟩ hx.le) (not_le.2 hx)
  have right : ∃ b, z < b ∧ (∀ x, z ≤ x → x < b → x ∉ R) ∧
      SignType.sign (f.eval b) = SignType.sign (g.eval (h b)) := by
    rcases (R ∩ Set.Ioi z).eq_empty_or_nonempty with he | hne
    · obtain ⟨B, hB⟩ := top
      refine ⟨max (max z B) (h.symm B) + 1, ?_, fun x hx _ hxR => ?_, hB _ _ ?_ ?_⟩
      · linarith [le_max_left (max z B) (h.symm B), le_max_left z B]
      · rcases hx.eq_or_lt with rfl | hx
        · exact hz hxR
        · exact Set.eq_empty_iff_forall_notMem.1 he x ⟨hxR, hx⟩
      · linarith [le_max_left (max z B) (h.symm B), le_max_right z B]
      · have : h.symm B < max (max z B) (h.symm B) + 1 := by
          linarith [le_max_right (max z B) (h.symm B)]
        simpa using h.strictMono this
    · obtain ⟨b, hb, hmin⟩ := (hR.inter_of_left (Set.Ioi z)).exists_minimalFor id _ hne
      refine ⟨b, hb.2, fun x hx hx' hxR => ?_, hm.at_marks b hb.1⟩
      rcases hx.eq_or_lt with rfl | hx
      · exact hz hxR
      · exact absurd (hmin ⟨hxR, hx⟩ hx'.le) (not_le.2 hx')
  obtain ⟨a, ha, ha', hsa⟩ := left
  obtain ⟨b, hb, hb', hsb⟩ := right
  refine ⟨a, b, ha, hb, fun x h1 h2 => ?_, hsa, hsb⟩
  rcases le_total x z with h | h
  · exact ha' x h1 h
  · exact hb' x h h2

/-- On an interval free of `R`, `f` and `g` are both increasing or both decreasing. -/
theorem derivative_gap (H : PolynomialIVT K) {h : K ≃o K} (hm : Matches F G f g R h)
    (hRf : ∀ x, f.derivative.eval x = 0 → x ∈ R) {a b : K}
    (hab : a < b) (hgap : ∀ x, a < x → x < b → x ∉ R) :
    ((∀ x, a < x → x < b → 0 < f.derivative.eval x) ∧
      (∀ y, h a < y → y < h b → 0 < g.derivative.eval y)) ∨
    ((∀ x, a < x → x < b → 0 < (-f).derivative.eval x) ∧
      (∀ y, h a < y → y < h b → 0 < (-g).derivative.eval y)) := by
  have hc : ∀ x y, a < x → x < b → a < y → y < b →
      SignType.sign (f.derivative.eval x) = SignType.sign (f.derivative.eval y) := by
    intro x y h1 h2 h3 h4
    exact sign_eq_of_no_root H _ fun t ht ht' h0 =>
      hgap t (lt_of_lt_of_le (lt_min h1 h3) ht) (lt_of_le_of_lt ht' (max_lt h2 h4)) (hRf t h0)
  have pull : ∀ y, h a < y → y < h b → a < h.symm y ∧ h.symm y < b := fun y h1 h2 =>
    ⟨by simpa using h.symm.strictMono h1, by simpa using h.symm.strictMono h2⟩
  obtain ⟨m, hm1, hm2⟩ := exists_between hab
  have hne : f.derivative.eval m ≠ 0 := fun h0 => hgap m hm1 hm2 (hRf m h0)
  rcases hne.lt_or_gt with h0 | h0
  · right
    have h1 : ∀ x, a < x → x < b → f.derivative.eval x < 0 := fun x hx hx' => by
      rw [← sign_eq_neg_one_iff, hc x m hx hx' hm1 hm2, sign_neg h0]
    refine ⟨fun x hx hx' => by simpa using h1 x hx hx', fun y hy hy' => ?_⟩
    have hp := pull y hy hy'
    have h2 := hm.der (h.symm y)
    rw [h.apply_symm_apply, sign_neg (h1 _ hp.1 hp.2), eq_comm, sign_eq_neg_one_iff] at h2
    simpa using h2
  · left
    have h1 : ∀ x, a < x → x < b → 0 < f.derivative.eval x := fun x hx hx' => by
      rw [← sign_eq_one_iff, hc x m hx hx' hm1 hm2, sign_pos h0]
    refine ⟨h1, fun y hy hy' => ?_⟩
    have hp := pull y hy hy'
    have h2 := hm.der (h.symm y)
    rwa [h.apply_symm_apply, sign_pos (h1 _ hp.1 hp.2), eq_comm, sign_eq_one_iff] at h2

/-- One move repairs the match at one root `z` of `f`, and changes nothing at the other roots. -/
theorem Matches.improve (H : PolynomialIVT K) {h : K ≃o K} (hR : R.Finite)
    (hm : Matches F G f g R h)
    (hRf : ∀ x, f.derivative.eval x = 0 → x ∈ R)
    (hRF : ∀ i, F i ≠ 0 → ∀ x, (F i).eval x = 0 → x ∈ R)
    (top : ∃ B, ∀ x y, B < x → B < y → SignType.sign (f.eval x) = SignType.sign (g.eval y))
    (bot : ∃ B, ∀ x y, x < B → y < B → SignType.sign (f.eval x) = SignType.sign (g.eval y))
    {z : K} (hz : f.eval z = 0) (hbad : g.eval (h z) ≠ 0) :
    ∃ h' : K ≃o K, Matches F G f g R h' ∧ g.eval (h' z) = 0 ∧
      ∀ x, f.eval x = 0 → x ≠ z → h' x = h x := by
  have hzR : z ∉ R := fun hzR => by
    have := hm.at_marks z hzR
    rw [hz, sign_zero, eq_comm, sign_eq_zero_iff] at this
    exact hbad this
  obtain ⟨a, b, haz, hzb, hgap, hsa, hsb⟩ := exists_ends hR hm top bot hzR
  have hab := haz.trans hzb
  -- a root of `g` in the image of the gap, and uniqueness of the root of `f`
  have key : ∀ f₁ g₁ : K[X], f₁.eval z = 0 →
      SignType.sign (f₁.eval a) = SignType.sign (g₁.eval (h a)) →
      SignType.sign (f₁.eval b) = SignType.sign (g₁.eval (h b)) →
      (∀ x, a < x → x < b → 0 < f₁.derivative.eval x) →
      (∃ w, h a < w ∧ w < h b ∧ g₁.eval w = 0) ∧
        ∀ x, a < x → x < b → f₁.eval x = 0 → x = z := by
    intro f₁ g₁ hz₁ ha₁ hb₁ hd
    have h1 : f₁.eval a < 0 := hz₁ ▸ H.lt_of_derivative_pos f₁ a z haz
      fun x hx hx' => hd x hx (hx'.trans hzb)
    have h2 : 0 < f₁.eval b := hz₁ ▸ H.lt_of_derivative_pos f₁ z b hzb
      fun x hx hx' => hd x (haz.trans hx) hx'
    rw [sign_neg h1, eq_comm, sign_eq_neg_one_iff] at ha₁
    rw [sign_pos h2, eq_comm, sign_eq_one_iff] at hb₁
    refine ⟨H.exists_root g₁ _ _ (h.strictMono hab) ha₁ hb₁, fun x hx hx' hx0 => ?_⟩
    rcases lt_trichotomy x z with h3 | h3 | h3
    · have := H.lt_of_derivative_pos f₁ x z h3 fun t ht ht' => hd t (hx.trans ht) (ht'.trans hzb)
      rw [hx0, hz₁] at this; exact absurd this (lt_irrefl _)
    · exact h3
    · have := H.lt_of_derivative_pos f₁ z x h3 fun t ht ht' => hd t (haz.trans ht) (ht'.trans hx')
      rw [hx0, hz₁] at this; exact absurd this (lt_irrefl _)
  have key2 : (∃ w, h a < w ∧ w < h b ∧ g.eval w = 0) ∧
      ∀ x, a < x → x < b → f.eval x = 0 → x = z := by
    rcases derivative_gap H hm hRf hab hgap with hd | hd
    · exact key f g hz hsa hsb hd.1
    · have := key (-f) (-g) (by simpa using hz)
        (by rw [eval_neg, eval_neg, Left.sign_neg, Left.sign_neg, hsa])
        (by rw [eval_neg, eval_neg, Left.sign_neg, Left.sign_neg, hsb]) hd.1
      simpa using this
  obtain ⟨⟨w, hw1, hw2, hw0⟩, huniq⟩ := key2
  obtain ⟨k, hk, hk1, hk2⟩ :=
    exists_orderIso_move (h.strictMono haz) (h.strictMono hzb) hw1 hw2
  have hout : ∀ x, ¬ (a < x ∧ x < b) → k (h x) = h x := fun x hx => by
    rcases not_and_or.1 hx with h1 | h1
    · exact hk1 _ (h.monotone (not_lt.1 h1))
    · exact hk2 _ (h.monotone (not_lt.1 h1))
  have hin : ∀ x, a < x → x < b → ∃ x', a < x' ∧ x' < b ∧ k (h x) = h x' := fun x h1 h2 => by
    refine ⟨h.symm (k (h x)), ?_, ?_, by simp⟩
    · rw [h.lt_symm_apply, ← hk1 (h a) le_rfl]; exact k.strictMono (h.strictMono h1)
    · rw [h.symm_apply_lt, ← hk2 (h b) le_rfl]; exact k.strictMono (h.strictMono h2)
  have hrow : ∀ p q : K[X], (∀ x, SignType.sign (p.eval x) = SignType.sign (q.eval (h x))) →
      (p ≠ 0 → ∀ x, p.eval x = 0 → x ∈ R) →
      ∀ x, SignType.sign (p.eval x) = SignType.sign (q.eval (k (h x))) := by
    intro p q hpq hpR x
    by_cases hx : a < x ∧ x < b
    · obtain ⟨x', h1, h2, h3⟩ := hin x hx.1 hx.2
      rw [h3, ← hpq x']
      by_cases hp : p = 0
      · simp [hp]
      · exact sign_eq_of_no_root H _ fun t ht ht' h0 =>
          hgap t (lt_of_lt_of_le (lt_min hx.1 h1) ht) (lt_of_le_of_lt ht' (max_lt hx.2 h2))
            (hpR hp t h0)
    · rw [hout x hx, hpq x]
  refine ⟨h.trans k, ⟨fun i => hrow _ _ (hm.rows i) (hRF i), hrow _ _ hm.der fun _ => hRf,
    fun x hx => ?_⟩, ?_, fun x hx0 hxz => ?_⟩
  · rw [OrderIso.trans_apply, hout x fun h1 => hgap x h1.1 h1.2 hx]
    exact hm.at_marks x hx
  · rw [OrderIso.trans_apply, hk, hw0]
  · rw [OrderIso.trans_apply]
    exact hout x fun h1 => hxz (huniq x h1.1 h1.2 hx0)

/-- If `h` sends every root of `f` to a root of `g`, then `f` and `g` are matched everywhere. -/
theorem Matches.sign_eq (H : PolynomialIVT K) {h : K ≃o K} (hR : R.Finite)
    (hm : Matches F G f g R h)
    (hRf : ∀ x, f.derivative.eval x = 0 → x ∈ R)
    (top : ∃ B, ∀ x y, B < x → B < y → SignType.sign (f.eval x) = SignType.sign (g.eval y))
    (bot : ∃ B, ∀ x y, x < B → y < B → SignType.sign (f.eval x) = SignType.sign (g.eval y))
    (hgood : ∀ z, f.eval z = 0 → g.eval (h z) = 0) (x : K) :
    SignType.sign (f.eval x) = SignType.sign (g.eval (h x)) := by
  by_cases hxR : x ∈ R
  · exact hm.at_marks x hxR
  obtain ⟨a, b, hax, hxb, hgap, hsa, hsb⟩ := exists_ends hR hm top bot hxR
  have key : ∀ f₁ g₁ : K[X],
      SignType.sign (f₁.eval a) = SignType.sign (g₁.eval (h a)) →
      SignType.sign (f₁.eval b) = SignType.sign (g₁.eval (h b)) →
      (∀ z, f₁.eval z = 0 → g₁.eval (h z) = 0) →
      (∀ x, a < x → x < b → 0 < f₁.derivative.eval x) →
      (∀ y, h a < y → y < h b → 0 < g₁.derivative.eval y) →
      SignType.sign (f₁.eval x) = SignType.sign (g₁.eval (h x)) := by
    intro f₁ g₁ ha₁ hb₁ hg₁ hd hd'
    have f1 := H.lt_of_derivative_pos f₁ a x hax fun t ht ht' => hd t ht (ht'.trans hxb)
    have f2 := H.lt_of_derivative_pos f₁ x b hxb fun t ht ht' => hd t (hax.trans ht) ht'
    have gm : ∀ y y', a ≤ y → y < y' → y' ≤ b → g₁.eval (h y) < g₁.eval (h y') := fun y y' h1 h2 h3 =>
      H.lt_of_derivative_pos g₁ _ _ (h.strictMono h2) fun t ht ht' =>
        hd' t (lt_of_le_of_lt (h.monotone h1) ht) (lt_of_lt_of_le ht' (h.monotone h3))
    rcases lt_trichotomy (f₁.eval x) 0 with h0 | h0 | h0
    · rw [sign_neg h0, eq_comm, sign_eq_neg_one_iff]
      by_contra hc
      have h1 := lt_of_le_of_lt (not_lt.1 hc) (gm x b hax.le hxb le_rfl)
      rw [sign_pos h1, sign_eq_one_iff] at hb₁
      obtain ⟨z, h2, h3, h4⟩ := H.exists_root f₁ x b hxb h0 hb₁
      have := gm x z hax.le h2 h3.le
      rw [hg₁ z h4] at this
      exact hc this
    · rw [h0, hg₁ x h0]
    · rw [sign_pos h0, eq_comm, sign_eq_one_iff]
      by_contra hc
      have h1 := lt_of_lt_of_le (gm a x le_rfl hax hxb.le) (not_lt.1 hc)
      rw [sign_neg h1, sign_eq_neg_one_iff] at ha₁
      obtain ⟨z, h2, h3, h4⟩ := H.exists_root f₁ a x hax ha₁ h0
      have := gm z x h2.le h3 hxb.le
      rw [hg₁ z h4] at this
      exact hc this
  rcases derivative_gap H hm hRf (hax.trans hxb) hgap with hd | hd
  · exact key f g hsa hsb hgood hd.1 hd.2
  · have := key (-f) (-g) (by rw [eval_neg, eval_neg, Left.sign_neg, Left.sign_neg, hsa])
      (by rw [eval_neg, eval_neg, Left.sign_neg, Left.sign_neg, hsb])
      (fun z hz => by simpa using hgood z (by simpa using hz)) hd.1 hd.2
    rw [eval_neg, eval_neg, Left.sign_neg, Left.sign_neg] at this
    exact neg_injective this

/-- **Extension step.** The new pair `f, g` can be added to the match. -/
theorem Matches.extend (H : PolynomialIVT K) {h : K ≃o K} (hR : R.Finite)
    (hm : Matches F G f g R h) (hf' : f.derivative ≠ 0)
    (hRf : ∀ x, f.derivative.eval x = 0 → x ∈ R)
    (hRF : ∀ i, F i ≠ 0 → ∀ x, (F i).eval x = 0 → x ∈ R)
    (top : ∃ B, ∀ x y, B < x → B < y → SignType.sign (f.eval x) = SignType.sign (g.eval y))
    (bot : ∃ B, ∀ x y, x < B → y < B → SignType.sign (f.eval x) = SignType.sign (g.eval y)) :
    ∃ h' : K ≃o K, (∀ i x, SignType.sign ((F i).eval x) = SignType.sign ((G i).eval (h' x))) ∧
      ∀ x, SignType.sign (f.eval x) = SignType.sign (g.eval (h' x)) := by
  have hf0 : f ≠ 0 := by rintro rfl; simp at hf'
  have hfin : ∀ L : List K, ∃ h' : K ≃o K, Matches F G f g R h' ∧
      ∀ z ∈ L, f.eval z = 0 → g.eval (h' z) = 0 := by
    intro L
    induction L with
    | nil => exact ⟨h, hm, by simp⟩
    | cons z L ih =>
      obtain ⟨h₁, hm₁, hL⟩ := ih
      by_cases hz : f.eval z = 0 ∧ g.eval (h₁ z) ≠ 0
      · obtain ⟨h₂, hm₂, h0, hsame⟩ :=
          hm₁.improve H hR hRf hRF top bot hz.1 hz.2
        refine ⟨h₂, hm₂, fun x hx hx0 => ?_⟩
        rcases eq_or_ne x z with rfl | hne
        · exact h0
        · rw [hsame x hx0 hne]
          exact hL x ((List.mem_cons.1 hx).resolve_left hne) hx0
      · refine ⟨h₁, hm₁, fun x hx hx0 => ?_⟩
        rcases List.mem_cons.1 hx with rfl | hx
        · by_contra hc; exact hz ⟨hx0, hc⟩
        · exact hL x hx hx0
  obtain ⟨h', hm', hL⟩ := hfin f.roots.toList
  refine ⟨h', hm'.rows, hm'.sign_eq H hR hRf top bot fun z hz => hL z ?_ hz⟩
  rw [Multiset.mem_toList, mem_roots hf0]; exact hz

end Extend
end QOU.RealAlgebraic
