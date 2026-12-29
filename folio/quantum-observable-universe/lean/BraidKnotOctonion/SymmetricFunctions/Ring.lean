import BraidKnotOctonion.HeckeSchurInRam
import BraidKnotOctonion.SchurProduct
import BraidKnotOctonion.BrokenRimHook
import Mathlib.Algebra.MvPolynomial.Equiv
import Mathlib.Algebra.MvPolynomial.Variables
import Mathlib.Algebra.Polynomial.Inductions
import Mathlib.RingTheory.PowerSeries.Inverse

/-!
# The ring of symmetric functions

`Sym R` is the ring of the polynomials in `h₁, h₂, …` over a commutative ring `R`. `ev x` is the value at finitely
many elements `x` of an algebra. `ext_ev`: a symmetric function is determined by its values at the variables of the
polynomial rings, because the elementary symmetric polynomials have no polynomial relation (`epsHom_eq_zero`).

-- Ref: [jing-liu-2021] N. Jing, N. Liu, *On irreducible characters of the Iwahori–Hecke algebra in type A*,
-- arXiv:2104.06067v1.
-/

set_option autoImplicit false

namespace QOU.SymmetricFunctions

open Finset QOU.Mathlib QOU.Mathlib.JacobiTrudi

variable (R : Type*) [CommRing R]

/-- The ring of symmetric functions: the polynomials in `h₁, h₂, …`; `X i` is `h_{i+1}`. -/
abbrev Sym := MvPolynomial ℕ R

/-- The complete symmetric function `h_n`. -/
noncomputable def H : ℕ → Sym R
  | 0 => 1
  | n + 1 => MvPolynomial.X n

/-- `h_t` for an integer `t`, zero for `t < 0`. -/
noncomputable def Hz (t : ℤ) : Sym R := if 0 ≤ t then H R t.toNat else 0

/-- `H(z) = ∑ h_n z^n`. -/
noncomputable def hSer : PowerSeries (Sym R) := PowerSeries.mk (H R)

/-- `H(z)⁻¹ = ∑ (−1)^n e_n z^n`. -/
noncomputable def dSer : PowerSeries (Sym R) := PowerSeries.invOfUnit (hSer R) 1

/-- `d_n = (−1)^n e_n`. -/
noncomputable def D (n : ℕ) : Sym R := PowerSeries.coeff n (dSer R)

theorem hSer_mul_dSer : hSer R * dSer R = 1 :=
  PowerSeries.mul_invOfUnit _ _ (by simp [hSer, H])

theorem dSer_unique {u : PowerSeries (Sym R)} (h : hSer R * u = 1) : u = dSer R := by
  calc u = u * (hSer R * dSer R) := by rw [hSer_mul_dSer, mul_one]
    _ = hSer R * u * dSer R := by ring
    _ = _ := by rw [h, one_mul]

theorem D_zero : D R 0 = 1 := by
  have h := congrArg (PowerSeries.coeff 0) (hSer_mul_dSer R)
  rw [PowerSeries.coeff_mul] at h
  simpa [hSer, H, D] using h

variable {R}

section Eval

variable {A : Type*} [CommRing A] [Algebra R A] {N : ℕ}

/-- The value of a symmetric function at `N` elements of an algebra. -/
noncomputable def ev (x : Fin N → A) : Sym R →ₐ[R] A := MvPolynomial.aeval fun i => hsym x (i + 1)

theorem ev_H (x : Fin N → A) (n : ℕ) : ev x (H R n) = hsym x n := by
  cases n with
  | zero => rw [H, map_one, hsym_zero]
  | succ n => rw [H, ev, MvPolynomial.aeval_X]

theorem ev_Hz (x : Fin N → A) (t : ℤ) : ev x (Hz R t) = hz x t := by
  unfold Hz hz; split_ifs
  · exact ev_H x _
  · exact map_zero _

theorem map_ev_hSer (x : Fin N → A) :
    PowerSeries.map (ev x : Sym R →ₐ[R] A).toRingHom (hSer R) = hser x := by
  refine PowerSeries.ext fun n => ?_
  rw [PowerSeries.coeff_map, hSer, hser, PowerSeries.coeff_mk, PowerSeries.coeff_mk]
  exact ev_H x n

