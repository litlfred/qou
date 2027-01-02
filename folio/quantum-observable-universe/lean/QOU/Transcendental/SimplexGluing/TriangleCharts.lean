import QOU.Transcendental.SimplexGluing.Space
import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-!
# SimplexGluing: two sets of coordinates on a triangle without its vertices

Let `a`, `b`, `h` be the barycentric coordinates of a triangle.

* `exists_triangle_charts`: the triangle without its vertices is
  * the rectangle `0 ≤ θ ≤ 1`, `0 ≤ y < 1` without its two lower corners, where `y = a` and `θ = h / (1 - a)`, so
    `y` is the height above the side `b h`;
  * the rectangle `0 < m < 2`, `0 ≤ x ≤ 1` without the point `m = x = 1`, where `m = 1 - a + h` and
    `b = x (1 - |m - 1|)`; the lines `m = const` run from the side `a h` to the two others, and the line `m = 1` to
    the vertex between them.

Archimedean step: T3 `exists_triangle_charts`
-/

set_option autoImplicit false

open Set

namespace QOU.Core.SimplexGluing

/-- **Two sets of coordinates on a triangle without its vertices.** -/
theorem exists_triangle_charts :
    (∃ e : {x : ℝ × ℝ // (0 ≤ x.1 ∧ x.1 ≤ 1) ∧ (0 ≤ x.2 ∧ x.2 < 1) ∧ (x.2 = 0 → 0 < x.1 ∧ x.1 < 1)} ≃
        Point (Fin 3) ℝ 2,
      Continuous e ∧ Continuous e.symm ∧ ∀ x, (e x).coord 0 = x.1.2 ∧ (e x).coord 1 = (1 - x.1.2) * (1 - x.1.1) ∧
        (e x).coord 2 = (1 - x.1.2) * x.1.1) ∧
    ∃ e : {x : ℝ × ℝ // (0 < x.1 ∧ x.1 < 2) ∧ (0 ≤ x.2 ∧ x.2 ≤ 1) ∧ (x.1 = 1 → x.2 < 1)} ≃ Point (Fin 3) ℝ 2,
      Continuous e ∧ Continuous e.symm ∧ ∀ x, (e x).coord 1 = x.1.2 * (1 - |x.1.1 - 1|) ∧
        (e x).coord 2 - (e x).coord 0 = x.1.1 - 1 := by
  have cc : ∀ i, Continuous fun p : Point (Fin 3) ℝ 2 => p.coord i := fun i =>
    (continuous_apply i).comp continuous_induced_dom
  have sum : ∀ p : Point (Fin 3) ℝ 2, p.coord 0 + p.coord 1 + p.coord 2 = 1 := fun p => by
    rw [← Fin.sum_univ_three]; exact p.sum_eq
  -- Three numbers, not all but one zero, are a point.
  have mk : ∀ a b h : ℝ, 0 ≤ a → 0 ≤ b → 0 ≤ h → a + b + h = 1 → a < 1 → b < 1 → h < 1 →
      ∃ p : Point (Fin 3) ℝ 2, p.coord = ![a, b, h] := by
    intro a b h ha hb hh hs a1 b1 h1
    refine ⟨⟨![a, b, h], ?_, ?_, ?_⟩, rfl⟩
    · intro i; fin_cases i <;> assumption
    · rw [Fin.sum_univ_three]; exact hs
    · by_contra hc
      have hc' := Finset.card_le_one.1 (Nat.lt_succ_iff.1 (not_le.1 hc))
      have key : ∀ i j : Fin 3, i ≠ j → ![a, b, h] i = 0 ∨ ![a, b, h] j = 0 := fun i j hij => by
        by_contra hn
        rw [not_or] at hn
        exact hij (hc' i (Finset.mem_filter.2 ⟨Finset.mem_univ _, hn.1⟩) j
          (Finset.mem_filter.2 ⟨Finset.mem_univ _, hn.2⟩))
      have k1 : a = 0 ∨ b = 0 := key 0 1 (by decide)
      have k2 : a = 0 ∨ h = 0 := key 0 2 (by decide)
      have k3 : b = 0 ∨ h = 0 := key 1 2 (by decide)
      rcases k1 with e | e <;> rcases k2 with e' | e' <;> rcases k3 with e'' | e'' <;> linarith
  have lt : ∀ (p : Point (Fin 3) ℝ 2) i, p.coord i < 1 := by
    intro p i
    by_contra hc
    have hz : ∀ j, j ≠ i → p.coord j = 0 := by
      have s := sum p
      have n0 := p.nonneg 0; have n1 := p.nonneg 1; have n2 := p.nonneg 2
      rw [not_lt] at hc
      intro j hj
      fin_cases i <;> fin_cases j <;> first | exact absurd rfl hj | (dsimp only at hc ⊢; simp at hc ⊢; linarith)
    have : (Finset.univ.filter fun j => p.coord j ≠ 0) ⊆ {i} := fun j hj => by
      by_contra h'
      exact (Finset.mem_filter.1 hj).2 (hz j fun e => h' (Finset.mem_singleton.2 e))
    have h2 := p.card.trans (Finset.card_le_card this)
    rw [Finset.card_singleton] at h2
    exact absurd h2 (by decide)
  have ext : ∀ p q : Point (Fin 3) ℝ 2, p.coord 0 = q.coord 0 → p.coord 2 = q.coord 2 → p = q := by
    intro p q h0 h2
    refine Point.ext (funext fun i => ?_)
    have h1 : p.coord 1 = q.coord 1 := by have := sum p; have := sum q; linarith
    fin_cases i
    · exact h0
    · exact h1
    · exact h2
  have cont : ∀ {X : Type} [TopologicalSpace X] {f : X → Point (Fin 3) ℝ 2} {u v w : X → ℝ},
      (∀ x, (f x).coord = ![u x, v x, w x]) → Continuous u → Continuous v → Continuous w → Continuous f := by
    intro X _ f u v w h hu hv hw
    refine continuous_induced_rng.2 (continuous_pi fun i => ?_)
    refine Continuous.congr (f := fun x => ![u x, v x, w x] i) ?_ fun x => (congrFun (h x) i).symm
    fin_cases i
    · exact hu
    · exact hv
    · exact hw
  constructor
  · have ex : ∀ x : {x : ℝ × ℝ // (0 ≤ x.1 ∧ x.1 ≤ 1) ∧ (0 ≤ x.2 ∧ x.2 < 1) ∧ (x.2 = 0 → 0 < x.1 ∧ x.1 < 1)},
        ∃ p : Point (Fin 3) ℝ 2, p.coord = ![x.1.2, (1 - x.1.2) * (1 - x.1.1), (1 - x.1.2) * x.1.1] := by
      rintro ⟨⟨t, y⟩, ⟨h1, h2⟩, ⟨h3, h4⟩, h5⟩
      dsimp only at h1 h2 h3 h4 h5 ⊢
      refine mk _ _ _ h3 (mul_nonneg (by linarith) (by linarith)) (mul_nonneg (by linarith) h1) (by ring) h4 ?_ ?_
      · rcases h3.eq_or_lt with e | e
        · rw [← e]; linarith [(h5 e.symm).1]
        · nlinarith [mul_nonneg (sub_nonneg.2 h4.le) h1]
      · rcases h3.eq_or_lt with e | e
        · rw [← e]; linarith [(h5 e.symm).2]
        · nlinarith [mul_nonneg (sub_nonneg.2 h4.le) (sub_nonneg.2 h2)]
    choose f hf using ex
    have f0 : ∀ x, (f x).coord 0 = x.1.2 := fun x => by rw [hf]; rfl
    have f1 : ∀ x, (f x).coord 1 = (1 - x.1.2) * (1 - x.1.1) := fun x => by rw [hf]; rfl
    have f2 : ∀ x, (f x).coord 2 = (1 - x.1.2) * x.1.1 := fun x => by rw [hf]; rfl
    have gm : ∀ p : Point (Fin 3) ℝ 2, (0 ≤ p.coord 2 / (1 - p.coord 0) ∧ p.coord 2 / (1 - p.coord 0) ≤ 1) ∧
        (0 ≤ p.coord 0 ∧ p.coord 0 < 1) ∧ (p.coord 0 = 0 → 0 < p.coord 2 / (1 - p.coord 0) ∧
          p.coord 2 / (1 - p.coord 0) < 1) := by
      intro p
      have d : 0 < 1 - p.coord 0 := by linarith [lt p 0]
      have s := sum p
      refine ⟨⟨div_nonneg (p.nonneg 2) d.le, (div_le_one d).2 (by linarith [p.nonneg 1])⟩, ⟨p.nonneg 0, lt p 0⟩,
        fun e => ?_⟩
      rw [e, sub_zero, div_one]
      exact ⟨by linarith [lt p 1], lt p 2⟩
    refine ⟨⟨f, fun p => ⟨(p.coord 2 / (1 - p.coord 0), p.coord 0), gm p⟩, fun x => ?_, fun p => ?_⟩, ?_, ?_,
      fun x => ⟨f0 x, f1 x, f2 x⟩⟩
    · refine Subtype.ext (Prod.ext ?_ (f0 x))
      dsimp only
      rw [f0, f2, mul_div_cancel_left₀ _ (by linarith [x.2.2.1.2] : (0 : ℝ) < 1 - x.1.2).ne']
    · refine ext _ _ (f0 _) ((f2 _).trans ?_)
      exact mul_div_cancel₀ _ (by linarith [lt p 0] : (0 : ℝ) < 1 - p.coord 0).ne'
    · exact cont hf (by fun_prop) (by fun_prop) (by fun_prop)
    · exact (((cc 2).div (continuous_const.sub (cc 0)) fun p => (by linarith [lt p 0] : (0 : ℝ) < 1 - p.coord 0).ne').prodMk (cc 0)).subtype_mk _
  · have dpos : ∀ m : ℝ, 0 < m → m < 2 → 0 < 1 - |m - 1| := fun m h1 h2 => by
      have : |m - 1| < 1 := abs_lt.2 ⟨by linarith, by linarith⟩
      linarith
    have ex : ∀ x : {x : ℝ × ℝ // (0 < x.1 ∧ x.1 < 2) ∧ (0 ≤ x.2 ∧ x.2 ≤ 1) ∧ (x.1 = 1 → x.2 < 1)},
        ∃ p : Point (Fin 3) ℝ 2, p.coord = ![(1 - x.1.2 * (1 - |x.1.1 - 1|) - (x.1.1 - 1)) / 2,
          x.1.2 * (1 - |x.1.1 - 1|), (1 - x.1.2 * (1 - |x.1.1 - 1|) + (x.1.1 - 1)) / 2] := by
      rintro ⟨⟨m, x⟩, ⟨h1, h2⟩, ⟨h3, h4⟩, h5⟩
      dsimp only at h1 h2 h3 h4 h5 ⊢
      have d := dpos m h1 h2
      have l1 := le_abs_self (m - 1)
      have l2 := neg_abs_le (m - 1)
      have b0 := mul_nonneg h3 d.le
      have b1 := mul_le_of_le_one_left d.le h4
      refine mk _ _ _ (by linarith) b0 (by linarith) (by ring) (by linarith) ?_ (by linarith)
      by_cases e : m = 1
      · rw [e, sub_self, abs_zero, sub_zero, mul_one]; exact h5 e
      · linarith [abs_pos.2 (sub_ne_zero.2 e)]
    choose f hf using ex
    have f0 : ∀ x, (f x).coord 0 = (1 - x.1.2 * (1 - |x.1.1 - 1|) - (x.1.1 - 1)) / 2 := fun x => by rw [hf]; rfl
    have f1 : ∀ x, (f x).coord 1 = x.1.2 * (1 - |x.1.1 - 1|) := fun x => by rw [hf]; rfl
    have f2 : ∀ x, (f x).coord 2 = (1 - x.1.2 * (1 - |x.1.1 - 1|) + (x.1.1 - 1)) / 2 := fun x => by rw [hf]; rfl
    have hp : ∀ p : Point (Fin 3) ℝ 2, (0 < 1 + (p.coord 2 - p.coord 0) ∧ 1 + (p.coord 2 - p.coord 0) < 2) := fun p =>
      ⟨by linarith [p.nonneg 2, lt p 0], by linarith [p.nonneg 0, lt p 2]⟩
    have hd : ∀ p : Point (Fin 3) ℝ 2, 0 < 1 - |1 + (p.coord 2 - p.coord 0) - 1| := fun p =>
      dpos _ (hp p).1 (hp p).2
    have gm : ∀ p : Point (Fin 3) ℝ 2, (0 < 1 + (p.coord 2 - p.coord 0) ∧ 1 + (p.coord 2 - p.coord 0) < 2) ∧
        (0 ≤ p.coord 1 / (1 - |1 + (p.coord 2 - p.coord 0) - 1|) ∧
          p.coord 1 / (1 - |1 + (p.coord 2 - p.coord 0) - 1|) ≤ 1) ∧
        (1 + (p.coord 2 - p.coord 0) = 1 → p.coord 1 / (1 - |1 + (p.coord 2 - p.coord 0) - 1|) < 1) := by
      intro p
      refine ⟨hp p, ⟨div_nonneg (p.nonneg 1) (hd p).le, (div_le_one (hd p)).2 ?_⟩, fun e => ?_⟩
      · have s := sum p
        have : |1 + (p.coord 2 - p.coord 0) - 1| ≤ p.coord 0 + p.coord 2 :=
          abs_le.2 ⟨by linarith [p.nonneg 2], by linarith [p.nonneg 0]⟩
        linarith
      · rw [e, sub_self, abs_zero, sub_zero, div_one]; exact lt p 1
    refine ⟨⟨f, fun p => ⟨(1 + (p.coord 2 - p.coord 0),
      p.coord 1 / (1 - |1 + (p.coord 2 - p.coord 0) - 1|)), gm p⟩, fun x => ?_, fun p => ?_⟩, ?_, ?_,
      fun x => ⟨f1 x, by change (f x).coord 2 - (f x).coord 0 = _; rw [f0, f2]; ring⟩⟩
    · have e : 1 + ((f x).coord 2 - (f x).coord 0) = x.1.1 := by rw [f0, f2]; ring
      refine Subtype.ext (Prod.ext e ?_)
      change (f x).coord 1 / (1 - |1 + ((f x).coord 2 - (f x).coord 0) - 1|) = x.1.2
      rw [e, f1]
      exact mul_div_cancel_right₀ _ (dpos _ x.2.1.1 x.2.1.2).ne'
    · have e : p.coord 1 / (1 - |1 + (p.coord 2 - p.coord 0) - 1|) * (1 - |1 + (p.coord 2 - p.coord 0) - 1|) =
          p.coord 1 := div_mul_cancel₀ _ (hd p).ne'
      have s := sum p
      refine ext _ _ ((f0 _).trans ?_) ((f2 _).trans ?_)
      · dsimp only; rw [e]; linarith
      · dsimp only; rw [e]; linarith
    · exact cont hf (by fun_prop) (by fun_prop) (by fun_prop)
    · have c : Continuous fun p : Point (Fin 3) ℝ 2 => 1 + (p.coord 2 - p.coord 0) :=
        continuous_const.add ((cc 2).sub (cc 0))
      exact (c.prodMk ((cc 1).div (continuous_const.sub (c.sub continuous_const).abs) fun p => (hd p).ne')).subtype_mk _

end QOU.Core.SimplexGluing
