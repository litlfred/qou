import BraidKnotOctonion.SymmetricFunctions.Product
import Mathlib.LinearAlgebra.Basis.Basic

/-!
# The basis of the Schur functions and the adjoint of the multiplication by `q_k(t)`

* `schurBasis`: the Schur functions are a basis of the ring of symmetric functions, over every commutative ring.
* `hall`: the bilinear form for which they are orthonormal.
* `qStar t k`: the coefficient of `z^k` in the homomorphism `h_n ↦ h_n + (1 − t) ∑_{s ≥ 1} h_{n−s} z^s`.
* `hall_Q_mul`, `eq_qStar`: `qStar t k` is the one adjoint of the multiplication by `q_k(t)`.
* `qStar_schur`: its value on a Schur function.

-- Ref: [jing-liu-2021] N. Jing, N. Liu, *On irreducible characters of the Iwahori–Hecke algebra in type A*,
-- arXiv:2104.06067v1.
-/

set_option autoImplicit false

namespace QOU.SymmetricFunctions

open Finset QOU.Mathlib QOU.Mathlib.JacobiTrudi QOU.Mathlib.AlternantDiagram QOU.Mathlib.AlternantWalk
open QOU.Mathlib.Bialternant QOU.Mathlib.RSSYTSchur QOU.SchurWeyl.HeckeFrobenius
open QOU.SchurWeyl.BrokenRimHook

variable {R : Type*} [CommRing R]

/-! ## The Schur functions are a basis -/

theorem Q_zero_left (k : ℕ) : Q (0 : R) k = H R k := by
  have h : PowerSeries.rescale (MvPolynomial.C (0 : R)) (dSer R) = 1 := by
    refine PowerSeries.ext fun n => ?_
    rw [PowerSeries.coeff_rescale, map_zero, PowerSeries.coeff_one]
    split_ifs with h
    · rw [h, pow_zero, one_mul]; exact D_zero R
    · rw [zero_pow h, zero_mul]
  rw [Q, h, mul_one, hSer, PowerSeries.coeff_mk]

theorem schur_bot : schur R ⊥ = 1 := by
  have h0 : (⊥ : YoungDiagram).rowLen 0 = 0 := by
    have := rowLen_card ⊥
    have hc : (⊥ : YoungDiagram).card = 0 := by simp [YoungDiagram.card]
    rwa [hc] at this
  rw [← J_expo ⊥ h0, J, vol]
  simp

theorem span_schur : Submodule.span R (Set.range (schur R)) = ⊤ := by
  set W := Submodule.span R (Set.range (schur R))
  have hH : ∀ k, ∀ u ∈ W, H R k * u ∈ W := fun k u hu => by
    induction hu using Submodule.span_induction with
    | mem u h =>
      obtain ⟨mu, rfl⟩ := h
      rw [← Q_zero_left, Q_mul_schur]
      exact Submodule.sum_mem _ fun lam _ =>
        Submodule.smul_mem _ _ (Submodule.subset_span ⟨lam.1, rfl⟩)
    | zero => rw [mul_zero]; exact W.zero_mem
    | add u v _ _ hu hv => rw [mul_add]; exact W.add_mem hu hv
    | smul c u _ hu => rw [mul_smul_comm]; exact W.smul_mem c hu
  refine Submodule.eq_top_iff'.2 fun f => ?_
  induction f using MvPolynomial.induction_on with
  | C c =>
    rw [MvPolynomial.C_eq_smul_one, ← schur_bot]
    exact W.smul_mem c (Submodule.subset_span ⟨⊥, rfl⟩)
  | add p q hp hq => exact W.add_mem hp hq
  | mul_X p i hp => rw [mul_comm]; exact hH (i + 1) p hp