theorem map_ev_dSer (x : Fin N → A) : PowerSeries.map (ev x : Sym R →ₐ[R] A).toRingHom (dSer R) =
    ∏ j, (1 - PowerSeries.C (x j) * PowerSeries.X) := by
  have h := congrArg (PowerSeries.map (ev x : Sym R →ₐ[R] A).toRingHom) (hSer_mul_dSer R)
  rw [map_mul, map_one, map_ev_hSer] at h
  have h2 := hser_mul x
  calc _ = _ * (hser x * ∏ j, (1 - PowerSeries.C (x j) * PowerSeries.X)) := by rw [h2, mul_one]
    _ = (hser x * _) * ∏ j, (1 - PowerSeries.C (x j) * PowerSeries.X) := by ring
    _ = _ := by rw [h, one_mul]

theorem ev_D (x : Fin N → A) (n : ℕ) : ev x (D R n) = SchurWeyl.HeckeFrobenius.eps x n := by
  have h := congrArg (PowerSeries.coeff n) (map_ev_dSer (R := R) x)
  rw [PowerSeries.coeff_map] at h
  have h2 := SchurWeyl.HeckeFrobenius.coeff_prod_one_sub x 1 n
  rw [one_pow, one_mul, map_one, one_mul] at h2
  exact h.trans h2

end Eval

/-! ## A symmetric function is determined by its values -/

variable (R) in
/-- The involution `h_n ↦ d_n`. -/
noncomputable def nu : Sym R →ₐ[R] Sym R := MvPolynomial.aeval fun i => D R (i + 1)

theorem nu_H (n : ℕ) : nu R (H R n) = D R n := by
  cases n with
  | zero => rw [H, map_one, D_zero]
  | succ n => rw [H, nu, MvPolynomial.aeval_X]

theorem map_nu_hSer : PowerSeries.map (nu R).toRingHom (hSer R) = dSer R := by
  refine PowerSeries.ext fun n => ?_
  rw [PowerSeries.coeff_map, hSer, PowerSeries.coeff_mk]
  exact nu_H n

theorem map_nu_dSer : PowerSeries.map (nu R).toRingHom (dSer R) = hSer R := by
  have h := congrArg (PowerSeries.map (nu R).toRingHom) (hSer_mul_dSer R)
  rw [map_mul, map_one, map_nu_hSer] at h
  calc _ = _ * (hSer R * dSer R) := by rw [hSer_mul_dSer, mul_one]
    _ = (dSer R * _) * hSer R := by ring
    _ = _ := by rw [h, one_mul]

theorem nu_nu (f : Sym R) : nu R (nu R f) = f := by
  have h : (nu R).comp (nu R) = AlgHom.id R _ := MvPolynomial.algHom_ext fun i => by
    have h1 := congrArg (PowerSeries.coeff (i + 1)) (map_nu_dSer (R := R))
    rw [PowerSeries.coeff_map, hSer, PowerSeries.coeff_mk] at h1
    have h2 : nu R (MvPolynomial.X i) = D R (i + 1) := nu_H (i + 1)
    rw [AlgHom.comp_apply, h2]
    exact h1
  exact DFunLike.congr_fun h f

/-! The elementary symmetric polynomials `ε_r = (−1)^r e_r` in `N` variables have no polynomial relation. -/

open SchurWeyl.HeckeFrobenius in
theorem eps_cons_zero {A : Type*} [CommRing A] {N : ℕ} (x : Fin N → A) (r : ℕ) :
    eps (Fin.cons 0 x : Fin (N + 1) → A) r = eps x r := by
  have h1 := coeff_prod_one_sub (Fin.cons 0 x : Fin (N + 1) → A) 1 r
  have h2 := coeff_prod_one_sub x 1 r
  rw [Fin.prod_univ_succ] at h1
  simp only [Fin.cons_zero, Fin.cons_succ, map_zero, zero_mul, sub_zero, one_mul, one_pow] at h1 h2
  rw [← h1, h2]

