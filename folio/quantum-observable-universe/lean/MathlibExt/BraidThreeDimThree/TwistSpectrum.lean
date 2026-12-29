/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.BraidThreeDimThree.OddConductor

/-!
# The twist spectrum at conductor seven

In the conductor-seven case of the normal form (`s u = 2 c`, `s³ c + u³ = -5 c²`) the eigenvalues of `ρ(σ₁)` are fixed up to
one common factor: they are `μ ε`, `μ ε²`, `μ ε⁴` for a root `ε` of `1 + x + ⋯ + x⁶`, so the exponents are the quadratic
residues modulo `7`. Here `ζ` is any root of `1 + x + ⋯ + x⁶` in `k`, and `ε` is `ζ` or `ζ⁶`.

* `params_spectrum`: the parameters are `s = κ (ε + ε² + ε⁴)`, `u = -κ² (ε³ + ε⁵ + ε⁶)`, `c = -κ³`.
* `charpoly_factor`: then `l³ - s l² - u l + c = (l - κ ε)(l - κ ε²)(l - κ ε⁴)`.
* `conductor_seven_spectrum`: under the hypotheses of `conductor_seven_of_odd`, if `k` contains such a `ζ`, then `a` has
  eigenvectors with eigenvalues `μ ε`, `μ ε²`, `μ ε⁴`, `μ ≠ 0`; over `ℂ` see `conductor_seven_spectrum_complex`.
-/

set_option autoImplicit false

namespace MathlibExt.BraidThreeDimThree

open Module

section Periods
variable {k : Type*} [CommRing k] {ζ : k}

theorem zeta_pow_seven_of (hΦ : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 + ζ ^ 5 + ζ ^ 6 = 0) : ζ ^ 7 = 1 := by
  linear_combination (ζ - 1) * hΦ

/-- The two Gauss periods of `7`: `α + β = -1` and `α β = 2`. -/
theorem gauss_periods (hΦ : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 + ζ ^ 5 + ζ ^ 6 = 0) :
    (ζ + ζ ^ 2 + ζ ^ 4) + (ζ ^ 3 + ζ ^ 5 + ζ ^ 6) = -1 ∧ (ζ + ζ ^ 2 + ζ ^ 4) * (ζ ^ 3 + ζ ^ 5 + ζ ^ 6) = 2 :=
  ⟨by linear_combination hΦ, by linear_combination (ζ ^ 4 + 2 * ζ - 2) * hΦ⟩

/-- `ζ⁶` is again a root, with the two periods exchanged. -/
theorem inv_root (hΦ : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 + ζ ^ 5 + ζ ^ 6 = 0) :
    1 + ζ ^ 6 + (ζ ^ 6) ^ 2 + (ζ ^ 6) ^ 3 + (ζ ^ 6) ^ 4 + (ζ ^ 6) ^ 5 + (ζ ^ 6) ^ 6 = 0 ∧
    ζ ^ 6 + (ζ ^ 6) ^ 2 + (ζ ^ 6) ^ 4 = ζ ^ 3 + ζ ^ 5 + ζ ^ 6 ∧
    (ζ ^ 6) ^ 3 + (ζ ^ 6) ^ 5 + (ζ ^ 6) ^ 6 = ζ + ζ ^ 2 + ζ ^ 4 :=
  ⟨by linear_combination (ζ ^ 30 - ζ ^ 29 + ζ ^ 24 - ζ ^ 22 + ζ ^ 18 - ζ ^ 15 + ζ ^ 12 - ζ ^ 8 + ζ ^ 6 - ζ + 1) * hΦ,
   by linear_combination (ζ ^ 18 - ζ ^ 17 + ζ ^ 11 - ζ ^ 10 + ζ ^ 6 - ζ ^ 5 + ζ ^ 4 - ζ ^ 3) * hΦ,
   by linear_combination (ζ ^ 30 - ζ ^ 29 + ζ ^ 24 - ζ ^ 22 + ζ ^ 17 - ζ ^ 15 + ζ ^ 12 - ζ ^ 11 + ζ ^ 10 - ζ ^ 8 + ζ ^ 5
      - ζ ^ 4 + ζ ^ 3 - ζ) * hΦ⟩

