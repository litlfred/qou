import BraidKnotOctonion.SymmetricFunctions.Ring

/-!
# Schur functions

`schur R ν = det(h_{ν_i − i + j})`. In `N` variables it is the Schur polynomial (`ev_schur`), and the number of the
rows of the determinant does not matter (`J_expo`). `sum_alternating` sorts a sum of an alternating function over
sequences into a sum over partitions, with determinants as coefficients.

-- Ref: [jing-liu-2021] N. Jing, N. Liu, *On irreducible characters of the Iwahori–Hecke algebra in type A*,
-- arXiv:2104.06067v1.
-/

set_option autoImplicit false

namespace QOU.SymmetricFunctions

open Finset QOU.Mathlib QOU.Mathlib.JacobiTrudi QOU.Mathlib.AlternantDiagram QOU.Mathlib.AlternantWalk
open QOU.Mathlib.Bialternant QOU.Mathlib.RSSYTSchur QOU.SchurWeyl.HeckeFrobenius

variable {R : Type*} [CommRing R]

/-! ## Determinants -/

/-- A determinant whose first row is `(1, 0, …, 0)`. -/
theorem vol_succ {N : ℕ} (F : Fin (N + 1) → Fin (N + 1) → R)
    (h : ∀ j, F 0 j = if j = 0 then 1 else 0) :
    vol F = vol fun a j : Fin N => F a.succ j.succ := by
  rw [vol, ← Equiv.sum_comp Equiv.Perm.decomposeFin.symm, Fintype.sum_prod_type,
    sum_eq_single (0 : Fin (N + 1))]
  · refine sum_congr rfl fun σ _ => ?_
    rw [Fin.prod_univ_succ, Equiv.Perm.decomposeFin_symm_apply_zero, h, if_pos rfl, one_mul,
      Equiv.Perm.decomposeFin.symm_sign, if_pos rfl, one_mul]
    simp only [Equiv.Perm.decomposeFin_symm_apply_succ, Equiv.swap_self, Equiv.refl_apply]
  · intro p _ hp
    refine sum_eq_zero fun σ _ => ?_
    rw [Fin.prod_univ_succ, Equiv.Perm.decomposeFin_symm_apply_zero, h, if_neg hp, zero_mul, mul_zero]
  · simp

theorem vol_of_row_zero {N : ℕ} (F : Fin N → Fin N → R) (a : Fin N) (h : ∀ j, F a j = 0) :
    vol F = 0 :=
  sum_eq_zero fun σ _ => by rw [prod_eq_zero (f := fun a => F a (σ a)) (mem_univ a) (h _), mul_zero]

theorem vol_transpose {N : ℕ} (F : Fin N → Fin N → R) : vol (fun a j => F j a) = vol F := by
  unfold vol
  refine Fintype.sum_equiv (Equiv.inv _) _ _ fun σ => ?_
  rw [Equiv.inv_apply, Equiv.Perm.sign_inv, ← Equiv.prod_comp σ fun a => F a (σ⁻¹ a)]
  simp

theorem map_vol {S : Type*} [CommRing S] (φ : R →+* S) {N : ℕ} (F : Fin N → Fin N → R) :
    φ (vol F) = vol fun a j => φ (F a j) := by
  simp only [vol, map_sum, map_mul, map_prod, map_intCast]

/-! ## Schur functions -/

variable (R) in
/-- The Jacobi–Trudi determinant `det(h_{p_a − j})`, `a, j = 0, …, N − 1`. -/
noncomputable def J {N : ℕ} (p : Fin N → ℕ) : Sym R := vol fun a j => Hz R ((p a : ℤ) - (j : ℕ))

theorem J_perm {N : ℕ} (p : Fin N → ℕ) (σ : Equiv.Perm (Fin N)) :
    J R (p ∘ σ) = ((Equiv.Perm.sign σ : ℤ) : R) • J R p := by
  rw [MvPolynomial.smul_eq_C_mul, map_intCast]
  exact vol_perm (fun a j => Hz R ((p a : ℤ) - (j : ℕ))) σ