theorem aeval_eps {A : Type*} [CommRing A] [Algebra R A] {N : ℕ} (y : Fin N → A) (r : ℕ) :
    MvPolynomial.aeval y (SchurWeyl.HeckeFrobenius.eps (MvPolynomial.X : Fin N → MvPolynomial (Fin N) R) r) =
      SchurWeyl.HeckeFrobenius.eps y r := by
  simp [SchurWeyl.HeckeFrobenius.eps, map_sum, map_prod]

open SchurWeyl.HeckeFrobenius in
theorem eps_top_mul_eq_zero {N : ℕ} {p : MvPolynomial (Fin N) R}
    (h : eps (MvPolynomial.X : Fin N → MvPolynomial (Fin N) R) N * p = 0) : p = 0 := by
  have h1 : eps (MvPolynomial.X : Fin N → MvPolynomial (Fin N) R) N =
      (-1) ^ N * MvPolynomial.monomial (Finsupp.equivFunOnFinite.symm fun _ => 1) 1 := by
    have h2 : powersetCard N (univ : Finset (Fin N)) = {univ} := by
      have := powersetCard_self (univ : Finset (Fin N))
      rwa [card_univ, Fintype.card_fin] at this
    rw [eps, h2, sum_singleton, prod_neg, card_univ, Fintype.card_fin, ← prod_X_pow]
    simp
  rw [h1, mul_assoc] at h
  have h3 : MvPolynomial.monomial (Finsupp.equivFunOnFinite.symm fun _ : Fin N => 1) (1 : R) * p = 0 := by
    have := congrArg (fun t => (-1 : MvPolynomial (Fin N) R) ^ N * t) h
    simpa [← mul_assoc, ← mul_pow] using this
  refine MvPolynomial.ext _ _ fun m => ?_
  have h4 := congrArg (fun t : MvPolynomial (Fin N) R =>
    t.coeff ((Finsupp.equivFunOnFinite.symm fun _ : Fin N => 1) + m)) h3
  simpa [MvPolynomial.coeff_monomial_mul, MvPolynomial.coeff_zero] using h4

variable (R) in
/-- `X i ↦ ε_{N−i}`. -/
noncomputable def epsHom (N : ℕ) : MvPolynomial (Fin N) R →ₐ[R] MvPolynomial (Fin N) R :=
  MvPolynomial.aeval fun i => SchurWeyl.HeckeFrobenius.eps MvPolynomial.X (N - i)

