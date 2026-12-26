import BraidKnotOctonion.SymmetricFunctions.RibbonRule

/-!
# A homomorphism that sees only the hooks

`hookHom : Sym R → R[X]`, `h_n ↦ X^{n−1} (X − 1)` for `n ≥ 1`.

* `hookHom_schur`: it sends `s_λ` to zero unless `λ` is a hook, and `s_{(k, 1^m)}` to `(−1)^m X^{k−1} (X − 1)`.
* `hookHom_Q`: it sends `q_{k+1}(s)` to `(1 − s)(X − 1) ∑_{i+j=k} X^i s^j`.

So the coefficients at the hooks of a product of the `q_k(s)` are the coefficients of a polynomial.

-- Ref: [jing-liu-2021] N. Jing, N. Liu, *On irreducible characters of the Iwahori–Hecke algebra in type A*,
-- arXiv:2104.06067v1.
-/

set_option autoImplicit false

namespace QOU.SymmetricFunctions

open Finset QOU.Mathlib QOU.Mathlib.JacobiTrudi QOU.Mathlib.AlternantDiagram QOU.Mathlib.AlternantWalk
open QOU.Mathlib.Bialternant QOU.Mathlib.RSSYTSchur QOU.SchurWeyl.HeckeFrobenius
open QOU.SchurWeyl.BrokenRimHook

variable {R : Type*} [CommRing R]

/-! ## The homomorphism that sees the hooks only -/

variable (R) in
/-- `h_n ↦ X^{n−1} (X − 1)` for `n ≥ 1`. -/
noncomputable def hookHom : Sym R →ₐ[R] Polynomial R :=
  MvPolynomial.aeval fun i => Polynomial.X ^ i * (Polynomial.X - 1)

theorem hookHom_succ (n : ℕ) : hookHom R (H R (n + 1)) = Polynomial.X ^ n * (Polynomial.X - 1) := by
  rw [H, hookHom, MvPolynomial.aeval_X]

theorem hookHom_zero : hookHom R (H R 0) = 1 := by rw [H, map_one]

/-- The first row has one nonzero entry. -/
theorem vol_first_row {A : Type*} [CommRing A] {N : ℕ} (F : Fin (N + 1) → Fin (N + 1) → A)
    (h : ∀ j, j ≠ 0 → F 0 j = 0) :
    vol F = F 0 0 * vol fun a j : Fin N => F a.succ j.succ := by
  rw [vol, ← Equiv.sum_comp Equiv.Perm.decomposeFin.symm, Fintype.sum_prod_type,
    sum_eq_single (0 : Fin (N + 1)), vol, mul_sum]
  · refine sum_congr rfl fun σ _ => ?_
    rw [Fin.prod_univ_succ, Equiv.Perm.decomposeFin_symm_apply_zero,
      Equiv.Perm.decomposeFin.symm_sign, if_pos rfl, one_mul]
    simp only [Equiv.Perm.decomposeFin_symm_apply_succ, Equiv.swap_self, Equiv.refl_apply]
    ring
  · intro p _ hp
    refine sum_eq_zero fun σ _ => ?_
    rw [Fin.prod_univ_succ, Equiv.Perm.decomposeFin_symm_apply_zero, h p hp, zero_mul, mul_zero]
  · simp

