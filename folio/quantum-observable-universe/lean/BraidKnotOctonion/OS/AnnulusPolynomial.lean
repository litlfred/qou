/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.OS.AnnulusTurnBaseChange

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Turaev's theorem: the Homfly skein of the annulus is a polynomial algebra

* `annulus_polynomial_turns`: over **every** commutative ring with units `s`, `v` and an element `δ` with
  `(s - s⁻¹) δ = v⁻¹ - v`, the Homfly skein of the annulus is the polynomial algebra in the closed turns `ct j`,
  `j` a non-zero integer. Nothing else is assumed: `s = 1`, zero divisors and every characteristic are allowed.
* `annulus_polynomial_rows`: if the quantum integers are invertible, it is also the polynomial algebra in the closed
  rows `h_n`, `h*_n`, `n ≥ 1`.

The proof goes from the rows to the turns by Newton's identities over the universal ring with the quantum integers
inverted. The universal ring without these inverses embeds into it, and a basis over the universal ring gives one
over every ring.

-- Ref: [arxiv-math-0408078v2] Hadji, Morton, A basis for the full Homfly skein of the annulus, §3 (the theorem of
Turaev, The Conway and Kauffman modules of a solid torus)
-/

namespace QOU.OrientedSkein.OS

open Polynomial CategoryTheory MonoidalCategory _root_.MathlibExt _root_.MathlibExt.HTr
  _root_.MathlibExt.MurphySeries QOU.SchurWeyl QOU.OrientedSkein.Morton QOU.OrientedSkein.AnnulusRow

noncomputable section

universe p r

section Units

variable {R : Type r} [CommRing R] {s v : Rˣ} {δ : R}
  (hδ : ((s : R) - ((s⁻¹ : Rˣ) : R)) * δ = ((v⁻¹ : Rˣ) : R) - v)