theorem epsHom_eq_zero (N : ℕ) (p : MvPolynomial (Fin N) R) (h : epsHom R N p = 0) : p = 0 := by
  induction N with
  | zero =>
    obtain ⟨c, rfl⟩ := MvPolynomial.C_surjective (Fin 0) p
    simpa [epsHom] using h
  | succ N ih =>
    let e := MvPolynomial.finSuccEquiv R N
    let z : MvPolynomial (Fin (N + 1)) R →ₐ[R] MvPolynomial (Fin N) R :=
      MvPolynomial.aeval (Fin.cons 0 MvPolynomial.X : Fin (N + 1) → MvPolynomial (Fin N) R)
    have hz : ∀ p, z (epsHom R (N + 1) p) = epsHom R N ((e p).coeff 0) := by
      intro p
      have h1 : z.comp (epsHom R (N + 1)) =
          (epsHom R N).comp ((Polynomial.aeval (0 : MvPolynomial (Fin N) R)).restrictScalars R |>.comp
            e.toAlgHom) := by
        refine MvPolynomial.algHom_ext fun i => ?_
        have h2 : ∀ r, z (SchurWeyl.HeckeFrobenius.eps MvPolynomial.X r) =
            SchurWeyl.HeckeFrobenius.eps (MvPolynomial.X : Fin N → MvPolynomial (Fin N) R) r := fun r =>
          (aeval_eps _ r).trans (eps_cons_zero _ r)
        rw [AlgHom.comp_apply, epsHom, MvPolynomial.aeval_X, h2]
        refine Fin.cases ?_ (fun j => ?_) i
        · rw [SchurWeyl.HeckeFrobenius.eps_of_lt _ (by simp)]
          simp [e, MvPolynomial.finSuccEquiv_X_zero]
        · simp [e, MvPolynomial.finSuccEquiv_X_succ, epsHom]
      have h3 := DFunLike.congr_fun h1 p
      simp only [AlgHom.comp_apply] at h3
      rw [h3]
      congr 1
      exact (Polynomial.coeff_zero_eq_aeval_zero (e p)).symm
    have key : ∀ n p, epsHom R (N + 1) p = 0 → (e p).coeff n = 0 := by
      intro n
      induction n with
      | zero =>
        intro p hp
        refine ih _ ?_
        rw [← hz, hp, map_zero]
      | succ n ihn =>
        intro p hp
        have h0 : (e p).coeff 0 = 0 := ih _ (by rw [← hz, hp, map_zero])
        have h1 : p = MvPolynomial.X 0 * e.symm (e p).divX := by
          refine e.injective ?_
          rw [map_mul, AlgEquiv.apply_symm_apply, MvPolynomial.finSuccEquiv_X_zero]
          have := Polynomial.divX_mul_X_add (e p)
          rw [h0, map_zero, add_zero] at this
          rw [mul_comm]; exact this.symm
        have h2 : epsHom R (N + 1) (e.symm (e p).divX) = 0 := by
          refine eps_top_mul_eq_zero ?_
          rw [h1, map_mul] at hp
          simpa [epsHom] using hp
        have h3 := ihn _ h2
        rwa [AlgEquiv.apply_symm_apply, Polynomial.coeff_divX] at h3
    refine e.injective ?_
    rw [map_zero]
    exact Polynomial.ext fun n => by rw [key n p h, Polynomial.coeff_zero]

/-- **A symmetric function that vanishes in all large numbers of variables is zero.** -/
theorem eq_zero_of_ev (f : Sym R) (N₀ : ℕ)
    (h : ∀ N, N₀ ≤ N → ev (MvPolynomial.X : Fin N → MvPolynomial (Fin N) R) f = 0) : f = 0 := by
  suffices hg : nu R f = 0 by rw [← nu_nu f, hg, map_zero]
  let g := nu R f
  let N := max N₀ (g.vars.sup id + 1)
  let u : Fin N → ℕ := fun i => N - 1 - i
  have hu : Function.Injective u := fun i j hij => Fin.ext (by simp only [u] at hij; omega)
  have hv : ↑g.vars ⊆ Set.range u := fun i hi => by
    have h1 : i ≤ g.vars.sup id := le_sup (f := id) hi
    exact ⟨⟨N - 1 - i, by omega⟩, by simp only [u]; omega⟩
  obtain ⟨g0, hg0⟩ := MvPolynomial.exists_rename_eq_of_vars_subset_range g u hu hv
  have h2 : (ev (MvPolynomial.X : Fin N → MvPolynomial (Fin N) R)).comp ((nu R).comp
      (MvPolynomial.rename u)) = epsHom R N := by
    refine MvPolynomial.algHom_ext fun i => ?_
    rw [AlgHom.comp_apply, AlgHom.comp_apply, MvPolynomial.rename_X,
      show nu R (MvPolynomial.X (u i)) = D R (u i + 1) from nu_H (u i + 1), ev_D, epsHom,
      MvPolynomial.aeval_X]
    congr 1
    simp only [u]; omega
  have h3 : epsHom R N g0 = 0 := by
    rw [← h2, AlgHom.comp_apply, AlgHom.comp_apply, hg0, nu_nu, h N (le_max_left _ _)]
  show g = 0
  rw [← hg0, epsHom_eq_zero N g0 h3, map_zero]

theorem ext_ev {f g : Sym R} (N₀ : ℕ) (h : ∀ N, N₀ ≤ N →
    ev (MvPolynomial.X : Fin N → MvPolynomial (Fin N) R) f = ev MvPolynomial.X g) : f = g :=
  sub_eq_zero.1 (eq_zero_of_ev _ N₀ fun N hN => by rw [map_sub, h N hN, sub_self])

end QOU.SymmetricFunctions
