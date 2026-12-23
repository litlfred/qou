/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.KLR.Representation
import HeckeTemperleyLieb.PermLength
import Mathlib.LinearAlgebra.LinearIndependent.Basic

/-!
# The operators of the crossings are independent

A word `L` in the crossings is *reduced* if the permutation `wordPerm n L` it spells has as many
inversions as `L` has letters. On the polynomial representation the product of the crossings of a
reduced word `L` is

  `(ψ_L f)(v) = ∑ σ, a σ v * σ (f (v ∘ σ))`,

where `a σ` is `0` for every `σ` with at least as many inversions as `wordPerm n L`, except for
`σ = wordPerm n L`, where it does not vanish (`exists_expansion`). By Dedekind's theorem the
automorphisms `σ` of the domain `K` are linearly independent over `K`. So a relation
`∑ w v, ψ_{ρ w} * p w v * e v = 0`, with one reduced word `ρ w` for each permutation `w`, has all
coefficients `p w v` equal to `0`: look at a longest `w` with `p w v ≠ 0` (`coeff_eq_zero`).
-/

namespace MathlibExt.KLR

open Equiv QOU.Hecke.Inversions

/-! ## Words and permutations -/

/-- The permutation spelt by a word. -/
def wordPerm (n : ℕ) (L : List ℕ) : Perm (Fin n) := (L.map (sw n)).prod

@[simp] theorem wordPerm_nil (n : ℕ) : wordPerm n [] = 1 := rfl

@[simp] theorem wordPerm_cons (n r : ℕ) (L : List ℕ) :
    wordPerm n (r :: L) = sw n r * wordPerm n L := by simp [wordPerm]