/-- **The skein of the annulus is the polynomial algebra** in the closed rows `h_n`, `h*_n`, `n ≥ 1`, over every
commutative ring in which the quantum integers are invertible. -/
theorem annulus_polynomial_rows {H : ∀ n, Hecke R (s : R) ((s⁻¹ : Rˣ) : R) n}
    (hH : RowIdempotents R (s : R) ((s⁻¹ : Rˣ) : R) s.mul_inv H) (hc : ∀ n, IsUnit (cc ((s⁻¹ : Rˣ) : R) (n + 1))) :
    Function.Bijective (MvPolynomial.aeval (Sum.elim (fun n : ℕ => h hδ H (n + 1)) fun n : ℕ => h' hδ H (n + 1)) :
      MvPolynomial (ℕ ⊕ ℕ) R →ₐ[R] Annulus hδ) :=
  polynomial_of_independent hδ hH (Q_independent hδ hH hc)

/-- the closed turns, indexed by two copies of `ℕ` -/
def turns : ℕ ⊕ ℕ → Annulus hδ :=
  Sum.elim (fun n : ℕ => ct hδ ((n + 1 : ℕ) : ℤ)) fun n : ℕ => ct hδ (-((n + 1 : ℕ) : ℤ))

theorem turns_bijective_of_units (hc : ∀ n, IsUnit (cc ((s⁻¹ : Rˣ) : R) (n + 1))) :
    Function.Bijective (MvPolynomial.aeval (turns hδ) : MvPolynomial (ℕ ⊕ ℕ) R →ₐ[R] Annulus hδ) := by
  obtain ⟨H, hH⟩ := RowIdempotents.exists s.mul_inv hc
  obtain ⟨N, N'⟩ := newton_ct hδ hH
  have key := annulus_polynomial_rows hδ hH hc
  have e : (Sum.elim (fun n : ℕ => h hδ H (n + 1)) fun n : ℕ => h' hδ H (n + 1)) =
      Sum.elim (fun n : ℕ => h hδ H ((n + 1 : ℕ) : ℤ)) fun n : ℕ => h' hδ H ((n + 1 : ℕ) : ℤ) := by
    push_cast; rfl
  rw [e] at key
  exact Newton.bijective (L := Annulus hδ) (h := fun n : ℕ => h hδ H n) (x := fun n : ℕ => ct hδ n)
    (h' := fun n : ℕ => h' hδ H n) (x' := fun n : ℕ => ct hδ (-n)) s⁻¹.isUnit s.isUnit
    (fun n => (s⁻¹.isUnit.mul v.isUnit).mul (hc n))
    (fun n => (s.isUnit.mul v⁻¹.isUnit).mul (unit_flip s.mul_inv (hc n))) N N' key

theorem ct_zero : ct hδ 0 = algebraMap R (Annulus hδ) δ := by
  letI := Letters.braided (good hδ)
  rw [ct, zpow_zero, Units.val_one, Algebra.algebraMap_eq_smul_one]
  exact CategoryTheory.End.ext ((closeR_one _ _).trans (incl_loop (loopE (dim_loop (good hδ)))))

/-- the closed turns generate, over every ring -/
theorem turns_surjective :
    Function.Surjective (MvPolynomial.aeval (turns hδ) : MvPolynomial (ℕ ⊕ ℕ) R →ₐ[R] Annulus hδ) := by
  letI := Letters.braided (good hδ)
  rw [← AlgHom.range_eq_top, eq_top_iff, ← adjoin_ct hδ]
  refine Algebra.adjoin_le ?_
  rintro _ ⟨j, rfl⟩
  rcases lt_trichotomy j 0 with hj | rfl | hj
  · refine ⟨MvPolynomial.X (.inr (j.natAbs - 1)), (MvPolynomial.aeval_X _ _).trans ?_⟩
    exact congrArg (ct hδ) (by omega)
  · exact ⟨MvPolynomial.C δ, (MvPolynomial.aeval_C _ _).trans (ct_zero hδ).symm⟩
  · refine ⟨MvPolynomial.X (.inl (j.natAbs - 1)), (MvPolynomial.aeval_X _ _).trans ?_⟩
    exact congrArg (ct hδ) (by omega)

end Units

section Change

variable {P : Type p} {R : Type r} [CommRing P] [CommRing R] (ψ : P →+* R) {s v : Pˣ} {δ : P}
  (hδ : ((s : P) - ((s⁻¹ : Pˣ) : P)) * δ = ((v⁻¹ : Pˣ) : P) - v)

theorem bcA_turns (f : MvPolynomial (ℕ ⊕ ℕ) P) :
    bcA ψ hδ (MvPolynomial.aeval (turns hδ) f) = MvPolynomial.aeval (turns (map_rel ψ hδ)) (MvPolynomial.map ψ f) := by
  letI := Letters.braided (good hδ); letI := Letters.braided (good (map_rel ψ hδ))
  induction f using MvPolynomial.induction_on with
  | C a =>
    rw [MvPolynomial.map_C, MvPolynomial.aeval_C, MvPolynomial.aeval_C, Algebra.algebraMap_eq_smul_one,
      Algebra.algebraMap_eq_smul_one, bcA_smul, map_one]
  | add f g hf hg => rw [map_add, map_add, map_add, map_add, hf, hg]
  | mul_X f i hf =>
    rw [map_mul, map_mul, map_mul, map_mul, hf, MvPolynomial.map_X, MvPolynomial.aeval_X, MvPolynomial.aeval_X]
    congr 1
    rcases i with n | n <;> exact bcA_ct ψ hδ _

/-- injectivity descends along an injective change of rings -/
theorem turns_injective_of_injective (hψ : Function.Injective ψ)
    (h : Function.Injective (MvPolynomial.aeval (turns (map_rel ψ hδ)) :
      MvPolynomial (ℕ ⊕ ℕ) R →ₐ[R] Annulus (map_rel ψ hδ))) :
    Function.Injective (MvPolynomial.aeval (turns hδ) : MvPolynomial (ℕ ⊕ ℕ) P →ₐ[P] Annulus hδ) :=
  fun f g hfg => MvPolynomial.map_injective ψ hψ (h (by rw [← bcA_turns, ← bcA_turns, hfg]))

/-- a polynomial algebra stays one after every change of rings -/
theorem turns_injective_map
    (h : Function.Bijective (MvPolynomial.aeval (turns hδ) : MvPolynomial (ℕ ⊕ ℕ) P →ₐ[P] Annulus hδ)) :
    Function.Injective (MvPolynomial.aeval (turns (map_rel ψ hδ)) :
      MvPolynomial (ℕ ⊕ ℕ) R →ₐ[R] Annulus (map_rel ψ hδ)) := by
  let e := AlgEquiv.ofBijective _ h
  let l : Annulus hδ →+ MvPolynomial (ℕ ⊕ ℕ) R :=
    ((MvPolynomial.map ψ : MvPolynomial (ℕ ⊕ ℕ) P →+* MvPolynomial (ℕ ⊕ ℕ) R).toAddMonoidHom).comp
      (e.symm.toAlgHom.toRingHom.toAddMonoidHom)
  have hl : ∀ (c : P) x, l (c • x) = ψ c • l x := fun c x => by
    change MvPolynomial.map ψ (e.symm (c • x)) = ψ c • MvPolynomial.map ψ (e.symm x)
    rw [map_smul, MvPolynomial.smul_eq_C_mul, map_mul, MvPolynomial.map_C, MvPolynomial.smul_eq_C_mul]
  obtain ⟨L, hL⟩ := bcA_descend ψ hδ l hl
  have h1 : ∀ f : MvPolynomial (ℕ ⊕ ℕ) P,
      L (MvPolynomial.aeval (turns (map_rel ψ hδ)) (MvPolynomial.map ψ f)) = MvPolynomial.map ψ f := fun f => by
    rw [← bcA_turns ψ hδ]
    refine (hL _).trans ?_
    exact congrArg (MvPolynomial.map ψ) (e.symm_apply_apply f)
  have h2 : ∀ f, L (MvPolynomial.aeval (turns (map_rel ψ hδ)) f) = f := fun f => by
    induction f using MvPolynomial.induction_on' with
    | monomial u a =>
      have := h1 (MvPolynomial.monomial u 1)
      rw [MvPolynomial.map_monomial, map_one] at this
      rw [show MvPolynomial.monomial u a = a • MvPolynomial.monomial u (1 : R) by
        rw [MvPolynomial.smul_monomial, smul_eq_mul, mul_one], map_smul, map_smul, this]
    | add f g hf hg => rw [map_add, map_add, hf, hg]
  exact Function.LeftInverse.injective h2

end Change

/-! ### The universal ring -/

theorem powers_dens : Dens (Submonoid.powers (X : ℤ[X])) where
  X_mem := Submonoid.mem_powers _
  dvd d hd := by
    obtain ⟨n, rfl⟩ := hd
    exact ⟨1, by rw [mul_one, C_pow]; exact pow_mem (Submonoid.subset_closure (.inl (.inl rfl))) n⟩

namespace UR

variable {D D' : Submonoid ℤ[X]} (hD : Dens D) (hD' : Dens D')

theorem io_injective : Function.Injective (io hD) := (injective_iff_map_eq_zero _).2 fun p hp => by
  by_contra h
  obtain ⟨m, -, h1⟩ := ev2_ne_zero p h 0
  obtain ⟨ψ, -, h2⟩ := exists_model hD m
  exact h1 (by rw [← h2, hp, map_zero])

/-- the universal rings embed into each other -/
theorem embed (ψ : UR hD →+* UR hD') (h1 : ψ (s hD) = s hD') (h2 : ψ (v hD) = v hD') : Function.Injective ψ := by
  have e : ψ.comp (io hD) = io hD' := by
    refine Polynomial.ringHom_ext' (Polynomial.ringHom_ext' (RingHom.ext_int _ _) ?_) ?_
    · change ψ (io hD (C X)) = io hD' (C X); rw [io_s, io_s, h1]
    · change ψ (io hD X) = io hD' X; rw [io_X, io_X, h2]
  refine (injective_iff_map_eq_zero _).2 fun x hx => ?_
  obtain ⟨y, hy, p, h⟩ := frac hD x
  have h3 := congrArg ψ h
  rw [map_mul, hx, mul_zero] at h3
  have h4 : io hD' p = 0 := (congrArg (fun f => f p) e).symm.trans h3.symm
  have h5 : p = 0 := io_injective hD' (h4.trans (map_zero _).symm)
  rw [h5, map_zero] at h
  exact io_cancel hD hy x h

end UR

theorem powers_unit {A : Type*} [CommRing A] (s : Aˣ) :
    ∀ d ∈ Submonoid.powers (X : ℤ[X]), IsUnit (eval₂ (Int.castRingHom A) (s : A) d) := by
  rintro _ ⟨n, rfl⟩
  rw [eval₂_pow, eval₂_X]; exact s.isUnit.pow n

theorem turns_bijective_UR : Function.Bijective (MvPolynomial.aeval (turns (UR.rel powers_dens)) :
    MvPolynomial (ℕ ⊕ ℕ) (UR powers_dens) →ₐ[UR powers_dens] Annulus (UR.rel powers_dens)) := by
  refine ⟨?_, turns_surjective _⟩
  obtain ⟨ψ, h1, h2, h3⟩ := UR.lift powers_dens (UR.rel ccD_dens) (powers_unit _)
  have hu := cc_unit_UR
  have hs : mapU ψ (UR.s powers_dens) = UR.s ccD_dens := Units.ext h1
  rw [← hs] at hu
  exact turns_injective_of_injective ψ (UR.rel powers_dens) (UR.embed _ _ ψ h1 h2)
    (turns_bijective_of_units (map_rel ψ (UR.rel powers_dens)) hu).1

/-! ### Every commutative ring -/

variable {R : Type r} [CommRing R] {s v : Rˣ} {δ : R}
  (hδ : ((s : R) - ((s⁻¹ : Rˣ) : R)) * δ = ((v⁻¹ : Rˣ) : R) - v)

theorem turns_bijective :
    Function.Bijective (MvPolynomial.aeval (turns hδ) : MvPolynomial (ℕ ⊕ ℕ) R →ₐ[R] Annulus hδ) := by
  refine ⟨?_, turns_surjective hδ⟩
  obtain ⟨ψ, h1, h2, h3⟩ := UR.lift powers_dens hδ (powers_unit s)
  have hs : mapU ψ (UR.s powers_dens) = s := Units.ext h1
  have hv : mapU ψ (UR.v powers_dens) = v := Units.ext h2
  subst hs hv h3
  exact turns_injective_map ψ (UR.rel powers_dens) turns_bijective_UR

/-- the non-zero integers as two copies of `ℕ` -/
def nzEquiv : {j : ℤ // j ≠ 0} ≃ ℕ ⊕ ℕ where
  toFun j := if 0 < j.1 then .inl (j.1.natAbs - 1) else .inr (j.1.natAbs - 1)
  invFun := Sum.elim (fun n => ⟨((n + 1 : ℕ) : ℤ), by omega⟩) fun n => ⟨-((n + 1 : ℕ) : ℤ), by omega⟩
  left_inv j := by
    obtain ⟨j, hj⟩ := j
    refine Subtype.ext ?_
    by_cases h : 0 < j
    · simp only [h, if_true, Sum.elim_inl]; omega
    · simp only [h, if_false, Sum.elim_inr]; omega
  right_inv i := by
    rcases i with n | n
    · change (if 0 < ((n + 1 : ℕ) : ℤ) then _ else _) = _
      rw [if_pos (by omega)]; exact congrArg Sum.inl (show (((n + 1 : ℕ) : ℤ)).natAbs - 1 = n by omega)
    · change (if 0 < -((n + 1 : ℕ) : ℤ) then _ else _) = _
      rw [if_neg (by omega)]; exact congrArg Sum.inr (show (-((n + 1 : ℕ) : ℤ)).natAbs - 1 = n by omega)

/-- **Turaev's theorem over every commutative ring**: the Homfly skein of the annulus is the polynomial algebra in the
closed turns `ct j`, `j` a non-zero integer. -/
theorem annulus_polynomial_turns :
    Function.Bijective (MvPolynomial.aeval (fun j : {j : ℤ // j ≠ 0} => ct hδ j) :
      MvPolynomial {j : ℤ // j ≠ 0} R →ₐ[R] Annulus hδ) := by
  have e : (MvPolynomial.aeval (fun j : {j : ℤ // j ≠ 0} => ct hδ j) : MvPolynomial {j : ℤ // j ≠ 0} R →ₐ[R] Annulus hδ) =
      (MvPolynomial.aeval (turns hδ)).comp (MvPolynomial.renameEquiv R nzEquiv : _ →ₐ[R] _) :=
    MvPolynomial.algHom_ext fun j => by
      rw [MvPolynomial.aeval_X, AlgHom.comp_apply]
      refine Eq.trans ?_ (congrArg _ (MvPolynomial.rename_X _ _)).symm
      rw [MvPolynomial.aeval_X]
      obtain ⟨i, rfl⟩ := nzEquiv.symm.surjective j
      rw [Equiv.apply_symm_apply]
      rcases i with n | n <;> rfl
  rw [e]
  exact (turns_bijective hδ).comp (MvPolynomial.renameEquiv R nzEquiv).bijective

end

end QOU.OrientedSkein.OS
