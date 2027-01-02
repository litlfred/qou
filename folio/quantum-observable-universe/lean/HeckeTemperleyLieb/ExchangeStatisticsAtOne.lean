import HeckeTemperleyLieb.HoefsmitRep
import HeckeTemperleyLieb.HeckeMultiplicationRule
import HeckeTemperleyLieb.MarkovTraceAtOne
import HeckeTemperleyLieb.HeckeRegularRep

/-!
# Exchange statistics of the Hecke algebra, and their value at `q = 1`

`R` is a commutative ring, `q` a unit of `R`, and `H_{n+1}(q)` the Hecke algebra on `n + 1` strands,
with generators `σ_1, …, σ_n` and `σ_i² = (q - q⁻¹) σ_i + 1`.

* `sq_eq_one_iff`: a double exchange `σ_i²` is `1` exactly when `q = q⁻¹`.
* `algHom_eq`: over a domain the only algebra maps `H_{n+1}(q) → R` are `σ_i ↦ q` and `σ_i ↦ -q⁻¹`.
* `rhoTriv_one`, `rhoSign_one`: at `q = 1` they are the trivial character and the sign character of
  `S_{n+1}`.
* `left`, `right`: the algebra maps that place a braid on the first `m + 1` or on the last `n + 1`
  of `m + n + 2` strands. Their images commute (`left_mul_right`), and at `q = 1` they become the
  inclusion of `S_{m+1} × S_{n+1}` in `S_{m+n+2}` (`toPerm_left_mul_right`).
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.ExchangeStatisticsAtOne

open Equiv QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset QOU.SchurWeyl.MarkovTraceAtOne

variable {R : Type*} [CommRing R]

/-! ## A double exchange -/

/-- `σ_i² = 1` exactly when `q = q⁻¹`. -/
theorem sq_eq_one_iff [Nontrivial R] {q qi : R} (hqi : q * qi = 1) {n : ℕ} (i : Fin n) :
    Hecke.σ R q qi n i * Hecke.σ R q qi n i = 1 ↔ q = qi := by
  rw [Hecke.σ_quadratic_qou R q qi n hqi, add_eq_right]
  refine ⟨fun h => ?_, fun h => by rw [h, sub_self, zero_smul]⟩
  have hσ : Hecke.σ R q qi n i = stdBasisAny q qi n (adjT i) := by
    have h1 := stdElt_mul_σ_of_lt (K := R) (q := q) (qi := qi) n 1 i (by simp)
    rwa [stdElt_one, one_mul, one_mul, ← stdBasisAny_apply] at h1
  have hs := congrArg (fun x => (stdBasisAny q qi n).repr x (adjT i)) h
  simpa [hσ, sub_eq_zero] using hs

/-! ## The one-dimensional representations -/

section Characters

variable [IsDomain R] {q qi : R}

/-- Neighbouring generators have the same value under an algebra map to a domain. -/
theorem algHom_σ_succ (hqi : q * qi = 1) {n : ℕ} (χ : Hecke R q qi n →ₐ[R] R) (i : Fin n)
    (hi : (i : ℕ) + 1 < n) :
    χ (Hecke.σ R q qi n ⟨(i : ℕ) + 1, hi⟩) = χ (Hecke.σ R q qi n i) := by
  have hne : ∀ j, χ (Hecke.σ R q qi n j) ≠ 0 := fun j h0 => by
    have h := congrArg χ (Hecke.σ_quadratic_qou R q qi n hqi j)
    simp [h0] at h
  have h := congrArg χ (Hecke.σ_braid R q qi n i hi)
  simp only [map_mul] at h
  refine mul_left_cancel₀ (mul_ne_zero (hne i) (hne ⟨(i : ℕ) + 1, hi⟩)) ?_
  linear_combination -h

