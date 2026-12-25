import BraidKnotOctonion.BMWAlgebra
import BraidKnotOctonion.BrauerResidues
import QOU.Core.KZHolonomyBraidRep
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.GroupTheory.Perm.Closure

/-!
# Representations of the Brauer algebra from generators

The BMW relations with `z = 0`, `r = ε` are the relations of the Brauer algebra. If `t_j = P(s_j)`
for a representation `P` of the symmetric group, then `P` and `ε e_0` satisfy `IsBrauer`
(`IsBrauer.of_bmw`), so they give KZ residues. The point is that a permutation that fixes `0` and
`1` is a product of the transpositions `s_j` with `j ≥ 2` (`commute_of_fix`).
-/

set_option autoImplicit false

namespace QOU.KohnoBCD

open Equiv KZHolonomy

variable {k A : Type*} [CommRing k] [Ring A] [Algebra k A] {n : ℕ}

/-- The extension of a permutation by one fixed point `0`. -/
private def ext0 (σ : Perm (Fin n)) : Perm (Fin (n + 1)) := Perm.decomposeFin.symm (0, σ)

private lemma ext0_zero (σ : Perm (Fin n)) : ext0 σ 0 = 0 :=
  Perm.decomposeFin_symm_apply_zero _ _

private lemma ext0_succ (σ : Perm (Fin n)) (i : Fin n) : ext0 σ i.succ = (σ i).succ := by
  rw [ext0, Perm.decomposeFin_symm_apply_succ, swap_self, Equiv.refl_apply]

private lemma ext0_mul (σ τ : Perm (Fin n)) : ext0 (σ * τ) = ext0 σ * ext0 τ := by
  refine Equiv.ext fun i => ?_
  refine Fin.cases ?_ (fun i => ?_) i
  · simp only [Perm.mul_apply, ext0_zero]
  · simp only [Perm.mul_apply, ext0_succ]

private lemma ext0_one : ext0 (1 : Perm (Fin n)) = 1 := by
  refine Equiv.ext fun i => ?_
  refine Fin.cases ?_ (fun i => ?_) i
  · simp only [ext0_zero, Perm.one_apply]
  · simp only [Perm.one_apply, ext0_succ]

private lemma ext0_swap (a b : Fin n) : ext0 (swap a b) = swap a.succ b.succ := by
  refine Equiv.ext fun i => ?_
  refine Fin.cases ?_ (fun i => ?_) i
  · rw [ext0_zero, swap_apply_of_ne_of_ne (Fin.succ_ne_zero a).symm (Fin.succ_ne_zero b).symm]
  · rw [ext0_succ, swap_apply_def, swap_apply_def]
    simp only [Fin.succ_inj]
    split_ifs <;> rfl

private lemma exists_ext0 {π : Perm (Fin (n + 1))} (h : π 0 = 0) : ∃ σ, π = ext0 σ := by
  obtain ⟨⟨p, σ⟩, rfl⟩ := Perm.decomposeFin.symm.surjective π
  rw [Perm.decomposeFin_symm_apply_zero] at h
  exact ⟨σ, by rw [h, ext0]⟩

/-- An element that commutes with `P(s_j)` for `j ≥ 2` commutes with `P(π)` for every `π` that fixes
`0` and `1`. -/
theorem commute_of_fix {M : Type*} [Monoid M] {P : Perm (Fin (n + 2)) →* M} {x : M}
    (hx : ∀ j : Fin (n + 1), 2 ≤ (j : ℕ) → Commute (P (adjSwap j)) x) {π : Perm (Fin (n + 2))}
    (h0 : π 0 = 0) (h1 : π 1 = 1) : Commute (P π) x := by
  obtain ⟨σ, rfl⟩ := exists_ext0 h0
  obtain ⟨τ, rfl⟩ := exists_ext0 (π := σ) (by
    have := ext0_succ σ 0
    rw [Fin.succ_zero_eq_one, h1, ← Fin.succ_zero_eq_one] at this
    exact (Fin.succ_injective _ this).symm)
  clear h0 h1
  cases n with
  | zero => rw [Subsingleton.elim τ 1, ext0_one, ext0_one, map_one]; exact Commute.one_left x
  | succ n =>
    have ht : τ ∈ Submonoid.closure (Set.range fun i : Fin n => swap i.castSucc i.succ) := by
      rw [Perm.mclosure_swap_castSucc_succ]; trivial
    induction ht using Submonoid.closure_induction with
    | mem τ h =>
      obtain ⟨i, rfl⟩ := h
      have := hx i.succ.succ (by simp)
      rw [ext0_swap, ext0_swap]
      exact this
    | one => rw [ext0_one, ext0_one, map_one]; exact Commute.one_left x
    | mul σ τ _ _ hσ hτ => rw [ext0_mul, ext0_mul, map_mul]; exact hσ.mul_left hτ