theorem linearIndependent_schur : LinearIndependent R (schur R) := by
  refine linearIndependent_iff'.2 fun s g h ρ hρ => ?_
  let N := s.sup YoungDiagram.card
  have hN : ∀ ν ∈ s, ν.rowLen N = 0 := fun ν hν =>
    rowLen_eq_zero_of_le (rowLen_card ν) (le_sup (f := YoungDiagram.card) hν)
  have h1 := congrArg (ev (MvPolynomial.X : Fin N → MvPolynomial (Fin N) R)) h
  rw [map_sum, map_zero] at h1
  have h2 : ∑ ν ∈ s, MvPolynomial.C (g ν) *
      altOf (MvPolynomial.X : Fin N → MvPolynomial (Fin N) R) ν = 0 := by
    have h3 := congrArg (fun p => alt (MvPolynomial.X : Fin N → MvPolynomial (Fin N) R) (stair N) * p) h1
    simp only [mul_zero, mul_sum] at h3
    rw [← h3]
    refine sum_congr rfl fun ν hν => ?_
    rw [map_smul, ev_schur _ ν (hN ν hν), SchurCauchy.altOf_eq_bsum, MvPolynomial.smul_eq_C_mul]
    ring
  have h4 := congrArg (fun t => t.coeff (Finsupp.equivFunOnFinite.symm (expo N ρ))) h2
  rw [MvPolynomial.coeff_sum, MvPolynomial.coeff_zero] at h4
  simp only [MvPolynomial.coeff_C_mul, coeff_altOf N _ ρ (hN ρ hρ), mul_ite, mul_one, mul_zero] at h4
  simpa [hρ] using h4

variable (R) in
/-- The basis of the Schur functions. -/
noncomputable def schurBasis : Module.Basis YoungDiagram R (Sym R) :=
  Module.Basis.mk linearIndependent_schur span_schur.ge

theorem schurBasis_apply (ν : YoungDiagram) : schurBasis R ν = schur R ν := by
  rw [schurBasis, Module.Basis.mk_apply]

variable (R) in
/-- The bilinear form for which the Schur functions are orthonormal. -/
noncomputable def hall : Sym R →ₗ[R] Sym R →ₗ[R] R := (schurBasis R).constr R (schurBasis R).coord

theorem hall_schur (mu lam : YoungDiagram) :
    hall R (schur R mu) (schur R lam) = if mu = lam then 1 else 0 := by
  rw [← schurBasis_apply, ← schurBasis_apply, hall, Module.Basis.constr_basis, Module.Basis.coord_apply,
    Module.Basis.repr_self, Finsupp.single_apply]
  exact if_congr eq_comm rfl rfl

theorem hall_right_injective {u v : Sym R} (h : ∀ mu, hall R (schur R mu) u = hall R (schur R mu) v) :
    u = v := by
  refine (schurBasis R).ext_elem fun mu => ?_
  have h1 := h mu
  rwa [← schurBasis_apply, hall, Module.Basis.constr_basis, Module.Basis.coord_apply,
    Module.Basis.coord_apply] at h1

/-! ## The adjoint of the multiplication by `q_k(t)` -/

variable (t : R)

/-- The homomorphism `h_n ↦ h_n + (1 − t) ∑_{s ≥ 1} h_{n−s} z^s`. -/
noncomputable def QStar : Sym R →ₐ[R] Polynomial (Sym R) :=
  MvPolynomial.aeval fun i => ∑ s ∈ range (i + 1 + 1),
    Polynomial.C (freeW 1 t 0 s • Hz R (((i + 1 : ℕ) : ℤ) - s)) * Polynomial.X ^ s

/-- The operator `q_k^*`, the coefficient of `z^k`. -/
noncomputable def qStar (k : ℕ) : Sym R →ₗ[R] Sym R :=
  ((Polynomial.lcoeff (Sym R) k).restrictScalars R).comp (QStar t).toLinearMap

theorem qStar_apply (k : ℕ) (f : Sym R) : qStar t k f = (QStar t f).coeff k := rfl

