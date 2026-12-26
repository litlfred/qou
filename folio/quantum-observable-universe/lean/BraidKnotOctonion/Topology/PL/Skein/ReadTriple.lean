/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Skein.Read
import QOU.BraidsAndKnots.GenBraid.PathMove

set_option autoImplicit false

/-!
# Every skein triple in space is a skein triple of closed braids

`Tied.exists_words`: the three links of a skein triple on half-planes close to the crossing are the
closures of `w σᵢ`, `w σᵢ⁻¹` and `w`, for one word `w`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Topology AngRead Sec QOU.LinkCarrier MvPolynomial

variable {S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))} {a b c e m : Fin 3 → ℝ} {μ κ ν : ℝ}
  {P N O : PolygonalLink ℝ (Fin 3 → ℝ)} {n M : ℕ} {σ : Equiv.Perm (Fin (n + 1))} {d : ℕ → ℝ × ℝ}
  {D : Fin (n + 1) → ℕ → ℝ × ℝ} {s t : Fin (n + 1)}

lemma lift_eq_bump : lift D s m = bump s ((D s 0).1 * m 2 - (D s 0).2) D := by
  funext p k
  unfold lift bump
  split_ifs with h
  · rw [h.1, h.2]; simp
  · rfl

/-- **Data near those of a skein triple** satisfy the conditions for reading the crossing. -/
lemma Tied.eventually_near (h : Tied M σ d D s t m S a b c e μ κ ν P N O) (hT : Thin M σ D s t) :
    ∀ᶠ x in 𝓝 (AngData.coords M D), NearD M σ D s t (dataOf x) ∧
      0 < det2 ((dataOf x (σ.symm t) (M - 1)).1 - (dataOf x (σ.symm s) (M - 1)).1,
        (dataOf x (σ.symm t) (M - 1)).2 - (dataOf x (σ.symm s) (M - 1)).2)
          ((dataOf x t 0).1 - (dataOf x s 0).1, (dataOf x t 0).2 - (dataOf x s 0).2) ∧
      det2 ((dataOf x (σ.symm t) (M - 1)).1 - (dataOf x (σ.symm s) (M - 1)).1,
        (dataOf x (σ.symm t) (M - 1)).2 - (dataOf x (σ.symm s) (M - 1)).2)
          ((dataOf x t 0).1 - (dataOf x s 0).1,
            (dataOf x t 0).2 - ((dataOf x s 0).2 + ((D s 0).1 * m 2 - (D s 0).2))) < 0 := by
  have hM := h.ang.three
  obtain ⟨o1, o2, o3, o4, o5⟩ := h.order
  have c1 : ∀ p k, ContinuousAt (fun x : Coord n M → ℝ => (dataOf x p k).1) (AngData.coords M D) :=
    fun p k => (AngData.continuous_dataOf p k).fst.continuousAt
  have c2 : ∀ p k, ContinuousAt (fun x : Coord n M → ℝ => (dataOf x p k).2) (AngData.coords M D) :=
    fun p k => (AngData.continuous_dataOf p k).snd.continuousAt
  have v : ∀ p k, k < M → dataOf (AngData.coords M D) p k = D p k := fun p k hk =>
    AngData.dataOf_coords D p hk
  have lt : ∀ p q k, k < M → (D p k).1 < (D q k).1 →
      ∀ᶠ x in 𝓝 (AngData.coords M D), (dataOf x p k).1 < (dataOf x q k).1 := fun p q k hk hpq =>
    (c1 p k).eventually_lt (c1 q k) (by rw [v p k hk, v q k hk]; exact hpq)
  have all : ∀ (H : Fin (n + 1) → Fin (n + 1) → Prop) (k : ℕ), k < M →
      (∀ p q, H p q → (D p k).1 < (D q k).1) →
      ∀ᶠ x in 𝓝 (AngData.coords M D), ∀ p q, H p q → (dataOf x p k).1 < (dataOf x q k).1 :=
    fun H k hk hH => Filter.eventually_all.2 fun p => Filter.eventually_all.2 fun q => by
      by_cases hpq : H p q
      · exact (lt p q k hk (hH p q hpq)).mono fun _ h _ => h
      · exact Filter.Eventually.of_forall fun _ h => absurd h hpq
  have f1 := all _ 0 (by omega) fun p q (h : (D p 0).1 < (D q 0).1) => h
  have f2 := all _ 1 (by omega) hT.next
  have f3 := all _ (M - 1) (by omega) hT.prev
  have f4 := lt _ _ 1 (by omega) o2
  have f5 := lt _ _ (M - 1) (by omega) o3
  have cu := c1 (σ.symm s) (M - 1); have cv := c1 (σ.symm t) (M - 1)
  have cu' := c2 (σ.symm s) (M - 1); have cv' := c2 (σ.symm t) (M - 1)
  have cs := c1 s 0; have ct := c1 t 0; have cs' := c2 s 0; have ct' := c2 t 0
  have f6 : ∀ᶠ x in 𝓝 (AngData.coords M D),
      0 < det2 ((dataOf x (σ.symm t) (M - 1)).1 - (dataOf x (σ.symm s) (M - 1)).1,
        (dataOf x (σ.symm t) (M - 1)).2 - (dataOf x (σ.symm s) (M - 1)).2)
          ((dataOf x t 0).1 - (dataOf x s 0).1, (dataOf x t 0).2 - (dataOf x s 0).2) := by
    refine continuousAt_const.eventually_lt
      (((cv.sub cu).mul (ct'.sub cs')).sub ((cv'.sub cu').mul (ct.sub cs))) ?_
    simp only [det2, v _ _ (show M - 1 < M by omega), v _ _ (show 0 < M by omega), o1, sub_self, mul_zero, sub_zero]
    exact mul_pos (sub_pos.2 o3) (sub_pos.2 o4)
  have f7 : ∀ᶠ x in 𝓝 (AngData.coords M D),
      det2 ((dataOf x (σ.symm t) (M - 1)).1 - (dataOf x (σ.symm s) (M - 1)).1,
        (dataOf x (σ.symm t) (M - 1)).2 - (dataOf x (σ.symm s) (M - 1)).2)
          ((dataOf x t 0).1 - (dataOf x s 0).1,
            (dataOf x t 0).2 - ((dataOf x s 0).2 + ((D s 0).1 * m 2 - (D s 0).2))) < 0 := by
    refine ContinuousAt.eventually_lt
      (((cv.sub cu).mul (ct'.sub (cs'.add continuousAt_const))).sub ((cv'.sub cu').mul (ct.sub cs)))
      continuousAt_const ?_
    simp only [det2, v _ _ (show M - 1 < M by omega), v _ _ (show 0 < M by omega), o1, sub_self, mul_zero, sub_zero]
    rw [o1] at o5
    exact mul_neg_of_pos_of_neg (sub_pos.2 o3) (by linarith)
  filter_upwards [f1, f2, f3, f4, f5, f6, f7] with x g1 g2 g3 g4 g5 g6 g7
  exact ⟨⟨g1, g2, g3, g4, g5⟩, g6, g7⟩

