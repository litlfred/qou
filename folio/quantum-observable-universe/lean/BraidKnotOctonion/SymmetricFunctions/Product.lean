import BraidKnotOctonion.SymmetricFunctions.Schur

/-!
# The product of `q_k(t)` with a Schur function

`q_k(t)` is the coefficient of `z^k` in `∏ (1 − t x_i z) / (1 − x_i z)`.

`Q_mul_schur`: `q_k(t) s_μ = ∑_λ c(λ/μ) s_λ`, where `c(λ/μ)` is the determinant of the matrix with the entry `1`
where `λ_i − i = μ_j − j`, `1 − t` where `λ_i − i > μ_j − j`, and `0` elsewhere. This holds for every element `t` of every
commutative ring.

-- Ref: [jing-liu-2021] N. Jing, N. Liu, *On irreducible characters of the Iwahori–Hecke algebra in type A*,
-- arXiv:2104.06067v1.
-/

set_option autoImplicit false

namespace QOU.SymmetricFunctions

open Finset QOU.Mathlib QOU.Mathlib.JacobiTrudi QOU.Mathlib.AlternantDiagram QOU.Mathlib.AlternantWalk
open QOU.Mathlib.Bialternant QOU.Mathlib.RSSYTSchur QOU.SchurWeyl.HeckeFrobenius
open QOU.SchurWeyl.BrokenRimHook

variable {R : Type*} [CommRing R] (t : R)

/-! ## The functions `q_k(t)` -/

/-- `q_k(t)`, the coefficient of `z^k` in `H(z) / H(tz) = ∏ (1 − t x_i z) / (1 − x_i z)`. -/
noncomputable def Q (k : ℕ) : Sym R :=
  PowerSeries.coeff k (hSer R * PowerSeries.rescale (MvPolynomial.C t) (dSer R))

theorem coeff_prod_mk' {A : Type*} [CommRing A] {N : ℕ} (f : Fin N → ℕ → A) (r : ℕ) :
    PowerSeries.coeff r (∏ j, PowerSeries.mk (f j)) = ∑ κ ∈ piAntidiag univ r, ∏ j, f j (κ j) := by
  rw [PowerSeries.coeff_prod]
  refine sum_bij' (fun l _ => ⇑l) (fun κ _ => Finsupp.equivFunOnFinite.symm κ) ?_ ?_ ?_ ?_ ?_
  · intro l hl
    exact mem_piAntidiag.2 ⟨(mem_finsuppAntidiag.1 hl).1, fun _ _ => mem_univ _⟩
  · intro κ hκ
    exact mem_finsuppAntidiag.2 ⟨(mem_piAntidiag.1 hκ).1, fun _ _ => mem_univ _⟩
  · intro l _; exact Finsupp.equivFunOnFinite.symm_apply_apply l
  · intro κ _; rfl
  · intro l _; simp

/-- The generating function of one variable. -/
theorem one_variable' {A : Type*} [CommRing A] (s x : A) :
    PowerSeries.mk (fun r => x ^ r) * (1 - PowerSeries.C (s * x) * PowerSeries.X) =
      PowerSeries.mk fun m => freeW 1 s 0 m * x ^ m := by
  refine PowerSeries.ext fun m => ?_
  rw [mul_sub, mul_one, mul_left_comm, map_sub, PowerSeries.coeff_C_mul]
  cases m with
  | zero => simp [freeW]
  | succ m =>
    rw [PowerSeries.coeff_succ_mul_X, PowerSeries.coeff_mk, PowerSeries.coeff_mk,
      PowerSeries.coeff_mk, freeW, if_neg (by omega), if_neg (by omega), one_pow]
    ring

variable {t} in
theorem map_freeW {A B : Type*} [CommRing A] [CommRing B] (φ : A →+* B) (a b : A) (i j : ℕ) :
    φ (freeW a b i j) = freeW (φ a) (φ b) i j := by
  unfold freeW; split_ifs <;> simp