/-- **The characteristic polynomial factors.** -/
theorem charpoly_factor {ε : k} (hΦ : 1 + ε + ε ^ 2 + ε ^ 3 + ε ^ 4 + ε ^ 5 + ε ^ 6 = 0) (κ l : k) :
    l ^ 3 - κ * (ε + ε ^ 2 + ε ^ 4) * l ^ 2 + κ ^ 2 * (ε ^ 3 + ε ^ 5 + ε ^ 6) * l - κ ^ 3 =
      (l - κ * ε) * (l - κ * ε ^ 2) * (l - κ * ε ^ 4) := by
  linear_combination (ε * κ ^ 3 - κ ^ 3) * hΦ

end Periods

section Params
variable {k : Type*} [CommRing k] [IsDomain k]

/-- One branch: `s³ + α³ c = 0`. -/
theorem params_of_branch (hk : IsField k) {α β s u c : k} (hq : α * β = 2) (h2 : (2 : k) ≠ 0) (hc : c ≠ 0)
    (h1 : s * u = 2 * c) (hb : s ^ 3 + α ^ 3 * c = 0) :
    ∃ κ : k, s = κ * α ∧ u = -(κ ^ 2 * β) ∧ c = -κ ^ 3 := by
  have hα : α ≠ 0 := fun h0 => h2 (by rw [← hq, h0, zero_mul])
  have hs : s ≠ 0 := fun h0 => hc (by
    have : 2 * c = 0 := by rw [← h1, h0, zero_mul]
    exact (mul_eq_zero.1 this).resolve_left h2)
  obtain ⟨αi, hαi⟩ := hk.mul_inv_cancel hα
  refine ⟨s * αi, by linear_combination -s * hαi, ?_, ?_⟩
  · have hc' : c = -(s * αi) ^ 3 := by linear_combination αi ^ 3 * hb - c * (α ^ 2 * αi ^ 2 + α * αi + 1) * hαi
    have : s * (u + (s * αi) ^ 2 * β) = 0 := by
      linear_combination h1 + 2 * hc' + s ^ 3 * αi ^ 3 * hq - s ^ 3 * αi ^ 2 * β * hαi
    · have h0 := (mul_eq_zero.1 this).resolve_left hs
      linear_combination h0
  · linear_combination αi ^ 3 * hb - c * (α ^ 2 * αi ^ 2 + α * αi + 1) * hαi

/-- **The parameters at conductor seven.** -/
theorem params_spectrum (hk : IsField k) (h2 : (2 : k) ≠ 0) {ζ s u c : k}
    (hΦ : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 + ζ ^ 5 + ζ ^ 6 = 0) (hc : c ≠ 0)
    (h1 : s * u = 2 * c) (h5 : s ^ 3 * c + u ^ 3 = -5 * c ^ 2) :
    ∃ ε : k, (ε = ζ ∨ ε = ζ ^ 6) ∧ (1 + ε + ε ^ 2 + ε ^ 3 + ε ^ 4 + ε ^ 5 + ε ^ 6 = 0) ∧
      ∃ κ : k, s = κ * (ε + ε ^ 2 + ε ^ 4) ∧ u = -(κ ^ 2 * (ε ^ 3 + ε ^ 5 + ε ^ 6)) ∧ c = -κ ^ 3 := by
  obtain ⟨hp, hq⟩ := gauss_periods hΦ
  obtain ⟨hΦ', e1, e2⟩ := inv_root hΦ
  set α := ζ + ζ ^ 2 + ζ ^ 4 with hαdef
  set β := ζ ^ 3 + ζ ^ 5 + ζ ^ 6 with hβdef
  have key : c * ((s ^ 3 + α ^ 3 * c) * (s ^ 3 + β ^ 3 * c)) = 0 := by
    linear_combination s ^ 3 * h5 - (s ^ 2 * u ^ 2 + 2 * c * s * u + 4 * c ^ 2) * h1
      + c ^ 2 * s ^ 3 * ((α + β) ^ 2 - (α + β) - 5) * hp
      + (c ^ 2 * s ^ 3 * (-3 * (α + β)) + c ^ 3 * ((α * β) ^ 2 + 2 * (α * β) + 4)) * hq
  rcases mul_eq_zero.1 ((mul_eq_zero.1 key).resolve_left hc) with hb | hb
  · obtain ⟨κ, hs, hu, hc'⟩ := params_of_branch hk hq h2 hc h1 hb
    exact ⟨ζ, Or.inl rfl, hΦ, κ, hs, hu, hc'⟩
  · have hq' : β * α = 2 := by rw [mul_comm]; exact hq
    obtain ⟨κ, hs, hu, hc'⟩ := params_of_branch hk hq' h2 hc h1 hb
    exact ⟨ζ ^ 6, Or.inr rfl, hΦ', κ, by rw [e1]; exact hs, by rw [e2]; exact hu, hc'⟩