theorem J_of_tie {N : ℕ} (p : Fin N → ℕ) {a b : Fin N} (hab : a ≠ b) (h : p a = p b) : J R p = 0 :=
  vol_of_tie _ hab (by simp only [h])

theorem ev_J {A : Type*} [CommRing A] [Algebra R A] {M N : ℕ} (x : Fin M → A) (p : Fin N → ℕ) :
    ev x (J R p) = vol fun a j => hz x ((p a : ℤ) - (j : ℕ)) := by
  refine (map_vol (ev x).toRingHom _).trans ?_
  congr 1; funext a j
  exact ev_Hz x _

theorem expo_succ_zero (N : ℕ) (ν : YoungDiagram) (h : ν.rowLen N = 0) : expo (N + 1) ν 0 = 0 := by
  rw [expo_apply]; simp [h]

theorem expo_succ_succ (N : ℕ) (ν : YoungDiagram) (j : Fin N) :
    expo (N + 1) ν j.succ = expo N ν j + 1 := by
  rw [expo_apply, expo_apply, Fin.val_succ,
    show N + 1 - 1 - ((j : ℕ) + 1) = N - 1 - j by omega]
  omega

theorem J_expo_succ (N : ℕ) (ν : YoungDiagram) (h : ν.rowLen N = 0) :
    J R (expo (N + 1) ν) = J R (expo N ν) := by
  rw [J, vol_succ]
  · unfold J
    congr 1; funext a j
    rw [expo_succ_succ, Fin.val_succ]
    push_cast
    congr 1; ring
  · intro j
    rw [expo_succ_zero N ν h]
    refine Fin.cases ?_ (fun j => ?_) j
    · simp [Hz, H]
    · rw [if_neg (Fin.succ_ne_zero j), Hz, if_neg]
      simp only [Fin.val_succ]; push_cast; omega

theorem rowLen_eq_zero_of_le {ν : YoungDiagram} {N M : ℕ} (h : ν.rowLen N = 0) (hM : N ≤ M) :
    ν.rowLen M = 0 := Nat.le_zero.1 (h ▸ ν.rowLen_anti _ _ hM)

theorem J_expo_le (ν : YoungDiagram) {N M : ℕ} (h : ν.rowLen N = 0) (hM : N ≤ M) :
    J R (expo M ν) = J R (expo N ν) := by
  induction M, hM using Nat.le_induction with
  | base => rfl
  | succ M hM ih => rw [J_expo_succ M ν (rowLen_eq_zero_of_le h hM), ih]

variable (R) in
/-- The Schur function `s_ν = det(h_{ν_i − i + j})`. -/
noncomputable def schur (ν : YoungDiagram) : Sym R := J R (expo ν.card ν)

theorem rowLen_card (ν : YoungDiagram) : ν.rowLen ν.card = 0 :=
  SchurProduct.rowLen_eq_zero_of_card_le ν le_rfl

/-- The number of rows of the determinant does not matter. -/
theorem J_expo (ν : YoungDiagram) {N : ℕ} (h : ν.rowLen N = 0) : J R (expo N ν) = schur R ν := by
  rw [schur, ← J_expo_le ν h (le_max_left N ν.card),
    ← J_expo_le ν (rowLen_card ν) (le_max_right N ν.card)]

/-- In `N` variables `s_ν` is the Schur polynomial. -/
theorem ev_schur {A : Type*} [CommRing A] [Algebra R A] {N : ℕ} (x : Fin N → A) (ν : YoungDiagram)
    (h : ν.rowLen N = 0) : ev x (schur R ν) = bsum ν N x := by
  rw [← J_expo ν h, ev_J]
  exact SchurCauchy.jt_expo x ν h

/-! ## Sums of alternating functions -/