/-- **An algebra map from the Hecke algebra to a domain is `σ_i ↦ q` or `σ_i ↦ -q⁻¹`.** -/
theorem algHom_eq (hqi : q * qi = 1) (n : ℕ) (χ : Hecke R q qi n →ₐ[R] R) :
    χ = rhoTriv R q qi n ∨ χ = rhoSign R q qi n := by
  rcases n with _ | n
  · exact Or.inl (Hecke.hom_ext R q qi 0 fun i => i.elim0)
  have hall : ∀ (k : ℕ) (hk : k < n + 1),
      χ (Hecke.σ R q qi (n + 1) ⟨k, hk⟩) = χ (Hecke.σ R q qi (n + 1) 0) := by
    intro k
    induction k with
    | zero => exact fun _ => rfl
    | succ k ih =>
      exact fun hk => (algHom_σ_succ hqi χ ⟨k, by omega⟩ hk).trans (ih _)
  have h := congrArg χ (Hecke.σ_quadratic_factored R q qi (n + 1) 0)
  simp only [map_mul, map_sub, map_add, map_smul, map_one, map_zero, smul_eq_mul, mul_one] at h
  rcases mul_eq_zero.mp h with h0 | h0
  · refine Or.inl (Hecke.hom_ext R q qi (n + 1) fun i => ?_)
    rw [rhoTriv_σ, hall i i.2]
    exact sub_eq_zero.mp h0
  · refine Or.inr (Hecke.hom_ext R q qi (n + 1) fun i => ?_)
    rw [rhoSign_σ, hall i i.2]
    exact eq_neg_of_add_eq_zero_left h0

end Characters

/-! ## Their values at `q = 1` -/

variable (R) in
/-- The trivial character of the group algebra of `S_{n+1}`, `w ↦ 1`. -/
noncomputable def bose (n : ℕ) : MonoidAlgebra R (Perm (Fin (n + 1))) →ₐ[R] R :=
  MonoidAlgebra.lift R R _ 1

variable (R) in
/-- The sign character of the group algebra of `S_{n+1}`, `w ↦ sign w`. -/
noncomputable def fermi (n : ℕ) : MonoidAlgebra R (Perm (Fin (n + 1))) →ₐ[R] R :=
  MonoidAlgebra.lift R R _
    (((Int.castRingHom R : ℤ →* R).comp (Units.coeHom ℤ)).comp Perm.sign)

theorem bose_of (n : ℕ) (w : Perm (Fin (n + 1))) : bose R n (MonoidAlgebra.of R _ w) = 1 := by
  simp [bose]

theorem fermi_of (n : ℕ) (w : Perm (Fin (n + 1))) :
    fermi R n (MonoidAlgebra.of R _ w) = ((Perm.sign w : ℤ) : R) := by
  simp [fermi]

/-- At `q = 1` the character `σ_i ↦ q` is the trivial character of `S_{n+1}`. -/
theorem rhoTriv_one (n : ℕ) : rhoTriv R 1 1 n = (bose R n).comp (toPerm n) :=
  Hecke.hom_ext R 1 1 n fun i => by
    rw [rhoTriv_σ, AlgHom.comp_apply, toPerm_σ, bose_of]

/-- At `q = 1` the character `σ_i ↦ -q⁻¹` is the sign character of `S_{n+1}`. -/
theorem rhoSign_one (n : ℕ) : rhoSign R 1 1 n = (fermi R n).comp (toPerm n) :=
  Hecke.hom_ext R 1 1 n fun i => by
    rw [rhoSign_σ, AlgHom.comp_apply, toPerm_σ, fermi_of, genPerm,
      Perm.sign_swap (Fin.castSucc_lt_succ (i := i)).ne]
    simp

/-! ## Two groups of strands side by side -/

section Juxtaposition

variable (q qi : R) (m n : ℕ)

/-- A braid on `m + 1` strands, placed on the first `m + 1` of `(m + 1) + (n + 1)` strands. -/
noncomputable def left : Hecke R q qi m →ₐ[R] Hecke R q qi (m + 1 + n) :=
  Hecke.lift R q qi m (fun i => Hecke.σ R q qi (m + 1 + n) ⟨i, by omega⟩)
    (fun _ => Hecke.σ_quadratic R q qi _ _)
    (fun i hi => Hecke.σ_braid R q qi _ ⟨i, by omega⟩ (by simp only; omega))
    (fun _ _ h => Hecke.σ_commute R q qi _ _ _ h)

/-- A braid on `n + 1` strands, placed on the last `n + 1` of `(m + 1) + (n + 1)` strands. -/
noncomputable def right : Hecke R q qi n →ₐ[R] Hecke R q qi (m + 1 + n) :=
  Hecke.lift R q qi n (fun i => Hecke.σ R q qi (m + 1 + n) ⟨m + 1 + i, by omega⟩)
    (fun _ => Hecke.σ_quadratic R q qi _ _)
    (fun i hi => Hecke.σ_braid R q qi _ ⟨m + 1 + i, by omega⟩ (by simp only; omega))
    (fun _ _ h => Hecke.σ_commute R q qi _ _ _ (by simp only; omega))

theorem left_σ (i : Fin m) :
    left q qi m n (Hecke.σ R q qi m i) = Hecke.σ R q qi (m + 1 + n) ⟨i, by omega⟩ :=
  Hecke.lift_σ R q qi m _ _ _ _ i