variable (s) in
/-- The shift of the height of the strand `s` on half-plane `0`. -/
def atZ (δ : ℝ) (v : Coord n M) : ℝ := if (v.1.1 = s ∧ v.1.2.val = 0) ∧ v.2 = false then δ else 0

lemma dataOf_atZ (hM0 : 0 < M) (δ : ℝ) (x : Coord n M → ℝ) :
    dataOf (x + atZ s δ) = bump s δ (dataOf x) := by
  funext p k
  by_cases hk : k < M
  · by_cases hp : p = s ∧ k = 0
    · simp [bump, dataOf, atZ, hM0, hp]
    · simp [bump, dataOf, atZ, hk, hp]
  · have : ¬ (p = s ∧ k = 0) := by omega
    simp [bump, dataOf, hk, this]

lemma coords_bump (δ : ℝ) (E : Fin (n + 1) → ℕ → ℝ × ℝ) :
    AngData.coords M (bump s δ E) = AngData.coords M E + atZ s δ := by
  funext v
  obtain ⟨⟨p, k⟩, b⟩ := v
  by_cases hp : p = s ∧ k.val = 0
  · cases b <;> simp [bump, AngData.coords, atZ, hp]
  · cases b <;> simp [bump, AngData.coords, atZ, hp]

/-- Data in general position exist near `x₀` for two permutations, also after a shift. -/
lemma exists_general_shift (hM : 3 ≤ M) (σ' : Equiv.Perm (Fin (n + 1))) (δ : Coord n M → ℝ)
    (x₀ : Coord n M → ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ x : Coord n M → ℝ, (∀ i, |x i - x₀ i| < ε) ∧ InGeneral M σ (dataOf x) ∧
      InGeneral M σ (dataOf (x + δ)) ∧ InGeneral M σ' (dataOf x) := by
  let g := genPoly (m := n) σ hM
  let g₁ := bind₁ (fun v => X v + C (δ v)) g
  let g₂ := genPoly (m := n) σ' hM
  have e₁ : ∀ x, eval x g₁ = eval (x + δ) g := fun x => by
    simp only [g₁, eval, eval₂Hom_bind₁]
    congr 2; funext v; simp
  obtain ⟨y, -, hy⟩ := exists_general (σ := σ) hM x₀ hε
  obtain ⟨z, -, hz⟩ := exists_general (σ := σ') hM x₀ hε
  have h0 : g ≠ 0 := fun e => (eval_genPoly_ne_zero_iff hM y).2 hy (by
    show eval y g = 0; rw [e, map_zero])
  have h2 : g₂ ≠ 0 := fun e => (eval_genPoly_ne_zero_iff hM z).2 hz (by
    show eval z g₂ = 0; rw [e, map_zero])
  have h1 : g₁ ≠ 0 := fun e => (eval_genPoly_ne_zero_iff hM y).2 hy (by
    have := e₁ (y - δ)
    rw [e, map_zero, sub_add_cancel] at this; exact this.symm)
  obtain ⟨x, hx, hne⟩ := exists_eval_ne_zero_near_field (mul_ne_zero (mul_ne_zero h0 h1) h2) x₀ hε
  rw [map_mul, map_mul] at hne
  refine ⟨x, hx, (eval_genPoly_ne_zero_iff hM x).1 (left_ne_zero_of_mul (left_ne_zero_of_mul hne)),
    (eval_genPoly_ne_zero_iff hM _).1 ?_, (eval_genPoly_ne_zero_iff hM x).1 (right_ne_zero_of_mul hne)⟩
  rw [← e₁]; exact right_ne_zero_of_mul (left_ne_zero_of_mul hne)

/-- **The words of the three links of a skein triple**, read from data `x` as close as one likes. -/
theorem Tied.exists_words (h : Tied M σ d D s t m S a b c e μ κ ν P N O) (hT : Thin M σ D s t) {ρ : ℝ}
    (hρ : 0 < ρ) : ∃ (x : Coord n M → ℝ) (l : ℕ → List (Pr n)) (i : Fin n),
      x ∈ Path.Box (AngData.coords M D) ρ ∧
      (∀ i < M, IsEv (hp (dataOf x) i) (hpN M σ (dataOf x) i) (l i)) ∧
      i.val = (Finset.univ.filter fun r => (D s 0).1 < (D (σ r) 0).1).card ∧
      LocClass M σ D (close (wordBraid (midWord M σ (dataOf x) l ++ [(i, true)]))) ∧
      LocClass M σ (lift D s m) (close (wordBraid (midWord M σ (dataOf x) l ++ [(i, false)]))) ∧
      LocClass M (Equiv.swap s t * σ) D (close (wordBraid (midWord M σ (dataOf x) l))) := by
  have hM := h.ang.three
  have hM0 : 0 < M := by omega
  obtain ⟨B, -⟩ := h.other
  obtain ⟨C, -⟩ := h.smooth
  obtain ⟨βA, hβA⟩ := box_class (moveVertexAll n M σ d) h.ang
  obtain ⟨βB, hβB⟩ := box_class (moveVertexAll n M σ d) B
  obtain ⟨βC, hβC⟩ := box_class (moveVertexAll n M (Equiv.swap s t * σ) d) C
  obtain ⟨εA, hεA, HA⟩ := id hβA
  obtain ⟨εB, hεB, HB⟩ := id hβB
  obtain ⟨εC, hεC, HC⟩ := id hβC
  obtain ⟨ε', hε', H'⟩ := Metric.eventually_nhds_iff.1 (h.eventually_near hT)
  obtain ⟨ε, hε, h1, h2, h3, h4, h5⟩ : ∃ ε > 0, ε ≤ εA ∧ ε ≤ εB ∧ ε ≤ εC ∧ ε ≤ ε' ∧ ε ≤ ρ :=
    ⟨min εA (min εB (min εC (min ε' ρ))), by positivity, by simp⟩
  -- a point at which `s` is a little inside of `t`
  let δ := (D s 0).1 * m 2 - (D s 0).2
  let sY : Coord n M := ((s, ⟨0, hM0⟩), true)
  obtain ⟨x, hx, G1, G2, G3⟩ := exists_general_shift (σ := σ) hM (Equiv.swap s t * σ)
    (atZ s δ)
    (fun v => AngData.coords M D v + if v = sY then ε / 2 else 0) (show 0 < ε / 4 by positivity)
  have hbox : ∀ v, |x v - AngData.coords M D v| < ε := by
    intro v
    have := hx v
    rw [abs_lt] at this ⊢
    split_ifs at this <;> constructor <;> linarith
  have cS : AngData.coords M D sY = (D s 0).1 := by simp [AngData.coords, sY]
  have cT : AngData.coords M D ((t, ⟨0, hM0⟩), true) = (D t 0).1 := by simp [AngData.coords]
  have hs : (dataOf x t 0).1 < (dataOf x s 0).1 := by
    have e1 : (dataOf x t 0).1 = x ((t, ⟨0, hM0⟩), true) := by simp [dataOf, hM0]
    have e2 : (dataOf x s 0).1 = x sY := by simp [dataOf, hM0, sY]
    have k1 := abs_lt.1 (hx sY)
    have k2 := abs_lt.1 (hx ((t, ⟨0, hM0⟩), true))
    have hne : ((t, ⟨0, hM0⟩), true) ≠ sY := by
      intro e; simp only [sY, Prod.mk.injEq] at e; exact h.ne e.1.1.symm
    rw [if_pos rfl, cS] at k1
    rw [if_neg hne, cT, ← h.order.1] at k2
    rw [e1, e2]; linarith [k1.1, k2.2]
  have eB : AngData.coords M (lift D s m) = AngData.coords M D + atZ s δ := by
    rw [lift_eq_bump, coords_bump]
  obtain ⟨near, pos, neg⟩ := H' ((dist_pi_lt_iff hε').2 fun v => by
    rw [Real.dist_eq]; exact (hbox v).trans_le h4)
  obtain ⟨lA, hA, wA⟩ := (HA x (fun v => (hbox v).trans_le h1) G1).exists_lists
  obtain ⟨lB, hB, wB⟩ := (HB _ (fun v => by
    rw [eB]; simp only [Pi.add_apply]; rw [add_sub_add_right_eq_sub]; exact (hbox v).trans_le h2)
      G2).exists_lists
  obtain ⟨lC, hC, wC⟩ := (HC x (fun v => (hbox v).trans_le h3) G3).exists_lists
  rw [dataOf_atZ hM0] at hB wB
  obtain ⟨w1, w2, w3⟩ := three_words hM h.ne h.order.1 hT.inj near hs hA hB hC pos neg
  rw [w1] at wA; rw [w2] at wB; rw [w3] at wC
  exact ⟨x, lA, _, fun v => (hbox v).trans_le h5, hA, rfl, wA ▸ hβA, wB ▸ hβB, wC ▸ hβC⟩

end QOU.MathlibExt.PL