theorem QStar_Hz (n : ℤ) (B : ℕ) (hB : n ≤ B) : QStar t (Hz R n) = ∑ s ∈ range (B + 1),
    Polynomial.C (freeW 1 t 0 s • Hz R (n - s)) * Polynomial.X ^ s := by
  have hneg : ∀ m : ℤ, m < 0 → Hz R m = 0 := fun m hm => if_neg (by omega)
  rcases lt_or_ge n 0 with h | h
  · rw [hneg n h, map_zero]
    exact (sum_eq_zero fun s _ => by rw [hneg _ (by omega), smul_zero, map_zero, zero_mul]).symm
  · obtain ⟨m, rfl⟩ := Int.eq_ofNat_of_zero_le h
    have h1 : QStar t (Hz R m) = ∑ s ∈ range (m + 1),
        Polynomial.C (freeW 1 t 0 s • Hz R ((m : ℤ) - s)) * Polynomial.X ^ s := by
      cases m with
      | zero => simp [Hz, H, freeW]
      | succ m =>
        rw [Hz, if_pos h, Int.toNat_natCast, H, QStar, MvPolynomial.aeval_X]
    rw [h1]
    refine sum_subset (range_subset_range.2 (by omega)) fun s _ hs => ?_
    rw [hneg _ (by have := mt mem_range.2 hs; omega), smul_zero, map_zero, zero_mul]

/-- One term of the expansion. -/
theorem qStar_J_term {N : ℕ} (α κ : Fin N → ℕ) (h : ¬ κ ≤ α) :
    vol (fun a j : Fin N => Hz R ((α a : ℤ) - (j : ℕ) - κ a)) = 0 := by
  obtain ⟨a, ha⟩ := not_forall.1 h
  refine vol_of_row_zero _ a fun j => if_neg ?_
  have h1 : ¬ κ a ≤ α a := ha
  omega

theorem prod_smul_smul {ι : Type*} (s : Finset ι) (c : ι → R) (g : ι → Sym R) :
    ∏ x ∈ s, c x • g x = (∏ x ∈ s, c x) • ∏ x ∈ s, g x := by
  simp only [MvPolynomial.smul_eq_C_mul, prod_mul_distrib, map_prod]

theorem qStar_J {N : ℕ} (α : Fin N → ℕ) (k : ℕ) :
    qStar t k (J R α) = ∑ κ ∈ (Fintype.piFinset fun _ : Fin N => range (∑ a, α a + 1)).filter
      (fun κ => ∑ a, κ a = k), (∏ a, freeW 1 t 0 (κ a)) •
        vol (fun a j : Fin N => Hz R ((α a : ℤ) - (j : ℕ) - κ a)) := by
  set B := ∑ a, α a
  have hB : ∀ a, α a ≤ B := fun a => single_le_sum (f := α) (fun _ _ => Nat.zero_le _) (mem_univ a)
  have h1 : QStar t (J R α) = ∑ κ ∈ Fintype.piFinset fun _ : Fin N => range (B + 1),
      Polynomial.C ((∏ a, freeW 1 t 0 (κ a)) •
        vol (fun a j : Fin N => Hz R ((α a : ℤ) - (j : ℕ) - κ a))) * Polynomial.X ^ ∑ a, κ a := by
    refine (map_vol (QStar t).toRingHom _).trans ?_
    have h2 : (fun a j : Fin N => (QStar t).toRingHom (Hz R ((α a : ℤ) - (j : ℕ)))) = fun a (j : Fin N) =>
        ∑ s ∈ range (B + 1), Polynomial.C (freeW 1 t 0 s • Hz R ((α a : ℤ) - (j : ℕ) - s)) *
          Polynomial.X ^ s := by
      funext a j
      exact QStar_Hz t _ B (by have := hB a; omega)
    rw [h2, vol]
    simp only [prod_univ_sum, mul_sum]
    rw [sum_comm]
    refine sum_congr rfl fun κ _ => ?_
    rw [vol, smul_sum, map_sum, sum_mul]
    refine sum_congr rfl fun σ _ => ?_
    rw [prod_mul_distrib, prod_pow_eq_pow_sum, ← map_prod, prod_smul_smul, ← mul_assoc]
    congr 1
    rw [← map_intCast (Polynomial.C : Sym R →+* Polynomial (Sym R)), ← map_mul, mul_smul_comm]
  rw [qStar_apply, h1, Polynomial.finset_sum_coeff, sum_filter]
  refine sum_congr rfl fun κ _ => ?_
  rw [Polynomial.coeff_C_mul_X_pow]
  exact if_congr eq_comm rfl rfl