end Params

section Eigen
variable {k V : Type*} [CommRing k] [AddCommGroup V] [Module k V] {X Y : V ≃ₗ[k] V}

/-- A root `l` of the characteristic polynomial gives the eigenvector with coordinates `(c, l², l)`. -/
theorem eigen_of_root (N : NormalForm X Y) {l : k} (hl : l ^ 3 - N.s * l ^ 2 - N.u * l + N.c = 0) :
    ∃ v : V, v ≠ 0 ∧ (Y * X) v = (N.ρ * l) • v := by
  obtain ⟨Ψ, c, ρ, s, u, hc, hρ, hX, hY⟩ := N
  dsimp only at hl ⊢
  refine ⟨Ψ.symm (c, l ^ 2, l), fun h => hc ?_, Ψ.injective ?_⟩
  · have := congrArg (fun v => (Ψ v).1) h
    simpa using this
  · change Ψ (Y (X _)) = _
    rw [hY, hX, LinearEquiv.apply_symm_apply, map_smul, LinearEquiv.apply_symm_apply]
    refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only [refl, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
    · ring
    · linear_combination -ρ * hl
    · ring

end Eigen

variable {k V : Type*} [CommRing k] [AddCommGroup V] [Module k V]

/-- **The twist spectrum at conductor seven.** Under the hypotheses of `conductor_seven_of_odd`, if `k` contains a root `ζ`
of `1 + x + ⋯ + x⁶`, then for `ε = ζ` or `ε = ζ⁶` and some `μ ≠ 0`, `a` has eigenvectors with eigenvalues `μ ε`, `μ ε²` and
`μ ε⁴`. -/
theorem conductor_seven_spectrum [CharZero k] (hk : IsField k) (hcube : ∀ x : k, ∃ t : k, t ^ 3 = x)
    (hV : finrank k V = 3) {a b : V ≃ₗ[k] V} (hab : a * b * a = b * a * b) (hirr : IsIrreduciblePair a b)
    (hcom : HasScalarCommutant a b) (hfin : FiniteUpToScalars (Subgroup.closure {a, b}))
    (hdual : ¬ IsProjectivelySelfDual a b) (hodd : ∃ m : ℕ, ∃ x : k, ∀ v, (a ^ (2 * m + 1)) v = x • v)
    {ζ : k} (hΦ : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 + ζ ^ 5 + ζ ^ 6 = 0) :
    ∃ μ : k, μ ≠ 0 ∧ ∃ ε : k, (ε = ζ ∨ ε = ζ ^ 6) ∧
      ∀ j ∈ ({1, 2, 4} : Finset ℕ), ∃ v : V, v ≠ 0 ∧ a v = (μ * ε ^ j) • v := by
  haveI : IsDomain k := hk.isDomain
  haveI : Module.Free k V := by letI := hk.toField; infer_instance
  obtain ⟨N⟩ := exists_normalForm hk hV hab hirr hcom
  obtain ⟨X, hX⟩ : ∃ X, X = a * b * a := ⟨_, rfl⟩
  obtain ⟨Y, hY⟩ : ∃ Y, Y = (a * b)⁻¹ := ⟨_, rfl⟩
  rw [← hX, ← hY] at N
  have haYX : a = Y * X := by rw [hX, hY]; group
  have hbXY : b = X * Y := by rw [hX, hY, hab]; group
  have haG : a ∈ Subgroup.closure {a, b} := Subgroup.subset_closure (by simp)
  have hbG : b ∈ Subgroup.closure {a, b} := Subgroup.subset_closure (by simp)
  have hXG : X ∈ Subgroup.closure {a, b} := hX ▸ mul_mem (mul_mem haG hbG) haG
  have hYG : Y ∈ Subgroup.closure {a, b} := hY ▸ inv_mem (mul_mem haG hbG)
  have hpar := parameters_of_finite_image hk hV hXG hYG hfin N.Ψ N.c_ne N.ρ_ne N.hX N.hY
  obtain ⟨m, xm, hxm⟩ := hodd
  rw [haYX, hbXY] at hdual
  rw [haYX] at hxm
  have h3 : N.u ^ 3 ≠ N.c * N.s ^ 3 := fun h => by
    by_cases hs : N.s = 0
    · have hu : N.u = 0 := by
        rw [hs] at h
        exact pow_eq_zero_iff (three_ne_zero) |>.1 (by rw [h]; ring)
      obtain ⟨t, ht⟩ := hcube (N.c ^ 2)
      exact hdual (selfDual_of_zero N hs hu ht)
    · exact hdual (selfDual_of_eq hk N h hs (by rw [haYX, hbXY] at hirr; exact hirr))
  have h1 : N.s * N.u ≠ N.c := fun h => not_scalar_odd_of_eq hk N h h3 m ⟨xm, hxm⟩
  obtain ⟨h4, h5⟩ := (hpar.resolve_left h1).resolve_left h3
  obtain ⟨ε, hε, hΦε, κ, hs, hu, hc⟩ := params_spectrum hk two_ne_zero hΦ N.c_ne h4 h5
  have hκ : κ ≠ 0 := fun h0 => N.c_ne (by rw [hc, h0]; ring)
  refine ⟨N.ρ * κ, mul_ne_zero N.ρ_ne hκ, ε, hε, fun j hj => ?_⟩
  have hroot : (κ * ε ^ j) ^ 3 - N.s * (κ * ε ^ j) ^ 2 - N.u * (κ * ε ^ j) + N.c = 0 := by
    have hf := charpoly_factor hΦε κ (κ * ε ^ j)
    have hz : (κ * ε ^ j - κ * ε) * (κ * ε ^ j - κ * ε ^ 2) * (κ * ε ^ j - κ * ε ^ 4) = 0 := by
      simp only [Finset.mem_insert, Finset.mem_singleton] at hj
      rcases hj with rfl | rfl | rfl <;> ring
    rw [hs, hu, hc]
    linear_combination hf + hz
  obtain ⟨v, hv, hav⟩ := eigen_of_root N hroot
  exact ⟨v, hv, by rw [haYX, hav, mul_assoc]⟩

/-- **Over `ℂ`.** For an irreducible, not projectively self-dual representation of `B₃` on a 3-dimensional space, finite up
to scalars, with an odd scalar power of `a`: the eigenvalues of `a` are `μ ε`, `μ ε²`, `μ ε⁴` for a primitive seventh root
of unity `ε` (here `ζ` may be any root of `1 + x + ⋯ + x⁶`, and `ε` is `ζ` or `ζ⁶`). -/
theorem conductor_seven_spectrum_complex {V : Type*} [AddCommGroup V] [Module ℂ V] (hV : finrank ℂ V = 3)
    {a b : V ≃ₗ[ℂ] V} (hab : a * b * a = b * a * b) (hirr : IsIrreduciblePair a b)
    (hfin : FiniteUpToScalars (Subgroup.closure {a, b})) (hdual : ¬ IsProjectivelySelfDual a b)
    (hodd : ∃ m : ℕ, ∃ x : ℂ, ∀ v, (a ^ (2 * m + 1)) v = x • v)
    {ζ : ℂ} (hΦ : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 + ζ ^ 5 + ζ ^ 6 = 0) :
    ∃ μ : ℂ, μ ≠ 0 ∧ ∃ ε : ℂ, (ε = ζ ∨ ε = ζ ^ 6) ∧
      ∀ j ∈ ({1, 2, 4} : Finset ℕ), ∃ v : V, v ≠ 0 ∧ a v = (μ * ε ^ j) • v := by
  haveI : FiniteDimensional ℂ V := Module.finite_of_finrank_pos (by omega)
  exact conductor_seven_spectrum (Field.toIsField ℂ) (fun x => IsAlgClosed.exists_pow_nat_eq x (by norm_num)) hV hab hirr
    (scalarCommutant_of_irreducible hirr) hfin hdual hodd hΦ

end MathlibExt.BraidThreeDimThree