theorem right_σ (i : Fin n) :
    right q qi m n (Hecke.σ R q qi n i) = Hecke.σ R q qi (m + 1 + n) ⟨m + 1 + i, by omega⟩ :=
  Hecke.lift_σ R q qi n _ _ _ _ i

/-- An element that commutes with every generator commutes with the whole Hecke algebra image. -/
theorem commute_of_σ {A : Type*} [Ring A] [Algebra R A] {k : ℕ} (f : Hecke R q qi k →ₐ[R] A)
    (a : A) (h : ∀ i, a * f (Hecke.σ R q qi k i) = f (Hecke.σ R q qi k i) * a)
    (x : Hecke R q qi k) : a * f x = f x * a := by
  let S := Subalgebra.centralizer R {a}
  have hS : ∀ i, f (Hecke.σ R q qi k i) ∈ S := fun i =>
    (Subalgebra.mem_centralizer_iff R).mpr fun g hg => by rw [Set.mem_singleton_iff.mp hg]; exact h i
  let g : Hecke R q qi k →ₐ[R] S := Hecke.lift R q qi k (fun i => ⟨_, hS i⟩)
    (fun i => Subtype.ext (by
      simpa only [map_mul, map_add, map_smul, map_one, Subalgebra.coe_mul, Subalgebra.coe_add,
        Subalgebra.coe_smul, Subalgebra.coe_one] using
        congrArg f (Hecke.σ_quadratic R q qi k i)))
    (fun i hi => Subtype.ext (by
      simpa only [map_mul, Subalgebra.coe_mul] using congrArg f (Hecke.σ_braid R q qi k i hi)))
    (fun i j hij => Subtype.ext (by
      simpa only [map_mul, Subalgebra.coe_mul] using congrArg f (Hecke.σ_commute R q qi k i j hij)))
  have hg : S.val.comp g = f := Hecke.hom_ext R q qi k fun i => by
    rw [AlgHom.comp_apply, Hecke.lift_σ]; rfl
  have hx : f x ∈ S := by rw [← hg]; exact (g x).2
  exact (Subalgebra.mem_centralizer_iff R).mp hx a rfl

/-- Braids on disjoint groups of strands commute. -/
theorem left_mul_right (x : Hecke R q qi m) (y : Hecke R q qi n) :
    left q qi m n x * right q qi m n y = right q qi m n y * left q qi m n x := by
  refine commute_of_σ q qi (right q qi m n) _ (fun j => ?_) y
  refine (commute_of_σ q qi (left q qi m n) _ (fun i => ?_) x).symm
  rw [left_σ, right_σ]
  exact Hecke.σ_commute R q qi _ _ _ (by simp only; omega)

/-- `S_{m+1}` acting on the first `m + 1` of `(m + 1) + (n + 1)` letters. -/
def permLeft : Perm (Fin (m + 1)) →* Perm (Fin (m + 1 + n + 1)) :=
  ((finSumFinEquiv (m := m + 1) (n := n + 1)).permCongrHom.toMonoidHom.comp
    (Perm.sumCongrHom _ _)).comp (MonoidHom.inl _ _)

/-- `S_{n+1}` acting on the last `n + 1` of `(m + 1) + (n + 1)` letters. -/
def permRight : Perm (Fin (n + 1)) →* Perm (Fin (m + 1 + n + 1)) :=
  ((finSumFinEquiv (m := m + 1) (n := n + 1)).permCongrHom.toMonoidHom.comp
    (Perm.sumCongrHom _ _)).comp (MonoidHom.inr _ _)