theorem term_eq {N : ℕ} (α κ : Fin N → ℕ) (h : κ ≤ α) :
    (∏ a, freeW 1 t ((α - κ) a) (α a)) • J R (α - κ) = (∏ a, freeW 1 t 0 (κ a)) •
      vol (fun a j : Fin N => Hz R ((α a : ℤ) - (j : ℕ) - κ a)) := by
  congr 1
  · refine prod_congr rfl fun a _ => ?_
    have h1 : κ a ≤ α a := h a
    change freeW 1 t (α a - κ a) (α a) = _
    unfold freeW
    split_ifs <;> first | rfl | omega | (congr 2; omega)
  · unfold J
    congr 1; funext a j
    have h1 : κ a ≤ α a := h a
    change Hz R (((α a - κ a : ℕ) : ℤ) - (j : ℕ)) = _
    congr 1; omega

/-- The expansion in the coordinates `p = α − κ`. -/
theorem qStar_J_eq {N : ℕ} (α : Fin N → ℕ) (k m : ℕ) (hm : m + k = ∑ a, α a) :
    qStar t k (J R α) = ∑ p ∈ piAntidiag univ m, (∏ a, freeW 1 t (p a) (α a)) • J R p := by
  rw [qStar_J]
  symm
  refine sum_bij_ne_zero (fun p _ _ => α - p) ?_ ?_ ?_ ?_
  · intro p hp hp0
    have hle : p ≤ α := fun j => by
      by_contra hc
      exact hp0 (by rw [prod_eq_zero (mem_univ j) (by rw [freeW, if_pos (not_le.1 hc)]), zero_smul])
    have h1 : ∑ j, p j + ∑ j, (α - p) j = ∑ j, α j := by
      rw [← sum_add_distrib]; exact sum_congr rfl fun j _ => Nat.add_sub_cancel' (hle j)
    rw [(mem_piAntidiag.1 hp).1] at h1
    have h2 : ∑ j, (α - p) j = k := by omega
    refine mem_filter.2 ⟨Fintype.mem_piFinset.2 fun j => mem_range.2 ?_, h2⟩
    have h3 : (α - p) j ≤ ∑ j, (α - p) j :=
      single_le_sum (f := α - p) (fun _ _ => Nat.zero_le _) (mem_univ j)
    change (α - p) j < _
    omega
  · intro p _ hp0 p' _ hp0' h
    have hle : ∀ p : Fin N → ℕ, (∏ a, freeW 1 t (p a) (α a)) • J R p ≠ 0 → p ≤ α := fun p hp0 j => by
      by_contra hc
      exact hp0 (by rw [prod_eq_zero (mem_univ j) (by rw [freeW, if_pos (not_le.1 hc)]), zero_smul])
    funext j
    have h1 : α j - p j = α j - p' j := congrFun h j
    have h2 : p j ≤ α j := hle p hp0 j
    have h3 : p' j ≤ α j := hle p' hp0' j
    omega
  · intro κ hκ hκ0
    have hle : κ ≤ α := by
      by_contra hc
      exact hκ0 (by rw [qStar_J_term α κ hc, smul_zero])
    have hak : α - (α - κ) = κ := funext fun j => Nat.sub_sub_self (hle j)
    have h1 : ∑ j, κ j + ∑ j, (α - κ) j = ∑ j, α j := by
      rw [← sum_add_distrib]; exact sum_congr rfl fun j _ => Nat.add_sub_cancel' (hle j)
    rw [(mem_filter.1 hκ).2] at h1
    refine ⟨α - κ, mem_piAntidiag.2 ⟨show ∑ j, (α - κ) j = m by omega, fun _ _ => mem_univ _⟩, ?_, hak⟩
    rw [term_eq t α κ hle]; exact hκ0
  · intro p _ hp0
    have hle : p ≤ α := fun j => by
      by_contra hc
      exact hp0 (by rw [prod_eq_zero (mem_univ j) (by rw [freeW, if_pos (not_le.1 hc)]), zero_smul])
    have h1 := term_eq t α (α - p) (fun j => Nat.sub_le _ _)
    rwa [show α - (α - p) = p from funext fun j => Nat.sub_sub_self (hle j)] at h1