/-- Subtracting from each column a multiple of the one before. -/
theorem vol_col {A : Type*} [CommRing A] {N : ℕ} (x : A) (F : Fin N → ℕ → A) :
    vol (fun a j : Fin N => if (j : ℕ) = 0 then F a 0 else F a j - x * F a (j - 1)) =
      vol fun a j : Fin N => F a j := by
  let C : Fin N → Fin N → A := fun j i => if j = i then 1 else if (j : ℕ) + 1 = i then -x else 0
  have hC : ∀ N : ℕ, vol (fun i j : Fin N =>
      if j = i then (1 : A) else if (j : ℕ) + 1 = i then -x else 0) = 1 := by
    intro N
    induction N with
    | zero => simp [vol]
    | succ N ih =>
      rw [vol_first_row _ fun j hj => by rw [if_neg hj, if_neg (by simp)], if_pos rfl, one_mul]
      refine Eq.trans (congrArg vol (funext fun i => funext fun j => ?_)) ih
      simp [Fin.succ_inj]
  have h1 := vol_mul C fun a j : Fin N => F a j
  rw [show vol C = 1 from (vol_transpose C).symm.trans (hC N), one_mul] at h1
  rw [← h1]
  congr 1; funext a i
  split_ifs with h
  · rw [sum_eq_single i (fun j _ hj => ?_) (by simp)]
    · simp [C, h]
    · simp only [C]; rw [if_neg hj, if_neg (by omega), zero_mul]
  · rw [← add_sum_erase _ _ (mem_univ i), sum_eq_single ⟨i - 1, by omega⟩]
    · simp only [C, if_true]
      rw [if_neg (by simp [Fin.ext_iff]; omega), if_pos (show (i : ℕ) - 1 + 1 = i by omega)]
      ring
    · intro j hj hj'
      have h2 := ne_of_mem_erase hj
      simp only [C]
      rw [if_neg h2, if_neg fun h3 => hj' (Fin.ext (show (j : ℕ) = i - 1 by omega)), zero_mul]
    · intro h2
      exact absurd (mem_erase.2 ⟨by simp [Fin.ext_iff]; omega, mem_univ _⟩) h2

/-- `1, −1, 0, 0, …`. -/
def g (A : Type*) [CommRing A] (n : ℤ) : A := if n = 0 then 1 else if n = 1 then -1 else 0

theorem hookHom_Hz_sub (n : ℤ) :
    hookHom R (Hz R n) - Polynomial.X * hookHom R (Hz R (n - 1)) = g (Polynomial R) n := by
  rcases lt_or_ge n 0 with h | h
  · rw [Hz, Hz, if_neg (by omega), if_neg (by omega), g, if_neg (by omega), if_neg (by omega)]; simp
  · obtain ⟨m, rfl⟩ := Int.eq_ofNat_of_zero_le h
    rcases m with _ | _ | m
    · simp [Hz, g, hookHom_zero]
    · rw [Hz, Hz, if_pos (by simp), if_pos (by simp)]
      simp only [g]
      norm_num
      rw [show (1 : ℕ) = 0 + 1 from rfl, hookHom_succ, hookHom_zero]
      ring
    · rw [Hz, Hz, if_pos (by omega), if_pos (by omega), g, if_neg (by omega), if_neg (by omega),
        show ((m + 1 + 1 : ℕ) : ℤ).toNat = m + 1 + 1 by omega,
        show (((m + 1 + 1 : ℕ) : ℤ) - 1).toNat = m + 1 by omega, hookHom_succ, hookHom_succ]
      ring

theorem schur_eq_top (lam : YoungDiagram) (N : ℕ) (h : lam.rowLen N = 0) :
    schur R lam = vol fun i j : Fin N => Hz R ((lam.rowLen i : ℤ) - (i : ℕ) + (j : ℕ)) := by
  rw [← J_expo lam h, J, ← vol_rev]
  congr 1; funext i j
  have hi := i.2
  have hj := j.2
  rw [expo_apply, Fin.val_rev, Fin.val_rev, show N - 1 - (N - ((i : ℕ) + 1)) = i by omega]
  congr 1
  omega

/-- **The image of a Schur function**: zero unless `λ` is a hook. -/
theorem hookHom_schur (lam : YoungDiagram) (h0 : lam ≠ ⊥) :
    hookHom R (schur R lam) = if lam.rowLen 1 ≤ 1 then
      (-1) ^ (lam.colLen 0 - 1) * (Polynomial.X ^ (lam.rowLen 0 - 1) * (Polynomial.X - 1)) else 0 := by
  have hc : 0 < lam.rowLen 0 := by
    by_contra h
    refine h0 (YoungDiagram.ext ?_)
    refine Finset.eq_empty_of_forall_notMem fun c hc => ?_
    obtain ⟨i, j⟩ := c
    rw [YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_rowLen] at hc
    have := lam.rowLen_anti 0 i (Nat.zero_le _)
    omega
  have hr : 0 < lam.colLen 0 := YoungDiagram.mem_iff_lt_colLen.1 (YoungDiagram.mem_iff_lt_rowLen.2 hc)
  obtain ⟨m, hm⟩ : ∃ m, lam.colLen 0 = m + 1 := ⟨_, (Nat.sub_add_cancel hr).symm⟩
  have hrow : ∀ i, i ≤ m → 1 ≤ lam.rowLen i := fun i hi =>
    YoungDiagram.mem_iff_lt_rowLen.1 (YoungDiagram.mem_iff_lt_colLen.2 (by omega))
  rw [schur_eq_top lam (m + 1) (hm ▸ rowLen_colLen lam)]
  refine (map_vol (hookHom R).toRingHom _).trans ?_
  rw [← vol_col Polynomial.X fun (a : Fin (m + 1)) (j : ℕ) =>
    (hookHom R).toRingHom (Hz R ((lam.rowLen a : ℤ) - (a : ℕ) + (j : ℕ)))]
  have h1 : (fun a j : Fin (m + 1) => if (j : ℕ) = 0 then
        (hookHom R).toRingHom (Hz R ((lam.rowLen a : ℤ) - (a : ℕ) + ((0 : ℕ) : ℤ))) else
      (hookHom R).toRingHom (Hz R ((lam.rowLen a : ℤ) - (a : ℕ) + (j : ℕ))) -
        Polynomial.X * (hookHom R).toRingHom (Hz R ((lam.rowLen a : ℤ) - (a : ℕ) + ((j : ℕ) - 1 : ℕ)))) =
      fun a j : Fin (m + 1) => if (j : ℕ) = 0 then hookHom R (Hz R ((lam.rowLen a : ℤ) - (a : ℕ)))
        else g (Polynomial R) ((lam.rowLen a : ℤ) - (a : ℕ) + (j : ℕ)) := by
    funext a j
    split_ifs with h
    · rw [Nat.cast_zero, add_zero]; rfl
    · rw [← hookHom_Hz_sub, show ((lam.rowLen a : ℤ) - (a : ℕ) + ((j : ℕ) - 1 : ℕ)) =
        (lam.rowLen a : ℤ) - (a : ℕ) + (j : ℕ) - 1 by omega]
      rfl
  rw [h1, vol_first_row]
  swap
  · intro j hj
    have hj' : (j : ℕ) ≠ 0 := fun h => hj (Fin.ext h)
    rw [if_neg hj', g, if_neg (by simp only [Fin.val_zero]; omega), if_neg (by simp only [Fin.val_zero]; omega)]
  have h2 : hookHom R (Hz R ((lam.rowLen (0 : Fin (m + 1)) : ℤ) - ((0 : Fin (m + 1)) : ℕ))) =
      Polynomial.X ^ (lam.rowLen 0 - 1) * (Polynomial.X - 1) := by
    obtain ⟨k, hk⟩ : ∃ k, lam.rowLen 0 = k + 1 := ⟨_, (Nat.sub_add_cancel hc).symm⟩
    rw [Fin.val_zero, hk, Hz, if_pos (by omega), show (((k + 1 : ℕ) : ℤ) - ((0 : ℕ) : ℤ)).toNat = k + 1 by omega,
      hookHom_succ, Nat.add_sub_cancel]
  rw [if_pos (by simp), h2, mul_comm, hm, Nat.add_sub_cancel]
  simp only [Fin.val_succ, Nat.succ_ne_zero, if_false]
  split_ifs with h
  · congr 1
    have h3 : ∀ i : Fin m, lam.rowLen ((i : ℕ) + 1) = 1 := fun i =>
      le_antisymm ((lam.rowLen_anti _ _ (by omega)).trans h) (hrow _ (by omega))
    simp only [h3]
    have h4 : ∀ n : ℕ, vol (fun i j : Fin n => g (Polynomial R)
        (((1 : ℕ) : ℤ) - ((i : ℕ) + 1 : ℕ) + ((j : ℕ) + 1 : ℕ))) = (-1) ^ n := by
      intro n
      induction n with
      | zero => simp [vol]
      | succ n ih =>
        rw [vol_first_row, pow_succ', ← ih]
        · congr 1
          congr 1; funext i j
          congr 1
          simp only [Fin.val_succ]; push_cast; ring
        · intro j hj
          have hj' : (j : ℕ) ≠ 0 := fun h => hj (Fin.ext h)
          rw [g, if_neg (by simp only [Fin.val_zero]; omega), if_neg (by simp only [Fin.val_zero]; omega)]
    exact h4 m
  · have h3 : 2 ≤ lam.rowLen 1 := by omega
    have h4 : 0 < m := by
      by_contra h5
      have h6 : (1, 0) ∈ lam := YoungDiagram.mem_iff_lt_rowLen.2 (by omega)
      have := YoungDiagram.mem_iff_lt_colLen.1 h6
      omega
    rw [vol_of_row_zero _ (⟨0, h4⟩ : Fin m) fun j => ?_, zero_mul]
    simp only [zero_add, Nat.cast_one]
    rw [g, if_neg (by omega), if_neg (by omega)]

/-- **The image of `q_{k+1}(s)`.** -/
theorem hookHom_Q (s : R) (k : ℕ) : hookHom R (Q s (k + 1)) =
    Polynomial.C (1 - s) * (Polynomial.X - 1) *
      ∑ p ∈ antidiagonal k, Polynomial.X ^ p.1 * Polynomial.C s ^ p.2 := by
  let x : Polynomial R := Polynomial.X
  let c : Polynomial R := Polynomial.C s
  let φ := PowerSeries.map (hookHom R).toRingHom
  let G : Polynomial R → PowerSeries (Polynomial R) := fun y => PowerSeries.mk fun r => y ^ r
  have h1 : φ (hSer R) = G x * (1 - PowerSeries.X) := by
    refine PowerSeries.ext fun n => ?_
    rw [PowerSeries.coeff_map, hSer, PowerSeries.coeff_mk, mul_sub, mul_one, map_sub]
    cases n with
    | zero => simp [G, H]
    | succ n =>
      rw [PowerSeries.coeff_succ_mul_X, PowerSeries.coeff_mk, PowerSeries.coeff_mk]
      exact (hookHom_succ n).trans (by ring)
  have h2 : φ (dSer R) * (1 - PowerSeries.X) = 1 - PowerSeries.C x * PowerSeries.X := by
    have h3 := congrArg φ (hSer_mul_dSer R)
    rw [map_mul, map_one, h1] at h3
    have h4 := geom_mul x
    calc _ = (G x * (1 - PowerSeries.C x * PowerSeries.X)) * (φ (dSer R) * (1 - PowerSeries.X)) := by
            rw [h4, one_mul]
      _ = (G x * (1 - PowerSeries.X) * φ (dSer R)) * (1 - PowerSeries.C x * PowerSeries.X) := by ring
      _ = _ := by rw [h3, one_mul]
  have h5 : φ (PowerSeries.rescale (MvPolynomial.C s) (dSer R)) = PowerSeries.rescale c (φ (dSer R)) := by
    refine PowerSeries.ext fun n => ?_
    rw [PowerSeries.coeff_map, PowerSeries.coeff_rescale, PowerSeries.coeff_rescale,
      PowerSeries.coeff_map, map_mul, map_pow]
    congr 2
    exact (hookHom R).commutes s
  have hresc : ∀ y : Polynomial R, PowerSeries.rescale c (PowerSeries.C y) = PowerSeries.C y := fun y => by
    refine PowerSeries.ext fun n => ?_
    rw [PowerSeries.coeff_rescale, PowerSeries.coeff_C]
    split_ifs with h
    · rw [h, pow_zero, one_mul]
    · rw [mul_zero]
  have h6 : PowerSeries.rescale c (φ (dSer R)) * (1 - PowerSeries.C c * PowerSeries.X) =
      1 - PowerSeries.C (x * c) * PowerSeries.X := by
    have h7 := congrArg (PowerSeries.rescale c) h2
    rw [map_mul, map_sub, map_sub, map_one, map_mul, hresc, PowerSeries.rescale_X] at h7
    rw [h7, map_mul]; ring
  have h8 : φ (hSer R * PowerSeries.rescale (MvPolynomial.C s) (dSer R)) =
      1 + PowerSeries.C ((1 - c) * (x - 1)) * PowerSeries.X * (G x * G c) := by
    have h9 := geom_mul x
    have h10 := geom_mul c
    rw [map_mul, h1, h5]
    calc _ = (G x * (1 - PowerSeries.X)) * PowerSeries.rescale c (φ (dSer R)) *
            (G c * (1 - PowerSeries.C c * PowerSeries.X)) := by rw [h10, mul_one]
      _ = G x * G c * (1 - PowerSeries.X) *
            (PowerSeries.rescale c (φ (dSer R)) * (1 - PowerSeries.C c * PowerSeries.X)) := by ring
      _ = G x * G c * (1 - PowerSeries.X) * (1 - PowerSeries.C (x * c) * PowerSeries.X) := by rw [h6]
      _ = (G x * (1 - PowerSeries.C x * PowerSeries.X)) * (G c * (1 - PowerSeries.C c * PowerSeries.X)) +
            PowerSeries.C ((1 - c) * (x - 1)) * PowerSeries.X * (G x * G c) := by
          simp only [map_mul, map_sub, map_one]; ring
      _ = _ := by rw [h9, h10, one_mul]
  have h11 := congrArg (PowerSeries.coeff (k + 1)) h8
  rw [PowerSeries.coeff_map, map_add, PowerSeries.coeff_one, if_neg (Nat.succ_ne_zero k), zero_add,
    mul_assoc, PowerSeries.coeff_C_mul, PowerSeries.coeff_succ_X_mul] at h11
  refine h11.trans ?_
  rw [PowerSeries.coeff_mul]
  simp only [G, PowerSeries.coeff_mk, map_sub, map_one]
  rfl

end QOU.SymmetricFunctions
