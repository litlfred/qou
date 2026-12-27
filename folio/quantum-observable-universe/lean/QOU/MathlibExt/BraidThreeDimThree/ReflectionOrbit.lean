/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.MathlibExt.BraidThreeDimThree.IntegerPair
import Mathlib.RingTheory.IntegralClosure.Algebra.Basic

/-!
# A finite orbit of a reflection and a cyclic permutation

On triples over a commutative ring let `Y (a, b, c) = (c, a, b)` and `R (a, b, c) = (-a + s b + u c, b, c)`. Suppose that the
orbit of `(1, 0, 0)` under words in `R` and `Y` is finite. The sum over the orbit of the absolute squares of the coordinates is
an invariant positive definite Hermitian form at every complex place. It gives `u = s̄`, `|s|² < 4` and
`8 - 6 |s|² - 2 Re s³ > 0` there. Also `s` and `u` are algebraic integers, because they act on the lattice spanned by the orbit.
So `integer_pair` applies.
-/

set_option autoImplicit false

namespace MathlibExt.BraidThreeDimThree

section Ring
variable {k : Type*} [CommRing k]

/-- The cyclic permutation. -/
def cyc (v : k × k × k) : k × k × k := (v.2.2, v.1, v.2.1)

/-- The reflection. -/
def refl (s u : k) (v : k × k × k) : k × k × k := (-v.1 + s * v.2.1 + u * v.2.2, v.2.1, v.2.2)

/-- The orbit of `(1, 0, 0)`. -/
inductive Reach (s u : k) : k × k × k → Prop
  | base : Reach s u (1, 0, 0)
  | cyc {v : k × k × k} : Reach s u v → Reach s u (cyc v)
  | refl {v : k × k × k} : Reach s u v → Reach s u (refl s u v)

theorem refl_refl (s u : k) (v : k × k × k) : refl s u (refl s u v) = v := by
  refine Prod.ext ?_ rfl
  simp only [refl]
  ring