theorem qStar_J_of_lt {N : ℕ} (α : Fin N → ℕ) (k : ℕ) (h : ∑ a, α a < k) : qStar t k (J R α) = 0 := by
  rw [qStar_J]
  refine sum_eq_zero fun κ hκ => ?_
  rw [qStar_J_term α κ, smul_zero]
  intro hle
  have h1 := sum_le_sum fun j (_ : j ∈ univ) => hle j
  rw [(mem_filter.1 hκ).2] at h1
  omega

theorem sum_schur_alternating (N d : ℕ) (w : (Fin N → ℕ) → R) :
    ∑ p ∈ piAntidiag univ (d + ∑ j : Fin N, (j : ℕ)), w p • J R p =
      ∑ ν : {ν : YoungDiagram // ν.cells.card = d}, if ν.1.rowLen N = 0 then
        (∑ σ : Equiv.Perm (Fin N), ((Equiv.Perm.sign σ : ℤ) : R) * w (expo N ν.1 ∘ σ)) •
          schur R ν.1 else 0 := by
  rw [sum_alternating (J R) J_perm (fun p a b hab h => J_of_tie p hab h) w d]
  exact sum_congr rfl fun ν _ => by split_ifs with h <;> [rw [J_expo ν.1 h]; rfl]

/-- The operator on Schur functions; `N` is any bound for the number of the rows of `λ`. -/
theorem qStar_schur (k m N : ℕ) (lam : YoungDiagram) (hl : lam.rowLen N = 0) (hm : m + k = lam.cells.card) :
    qStar t k (schur R lam) = ∑ mu : {mu : YoungDiagram // mu.cells.card = m},
      if mu.1.rowLen N = 0 then cf t N lam mu.1 • schur R mu.1 else 0 := by
  rw [← J_expo lam hl, qStar_J_eq t _ k (m + ∑ j : Fin N, (j : ℕ)) (by rw [sum_expo N lam hl]; omega),
    sum_schur_alternating]
  rfl

theorem qStar_schur_of_lt (k : ℕ) (lam : YoungDiagram) (h : lam.cells.card < k) :
    qStar t k (schur R lam) = 0 := by
  have hl := rowLen_card lam
  rcases lt_or_ge (∑ a, expo lam.card lam a) k with h1 | h1
  · rw [← J_expo lam hl, qStar_J_of_lt t _ k h1]
  · rw [← J_expo lam hl, qStar_J_eq t _ k _ (Nat.sub_add_cancel h1)]
    refine sum_eq_zero fun p hp => ?_
    rw [show J R p = 0 from ?_, smul_zero]
    by_contra h2
    have h3 : Function.Injective p := fun a b hab => by
      by_contra h4; exact h2 (J_of_tie p h4 hab)
    have h4 : StrictMono (p ∘ Tuple.sort p) :=
      (Tuple.monotone_sort p).strictMono_of_injective (h3.comp (Tuple.sort p).injective)
    obtain ⟨ν, hν, e⟩ := SchurCauchy.exists_expo_eq _ h4
    have h6 := sum_expo _ ν hν
    rw [e, show ∑ j, (p ∘ Tuple.sort p) j = ∑ j, p j from Equiv.sum_comp (Tuple.sort p) p,
      (mem_piAntidiag.1 hp).1] at h6
    have h7 := sum_expo _ lam hl
    omega

/-- **`q_k^*` is the adjoint of the multiplication by `q_k(t)`.** -/
theorem hall_Q_mul (k : ℕ) (u v : Sym R) : hall R (Q t k * u) v = hall R u (qStar t k v) := by
  have h : (hall R).comp (LinearMap.mulLeft R (Q t k)) = (hall R).compl₂ (qStar t k) := by
    refine (schurBasis R).ext fun mu => (schurBasis R).ext fun lam => ?_
    rw [LinearMap.comp_apply, LinearMap.compl₂_apply, LinearMap.mulLeft_apply, schurBasis_apply,
      schurBasis_apply, Q_mul_schur, map_sum, LinearMap.sum_apply]
    simp only [map_smul, LinearMap.smul_apply, hall_schur, smul_eq_mul, mul_ite, mul_one, mul_zero]
    rcases lt_trichotomy lam.cells.card (mu.cells.card + k) with h | h | h
    · rw [sum_eq_zero fun x _ => if_neg fun e => by have := x.2; rw [e] at this; omega]
      rcases lt_or_ge lam.cells.card k with h1 | h1
      · rw [qStar_schur_of_lt t k lam h1, map_zero]
      · rw [qStar_schur t k (lam.cells.card - k) _ lam (rowLen_card lam) (by omega), map_sum]
        refine (sum_eq_zero fun x _ => ?_).symm
        split_ifs
        · rw [map_smul, hall_schur, if_neg (fun e => by have := x.2; rw [← e] at this; omega), smul_zero]
        · exact map_zero _
    · rw [sum_eq_single ⟨lam, h⟩ (fun x _ hx => if_neg fun e => hx (Subtype.ext e)) (by simp), if_pos rfl,
        qStar_schur t k mu.cells.card _ lam (rowLen_card lam) (by omega), map_sum,
        sum_eq_single ⟨mu, rfl⟩ (fun x _ hx => ?_) (by simp)]
      · have h2 : mu.rowLen lam.card = 0 := rowLen_eq_zero_of_le (rowLen_card mu)
          (show mu.cells.card ≤ lam.cells.card by omega)
        rw [if_pos h2, map_smul, hall_schur, if_pos rfl, smul_eq_mul, mul_one]
        exact congrArg (fun n => cf t n lam mu) h.symm
      · split_ifs
        · rw [map_smul, hall_schur, if_neg fun e => hx (Subtype.ext e.symm), smul_zero]
        · exact map_zero _
    · rw [sum_eq_zero fun x _ => if_neg fun e => by have := x.2; rw [e] at this; omega,
        qStar_schur t k (lam.cells.card - k) _ lam (rowLen_card lam) (by omega), map_sum]
      refine (sum_eq_zero fun x _ => ?_).symm
      split_ifs
      · rw [map_smul, hall_schur, if_neg (fun e => by have := x.2; rw [← e] at this; omega), smul_zero]
      · exact map_zero _
  exact LinearMap.congr_fun (LinearMap.congr_fun h u) v

/-- The adjoint is unique. -/
theorem eq_qStar (k : ℕ) (A : Sym R →ₗ[R] Sym R) (h : ∀ u v, hall R (Q t k * u) v = hall R u (A v)) :
    A = qStar t k :=
  LinearMap.ext fun v => hall_right_injective fun mu => by rw [← h, hall_Q_mul]

end QOU.SymmetricFunctions