theorem wordPerm_append (n : ℕ) (L L' : List ℕ) :
    wordPerm n (L ++ L') = wordPerm n L * wordPerm n L' := by simp [wordPerm]

/-- A reduced word: its letters are crossings of `n` strands, and it has as many letters as its
permutation has inversions. -/
def IsRed (n : ℕ) (L : List ℕ) : Prop := (∀ r ∈ L, r + 1 < n) ∧ invCount (wordPerm n L) = L.length

theorem sw_succ {m : ℕ} (i : Fin m) :
    sw (m + 1) i.1 = (QOU.Hecke.SymmetricCoxeter.permCoxeterSystem m).simple i := by
  rw [permCox_simple, s_eq_swap, sw_of_lt (by omega)]; rfl

theorem invCount_sw_mul {n r : ℕ} (hr : r + 1 < n) (σ : Perm (Fin n)) :
    invCount (sw n r * σ) = invCount σ + 1 ∨ invCount (sw n r * σ) + 1 = invCount σ := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  have h := (QOU.Hecke.SymmetricCoxeter.permCoxeterSystem m).length_simple_mul σ ⟨r, by omega⟩
  rwa [length_eq_invCount, length_eq_invCount, ← sw_succ] at h

theorem invCount_wordPerm_le {n : ℕ} {L : List ℕ} (h : ∀ r ∈ L, r + 1 < n) :
    invCount (wordPerm n L) ≤ L.length := by
  induction L with
  | nil => simp
  | cons r L ih =>
    have h1 := ih fun s hs => h s (List.mem_cons_of_mem _ hs)
    have h2 := invCount_sw_mul (h r (List.mem_cons_self ..)) (wordPerm n L)
    rw [wordPerm_cons, List.length_cons]; omega

theorem IsRed.tail {n r : ℕ} {L : List ℕ} (h : IsRed n (r :: L)) : IsRed n L := by
  have h0 : ∀ s ∈ L, s + 1 < n := fun s hs => h.1 s (List.mem_cons_of_mem _ hs)
  refine ⟨h0, ?_⟩
  have h1 := invCount_wordPerm_le h0
  have h2 := invCount_sw_mul (h.1 r (List.mem_cons_self ..)) (wordPerm n L)
  have h3 := h.2
  rw [wordPerm_cons, List.length_cons] at h3; omega

/-! ## Expansion of a product of crossings -/

variable {U : Type*} [CommRing U] {n : ℕ} {K : Type*} [CommRing K] [IsDomain K] [Algebra U K] (V : Vars U n K)
variable {I : Type*} [DecidableEq I] (P : I → I → (ℕ × ℕ →₀ U))
variable {S : Finset (Fin n → I)} (hS : PermClosed S)

theorem Vars.act_injective (V : Vars U n K) : Function.Injective V.act := fun σ τ h => by
  refine Equiv.ext fun i => by_contra fun hne => ?_
  have h1 := V.d_mul _ _ hne
  rw [← V.act_x, ← V.act_x, h, sub_self, mul_zero] at h1
  exact zero_ne_one h1

omit [IsDomain K] in
theorem Vars.act_ne_zero_iff (V : Vars U n K) (σ : Perm (Fin n)) {z : K} :
    V.act σ z ≠ 0 ↔ z ≠ 0 := by
  refine (map_ne_zero_iff (V.act σ) (Function.LeftInverse.injective (g := V.act σ⁻¹) fun z => ?_))
  rw [V.act_act, inv_mul_cancel, V.act_one]

theorem cA_ne_zero (hP0 : ∀ i j, i ≠ j → ∀ r, r + 1 < n → eval₂ (P i j) (V.X r) (V.X (r + 1)) ≠ 0)
    {r : ℕ} (hr : r + 1 < n) (v : S) : cA V P r v ≠ 0 := by
  rw [cA, dif_pos hr]
  split_ifs with h
  · exact left_ne_zero_of_mul_eq_one
      (V.D_mul (Nat.lt_of_succ_lt hr) hr (Nat.succ_ne_self r).symm)
  · exact hP0 _ _ h r hr

/-- **Leading term** of the product of the crossings of a reduced word. -/
theorem exists_expansion
    (hP0 : ∀ i j, i ≠ j → ∀ r, r + 1 < n → eval₂ (P i j) (V.X r) (V.X (r + 1)) ≠ 0) :
    ∀ L : List ℕ, IsRed n L → ∃ a : Perm (Fin n) → S → K,
      (∀ (f : S → K) (v : S), (L.map (opΨ V P hS)).prod f v =
        ∑ σ, a σ v * V.act σ (f (wperm hS σ v))) ∧
      ∀ σ v, L.length ≤ invCount σ → (a σ v ≠ 0 ↔ σ = wordPerm n L) := by
  intro L
  induction L with
  | nil =>
    intro _
    refine ⟨fun σ _ => if σ = 1 then 1 else 0, fun f v => ?_, fun σ v _ => by simp⟩
    simp [wperm_one]
  | cons r L ih =>
    intro hL
    have hr := hL.1 r (List.mem_cons_self ..)
    obtain ⟨a, ha, hlead⟩ := ih hL.tail
    refine ⟨fun σ v => cA V P r v * V.act (sw n r) (a (sw n r * σ) (wperm hS (sw n r) v)) +
      cB V r v * a σ v, fun f v => ?_, fun σ v hσ => ?_⟩
    · rw [List.map_cons, List.prod_cons, Module.End.mul_apply, opΨ_apply, ha, ha, map_sum,
        Finset.mul_sum, Finset.mul_sum, ← Equiv.sum_comp (Equiv.mulLeft (sw n r)),
        ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun σ _ => ?_
      rw [Equiv.coe_mulLeft, map_mul, V.act_act, wperm_wperm, ← mul_assoc (sw n r), sw_mul_self,
        one_mul]
      ring
    · rw [List.length_cons] at hσ
      have h1 := invCount_sw_mul hr σ
      have h2 := hlead (sw n r * σ) (wperm hS (sw n r) v) (by omega)
      have h3 : a σ v = 0 := by
        by_contra h
        have := (hlead σ v (by omega)).1 h
        rw [this, hL.tail.2] at hσ; omega
      show cA V P r v * V.act (sw n r) (a (sw n r * σ) (wperm hS (sw n r) v)) +
        cB V r v * a σ v ≠ 0 ↔ _
      rw [h3, mul_zero, add_zero, mul_ne_zero_iff, wordPerm_cons,
        and_iff_right (cA_ne_zero V P hP0 hr v), V.act_ne_zero_iff, h2]
      constructor
      · intro h; rw [← h, ← mul_assoc, sw_mul_self, one_mul]
      · intro h; rw [h, ← mul_assoc, sw_mul_self, one_mul]

/-- **Independence.** With one reduced word `ρ w` for each permutation `w`, a relation
`∑ w v, ψ_{ρ w} * p w v * e v = 0` between operators, with coefficients in the ring `K`, is trivial. -/
theorem coeff_eq_zero
    (hP0 : ∀ i j, i ≠ j → ∀ r, r + 1 < n → eval₂ (P i j) (V.X r) (V.X (r + 1)) ≠ 0)
    {ρ : Perm (Fin n) → List ℕ} (hρ : ∀ w, IsRed n (ρ w)) (hw : ∀ w, wordPerm n (ρ w) = w)
    (p : Perm (Fin n) → S → K)
    (h : ∑ w, ∑ v : S, ((ρ w).map (opΨ V P hS)).prod *
      (Algebra.lsmul U U (S → K) (p w v) * opE v.1) = 0) : p = 0 := by
  by_contra hp
  obtain ⟨w₀, h₀⟩ := Function.ne_iff.1 hp
  obtain ⟨v₀, h₀⟩ := Function.ne_iff.1 h₀
  obtain ⟨⟨w, v⟩, hwv, hmax⟩ := Set.exists_max_image {t : Perm (Fin n) × S | p t.1 t.2 ≠ 0}
    (fun t => invCount t.1) (Set.toFinite _) ⟨(w₀, v₀), h₀⟩
  replace hwv : p w v ≠ 0 := hwv
  choose a ha hlead using fun w => exists_expansion V P hS hP0 (ρ w) (hρ w)
  let u : S := wperm hS w⁻¹ v
  have huv : wperm hS w u = v := by
    show wperm hS w (wperm hS w⁻¹ v) = v
    rw [wperm_wperm, inv_mul_cancel, wperm_one]
  -- the coefficient of each automorphism
  let c : Perm (Fin n) → K := fun σ =>
    if wperm hS σ u = v then ∑ w', a w' σ u * V.act σ (p w' v) else 0
  have hc : ∀ g : K, ∑ σ, c σ * V.act σ g = 0 := by
    intro g
    have h1 := congrFun (LinearMap.congr_fun h (Pi.single v g)) u
    simp only [LinearMap.sum_apply, Finset.sum_apply, Module.End.mul_apply, ha,
      LinearMap.zero_apply, Pi.zero_apply] at h1
    rw [← h1, Finset.sum_congr rfl fun w' _ => Finset.sum_comm, Finset.sum_comm]
    refine Finset.sum_congr rfl fun σ _ => ?_
    simp only [c, Finset.sum_mul, ite_mul, zero_mul]
    have h2 : ∀ (w' : Perm (Fin n)) (v' : S),
        a w' σ u * V.act σ ((Algebra.lsmul U U (S → K) (p w' v'))
          (opE (U := U) v'.1 (Pi.single v g)) (wperm hS σ u)) =
        if v' = v then (if wperm hS σ u = v then a w' σ u * V.act σ (p w' v) * V.act σ g else 0)
          else 0 := by
      intro w' v'
      have h6 : ∀ (z : K) (f : S → K) (x : S), Algebra.lsmul U U (S → K) z f x = z * f x :=
        fun _ _ _ => rfl
      rw [h6, opE_apply]
      by_cases h3 : wperm hS σ u = v
      · rw [h3, if_pos rfl, Pi.single_eq_same]
        by_cases h4 : v' = v
        · rw [h4, if_pos rfl, if_pos rfl, map_mul, mul_assoc]
        · rw [if_neg h4, if_neg fun e => h4 (Subtype.ext e.symm), mul_zero, map_zero, mul_zero]
      · rw [if_neg h3, Pi.single_eq_of_ne h3, ite_self, ite_self, mul_zero, map_zero, mul_zero]
    simp only [h2, Finset.sum_ite_eq', Finset.mem_univ, if_true]
    split_ifs
    · rfl
    · simp
  have hli := (linearIndependent_monoidHom K K).comp
    (fun σ : Perm (Fin n) => ((V.act σ : K →ₐ[U] K) : K →* K)) fun σ τ hστ =>
      V.act_injective (AlgHom.ext fun z => DFunLike.congr_fun hστ z)
  have h0 := Fintype.linearIndependent_iff.1 hli c (funext fun g => by
    rw [Finset.sum_apply]; exact hc g) w
  simp only [c, if_pos huv] at h0
  rw [Finset.sum_eq_single w] at h0
  · refine mul_ne_zero ?_ ?_ h0
    · exact (hlead w w u (by rw [← (hρ w).2, hw])).2 (hw w).symm
    · exact (V.act_ne_zero_iff w).2 hwv
  · intro w' _ hne'
    by_cases h5 : p w' v = 0
    · rw [h5, map_zero, mul_zero]
    · have h6 := hmax (w', v) h5
      have h7 : a w' w u = 0 := by
        by_contra h8
        refine hne' ?_
        rw [(hlead w' w u ?_).1 h8, hw]
        rw [← (hρ w').2, hw]; exact h6
      rw [h7, zero_mul]
  · intro h9; exact absurd (Finset.mem_univ _) h9

end MathlibExt.KLR