/-- The permutation of the orbit by `Y`. -/
def cycEquiv (s u : k) : {v // Reach s u v} ≃ {v // Reach s u v} where
  toFun v := ⟨cyc v.1, v.2.cyc⟩
  invFun v := ⟨cyc (cyc v.1), v.2.cyc.cyc⟩
  left_inv _ := rfl
  right_inv _ := rfl

/-- The permutation of the orbit by `R`. -/
def reflEquiv (s u : k) : {v // Reach s u v} ≃ {v // Reach s u v} where
  toFun v := ⟨refl s u v.1, v.2.refl⟩
  invFun v := ⟨refl s u v.1, v.2.refl⟩
  left_inv v := Subtype.ext (refl_refl s u v.1)
  right_inv v := Subtype.ext (refl_refl s u v.1)

end Ring

section Form
open Complex

/-- Real consequences of the relations between the entries of the invariant form. -/
theorem place_of_relations {S U m : ℂ} {g : ℝ} (hg : 0 < g) (hm : normSq m < g ^ 2)
    (h1 : 2 * m = (starRingEnd ℂ) S * g + (starRingEnd ℂ) U * (starRingEnd ℂ) m)
    (h2 : 2 * (starRingEnd ℂ) m = (starRingEnd ℂ) S * m + (starRingEnd ℂ) U * g)
    (hK : 0 < 4 * g - 2 * ((starRingEnd ℂ) S * (starRingEnd ℂ) m + (starRingEnd ℂ) U * m).re) :
    U = (starRingEnd ℂ) S ∧ normSq S < 4 ∧ 0 < 8 - 6 * normSq S - 2 * (S ^ 3).re := by
  have h2' : 2 * m = S * (starRingEnd ℂ) m + U * g := by
    have := congrArg (starRingEnd ℂ) h2
    simpa [map_ofNat] using this
  have hU : U = (starRingEnd ℂ) S := by
    have h3 : (g : ℂ) * ((starRingEnd ℂ) S - U) = (starRingEnd ℂ) m * (starRingEnd ℂ) ((starRingEnd ℂ) S - U) := by
      rw [map_sub, conj_conj]
      linear_combination h2' - h1
    have h4 := congrArg normSq h3
    rw [map_mul, map_mul, normSq_conj, normSq_conj, normSq_ofReal] at h4
    have h5 : (g ^ 2 - normSq m) * normSq ((starRingEnd ℂ) S - U) = 0 := by linear_combination h4
    have h6 := (mul_eq_zero.1 h5).resolve_left (by linarith)
    exact (sub_eq_zero.1 (normSq_eq_zero.1 h6)).symm
  subst hU
  rw [conj_conj] at h1 hK
  have hL : S * (starRingEnd ℂ) S = (normSq S : ℂ) := mul_conj S
  have h1c : 2 * (starRingEnd ℂ) m = S * g + (starRingEnd ℂ) S * m := by
    have := congrArg (starRingEnd ℂ) h1
    simpa [map_ofNat] using this
  have h3 : ((4 - normSq S : ℝ) : ℂ) * m = g * (2 * (starRingEnd ℂ) S + S ^ 2) := by
    push_cast
    rw [← hL]
    linear_combination 2 * h1 + S * h1c
  -- the numbers `P = Re (S m)` and `Re S³`
  have hP : ((starRingEnd ℂ) S * (starRingEnd ℂ) m + S * m).re = 2 * (S * m).re := by
    rw [← map_mul, add_re, conj_re]; ring
  rw [hP] at hK
  have h4 : (4 - normSq S) * (S * m).re = g * (2 * normSq S + (S ^ 3).re) := by
    have : ((4 - normSq S : ℝ) : ℂ) * (S * m) = (g : ℂ) * (2 * (normSq S : ℂ) + S ^ 3) := by
      rw [← hL]
      linear_combination S * h3
    have h := congrArg Complex.re this
    rw [re_ofReal_mul, re_ofReal_mul] at h
    simpa using h
  have hN : normSq (2 * (starRingEnd ℂ) S + S ^ 2) = 4 * normSq S + normSq S ^ 2 + 4 * (S ^ 3).re := by
    simp only [normSq_apply, pow_succ, pow_zero, one_mul, mul_re, mul_im, add_re, add_im, conj_re, conj_im, re_ofNat, im_ofNat]
    ring
  have h5 : (4 - normSq S) ^ 2 * normSq m = g ^ 2 * (4 * normSq S + normSq S ^ 2 + 4 * (S ^ 3).re) := by
    have h := congrArg normSq h3
    rw [map_mul, map_mul, hN, normSq_ofReal, normSq_ofReal] at h
    linear_combination h
  refine ⟨rfl, ?_⟩
  by_cases hL4 : normSq S = 4
  · exfalso
    have h6 : 2 * (starRingEnd ℂ) S + S ^ 2 = 0 := by
      rw [hL4] at h3
      have h7 : (g : ℂ) * (2 * (starRingEnd ℂ) S + S ^ 2) = 0 := by rw [← h3]; simp
      exact (mul_eq_zero.1 h7).resolve_left (ofReal_ne_zero.2 hg.ne')
    have h8 : 2 * (S * m + (starRingEnd ℂ) S * (starRingEnd ℂ) m) = ((4 * g : ℝ) : ℂ) := by
      rw [hL4] at hL
      push_cast at hL ⊢
      linear_combination S * h1 + (starRingEnd ℂ) m * h6 + (g : ℂ) * hL
    have h9 := congrArg Complex.re h8
    rw [add_comm (S * m), ofReal_re, ← ofReal_ofNat, re_ofReal_mul, hP] at h9
    linarith
  · have h6 : 0 < (4 - normSq S) ^ 2 := by
      have : 4 - normSq S ≠ 0 := fun h => hL4 (by linarith)
      positivity
    have h7 : g ^ 2 * (4 * normSq S + normSq S ^ 2 + 4 * (S ^ 3).re) < g ^ 2 * (4 - normSq S) ^ 2 := by
      rw [← h5]; nlinarith
    have h8 := lt_of_mul_lt_mul_left h7 (by positivity)
    have hD : 0 < 8 - 6 * normSq S - 2 * (S ^ 3).re := by nlinarith
    refine ⟨?_, hD⟩
    have h9 : 2 * ((4 - normSq S) * (g - (S * m).re)) = g * (8 - 6 * normSq S - 2 * (S ^ 3).re) := by
      linear_combination -2 * h4
    have h10 : 0 < (4 - normSq S) * (g - (S * m).re) := by nlinarith [mul_pos hg hD]
    have : 0 < 4 - normSq S := lt_of_not_ge fun h => absurd h10 (not_lt.2 (mul_nonpos_of_nonpos_of_nonneg h (by linarith)))
    linarith

/-- **The invariant form.** For complex coordinate functions on a finite set with the two symmetries. -/
theorem place_of_orbit {E : Type*} [Fintype E] (x y z : E → ℂ) (S U : ℂ) (eY eR : E ≃ E)
    (hYx : ∀ e, x (eY e) = z e) (hYy : ∀ e, y (eY e) = x e) (hYz : ∀ e, z (eY e) = y e)
    (hRx : ∀ e, x (eR e) = -x e + S * y e + U * z e) (hRy : ∀ e, y (eR e) = y e) (hRz : ∀ e, z (eR e) = z e)
    (e₁ : E) (h1x : x e₁ = 1) (h1y : y e₁ = 0) (h1z : z e₁ = 0) :
    U = (starRingEnd ℂ) S ∧ normSq S < 4 ∧ 0 < 8 - 6 * normSq S - 2 * (S ^ 3).re := by
  have hY : ∀ F : ℂ → ℂ → ℂ → ℂ, ∑ e, F (z e) (x e) (y e) = ∑ e, F (x e) (y e) (z e) := fun F => by
    rw [← Equiv.sum_comp eY (fun e => F (x e) (y e) (z e))]
    simp only [hYx, hYy, hYz]
  have hR : ∀ F : ℂ → ℂ → ℂ → ℂ, ∑ e, F (-x e + S * y e + U * z e) (y e) (z e) = ∑ e, F (x e) (y e) (z e) := fun F => by
    rw [← Equiv.sum_comp eR (fun e => F (x e) (y e) (z e))]
    simp only [hRx, hRy, hRz]
  obtain ⟨g, hg⟩ : ∃ g : ℝ, g = ∑ e, normSq (x e) := ⟨_, rfl⟩
  obtain ⟨m, hm⟩ : ∃ m : ℂ, m = ∑ e, (starRingEnd ℂ) (x e) * y e := ⟨_, rfl⟩
  have xx : ∑ e, (starRingEnd ℂ) (x e) * x e = g := by
    rw [hg]; push_cast; exact Finset.sum_congr rfl fun e _ => (normSq_eq_conj_mul_self).symm
  have yy : ∑ e, (starRingEnd ℂ) (y e) * y e = g := by
    rw [← xx]; exact (hY fun _ b _ => (starRingEnd ℂ) b * b).symm
  have zz : ∑ e, (starRingEnd ℂ) (z e) * z e = g := by
    rw [← yy]; exact (hY fun _ _ c => (starRingEnd ℂ) c * c).symm
  have yz : ∑ e, (starRingEnd ℂ) (y e) * z e = m := by
    rw [hm]; exact (hY fun _ b c => (starRingEnd ℂ) b * c).symm
  have zx : ∑ e, (starRingEnd ℂ) (z e) * x e = m := by
    rw [← yz]; exact (hY fun a _ c => (starRingEnd ℂ) c * a).symm
  have cj : ∀ p q : E → ℂ, ∑ e, (starRingEnd ℂ) (q e) * p e = (starRingEnd ℂ) (∑ e, (starRingEnd ℂ) (p e) * q e) := fun p q => by
    rw [map_sum]; exact Finset.sum_congr rfl fun e _ => by rw [map_mul, conj_conj, mul_comm]
  have yx : ∑ e, (starRingEnd ℂ) (y e) * x e = (starRingEnd ℂ) m := by rw [cj, ← hm]
  have zy : ∑ e, (starRingEnd ℂ) (z e) * y e = (starRingEnd ℂ) m := by rw [cj, yz]
  have xz : ∑ e, (starRingEnd ℂ) (x e) * z e = (starRingEnd ℂ) m := by rw [cj, zx]
  have h1 : 2 * m = (starRingEnd ℂ) S * g + (starRingEnd ℂ) U * (starRingEnd ℂ) m := by
    have h := hR fun a b _ => (starRingEnd ℂ) a * b
    simp only [map_add, map_neg, map_mul, add_mul, neg_mul, mul_assoc, Finset.sum_add_distrib, Finset.sum_neg_distrib,
      ← Finset.mul_sum, ← hm, yy, zy] at h
    linear_combination -h
  have h2 : 2 * (starRingEnd ℂ) m = (starRingEnd ℂ) S * m + (starRingEnd ℂ) U * g := by
    have h := hR fun a _ c => (starRingEnd ℂ) a * c
    simp only [map_add, map_neg, map_mul, add_mul, neg_mul, mul_assoc, Finset.sum_add_distrib, Finset.sum_neg_distrib,
      ← Finset.mul_sum, xz, yz, zz] at h
    linear_combination -h
  have hg0 : 0 < g := by
    rw [hg]
    refine Finset.sum_pos' (fun e _ => normSq_nonneg _) ⟨e₁, Finset.mem_univ _, ?_⟩
    rw [h1x]; simp
  -- strict Cauchy–Schwarz
  have hmg : normSq m < g ^ 2 := by
    have h3 : ((∑ e, normSq (m * x e - g * y e) : ℝ) : ℂ) = ((g * (g ^ 2 - normSq m) : ℝ) : ℂ) := by
      have : ∀ e, ((normSq (m * x e - g * y e) : ℝ) : ℂ) = (starRingEnd ℂ) m * m * ((starRingEnd ℂ) (x e) * x e)
          - g * (starRingEnd ℂ) m * ((starRingEnd ℂ) (x e) * y e) - g * m * ((starRingEnd ℂ) (y e) * x e)
          + g * g * ((starRingEnd ℂ) (y e) * y e) := fun e => by
        rw [normSq_eq_conj_mul_self, map_sub, map_mul, map_mul, conj_ofReal]; ring
      push_cast
      rw [Finset.sum_congr rfl fun e _ => this e]
      simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, ← hm, xx, yx, yy]
      rw [normSq_eq_conj_mul_self]
      ring
    have h4 : 0 < ∑ e, normSq (m * x e - g * y e) := by
      refine Finset.sum_pos' (fun e _ => normSq_nonneg _) ⟨eY e₁, Finset.mem_univ _, ?_⟩
      rw [hYx, hYy, h1x, h1z]
      simp [hg0.ne']
    rw [ofReal_injective h3] at h4
    have : 0 < g ^ 2 - normSq m := lt_of_not_ge fun h => absurd h4 (not_lt.2 (mul_nonpos_of_nonneg_of_nonpos hg0.le h))
    linarith
  -- the functional `-2 x + S y + U z`
  have hK : 0 < 4 * g - 2 * ((starRingEnd ℂ) S * (starRingEnd ℂ) m + (starRingEnd ℂ) U * m).re := by
    have h3 : ((∑ e, normSq (-2 * x e + S * y e + U * z e) : ℝ) : ℂ) =
        4 * g - 2 * ((starRingEnd ℂ) S * (starRingEnd ℂ) m + (starRingEnd ℂ) U * m) := by
      have : ∀ e, ((normSq (-2 * x e + S * y e + U * z e) : ℝ) : ℂ) =
          4 * ((starRingEnd ℂ) (x e) * x e) - 2 * S * ((starRingEnd ℂ) (x e) * y e) - 2 * U * ((starRingEnd ℂ) (x e) * z e)
          + (starRingEnd ℂ) S * (-2 * ((starRingEnd ℂ) (y e) * x e) + S * ((starRingEnd ℂ) (y e) * y e)
            + U * ((starRingEnd ℂ) (y e) * z e))
          + (starRingEnd ℂ) U * (-2 * ((starRingEnd ℂ) (z e) * x e) + S * ((starRingEnd ℂ) (z e) * y e)
            + U * ((starRingEnd ℂ) (z e) * z e)) := fun e => by
        rw [normSq_eq_conj_mul_self]
        simp only [map_add, map_mul, map_neg, map_ofNat]
        ring
      push_cast
      rw [Finset.sum_congr rfl fun e _ => this e]
      simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, ← hm, xx, yx, yy, xz, yz, zx, zy, zz]
      linear_combination -S * h1 - U * h2
    have h4 : 0 < ∑ e, normSq (-2 * x e + S * y e + U * z e) := by
      refine Finset.sum_pos' (fun e _ => normSq_nonneg _) ⟨e₁, Finset.mem_univ _, ?_⟩
      rw [h1x, h1y, h1z]; simp
    have h5 := congrArg Complex.re h3
    rw [ofReal_re] at h5
    rw [h5] at h4
    simpa [map_ofNat] using h4
  exact place_of_relations hg0 hmg h1 h2 hK

end Form

section Integer
variable {k : Type*} [CommRing k] [IsDomain k] [CharZero k]

/-- `s` and `u` are algebraic integers: they act on the lattice spanned by the orbit. -/
theorem isIntegral_of_finite {s u : k} (h : {v | Reach s u v}.Finite) : IsIntegral ℤ s ∧ IsIntegral ℤ u := by
  obtain ⟨N, hN⟩ : ∃ N : Submodule ℤ (k × k × k), N = Submodule.span ℤ {v | Reach s u v} := ⟨_, rfl⟩
  have hfg : N.FG := hN ▸ Submodule.fg_span h
  have hr : ∀ v, Reach s u v → v ∈ N := fun v hv => hN ▸ Submodule.subset_span hv
  have hc : ∀ v ∈ N, cyc v ∈ N := fun v hv => by
    rw [hN] at hv
    induction hv using Submodule.span_induction with
    | mem v hv => exact hr _ hv.cyc
    | zero => exact N.zero_mem
    | add v w _ _ h1 h2 => exact N.add_mem h1 h2
    | smul n v _ h1 => exact N.smul_mem n h1
  have hf : ∀ v ∈ N, refl s u v ∈ N := fun v hv => by
    rw [hN] at hv
    induction hv using Submodule.span_induction with
    | mem v hv => exact hr _ hv.refl
    | zero => convert N.zero_mem using 1; simp [refl]
    | add v w _ _ h1 h2 =>
      convert N.add_mem h1 h2 using 1
      refine Prod.ext ?_ rfl
      simp only [refl, Prod.fst_add, Prod.snd_add]; ring
    | smul n v _ h1 =>
      convert N.smul_mem n h1 using 1
      refine Prod.ext ?_ rfl
      simp only [refl, Prod.smul_fst, Prod.smul_snd]
      simp only [zsmul_eq_mul]
      ring
  have he : ((1, 0, 0) : k × k × k) ∈ N := hr _ .base
  have hne : N ≠ ⊥ := fun h0 => by
    rw [h0, Submodule.mem_bot] at he
    exact one_ne_zero (congrArg Prod.fst he)
  have key : ∀ t : k, ((t, 0, 0) : k × k × k) ∈ N → IsIntegral ℤ t := fun t ht => by
    refine isIntegral_of_smul_mem_submodule N hne hfg t fun v hv => ?_
    rw [hN] at hv
    induction hv using Submodule.span_induction with
    | mem v hv =>
      induction hv with
      | base => convert ht using 1; simp
      | cyc _ ih => exact hc _ ih
      | refl _ ih =>
        convert hf _ ih using 1
        refine Prod.ext ?_ rfl
        simp only [refl, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring
    | zero => rw [smul_zero]; exact N.zero_mem
    | add v w _ _ h1 h2 => rw [smul_add]; exact N.add_mem h1 h2
    | smul n v _ h1 => rw [smul_comm]; exact N.smul_mem n h1
  constructor
  · refine key s ?_
    convert N.sub_mem (hf _ (hc _ he)) (hc _ he) using 1
    simp [refl, cyc]
  · refine key u ?_
    convert N.sub_mem (hf _ (hc _ (hc _ he))) (hc _ (hc _ he)) using 1
    simp [refl, cyc]

/-- **A finite orbit has only three kinds of parameters.** -/
theorem parameters_of_finite {s u : k} (h : {v | Reach s u v}.Finite) :
    s * u = 1 ∨ s ^ 3 = u ^ 3 ∨ (s * u = 2 ∧ s ^ 3 + u ^ 3 = -5) := by
  obtain ⟨hs, hu⟩ := isIntegral_of_finite h
  obtain ⟨A, hA⟩ : ∃ A : Subalgebra ℤ k, A = Algebra.adjoin ℤ {s, u} := ⟨_, rfl⟩
  have hsA : s ∈ A := hA ▸ Algebra.subset_adjoin (by simp)
  have huA : u ∈ A := hA ▸ Algebra.subset_adjoin (by simp)
  haveI : Algebra.IsIntegral ℤ A := by
    rw [hA]
    refine Algebra.IsIntegral.adjoin ?_
    rintro x (rfl | rfl)
    exacts [hs, hu]
  let s' : A := ⟨s, hsA⟩
  let u' : A := ⟨u, huA⟩
  let j : A × A × A → k × k × k := fun v => (v.1, v.2.1, v.2.2)
  have hj : Function.Injective j := fun v w hvw => by
    simp only [j, Prod.mk.injEq] at hvw
    exact Prod.ext (Subtype.ext hvw.1) (Prod.ext (Subtype.ext hvw.2.1) (Subtype.ext hvw.2.2))
  have hjr : ∀ v, Reach s' u' v → Reach s u (j v) := fun v hv => by
    induction hv with
    | base => exact .base
    | cyc _ ih => exact ih.cyc
    | refl _ ih => exact ih.refl
  have hfin : {v | Reach s' u' v}.Finite := Set.Finite.subset (h.preimage hj.injOn) hjr
  haveI : Fintype {v // Reach s' u' v} := hfin.fintype
  have hPl : Places s' u' := fun σ => by
    obtain ⟨h1, h2, h3⟩ := place_of_orbit (E := {v // Reach s' u' v}) (fun v => σ v.1.1) (fun v => σ v.1.2.1)
      (fun v => σ v.1.2.2) (σ s') (σ u') (cycEquiv s' u') (reflEquiv s' u') (fun _ => rfl) (fun _ => rfl) (fun _ => rfl)
      (fun v => by simp [reflEquiv, refl]) (fun _ => rfl) (fun _ => rfl) ⟨(1, 0, 0), .base⟩ (map_one σ) (map_zero σ) (map_zero σ)
    obtain ⟨r, T, hP, hL, hT⟩ := place_of_conj h1 h2 h3
    exact ⟨r, T, hP, by rw [map_mul, hL], by rw [map_neg, map_add, map_pow, map_pow, hT]⟩
  have := integer_pair hPl
  rcases this with h1 | h1 | ⟨h1, h2⟩
  · exact Or.inl (congrArg Subtype.val h1)
  · exact Or.inr (Or.inl (congrArg Subtype.val h1))
  · exact Or.inr (Or.inr ⟨congrArg Subtype.val h1, congrArg Subtype.val h2⟩)

end Integer

end MathlibExt.BraidThreeDimThree
