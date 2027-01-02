/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.LaurentSystem
import BraidKnotOctonion.Topology.PL.LinkDiagram.Colouring
import BraidKnotOctonion.Topology.PL.Seifert.SheetIndex
import BraidKnotOctonion.Topology.PL.Seifert.ColourCount

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The colourings of a diagram and the determinant of the colouring equations

* `Shadow.sum_rel`: if the edges have an index, a sum of the colouring equations with units as coefficients is `0`. So one equation follows
  from the others.
* `Shadow.finite_col`, `Shadow.sub_le_two_mul_finrank`: over the Laurent polynomials in `q` over a field, the span of the determinant of the
  colouring equations is at most twice the dimension of the space of colourings with functions on `ℤ`, where `q²` is the shift.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Equiv MathlibExt.LinkDiagram

namespace Shadow

variable {V X : Type*} [Fintype V] [DecidableEq V] [Fintype X] [DecidableEq X] {D : Shadow V X} {ε : X → Bool} {v₀ : V}

section Index

variable {R : Type*} [CommRing R] (Q : Rˣ)

/-- **A relation between the colouring equations.** -/
theorem sum_rel {n : V → ℤ} (hn : IsIndex D.σ D.a D.c n) :
    ∑ v, ((Q ^ (2 * n (D.σ v)) : Rˣ) : R) • (ed R (D.σ v) - D.out (Q : R) ((Q⁻¹ : Rˣ) : R) Finset.univ ε v) = 0 := by
  set w : V → R := fun v => ((Q ^ (2 * n v) : Rˣ) : R) with hw
  have e1 : ∑ v, w (D.σ v) • ed R (D.σ v) = ∑ v, w v • ed R v := Equiv.sum_comp D.σ fun v => w v • ed R v
  have e2 : ∀ v, (w v - w (D.σ v)) • ed R v = ∑ x, ((if v = D.a x then (w (D.a x) - w (D.σ (D.a x))) • ed R (D.a x) else 0) +
      if v = D.c x then (w (D.c x) - w (D.σ (D.c x))) • ed R (D.c x) else 0) := by
    intro v
    by_cases h : ∃ x, v = D.a x ∨ v = D.c x
    · obtain ⟨x, hx⟩ := h
      rw [Finset.sum_eq_single x]
      · rcases hx with rfl | rfl
        · rw [if_pos rfl, if_neg (D.ac_ne x), add_zero]
        · rw [if_neg (D.ac_ne x).symm, if_pos rfl, zero_add]
      · intro y _ hy
        rcases hx with rfl | rfl
        · rw [if_neg fun e => hy (D.a_injective e).symm, if_neg (D.ac_ne' x y), add_zero]
        · rw [if_neg (D.ac_ne' y x).symm, if_neg fun e => hy (D.c_injective e).symm, add_zero]
      · exact fun h => absurd (Finset.mem_univ _) h
    · push_neg at h
      rw [Finset.sum_eq_zero fun x _ => by rw [if_neg (h x).1, if_neg (h x).2, add_zero], hw]
      simp only [hn.off v h, sub_self, zero_smul]
  have e3 : ∑ v, (w v - w (D.σ v)) • ed R v = ∑ v, w (D.σ v) • ∑ x, ((if v = D.a x then wa (Q : R) Finset.univ ε x else 0) •
      (ed R (D.c x) - ed R (D.a x)) + (if v = D.c x then wc ((Q⁻¹ : Rˣ) : R) Finset.univ ε x else 0) • (ed R (D.a x) - ed R (D.c x))) := by
    rw [Finset.sum_congr rfl fun v _ => e2 v]
    simp only [Finset.smul_sum]
    rw [Finset.sum_comm, Finset.sum_comm (s := (Finset.univ : Finset V))]
    refine Finset.sum_congr rfl fun x _ => ?_
    have pick : ∀ (u : V) (A : V → R), (∑ v, if v = u then A else 0) = A := fun u A => by
      rw [Finset.sum_ite_eq' Finset.univ u fun _ => A, if_pos (Finset.mem_univ u)]
    have e5 : ∀ (v : V) (s t : R) (A B : V → R), w (D.σ v) • ((if v = D.a x then s else 0) • A + (if v = D.c x then t else 0) • B) =
        (if v = D.a x then (w (D.σ (D.a x)) * s) • A else 0) + if v = D.c x then (w (D.σ (D.c x)) * t) • B else 0 := by
      intro v s t A B
      rw [smul_add]
      congr 1
      · split_ifs with h
        · rw [h, smul_smul]
        · rw [zero_smul, smul_zero]
      · split_ifs with h
        · rw [h, smul_smul]
        · rw [zero_smul, smul_zero]
    simp only [e5]
    rw [Finset.sum_add_distrib, Finset.sum_add_distrib, pick, pick, pick, pick]
    have hq : ((Q⁻¹ : Rˣ) : R) * (Q : R) = 1 := Q.inv_mul
    have h1 : w (D.σ (D.c x)) = (Q : R) ^ 2 * w (D.c x) := by
      simp only [hw]; rw [hn.c₁, mul_add, zpow_add, Units.val_mul, mul_comm]; congr 1
    have h2 : w (D.a x) = (Q : R) ^ 2 * w (D.c x) := by
      rw [← h1]; simp only [hw]; rw [hn.a₀, hn.c₁]
    have h3 : w (D.σ (D.a x)) = w (D.c x) := by simp only [hw]; rw [hn.a₁]
    rw [h1, h2, h3]
    unfold wa wc
    rw [if_pos (Finset.mem_univ x), if_pos (Finset.mem_univ x)]
    have h4 : (Q : R) ^ 2 * w (D.c x) * (1 - ((Q⁻¹ : Rˣ) : R) ^ 2) = (Q : R) ^ 2 * w (D.c x) - w (D.c x) := by
      linear_combination (-(w (D.c x)) * (((Q⁻¹ : Rˣ) : R) * (Q : R) + 1)) * hq
    cases ε x
    · simp only [Bool.false_eq_true, if_false, mul_zero, zero_smul, add_zero]
      module
    · simp only [if_true, mul_zero, zero_smul, zero_add]
      rw [h4]
      module
  have e4 : ∀ v, D.out (Q : R) ((Q⁻¹ : Rˣ) : R) Finset.univ ε v = ed R v + ∑ x, ((if v = D.a x then wa (Q : R) Finset.univ ε x else 0) •
      (ed R (D.c x) - ed R (D.a x)) + (if v = D.c x then wc ((Q⁻¹ : Rˣ) : R) Finset.univ ε x else 0) • (ed R (D.a x) - ed R (D.c x))) :=
    fun v => rfl
  change ∑ v, w (D.σ v) • _ = 0
  simp only [e4, smul_sub, smul_add, Finset.sum_sub_distrib, Finset.sum_add_distrib] at e3 ⊢
  rw [e1, ← sub_sub, ← Finset.sum_sub_distrib]
  simp only [← sub_smul]
  rw [e3, sub_self]

end Index

section Laurent

open LaurentPolynomial _root_.MathlibExt.LaurentSystem

variable {K : Type*} [CommRing K]

/-- The variable `q` of the Laurent polynomials, as a unit. -/
noncomputable def qUnit (K : Type*) [CommRing K] : K[T;T⁻¹]ˣ := ⟨T 1, T (-1), by rw [← T_add]; exact T_zero, by rw [← T_add]; exact T_zero⟩

lemma qUnit_zpow (n : ℤ) : ((qUnit K ^ n : K[T;T⁻¹]ˣ) : K[T;T⁻¹]) = T n := by
  have h : ∀ k : ℕ, ((qUnit K ^ k : K[T;T⁻¹]ˣ) : K[T;T⁻¹]) = T k := fun k => by
    rw [Units.val_pow_eq_pow_val]; change (T 1) ^ k = _; rw [T_pow, mul_one]
  have h' : ∀ k : ℕ, (((qUnit K)⁻¹ ^ k : K[T;T⁻¹]ˣ) : K[T;T⁻¹]) = T (-k) := fun k => by
    rw [Units.val_pow_eq_pow_val]; change (T (-1)) ^ k = _; rw [T_pow, mul_neg_one]
  obtain ⟨k, rfl | rfl⟩ := n.eq_nat_or_neg
  · rw [zpow_natCast, h]
  · rw [zpow_neg, zpow_natCast, ← inv_pow, h']

variable (D ε v₀) in
/-- The rows of the colouring equations over the Laurent polynomials. -/
noncomputable def lrow (K : Type*) [CommRing K] : V → V → K[T;T⁻¹] := D.row (T 1 : K[T;T⁻¹]) (T (-1)) v₀ Finset.univ ε

lemma pair_ed (y : V → ℤ → K) (n : ℤ) (v : V) : pair y ((T n : K[T;T⁻¹]) • ed K[T;T⁻¹] v) = y v (-n) := by
  have : ((T n : K[T;T⁻¹]) • ed K[T;T⁻¹] v) = Pi.single v (T n) := by
    unfold ed
    funext i
    by_cases h : i = v
    · subst h; simp only [Pi.smul_apply, Pi.single_eq_same, smul_eq_mul, mul_one]
    · simp only [Pi.smul_apply, Pi.single_eq_of_ne h, smul_eq_mul, mul_zero]
  rw [this, pair_single_T]

lemma pair_out_a (y : V → ℤ → K) (n : ℤ) (x : X) :
    pair y ((T n : K[T;T⁻¹]) • D.out (T 1 : K[T;T⁻¹]) (T (-1)) Finset.univ ε (D.a x)) =
      if ε x then y (D.a x) (-n) else y (D.c x) (-n) + y (D.a x) (-(n + 2)) - y (D.c x) (-(n + 2)) := by
  rw [out_a, wa, if_pos (Finset.mem_univ x)]
  cases ε x
  · simp only [Bool.false_eq_true, if_false]
    rw [show (T n : K[T;T⁻¹]) • (ed K[T;T⁻¹] (D.a x) + (1 - (T 1 : K[T;T⁻¹]) ^ 2) • (ed K[T;T⁻¹] (D.c x) - ed K[T;T⁻¹] (D.a x))) =
        (T n : K[T;T⁻¹]) • ed K[T;T⁻¹] (D.c x) + (T (n + 2) : K[T;T⁻¹]) • ed K[T;T⁻¹] (D.a x) - (T (n + 2) : K[T;T⁻¹]) • ed K[T;T⁻¹] (D.c x) by
      rw [T_add, T_pow]; simp only [Nat.cast_ofNat, mul_one]; module]
    rw [map_sub, map_add, pair_ed, pair_ed, pair_ed]
  · simp only [if_true, zero_smul, add_zero]
    exact pair_ed y n _

lemma pair_out_c (y : V → ℤ → K) (n : ℤ) (x : X) :
    pair y ((T n : K[T;T⁻¹]) • D.out (T 1 : K[T;T⁻¹]) (T (-1)) Finset.univ ε (D.c x)) =
      if ε x then y (D.a x) (-n) + y (D.c x) (-(n - 2)) - y (D.a x) (-(n - 2)) else y (D.c x) (-n) := by
  rw [out_c, wc, if_pos (Finset.mem_univ x)]
  cases ε x
  · simp only [Bool.false_eq_true, if_false, zero_smul, add_zero]
    exact pair_ed y n _
  · simp only [if_true]
    rw [show (T n : K[T;T⁻¹]) • (ed K[T;T⁻¹] (D.c x) + (1 - (T (-1) : K[T;T⁻¹]) ^ 2) • (ed K[T;T⁻¹] (D.a x) - ed K[T;T⁻¹] (D.c x))) =
        (T n : K[T;T⁻¹]) • ed K[T;T⁻¹] (D.a x) + (T (n - 2) : K[T;T⁻¹]) • ed K[T;T⁻¹] (D.c x) - (T (n - 2) : K[T;T⁻¹]) • ed K[T;T⁻¹] (D.a x) by
      rw [sub_eq_add_neg n, T_add, T_pow]; simp only [Nat.cast_ofNat, mul_neg_one]; module]
    rw [map_sub, map_add, pair_ed, pair_ed, pair_ed]

lemma pair_out_other (y : V → ℤ → K) (n : ℤ) {v : V} (h : ∀ x, v ≠ D.a x ∧ v ≠ D.c x) :
    pair y ((T n : K[T;T⁻¹]) • D.out (T 1 : K[T;T⁻¹]) (T (-1)) Finset.univ ε v) = y v (-n) := by
  rw [out_other h, pair_ed]

/-- **The solutions of the colouring equations**: one equation follows from the others. -/
lemma mem_sol_iff {n : V → ℤ} (hn : IsIndex D.σ D.a D.c n) {y : V → ℤ → K} : y ∈ sol (lrow D ε v₀ K) ↔
    y v₀ = 0 ∧ ∀ v k, y (D.σ v) (-k) = pair y ((T k : K[T;T⁻¹]) • D.out (T 1 : K[T;T⁻¹]) (T (-1)) Finset.univ ε v) := by
  rw [mem_sol]
  constructor
  · intro h
    have h0 : y v₀ = 0 := funext fun k => by
      have := h v₀ (-k)
      rw [lrow, row, if_pos rfl, pair_ed, neg_neg] at this; exact this
    refine ⟨h0, ?_⟩
    set rel : V → V → K[T;T⁻¹] := fun v => ed K[T;T⁻¹] (D.σ v) - D.out (T 1 : K[T;T⁻¹]) (T (-1)) Finset.univ ε v with hrel
    have h1 : ∀ v, D.σ v ≠ v₀ → ∀ k, pair y ((T k : K[T;T⁻¹]) • rel v) = 0 := fun v hv k => by
      have := h (D.σ v) k
      rw [lrow, row, if_neg hv, symm_apply_apply] at this; exact this
    have h2 : ∀ v k, pair y ((T k : K[T;T⁻¹]) • rel v) = 0 := by
      intro v k
      by_cases hv : D.σ v = v₀
      swap
      · exact h1 v hv k
      have hs := sum_rel (qUnit K) (ε := ε) hn
      simp only [qUnit_zpow] at hs
      change ∑ v, (T (2 * n (D.σ v)) : K[T;T⁻¹]) • rel v = 0 at hs
      rw [← Finset.add_sum_erase _ _ (Finset.mem_univ v)] at hs
      have h3 := congrArg (fun u => pair y ((T (k - 2 * n (D.σ v)) : K[T;T⁻¹]) • u)) hs
      simp only [smul_add, smul_smul, ← T_add, sub_add_cancel, Finset.smul_sum, map_add, map_sum, smul_zero, map_zero] at h3
      rw [Finset.sum_eq_zero fun w hw => h1 w (fun e => Finset.ne_of_mem_erase hw (D.σ.injective (e.trans hv.symm))) _, add_zero] at h3
      exact h3
    intro v k
    have := h2 v k
    rw [hrel] at this
    simp only [smul_sub, map_sub, pair_ed] at this
    exact sub_eq_zero.1 this
  · rintro ⟨h0, h⟩ u k
    unfold lrow row
    split_ifs with hu
    · rw [pair_ed, h0]; rfl
    · rw [smul_sub, map_sub, pair_ed, ← h, apply_symm_apply, sub_self]

/-- The colours at the places of one parity are a colouring. -/
lemma isCol_of_sol {n : V → ℤ} (hn : IsIndex D.σ D.a D.c n) {y : V → ℤ → K} (h : y ∈ sol (lrow D ε v₀ K)) (s : ℤ) :
    (fun v k => y v (2 * k + s)) ∈ Col K D.σ D.a D.c ε v₀ := by
  obtain ⟨h0, h⟩ := (mem_sol_iff hn).1 h
  have ha : ∀ x j, y (D.σ (D.a x)) j = if ε x then y (D.a x) j else y (D.c x) j + y (D.a x) (j - 2) - y (D.c x) (j - 2) := fun x j => by
    have := h (D.a x) (-j)
    rw [pair_out_a, neg_neg, show -(-j + 2) = j - 2 by ring] at this; exact this
  have hc : ∀ x j, y (D.σ (D.c x)) j = if ε x then y (D.a x) j + y (D.c x) (j + 2) - y (D.a x) (j + 2) else y (D.c x) j := fun x j => by
    have := h (D.c x) (-j)
    rw [pair_out_c, neg_neg, show -(-j - 2) = j + 2 by ring] at this; exact this
  refine ⟨⟨fun v hv => funext fun k => ?_, fun x => funext fun k => ?_, fun x he k => ?_, fun x he k => ?_⟩, funext fun k => congrFun h0 _⟩
  · have := h v (-(2 * k + s))
    rwa [pair_out_other y _ hv, neg_neg] at this
  · unfold ovr
    cases he : ε x
    · simp only [Bool.false_eq_true, if_false]; rw [hc, he]; rfl
    · simp only [if_true]; rw [ha, he]; rfl
  · change y _ (2 * k + s) - y _ (2 * k + s) = y _ (2 * (k + 1) + s) - y _ (2 * (k + 1) + s)
    rw [hc, he, if_pos rfl, show 2 * (k + 1) + s = 2 * k + s + 2 by ring]; ring
  · change y _ (2 * k + s) - y _ (2 * k + s) = y _ (2 * (k + 1) + s) - y _ (2 * (k + 1) + s)
    rw [ha, he, if_neg Bool.false_ne_true, show 2 * (k + 1) + s - 2 = 2 * k + s by ring]; ring

/-- A colouring gives a solution, with each value at two places. -/
lemma sol_of_isCol {n : V → ℤ} (hn : IsIndex D.σ D.a D.c n) {y : V → ℤ → K} (h : y ∈ Col K D.σ D.a D.c ε v₀) :
    (fun v k => y v (k / 2)) ∈ sol (lrow D ε v₀ K) := by
  obtain ⟨h, h0⟩ := h
  refine (mem_sol_iff hn).2 ⟨funext fun k => congrFun h0 _, fun v k => ?_⟩
  have e1 : ∀ j : ℤ, -(j + 2) / 2 + 1 = -j / 2 := fun j => by omega
  have e2 : ∀ j : ℤ, -(j - 2) / 2 = -j / 2 + 1 := fun j => by omega
  by_cases hv : ∃ x, v = D.a x ∨ v = D.c x
  · obtain ⟨x, rfl | rfl⟩ := hv
    · rw [pair_out_a]
      cases he : ε x
      · have := h.neg x he (-(k + 2) / 2)
        rw [e1] at this
        simp only [Bool.false_eq_true, if_false]
        linear_combination -this
      · have := h.top x
        rw [ovr, he, if_pos rfl] at this
        simp only [if_true]; rw [this]
    · rw [pair_out_c]
      cases he : ε x
      · have := h.top x
        rw [ovr, he, if_neg Bool.false_ne_true] at this
        simp only [Bool.false_eq_true, if_false]; rw [this]
      · have := h.pos x he (-k / 2)
        rw [← e2] at this
        simp only [if_true]
        linear_combination this
  · push_neg at hv
    rw [pair_out_other _ _ hv, h.off v hv]

section Field

/- A field is needed from here: over `ℤ` the determinant can have a large span while the only colouring is `0`. -/
variable {K : Type*} [Field K]

/-- If the determinant is not `0`, the space of colourings has finite dimension. -/
theorem finite_col {n : V → ℤ} (hn : IsIndex D.σ D.a D.c n) (hD : D.colourDet (T 1 : K[T;T⁻¹]) (T (-1)) v₀ Finset.univ ε ≠ 0) :
    FiniteDimensional K (Col K D.σ D.a D.c ε v₀) := by
  haveI := _root_.MathlibExt.LaurentSystem.finite (lrow D ε v₀ K) hD
  let f : Col K D.σ D.a D.c ε v₀ →ₗ[K] sol (lrow D ε v₀ K) :=
    { toFun := fun y => ⟨fun v k => y.1 v (k / 2), sol_of_isCol hn y.2⟩
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  refine FiniteDimensional.of_injective f fun y z h => Subtype.ext (funext fun v => funext fun k => ?_)
  have := congrFun (congrFun (congrArg Subtype.val h) v) (2 * k)
  change y.1 v (2 * k / 2) = z.1 v (2 * k / 2) at this
  rwa [Int.mul_ediv_cancel_left _ two_ne_zero] at this

/-- **The span of the determinant** of the colouring equations is at most twice the dimension of the space of colourings. -/
theorem sub_le_two_mul_finrank {n : V → ℤ} (hn : IsIndex D.σ D.a D.c n) {i j : ℤ}
    (hi : (D.colourDet (T 1 : K[T;T⁻¹]) (T (-1)) v₀ Finset.univ ε).coeff i ≠ 0)
    (hj : (D.colourDet (T 1 : K[T;T⁻¹]) (T (-1)) v₀ Finset.univ ε).coeff j ≠ 0) :
    j - i ≤ 2 * Module.finrank K (Col K D.σ D.a D.c ε v₀) := by
  haveI := finite_col (K := K) hn (ε := ε) (v₀ := v₀) fun h => hi (by rw [h]; rfl)
  refine (_root_.MathlibExt.LaurentSystem.sub_le_finrank (lrow D ε v₀ K) hi hj).trans ?_
  let f : sol (lrow D ε v₀ K) →ₗ[K] Col K D.σ D.a D.c ε v₀ × Col K D.σ D.a D.c ε v₀ :=
    { toFun := fun y => (⟨_, isCol_of_sol hn y.2 0⟩, ⟨_, isCol_of_sol hn y.2 1⟩)
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  have hf : Function.Injective f := by
    intro y z h
    refine Subtype.ext (funext fun v => funext fun k => ?_)
    have h1 := congrFun (congrFun (congrArg (fun p => p.1.1) h) v) (k / 2)
    have h2 := congrFun (congrFun (congrArg (fun p => p.2.1) h) v) (k / 2)
    change y.1 v (2 * (k / 2) + 0) = z.1 v (2 * (k / 2) + 0) at h1
    change y.1 v (2 * (k / 2) + 1) = z.1 v (2 * (k / 2) + 1) at h2
    rcases Int.emod_two_eq_zero_or_one k with e | e
    · rwa [show 2 * (k / 2) + 0 = k by omega] at h1
    · rwa [show 2 * (k / 2) + 1 = k by omega] at h2
  have := LinearMap.finrank_le_finrank_of_injective hf
  rw [Module.finrank_prod] at this
  push_cast [two_mul]; exact_mod_cast this

end Field

end Laurent

end Shadow

end QOU.MathlibExt.PL