theorem permLeft_genPerm (i : Fin m) :
    permLeft m n (genPerm i) = genPerm (⟨i, by omega⟩ : Fin (m + 1 + n)) := by
  change (finSumFinEquiv (m := m + 1) (n := n + 1)).permCongr (sumCongr (swap _ _) 1) = _
  rw [show sumCongr (swap i.castSucc i.succ) (1 : Perm (Fin (n + 1))) = _ from
    Perm.sumCongr_swap_refl _ _, permCongr_swap']
  rfl

theorem permRight_genPerm (i : Fin n) :
    permRight m n (genPerm i) = genPerm (⟨m + 1 + i, by omega⟩ : Fin (m + 1 + n)) := by
  change (finSumFinEquiv (m := m + 1) (n := n + 1)).permCongr (sumCongr 1 (swap _ _)) = _
  rw [show sumCongr (1 : Perm (Fin (m + 1))) (swap i.castSucc i.succ) = _ from
    Perm.sumCongr_refl_swap _ _, permCongr_swap']
  rfl

/-- **At `q = 1`, placing braids side by side is placing permutations side by side.** -/
theorem toPerm_left_mul_right (x : Hecke R 1 1 m) (y : Hecke R 1 1 n) :
    toPerm (m + 1 + n) (left 1 1 m n x * right 1 1 m n y) =
      MonoidAlgebra.mapDomainAlgHom R R (permLeft m n) (toPerm m x) *
        MonoidAlgebra.mapDomainAlgHom R R (permRight m n) (toPerm n y) := by
  have hl : (toPerm (K := R) (m + 1 + n)).comp (left 1 1 m n) =
      (MonoidAlgebra.mapDomainAlgHom R R (permLeft m n)).comp (toPerm m) :=
    Hecke.hom_ext R 1 1 m fun i => by
      rw [AlgHom.comp_apply, AlgHom.comp_apply, left_σ, toPerm_σ, toPerm_σ,
        ← permLeft_genPerm]
      simp [MonoidAlgebra.of_apply]
  have hr : (toPerm (K := R) (m + 1 + n)).comp (right 1 1 m n) =
      (MonoidAlgebra.mapDomainAlgHom R R (permRight m n)).comp (toPerm n) :=
    Hecke.hom_ext R 1 1 n fun i => by
      rw [AlgHom.comp_apply, AlgHom.comp_apply, right_σ, toPerm_σ, toPerm_σ,
        ← permRight_genPerm]
      simp [MonoidAlgebra.of_apply]
  rw [map_mul]
  exact congrArg₂ (· * ·) (AlgHom.congr_fun hl x) (AlgHom.congr_fun hr y)

end Juxtaposition

/-! ## The statement of the paper -/

/-- **Exchange statistics of the Hecke algebra.** `R` is a domain and `q` a unit of `R`.

1. A double exchange `σ_i²` is `1` exactly when `q = q⁻¹`.
2. The algebra maps `H_{n+1}(q) → R` are `σ_i ↦ q` and `σ_i ↦ -q⁻¹`.
3. At `q = 1` these are the trivial and the sign character of `S_{n+1}`.
4. Braids on disjoint groups of strands commute, and at `q = 1` placing them side by side is placing
   permutations side by side. -/
-- Ref: [leitner2026] prop:exchange-statistics-at-one
theorem exchange_statistics (R : Type*) [CommRing R] [IsDomain R] (q : Rˣ) (m n : ℕ) :
    (∀ i : Fin n, Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) n i * Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) n i = 1
      ↔ (q : R) = ((q⁻¹ : Rˣ) : R)) ∧
    (∀ χ : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n →ₐ[R] R,
      (∀ i, χ (Hecke.σ R _ _ n i) = q) ∨ ∀ i, χ (Hecke.σ R _ _ n i) = -((q⁻¹ : Rˣ) : R)) ∧
    ((∃ χ : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n →ₐ[R] R, ∀ i, χ (Hecke.σ R _ _ n i) = q) ∧
      ∃ χ : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n →ₐ[R] R,
        ∀ i, χ (Hecke.σ R _ _ n i) = -((q⁻¹ : Rˣ) : R)) ∧
    (rhoTriv R 1 1 n = (bose R n).comp (toPerm n) ∧
      rhoSign R 1 1 n = (fermi R n).comp (toPerm n)) ∧
    (∀ x y, left (q : R) ((q⁻¹ : Rˣ) : R) m n x * right _ _ m n y
      = right _ _ m n y * left _ _ m n x) ∧
    ∀ (x : Hecke R 1 1 m) (y : Hecke R 1 1 n),
      toPerm (m + 1 + n) (left 1 1 m n x * right 1 1 m n y) =
        MonoidAlgebra.mapDomainAlgHom R R (permLeft m n) (toPerm m x) *
          MonoidAlgebra.mapDomainAlgHom R R (permRight m n) (toPerm n y) := by
  refine ⟨sq_eq_one_iff q.mul_inv, fun χ => ?_, ⟨⟨_, rhoTriv_σ R _ _ n⟩, ⟨_, rhoSign_σ R _ _ n⟩⟩,
    ⟨rhoTriv_one n, rhoSign_one n⟩, left_mul_right _ _ m n, toPerm_left_mul_right m n⟩
  rcases algHom_eq q.mul_inv n χ with rfl | rfl
  · exact Or.inl (rhoTriv_σ R _ _ n)
  · exact Or.inr (rhoSign_σ R _ _ n)

end QOU.SchurWeyl.ExchangeStatisticsAtOne