section

variable {P : Perm (Fin (n + 2)) →* A} {x : A}

private lemma conj_conj (π τ : Perm (Fin (n + 2))) :
    P (π * τ) * x * P (π * τ)⁻¹ = P π * (P τ * x * P τ⁻¹) * P π⁻¹ := by
  rw [mul_inv_rev, map_mul, map_mul]; simp only [mul_assoc]

private lemma conj_mul (π : Perm (Fin (n + 2))) (y : A) :
    P π * x * P π⁻¹ * (P π * y * P π⁻¹) = P π * (x * y) * P π⁻¹ := by
  calc _ = P π * x * (P π⁻¹ * P π) * y * P π⁻¹ := by simp only [mul_assoc]
    _ = _ := by rw [inv_mul_P, mul_one]; simp only [mul_assoc]

private lemma conj_of_commute {π : Perm (Fin (n + 2))} (h : Commute (P π) x) :
    P π * x * P π⁻¹ = x := by rw [h.eq, mul_assoc, P_mul_inv, mul_one]

end

/-- **The Brauer relations from generators.** -/
theorem IsBrauer.of_bmw {P : Perm (Fin (n + 2)) →* A} {ε δ : k} {t e : Fin (n + 1) → A}
    (hε : ε * ε = 1) (h : IsBMWRep (n + 1) 0 ε ε δ t e) (hP : ∀ j, P (adjSwap j) = t j) :
    IsBrauer P (ε • e 0) ε (ε * δ) := by
  have s01 : swap (0 : Fin (n + 2)) 1 = adjSwap (0 : Fin (n + 1)) := rfl
  have stab : ∀ π : Perm (Fin (n + 2)), π 0 = 0 → π 1 = 1 → Commute (P π) (ε • e 0) :=
    fun π h0 h1 => commute_of_fix (fun j hj => by
      rw [hP]
      exact Commute.smul_right (h.et_far 0 j (by simpa using hj)).symm ε) h0 h1
  -- both cases of three strands reduce to the third strand `2`
  have third : ∀ π : Perm (Fin (n + 2)), π 0 = 0 → π 1 ≠ 1 →
      ∃ (j : Fin (n + 1)) (τ : Perm (Fin (n + 2))), (j : ℕ) = 1 ∧ Commute (P τ) (ε • e 0) ∧
        P π * (ε • e 0) * P π⁻¹ = P τ * (P (adjSwap j) * (ε • e 0) * P (adjSwap j)) * P τ⁻¹ ∧
        P (swap 1 (π 1)) = P τ * P (adjSwap j) * P τ⁻¹ := by
    intro π h0 h1
    have h10 : π 1 ≠ 0 := fun e => absurd (π.injective (e.trans h0.symm)) (by simp)
    obtain ⟨n, rfl⟩ : ∃ n', n = n' + 1 := by
      refine Nat.exists_eq_succ_of_ne_zero fun hn => ?_
      subst hn
      have a := (π 1).isLt
      have b : ((π 1 : Fin 2) : ℕ) ≠ 0 := fun e => h10 (Fin.ext e)
      have c : ((π 1 : Fin 2) : ℕ) ≠ 1 := fun e => h1 (Fin.ext e)
      omega
    have e2 : (1 : Fin (n + 2)).succ = (2 : Fin (n + 3)) := rfl
    have e1 : (1 : Fin (n + 2)).castSucc = (1 : Fin (n + 3)) := rfl
    have sj : adjSwap (1 : Fin (n + 2)) = swap 1 2 := by rw [adjSwap, e1, e2]
    have n02 : (0 : Fin (n + 3)) ≠ 2 := (Fin.succ_ne_zero (1 : Fin (n + 2))).symm
    have n12 : (1 : Fin (n + 3)) ≠ 2 := (Fin.castSucc_lt_succ (i := (1 : Fin (n + 2)))).ne
    let τ : Perm (Fin (n + 3)) := swap 2 (π 1)
    have t0 : τ 0 = 0 := swap_apply_of_ne_of_ne n02 h10.symm
    have t1 : τ 1 = 1 := swap_apply_of_ne_of_ne n12 h1.symm
    have t2 : τ 2 = π 1 := swap_apply_left _ _
    refine ⟨1, τ, rfl, stab τ t0 t1, ?_, ?_⟩
    · have c : Commute (P ((τ * swap 1 2)⁻¹ * π)) (ε • e 0) := by
        refine stab _ ?_ ?_
        · rw [Perm.mul_apply, h0, Perm.inv_eq_iff_eq, Perm.mul_apply,
            swap_apply_of_ne_of_ne (by simp) n02, t0]
        · rw [Perm.mul_apply, Perm.inv_eq_iff_eq, Perm.mul_apply, swap_apply_left, t2]
      have d := conj_conj (P := P) (x := ε • e 0) (τ * swap 1 2) ((τ * swap 1 2)⁻¹ * π)
      rw [mul_inv_cancel_left, conj_of_commute c, conj_conj] at d
      rw [d, sj, swap_inv]
    · rw [sj, P_conj_swap, t1, t2]
  refine ⟨hε, stab, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [s01, hP, mul_smul_comm, h.te]
  · rw [s01, hP, smul_mul_assoc, h.et]
  · rw [smul_mul_smul_comm, h.ee, smul_smul, smul_smul]
    congr 1
    ring
  · intro π a0 a1 b0 b1
    have hab : π 0 ≠ π 1 := fun e => absurd (π.injective e) (by simp)
    generalize hc : π 0 = c at *
    generalize hd : π 1 = d at *
    obtain ⟨n, rfl⟩ : ∃ n', n = n' + 2 := by
      refine Nat.exists_eq_add_of_le' ?_
      have := c.isLt
      have := d.isLt
      have v (x : Fin (n + 2)) (h0 : x ≠ 0) (h1 : x ≠ 1) : 2 ≤ (x : ℕ) := by
        have a : (x : ℕ) ≠ 0 := fun e => h0 (Fin.ext e)
        have b : (x : ℕ) ≠ 1 := fun e => h1 (Fin.ext (by rw [e]; simp))
        omega
      have := v c a0 a1
      have := v d b0 b1
      have : (c : ℕ) ≠ d := fun e => hab (Fin.ext e)
      omega
    let j0 : Fin (n + 3) := ⟨0, by omega⟩
    let j1 : Fin (n + 3) := ⟨1, by omega⟩
    let j2 : Fin (n + 3) := ⟨2, by omega⟩
    let x2 : Fin (n + 4) := ⟨2, by omega⟩
    let x3 : Fin (n + 4) := ⟨3, by omega⟩
    let w : Perm (Fin (n + 4)) := adjSwap j1 * adjSwap j2 * (adjSwap j0 * adjSwap j1)
    have one : ((1 : Fin (n + 4)) : ℕ) = 1 := rfl
    have w0 : w 0 = x2 := Fin.ext (by simp [w, Perm.mul_apply, adjSwap_val, j0, j1, j2, x2])
    have w1 : w 1 = x3 := Fin.ext (by simp [w, Perm.mul_apply, adjSwap_val, j0, j1, j2, x3])
    have step (i j : Fin (n + 3)) (hij : (i : ℕ) + 1 = j) :
        P (adjSwap i * adjSwap j) * (ε • e i) * P (adjSwap i * adjSwap j)⁻¹ = ε • e j := by
      have u := h.tte i j hij
      rw [← h.ett' i j hij, ← hP, ← hP, ← map_mul] at u
      rw [mul_smul_comm, u, smul_mul_assoc, mul_assoc (e j), ← map_mul P (adjSwap i), mul_assoc,
        P_mul_inv, mul_one]
    have hw : P w * (ε • e 0) * P w⁻¹ = ε • e j2 := by
      rw [conj_conj, show (0 : Fin (n + 3)) = j0 from rfl, step j0 j1 rfl, step j1 j2 rfl]
    let τ : Perm (Fin (n + 4)) := swap (swap x2 c x3) d * swap x2 c
    have v (x : Fin (n + 4)) (h2 : x ≠ x2) (h3 : x ≠ x3) (hc : x ≠ c) (hd : x ≠ d) : τ x = x := by
      rw [Perm.mul_apply, swap_apply_of_ne_of_ne h2 hc, swap_apply_of_ne_of_ne _ hd]
      rw [swap_apply_def]
      split_ifs <;> assumption
    have ne (x y : Fin (n + 4)) (h : (x : ℕ) ≠ y) : x ≠ y := fun e => h (congrArg _ e)
    have t0 : τ 0 = 0 := v 0 (ne _ _ (by simp [x2])) (ne _ _ (by simp [x3])) a0.symm b0.symm
    have t1 : τ 1 = 1 := v 1 (ne _ _ (by simp [x2])) (ne _ _ (by simp [x3])) a1.symm
      b1.symm
    have t3 : τ x3 = d := by rw [Perm.mul_apply, swap_apply_left]
    have t2 : τ x2 = c := by
      rw [Perm.mul_apply, swap_apply_left, swap_apply_of_ne_of_ne _ hab]
      intro e
      have : swap x2 c x2 = swap x2 c x3 := by rw [swap_apply_left]; exact e
      exact ne x2 x3 (by simp [x2, x3]) ((swap x2 c).injective this)
    have cτ := stab τ t0 t1
    have cc : Commute (P ((τ * w)⁻¹ * π)) (ε • e 0) := by
      refine stab _ ?_ ?_
      · rw [Perm.mul_apply, hc, Perm.inv_eq_iff_eq, Perm.mul_apply, w0, t2]
      · rw [Perm.mul_apply, hd, Perm.inv_eq_iff_eq, Perm.mul_apply, w1, t3]
    have d := conj_conj (P := P) (x := ε • e 0) (τ * w) ((τ * w)⁻¹ * π)
    rw [mul_inv_cancel_left, conj_of_commute cc, conj_conj, hw] at d
    rw [d]
    have far₀ : Commute (e 0) (e j2) := h.ee_far 0 j2 (by simp [j2])
    have far : Commute (ε • e 0) (ε • e j2) := (far₀.smul_left ε).smul_right ε
    have ci : Commute (P τ⁻¹) (ε • e 0) :=
      stab τ⁻¹ (by rw [Perm.inv_eq_iff_eq, t0]) (by rw [Perm.inv_eq_iff_eq, t1])
    exact (cτ.symm.mul_right far).mul_right ci.symm
  · intro π h0 h1
    obtain ⟨j, τ, hj, c, e1, e2⟩ := third π h0 h1
    have r : ε • e 0 * (P (adjSwap j) * (ε • e 0) * P (adjSwap j)) =
        ε • e 0 * P (adjSwap j) := by
      rw [hP]
      calc _ = (ε * ε) • (e 0 * t j * e 0 * t j) := by
            simp only [smul_mul_assoc, mul_smul_comm, smul_smul, mul_assoc]
        _ = _ := by rw [hε, one_smul, h.ete 0 j (by simp [hj])]
    rw [e1, e2, ← conj_of_commute c, conj_mul, conj_mul, conj_of_commute c, r]
  · intro π h0 h1
    obtain ⟨j, τ, hj, c, e1, e2⟩ := third π h0 h1
    have r : P (adjSwap j) * (ε • e 0) * P (adjSwap j) * (ε • e 0) =
        P (adjSwap j) * (ε • e 0) := by
      rw [hP]
      calc _ = (ε * ε) • (t j * (e 0 * t j * e 0)) := by
            simp only [smul_mul_assoc, mul_smul_comm, smul_smul, mul_assoc]
        _ = _ := by rw [hε, one_smul, h.ete 0 j (by simp [hj])]
    rw [e1, e2, ← conj_of_commute c, conj_mul, conj_mul, conj_of_commute c, r]

end QOU.KohnoBCD