theorem sum_alternating {M : Type*} [AddCommGroup M] [Module R M] {N : ℕ} (f : (Fin N → ℕ) → M)
    (hp : ∀ p (σ : Equiv.Perm (Fin N)), f (p ∘ σ) = ((Equiv.Perm.sign σ : ℤ) : R) • f p)
    (ht : ∀ p a b, a ≠ b → p a = p b → f p = 0) (w : (Fin N → ℕ) → R) (d : ℕ) :
    ∑ p ∈ piAntidiag univ (d + ∑ j : Fin N, (j : ℕ)), w p • f p =
      ∑ ν : {ν : YoungDiagram // ν.cells.card = d}, if ν.1.rowLen N = 0 then
        (∑ σ : Equiv.Perm (Fin N), ((Equiv.Perm.sign σ : ℤ) : R) * w (expo N ν.1 ∘ σ)) •
          f (expo N ν.1) else 0 := by
  rw [← sum_filter]
  have h1 : ∀ ν : {ν : YoungDiagram // ν.cells.card = d},
      (∑ σ : Equiv.Perm (Fin N), ((Equiv.Perm.sign σ : ℤ) : R) * w (expo N ν.1 ∘ σ)) • f (expo N ν.1) =
        ∑ σ : Equiv.Perm (Fin N), w (expo N ν.1 ∘ σ) • f (expo N ν.1 ∘ σ) := fun ν => by
    rw [sum_smul]
    exact sum_congr rfl fun σ _ => by rw [hp, smul_smul, mul_comm]
  simp only [h1]
  rw [← sum_product', ← sum_filter_of_ne (p := Function.Injective)]
  · symm
    refine sum_bij (fun z _ => expo N z.1.1 ∘ z.2) ?_ ?_ ?_ (fun _ _ => rfl)
    · rintro ⟨ν, σ⟩ h
      have h2 := (mem_filter.1 (mem_product.1 h).1).2
      refine mem_filter.2 ⟨mem_piAntidiag.2 ⟨?_, fun _ _ => mem_univ _⟩,
        (expo_strictMono N ν.1).injective.comp σ.injective⟩
      exact (Equiv.sum_comp σ (expo N ν.1)).trans ((sum_expo N ν.1 h2).trans (by rw [ν.2]))
    · rintro ⟨ν, σ⟩ h ⟨ν', σ'⟩ h' e
      have h2 := (mem_filter.1 (mem_product.1 h).1).2
      have h2' := (mem_filter.1 (mem_product.1 h').1).2
      simp only at e h2 h2'
      have h3 : expo N ν.1 = expo N ν'.1 := by
        refine (StrictMono.range_inj (expo_strictMono N ν.1) (expo_strictMono N ν'.1)).1 ?_
        rw [← σ.surjective.range_comp (expo N ν.1), e, σ'.surjective.range_comp]
      have h4 := Subtype.ext (expo_injective N h2 h2' h3)
      subst h4
      have h5 : σ = σ' := Equiv.ext fun i => (expo_strictMono N ν.1).injective (congrFun e i)
      rw [h5]
    · intro p h
      obtain ⟨h2, h3⟩ := mem_filter.1 h
      have h4 : StrictMono (p ∘ Tuple.sort p) :=
        (Tuple.monotone_sort p).strictMono_of_injective (h3.comp (Tuple.sort p).injective)
      obtain ⟨ν, hν, e⟩ := SchurCauchy.exists_expo_eq _ h4
      have h5 : ν.cells.card = d := by
        have h6 := sum_expo N ν hν
        rw [e, show ∑ j, (p ∘ Tuple.sort p) j = ∑ j, p j from Equiv.sum_comp (Tuple.sort p) p,
          (mem_piAntidiag.1 h2).1] at h6
        omega
      refine ⟨(⟨ν, h5⟩, (Tuple.sort p)⁻¹), mem_product.2 ⟨mem_filter.2 ⟨mem_univ _, hν⟩, mem_univ _⟩, ?_⟩
      funext i
      simp [e]
  · intro p _ hne a b hab
    by_contra h
    exact hne (by rw [ht p a b h hab, smul_zero])

end QOU.SymmetricFunctions
