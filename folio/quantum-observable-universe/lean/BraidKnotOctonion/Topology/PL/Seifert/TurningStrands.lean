/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.CurveMotion
import BraidKnotOctonion.Topology.PL.Markov.Parts
import BraidKnotOctonion.Topology.PL.Markov.StabData
import BraidKnotOctonion.Topology.PL.Markov.Pages

set_option autoImplicit false

/-!
# A triangle and a curve that turns once around it are a closed braid with two strands

* `AngData.strands_le` : a closed braid has at most as many strands as it has edges over one ray,
* `Turning.cross_unique` : the curve has one edge over the ray through the first corner,
* `Turning.exists_two_strands` : **the closed braid has at most two strands.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

/-- The point of the edge `e` at the time `u` is over the ray through the first corner. -/
def OverRay (e : (Fin 3 → ℝ) × (Fin 3 → ℝ)) : Prop := ∃ u : ℝ, 0 ≤ u ∧ u < 1 ∧ 0 < pt e.1 e.2 u 0 ∧ pt e.1 e.2 u 1 = 0

/-- **A closed braid has at most as many strands as it has edges over the ray.** -/
theorem AngData.strands_le {m M : ℕ} {σ : Equiv.Perm (Fin (m + 1))} {d : ℕ → ℝ × ℝ} {D : Fin (m + 1) → ℕ → ℝ × ℝ} (h : AngData M σ d D)
    {B : PolygonalLink ℝ (Fin 3 → ℝ)} (hB : B.IsBraided) (sub : SubdividedBy B h.link) {v : Fin 3 → ℝ} (hv : v ∈ vset B) (h0 : 0 < v 0) (h1 : v 1 = 0)
    {a b : (Fin 3 → ℝ) × (Fin 3 → ℝ)} (hab : ∀ e ∈ B.dedges, OverRay e → e = a ∨ e = b) : m ≤ 1 := by
  obtain ⟨⟨v, v'⟩, he, rfl⟩ := hv
  obtain ⟨q, hq⟩ := sub.vtx _ he
  rw [h.link_dedges] at hq
  obtain ⟨p₀, k₀, hk, e₀⟩ := hq
  have e₀ := (Prod.mk.inj e₀).1
  simp only at h0 h1 e₀
  have D0 := fun p => inv_pos.2 (h.pos p k₀ hk)
  have d0 : 0 < (d k₀).1 := by
    rw [e₀] at h0
    exact pos_of_mul_pos_right (h0 : 0 < (D p₀ k₀).1⁻¹ * (d k₀).1) (D0 p₀).le
  have d1 : (d k₀).2 = 0 := by
    rw [e₀] at h1
    exact (mul_eq_zero.1 (h1 : (D p₀ k₀).1⁻¹ * (d k₀).2 = 0)).resolve_left (D0 p₀).ne'
  have x0 : ∀ p, 0 < angVert d D p k₀ 0 := fun p => mul_pos (D0 p) d0
  have x1 : ∀ p, angVert d D p k₀ 1 = 0 := fun p => by change (D p k₀).1⁻¹ * (d k₀).2 = 0; rw [d1, mul_zero]
  have hE : ∀ p, ∃ e ∈ B.dedges, ∃ τ : ℝ, 0 ≤ τ ∧ τ < 1 ∧ angVert d D p k₀ = pt e.1 e.2 τ := by
    intro p
    obtain ⟨a', b', hab', τ, τ', t0, t1, t2, e1, -⟩ := sub.edge (angVert d D p k₀, passNext M σ (angVert d D) p k₀) (by
      rw [h.link_dedges]; exact ⟨p, k₀, hk, rfl⟩)
    exact ⟨(a', b'), hab', τ, t0, t1.trans_le t2, e1⟩
  choose e he' τ t0 t1 ht using hE
  have inj : ∀ p p', e p = e p' → p = p' := by
    intro p p' hp
    have h2 := x1 p
    have h3 := x1 p'
    have h4 := (isBraided_iff.1 hB) _ (he' p)
    rw [ht p] at h2
    rw [ht p', ← hp] at h3
    simp only [pt, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul] at h2 h3
    have h5 : (τ p - τ p') * ((e p).2 1 - (e p).1 1) = 0 := by linear_combination h2 - h3
    have h6 : τ p = τ p' := by
      rcases mul_eq_zero.1 h5 with h5 | h5
      · exact sub_eq_zero.1 h5
      · exfalso
        rw [h5, mul_zero, add_zero] at h2
        rw [h2, sub_zero] at h5
        simp only [turn, h2, h5] at h4
        simp at h4
    refine (h.inj p p' k₀ k₀ 0 0 hk hk ⟨le_rfl, one_pos⟩ ⟨le_rfl, one_pos⟩ ?_).1
    simp only [passPiece, sub_zero, one_smul, zero_smul, add_zero]
    rw [ht p, ht p', hp, h6]
  by_contra hm
  push_neg at hm
  have two := fun p => hab _ (he' p) ⟨τ p, t0 p, t1 p, by rw [← ht]; exact x0 p, by rw [← ht]; exact x1 p⟩
  have n01 : (⟨0, by omega⟩ : Fin (m + 1)) ≠ ⟨1, by omega⟩ := by simp
  have n02 : (⟨0, by omega⟩ : Fin (m + 1)) ≠ ⟨2, by omega⟩ := by simp
  have n12 : (⟨1, by omega⟩ : Fin (m + 1)) ≠ ⟨2, by omega⟩ := by simp
  rcases two ⟨0, by omega⟩ with a0 | a0 <;> rcases two ⟨1, by omega⟩ with a1 | a1 <;> rcases two ⟨2, by omega⟩ with a2 | a2
  exacts [n01 (inj _ _ (a0.trans a1.symm)), n01 (inj _ _ (a0.trans a1.symm)), n02 (inj _ _ (a0.trans a2.symm)), n12 (inj _ _ (a1.trans a2.symm)),
    n12 (inj _ _ (a1.trans a2.symm)), n02 (inj _ _ (a0.trans a2.symm)), n01 (inj _ _ (a0.trans a1.symm)), n01 (inj _ _ (a0.trans a1.symm))]

namespace Turning

variable {I : Type*} [Finite I] {P : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))} {nx : I → I} {z : I → Fin 3 → ℝ} {sd : I → Fin 3} (h : Turning P nx z sd)
include h

omit [Finite I] in
/-- On the sides at the first corner the curve goes up. -/
lemma up {r : I} (hr : sd r ≠ 1) : z r 1 < z (nx r) 1 := by
  obtain ⟨p, w, α, β, -, -, hβ, -, e1, e2⟩ := h.along r
  have h1 : (corner (sd r + 1) - corner (sd r)) 1 = 1 := by
    generalize sd r = i at hr
    fin_cases i
    · change (1 : ℝ) - 0 = 1; norm_num
    · exact absurd rfl hr
    · change (0 : ℝ) - -1 = 1; norm_num
  have h2 := (abs_le.1 (norm_le_pi_norm β 1)).1
  rw [e2, e1]
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, h1]
  linarith [norm_nonneg β]

omit [Finite I] in
/-- The opposite side is not over the ray. -/
lemma far {r : I} (hr : sd r = 1) : 2 * z r 0 - z r 1 < 0 ∧ 2 * z (nx r) 0 - z (nx r) 1 < 0 := by
  obtain ⟨p, w, α, β, hp, hw, hβ, hα, e1, e2⟩ := h.along r
  rw [hr] at hp e2
  have h1 : 2 * p 0 - p 1 = -1 := by
    rcases hp with rfl | rfl
    · change 2 * (0 : ℝ) - 1 = -1; norm_num
    · change 2 * (-1 : ℝ) - -1 = -1; norm_num
  have h3 : (corner (1 + 1) - corner 1) 0 = -1 ∧ (corner (1 + 1) - corner 1) 1 = -2 := by
    constructor
    · change (-1 : ℝ) - 0 = -1; norm_num
    · change (-1 : ℝ) - 1 = -2; norm_num
  have b0 := abs_le.1 (norm_le_pi_norm β 0)
  have b1 := abs_le.1 (norm_le_pi_norm β 1)
  have w0 := abs_le.1 (norm_le_pi_norm w 0)
  have w1 := abs_le.1 (norm_le_pi_norm w 1)
  rw [e2, e1]
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, h3.1, h3.2]
  constructor <;> linarith [b0.1, b0.2, b1.1, b1.2, w0.1, w0.2, w1.1, w1.2]

/-- **The curve has one edge over the ray.** -/
theorem cross_unique {r s : I} (hr : OverRay (z r, z (nx r))) (hs : OverRay (z s, z (nx s))) : r = s := by
  -- an edge over the ray goes from below to above
  have key : ∀ {r}, OverRay (z r, z (nx r)) → sd r ≠ 1 ∧ z r 1 ≤ 0 ∧ 0 < z (nx r) 1 := by
    rintro r ⟨u, u0, u1, h1, h2⟩
    simp only [pt, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul] at h1 h2
    have hr : sd r ≠ 1 := fun hr => by
      obtain ⟨f1, f2⟩ := h.far hr
      nlinarith [mul_pos (sub_pos.2 u1) (neg_pos.2 f1), mul_nonneg u0 (neg_pos.2 f2).le]
    have h3 := h.up hr
    refine ⟨hr, ?_, ?_⟩
    · nlinarith [mul_nonneg u0 (sub_pos.2 h3).le]
    · nlinarith [mul_pos (sub_pos.2 u1) (sub_pos.2 h3)]
  set A : Set I := {q | sd q ≠ 1 ∧ z q 1 ≤ 0} with hA
  have c1 : (nx ⁻¹' A).ncard = A.ncard := Set.ncard_preimage_of_injective_subset_range h.bij.1 fun q _ => h.bij.2 q
  have f : ∀ X : Set I, X.Finite := fun X => X.toFinite
  have c2 := Set.ncard_inter_add_ncard_diff_eq_ncard A (nx ⁻¹' A) (f _)
  have c3 := Set.ncard_inter_add_ncard_diff_eq_ncard (nx ⁻¹' A) A (f _)
  rw [Set.inter_comm] at c3
  have c4 : (nx ⁻¹' A \ A).ncard ≤ 1 := by
    refine (Set.ncard_le_one (f _)).2 ?_
    have ex : ∀ q ∈ nx ⁻¹' A \ A, sd q = 1 ∧ sd (nx q) ≠ sd q := by
      rintro q ⟨⟨q1, q2⟩, q3⟩
      have : sd q = 1 := by
        by_contra hq
        have := h.up hq
        exact q3 ⟨hq, by linarith⟩
      exact ⟨this, by rw [this]; exact q1⟩
    intro q hq q' hq'
    exact h.once q q' ((ex q hq).1.trans (ex q' hq').1.symm) (ex q hq).2 (ex q' hq').2
  have mem : ∀ {r}, OverRay (z r, z (nx r)) → r ∈ A \ nx ⁻¹' A := fun hr =>
    ⟨⟨(key hr).1, (key hr).2.1⟩, fun h' => (key hr).2.2.not_ge h'.2⟩
  exact (Set.ncard_le_one (f _)).1 (by omega) r (mem hr) s (mem hs)

end Turning

/-- The edges of the triangle turn positively. -/
lemma Runs.turn_pos {M : PolygonalLink ℝ (Fin 3 → ℝ)} (h : SeifertSurface.Runs M corner) {e : (Fin 3 → ℝ) × (Fin 3 → ℝ)} (he : e ∈ M.dedges) :
    0 < turn e.1 e.2 := by
  obtain ⟨i, τ, τ', -, t1, -, e1, e2⟩ := h.edge e he
  have h1 : turn e.1 e.2 = (τ' - τ) * turn (corner i) (corner (i + 1) - corner i) := by
    rw [e1, e2]; simp only [pt, turn, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]; ring
  rw [h1, (turn_corner i).1, mul_one]; exact sub_pos.2 t1

/-- The triangle has one edge over the ray. -/
lemma Runs.start_of_overRay {M : PolygonalLink ℝ (Fin 3 → ℝ)} (h : SeifertSurface.Runs M corner) {e : (Fin 3 → ℝ) × (Fin 3 → ℝ)} (he : e ∈ M.dedges)
    (hr : OverRay e) : e.1 = corner 0 := by
  obtain ⟨i, τ, τ', t0, t1, t2, e1, e2⟩ := h.edge e he
  obtain ⟨u, u0, u1, h1, h2⟩ := hr
  have s0 : 0 ≤ (1 - u) * τ + u * τ' := add_nonneg (mul_nonneg (sub_pos.2 u1).le t0) (mul_nonneg u0 (t0.trans t1.le))
  have s1 : (1 - u) * τ + u * τ' < 1 := by nlinarith [mul_pos (sub_pos.2 u1) (sub_pos.2 (t1.trans_le t2)), mul_nonneg u0 (sub_nonneg.2 t2)]
  have e3 : pt e.1 e.2 u = pt (corner i) (corner (i + 1)) ((1 - u) * τ + u * τ') := by rw [e1, e2]; unfold pt; module
  rw [e3] at h1 h2
  fin_cases i
  · change 0 + ((1 - u) * τ + u * τ') * (1 - 0) = 0 at h2
    have : τ = 0 := by nlinarith [mul_nonneg u0 (sub_pos.2 t1).le]
    rw [e1, this, pt_zero]; rfl
  · change 0 < 0 + ((1 - u) * τ + u * τ') * (-1 - 0) at h1
    linarith
  · change -1 + ((1 - u) * τ + u * τ') * (0 - -1) = 0 at h2
    linarith

/-- **The triangle and a curve that turns once around it are, up to isotopy through closed braids, a link that reads a word with at most two
strands.** -/
theorem Turning.exists_two_strands {I : Type*} [Finite I] {M B : PolygonalLink ℝ (Fin 3 → ℝ)} {nx : I → I} {z : I → Fin 3 → ℝ} {sd : I → Fin 3}
    (h : Turning M.dedges nx z sd) (hM : SeifertSurface.Runs M corner) (hB : B.dedges = M.dedges ∪ range fun r => (z r, z (nx r))) :
    ∃ (L' : PolygonalLink ℝ (Fin 3 → ℝ)) (m : ℕ) (l : List (Fin m × Bool)), m ≤ 1 ∧ GoodEquiv B L' ∧ Reads L' l := by
  have hb : B.IsBraided := isBraided_iff.2 fun e he => by
    rw [hB] at he
    rcases he with he | ⟨r, rfl⟩
    exacts [Runs.turn_pos hM he, (h.along r).turn_pos]
  obtain ⟨⟨p, p'⟩, hp, e0⟩ := hM.corner 0
  have hp' : (p, p') ∈ B.dedges := hB ▸ .inl hp
  have hk : 0 < B.k := by obtain ⟨i, -⟩ := hp'; exact i.pos
  obtain ⟨m, M', σ, d, D, A, sub⟩ := PolygonalLink.IsBraided.exists_angData hb hk
  obtain ⟨b, hb'⟩ : ∃ b, ∀ r, OverRay (z r, z (nx r)) → (z r, z (nx r)) = b := by
    by_cases hr : ∃ r, OverRay (z r, z (nx r))
    · obtain ⟨r, hr⟩ := hr
      exact ⟨_, fun s hs => by rw [h.cross_unique hs hr]⟩
    · exact ⟨(p, p'), fun r h => absurd ⟨r, h⟩ hr⟩
  have hm : m ≤ 1 := A.strands_le hb sub (v := p) ⟨_, hp', rfl⟩ (by rw [show p = corner 0 from e0]; exact one_pos) (by rw [show p = corner 0 from e0]; rfl)
    (a := (p, p')) (b := b) fun e he hr => by
      rw [hB] at he
      rcases he with he | ⟨r, rfl⟩
      · left
        have h1 : e.1 = p := (Runs.start_of_overRay hM he hr).trans e0.symm
        obtain ⟨x, y⟩ := e
        simp only at h1
        subst h1
        rw [dedges_fst_unique he hp]
      · exact .inr (hb' r hr)
  obtain ⟨-, L', -, l, -, -, -, h1, h2⟩ := PolygonalLink.IsBraided.exists_reads_of_angular hb A.three A.inj A.pos A.det A.sec sub one_pos
  exact ⟨L', m, l, hm, h1, h2⟩

end QOU.MathlibExt.PL