theorem ev_Q {A : Type*} [CommRing A] [Algebra R A] {N : ℕ} (x : Fin N → A) (k : ℕ) :
    ev x (Q t k) = ∑ κ ∈ piAntidiag univ k,
      (∏ j, freeW 1 (algebraMap R A t) 0 (κ j)) * ∏ j, x j ^ κ j := by
  have h1 : PowerSeries.map (ev x : Sym R →ₐ[R] A).toRingHom
      (PowerSeries.rescale (MvPolynomial.C t) (dSer R)) =
        PowerSeries.rescale (algebraMap R A t)
          (PowerSeries.map (ev x : Sym R →ₐ[R] A).toRingHom (dSer R)) := by
    refine PowerSeries.ext fun n => ?_
    rw [PowerSeries.coeff_map, PowerSeries.coeff_rescale, PowerSeries.coeff_rescale,
      PowerSeries.coeff_map, map_mul, map_pow]
    congr 2
    exact (ev x).commutes t
  have h2 := PowerSeries.coeff_map (ev x : Sym R →ₐ[R] A).toRingHom k
    (hSer R * PowerSeries.rescale (MvPolynomial.C t) (dSer R))
  refine h2.symm.trans ?_
  rw [map_mul, h1, map_ev_dSer, map_ev_hSer, hser_eq_prod, map_prod, ← prod_mul_distrib]
  have h3 : ∀ j, PowerSeries.mk (fun r => x j ^ r) * PowerSeries.rescale (algebraMap R A t)
      (1 - PowerSeries.C (x j) * PowerSeries.X) =
        PowerSeries.mk fun m => freeW 1 (algebraMap R A t) 0 m * x j ^ m := fun j => by
    rw [← one_variable', map_sub, map_mul, map_one, PowerSeries.rescale_X, map_mul]
    congr 2
    rw [show PowerSeries.rescale (algebraMap R A t) (PowerSeries.C (x j)) = PowerSeries.C (x j) from ?_]
    · ring
    · refine PowerSeries.ext fun n => ?_
      rw [PowerSeries.coeff_rescale, PowerSeries.coeff_C]
      split_ifs with h
      · rw [h, pow_zero, one_mul]
      · rw [mul_zero]
  simp only [h3]
  rw [coeff_prod_mk']
  exact sum_congr rfl fun κ _ => prod_mul_distrib

/-! ## The coefficients -/

/-- The determinant of the matrix with the entries `1` where `λ_i − i = μ_j − j`, `1 − t` where
`λ_i − i > μ_j − j`, and `0` otherwise, with `N` rows; the rows are read from the bottom. -/
def cf (N : ℕ) (lam mu : YoungDiagram) : R :=
  vol fun i j : Fin N => freeW 1 t (expo N mu j) (expo N lam i)

theorem cf_succ (N : ℕ) (lam mu : YoungDiagram) (hl : lam.rowLen N = 0) (hm : mu.rowLen N = 0) :
    cf t (N + 1) lam mu = cf t N lam mu := by
  rw [cf, vol_succ]
  · unfold cf
    congr 1; funext i j
    rw [expo_succ_succ, expo_succ_succ]
    unfold freeW
    split_ifs <;> first | rfl | omega | (congr 2; omega)
  · intro j
    rw [expo_succ_zero N lam hl]
    refine Fin.cases ?_ (fun j => ?_) j
    · rw [expo_succ_zero N mu hm]; simp [freeW]
    · rw [expo_succ_succ, if_neg (Fin.succ_ne_zero j), freeW, if_pos (Nat.succ_pos _)]

theorem cf_le {N M : ℕ} (lam mu : YoungDiagram) (hl : lam.rowLen N = 0) (hm : mu.rowLen N = 0)
    (hM : N ≤ M) : cf t M lam mu = cf t N lam mu := by
  induction M, hM using Nat.le_induction with
  | base => rfl
  | succ M hM ih =>
    rw [cf_succ t M lam mu (rowLen_eq_zero_of_le hl hM) (rowLen_eq_zero_of_le hm hM), ih]

theorem map_cf {S : Type*} [CommRing S] (φ : R →+* S) (N : ℕ) (lam mu : YoungDiagram) :
    φ (cf t N lam mu) = cf (φ t) N lam mu := by
  rw [cf, map_vol]
  simp only [map_freeW, map_one, cf]

/-! ## The product -/

theorem sum_freeW_mul_alt {A : Type*} [CommRing A] {N : ℕ} (s : A) (x : Fin N → A) (α : Fin N → ℕ)
    (k : ℕ) : (∑ κ ∈ piAntidiag univ k, (∏ j, freeW 1 s 0 (κ j)) * ∏ j, x j ^ κ j) * alt x α =
      ∑ p ∈ piAntidiag univ (∑ j, α j + k), (∏ j, freeW 1 s (α j) (p j)) * alt x p := by
  rw [mul_comm, ← alt_mul_sum x (fun κ => ∏ j, freeW 1 s 0 (κ j))
      (fun κ σ => Equiv.prod_comp σ fun j => freeW 1 s 0 (κ j))]
  refine sum_bij_ne_zero (fun κ _ _ => α + κ) ?_ ?_ ?_ ?_
  · intro κ hκ _
    refine mem_piAntidiag.2 ⟨?_, fun _ _ => mem_univ _⟩
    simp only [Pi.add_apply, sum_add_distrib, (mem_piAntidiag.1 hκ).1]
  · exact fun κ _ _ κ' _ _ h => add_left_cancel h
  · intro p hp hp0
    have hle : α ≤ p := fun j => by
      by_contra hc
      exact hp0 (by rw [prod_eq_zero (mem_univ j) (by rw [freeW, if_pos (not_le.1 hc)]), zero_mul])
    have hap : α + (p - α) = p := funext fun j => Nat.add_sub_cancel' (hle j)
    have hst : ∏ j, freeW 1 s 0 ((p - α) j) = ∏ j, freeW 1 s (α j) (p j) :=
      prod_congr rfl fun j _ => by
        have hj : α j ≤ p j := hle j
        change freeW 1 s 0 (p j - α j) = _
        unfold freeW
        split_ifs <;> first | rfl | omega
    refine ⟨p - α, mem_piAntidiag.2 ⟨?_, fun _ _ => mem_univ _⟩, ?_, hap⟩
    · have h1 : ∑ j, (α + (p - α)) j = ∑ j, α j + k := by rw [hap, (mem_piAntidiag.1 hp).1]
      simp only [Pi.add_apply, sum_add_distrib] at h1
      simpa using Nat.add_left_cancel h1
    · rw [hst, hap]; exact hp0
  · intro κ _ _
    congr 1
    refine prod_congr rfl fun j _ => ?_
    change freeW 1 s 0 (κ j) = freeW 1 s (α j) (α j + κ j)
    unfold freeW
    split_ifs <;> first | rfl | omega | (congr 2; omega)

/-- The product in `N` variables, for alternants. -/
theorem ev_Q_mul_alt {A : Type*} [CommRing A] [Algebra R A] {N : ℕ} (x : Fin N → A) (k : ℕ)
    (mu : YoungDiagram) (hmu : mu.rowLen N = 0) :
    ev x (Q t k) * alt x (expo N mu) =
      ∑ lam : {lam : YoungDiagram // lam.cells.card = mu.cells.card + k},
        algebraMap R A (cf t N lam.1 mu) * altOf x lam.1 := by
  rw [ev_Q, sum_freeW_mul_alt, sum_expo N mu hmu, add_right_comm]
  have h := sum_alternating (R := A) (alt x) (fun p σ => by rw [alt_perm, smul_eq_mul])
    (fun p a b hab h => alt_of_tie x p hab h)
    (fun p => ∏ j, freeW 1 (algebraMap R A t) (expo N mu j) (p j)) (mu.cells.card + k)
  simp only [smul_eq_mul] at h
  rw [h]
  refine sum_congr rfl fun lam _ => ?_
  unfold altOf
  split_ifs with h0
  · congr 1
    rw [map_cf, cf, ← vol_transpose]
    rfl
  · rw [mul_zero]

/-- **The product of `q_k(t)` with a Schur function.** -/
theorem Q_mul_schur (k : ℕ) (mu : YoungDiagram) :
    Q t k * schur R mu = ∑ lam : {lam : YoungDiagram // lam.cells.card = mu.cells.card + k},
      cf t (mu.cells.card + k) lam.1 mu • schur R lam.1 := by
  refine ext_ev (mu.cells.card + k) fun N hN => ?_
  have hm0 : mu.rowLen (mu.cells.card + k) = 0 := rowLen_eq_zero_of_le (rowLen_card mu) (Nat.le_add_right _ _)
  have hm : mu.rowLen N = 0 := rowLen_eq_zero_of_le hm0 hN
  refine isRegular_alt_stair.left ?_
  simp only
  have h1 := ev_Q_mul_alt t (MvPolynomial.X : Fin N → MvPolynomial (Fin N) R) k mu hm
  have h2 : alt (MvPolynomial.X : Fin N → MvPolynomial (Fin N) R) (expo N mu) =
      alt MvPolynomial.X (stair N) * bsum mu N MvPolynomial.X := by
    rw [← SchurCauchy.altOf_eq_bsum, altOf, if_pos hm]
  rw [map_mul, ev_schur _ mu hm, mul_left_comm, ← h2, h1, map_sum, mul_sum]
  refine sum_congr rfl fun lam _ => ?_
  have hl0 : lam.1.rowLen (mu.cells.card + k) = 0 := by
    have h3 := rowLen_card lam.1
    rwa [show lam.1.card = mu.cells.card + k from lam.2] at h3
  rw [map_smul, ev_schur _ lam.1 (rowLen_eq_zero_of_le hl0 hN), cf_le t lam.1 mu hl0 hm0 hN,
    SchurCauchy.altOf_eq_bsum, Algebra.smul_def]
  ring

end QOU.SymmetricFunctions
