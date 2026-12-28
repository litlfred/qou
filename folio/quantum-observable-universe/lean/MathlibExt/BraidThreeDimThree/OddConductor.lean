/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.BraidThreeDimThree.OverComplex

/-!
# Conductor seven from an odd power of the twist

`conductor_seven` assumes the representation is primitive. Here primitivity is replaced by an arithmetic condition on one
number: some odd power of `a` is a scalar. Over a field of characteristic zero in which every element has a cube root, for an
absolutely irreducible, not projectively self-dual representation of the three-strand braid group on a three-dimensional
space, finite up to scalars: if `aⁿ` is a scalar for some odd `n`, then `aᵐ` is a scalar exactly when `7 ∣ m`. Over `ℂ`
irreducibility is enough. No classification of finite groups is used.

The two monomial cases of the normal form are handled directly:
* `s = u = 0` (the three lines are permuted cyclically): the diagonal form `(1, t, t²)` with `t³ = c²` is multiplied by the
  same scalar by `a` and by `b`, so the representation is projectively self-dual (`selfDual_of_zero`);
* `s u = c`, `u³ ≠ c s³` (`a` swaps two lines): no odd power of `a` is a scalar (`not_scalar_odd_of_eq`).
-/

set_option autoImplicit false

namespace MathlibExt.BraidThreeDimThree

open Module

variable {k V : Type*} [CommRing k] [AddCommGroup V] [Module k V]

/-- The diagonal form `x₁ y₁ + t x₂ y₂ + t² x₃ y₃`. -/
def diagForm (t : k) : (k × k × k) →ₗ[k] (k × k × k) →ₗ[k] k :=
  LinearMap.mk₂ k (fun x y => x.1 * y.1 + t * (x.2.1 * y.2.1) + t ^ 2 * (x.2.2 * y.2.2))
    (fun _ _ _ => by simp only [Prod.fst_add, Prod.snd_add]; ring)
    (fun _ _ _ => by simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring)
    (fun _ _ _ => by simp only [Prod.fst_add, Prod.snd_add]; ring)
    (fun _ _ _ => by simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring)

theorem diagForm_apply (t : k) (x y : k × k × k) :
    diagForm t x y = x.1 * y.1 + t * (x.2.1 * y.2.1) + t ^ 2 * (x.2.2 * y.2.2) := rfl

section Cases
variable {X Y : V ≃ₗ[k] V}

/-- The case `s = u = 0`: if `c²` has a cube root, the representation is projectively self-dual. -/
theorem selfDual_of_zero [IsDomain k] (N : NormalForm X Y) (hs : N.s = 0) (hu : N.u = 0) {t : k} (ht : t ^ 3 = N.c ^ 2) :
    IsProjectivelySelfDual (Y * X) (X * Y) := by
  obtain ⟨Ψ, c, ρ, s, u, hc, hρ, hX, hY⟩ := N
  dsimp only at hs hu ht
  subst hs hu
  have ht0 : t ≠ 0 := fun h0 => hc (pow_eq_zero_iff two_ne_zero |>.1 (by rw [← ht, h0]; ring))
  let β : V →ₗ[k] V →ₗ[k] k := (diagForm t).compl₁₂ (Ψ : V →ₗ[k] k × k × k) (Ψ : V →ₗ[k] k × k × k)
  have hβ : ∀ v w, β v w = diagForm t (Ψ v) (Ψ w) := fun _ _ => rfl
  have hβX : ∀ v w, β (X v) (X w) = ρ ^ 2 * β v w := fun v w => by
    rw [hβ, hβ, hX, hX, diagForm_apply, diagForm_apply]
    simp only [refl, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
    ring
  have hβY : ∀ v w, β (Y v) (Y w) = t * β v w := fun v w => by
    rw [hβ, hβ, hY, hY, diagForm_apply, diagForm_apply]
    linear_combination (-((Ψ v).2.2 * (Ψ w).2.2)) * ht
  refine ⟨β, fun v hv => ?_, t * ρ ^ 2, fun v w => ?_, fun v w => ?_⟩
  · have e1 := hv (Ψ.symm (1, 0, 0))
    have e2 := hv (Ψ.symm (0, 1, 0))
    have e3 := hv (Ψ.symm (0, 0, 1))
    rw [hβ, LinearEquiv.apply_symm_apply, diagForm_apply] at e1 e2 e3
    simp only [mul_one, mul_zero, add_zero, zero_add] at e1 e2 e3
    have f2 : (Ψ v).2.1 = 0 := (mul_eq_zero.1 e2).resolve_left ht0
    have f3 : (Ψ v).2.2 = 0 := (mul_eq_zero.1 e3).resolve_left (pow_ne_zero 2 ht0)
    refine Ψ.injective ?_
    rw [map_zero]
    exact Prod.ext e1 (Prod.ext f2 f3)
  · change β (Y (X v)) (Y (X w)) = _
    rw [hβY, hβX]; ring
  · change β (X (Y v)) (X (Y w)) = _
    rw [hβX, hβY]; ring

/-- The case `s u = c`, `u³ ≠ c s³`: `Y X` swaps two lines, so none of its odd powers is a scalar. -/
theorem not_scalar_odd_of_eq [IsDomain k] (hk : IsField k) (N : NormalForm X Y) (h : N.s * N.u = N.c)
    (h3 : N.u ^ 3 ≠ N.c * N.s ^ 3) (m : ℕ) : ¬ ∃ x : k, ∀ v, ((Y * X) ^ (2 * m + 1)) v = x • v := by
  obtain ⟨Ψ, c, ρ, s, u, hc, hρ, hX, hY⟩ := N
  dsimp only at h h3
  have hs : s ≠ 0 := fun h0 => hc (by rw [← h, h0, zero_mul])
  have hu : u ≠ 0 := fun h0 => hc (by rw [← h, h0, mul_zero])
  obtain ⟨si, hsi⟩ := hk.mul_inv_cancel hs
  obtain ⟨w₀, hw⟩ : ∃ w₀, w₀ = Ψ.symm (s * u, u, s) := ⟨_, rfl⟩
  have p0 : Ψ w₀ = (s * u, u, s) := by rw [hw, LinearEquiv.apply_symm_apply]
  have p1 : Ψ (Y w₀) = (c * s, s * u, u) := by rw [hY, p0]
  have p2 : Ψ (Y (Y w₀)) = (c * u, c * s, s * u) := by rw [hY, p1]
  have y2 : Y (Y (Y w₀)) = c • w₀ := Ψ.injective (by rw [hY, p2, map_smul, p0]; rfl)
  have x0 : X w₀ = ρ • w₀ := Ψ.injective (by
    rw [hX, map_smul, p0]; congr 1; refine Prod.ext ?_ rfl; simp only [refl]; ring)
  have x1 : X (Y w₀) = (ρ * si) • Y (Y w₀) := Ψ.injective (by
    rw [hX, map_smul, p1, p2]
    refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only [refl, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
    · linear_combination (ρ * s + ρ * si * u) * h - ρ * u ^ 2 * hsi
    · linear_combination (-(ρ * c)) * hsi + ρ * h
    · linear_combination (-(ρ * u)) * hsi)
  -- `Y X` sends `w₀` to `ρ • Y w₀` and `Y w₀` to `κ' • w₀`
  have a0 : (Y * X) w₀ = ρ • Y w₀ := by
    change Y (X w₀) = _; rw [x0, map_smul]
  have a1 : (Y * X) (Y w₀) = (ρ * si * c) • w₀ := by
    change Y (X (Y w₀)) = _; rw [x1, map_smul, y2, smul_smul]
  have a2 : ((Y * X) ^ 2) w₀ = (ρ * (ρ * si * c)) • w₀ := by
    rw [pow_two, LinearEquiv.mul_apply, a0, map_smul, a1, smul_smul]
  have aeven : ∀ j : ℕ, ((Y * X) ^ (2 * j)) w₀ = (ρ * (ρ * si * c)) ^ j • w₀ := fun j => by
    induction j with
    | zero => simp
    | succ j ih =>
      rw [mul_add, mul_one, pow_add, LinearEquiv.mul_apply, a2, map_smul, ih, smul_smul, pow_succ, mul_comm]
  rintro ⟨x, hx⟩
  have e := hx w₀
  rw [pow_succ', LinearEquiv.mul_apply, aeven, map_smul, a0, smul_smul] at e
  -- `L • Y w₀ = x • w₀` with `L ≠ 0`, in coordinates
  have hL0 : (ρ * (ρ * si * c)) ^ m * ρ ≠ 0 := by
    have hsi0 : si ≠ 0 := fun h0 => by rw [h0, mul_zero] at hsi; exact zero_ne_one hsi
    exact mul_ne_zero (pow_ne_zero _ (mul_ne_zero hρ (mul_ne_zero (mul_ne_zero hρ hsi0) hc))) hρ
  have e' := congrArg Ψ e
  rw [map_smul, map_smul, p1, p0] at e'
  have e2 := congrArg (fun t => t.2.1) e'
  have e3 := congrArg (fun t => t.2.2) e'
  simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul] at e2 e3
  obtain ⟨L, hL⟩ : ∃ L, L = (ρ * (ρ * si * c)) ^ m * ρ := ⟨_, rfl⟩
  rw [← hL] at e2 e3 hL0
  -- `L s u = x u` and `L u = x s` give `L u (u - s²) = 0`
  have f1 : u * (L * s - x) = 0 := by linear_combination e2
  have f2 : L * s = x := sub_eq_zero.1 ((mul_eq_zero.1 f1).resolve_left hu)
  have f3 : L * (u - s ^ 2) = 0 := by linear_combination e3 - s * f2
  have f4 : u - s ^ 2 = 0 := (mul_eq_zero.1 f3).resolve_left hL0
  exact h3 (by rw [← h, sub_eq_zero.1 f4]; ring)

end Cases

/-- **Conductor seven from an odd scalar power.** Over a field of characteristic zero with cube roots, for an absolutely
irreducible, not projectively self-dual representation of the three-strand braid group on a three-dimensional space, finite
up to scalars, in which some odd power of `a` is a scalar: `aⁿ` is a scalar exactly when `7 ∣ n`. -/
theorem conductor_seven_of_odd [CharZero k] (hk : IsField k) (hcube : ∀ x : k, ∃ t : k, t ^ 3 = x) (hV : finrank k V = 3)
    {a b : V ≃ₗ[k] V} (hab : a * b * a = b * a * b) (hirr : IsIrreduciblePair a b) (hcom : HasScalarCommutant a b)
    (hfin : FiniteUpToScalars (Subgroup.closure {a, b})) (hdual : ¬ IsProjectivelySelfDual a b)
    (hodd : ∃ m : ℕ, ∃ x : k, ∀ v, (a ^ (2 * m + 1)) v = x • v) (n : ℤ) :
    (∃ x : k, ∀ v, (a ^ n) v = x • v) ↔ 7 ∣ n := by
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
  let H : AddSubgroup ℤ :=
    { carrier := {n | ∃ x : k, ∀ v, (a ^ n) v = x • v}
      zero_mem' := ⟨1, fun v => by simp⟩
      add_mem' := fun {m n} ⟨x, hx⟩ ⟨y, hy⟩ => ⟨y * x, fun v => by
        rw [zpow_add, LinearEquiv.mul_apply, hy, map_smul, hx, smul_smul]⟩
      neg_mem' := fun {n} ⟨x, hx⟩ => by
        obtain ⟨v₀, hv₀⟩ : ∃ v : V, v ≠ 0 := by
          haveI : Nontrivial V := Module.nontrivial_of_finrank_pos (R := k) (by rw [hV]; norm_num)
          exact exists_ne 0
        have hx0 : x ≠ 0 := fun h => hv₀ ((a ^ n).injective (by rw [hx, h, zero_smul, map_zero]))
        obtain ⟨y, hy⟩ := hk.mul_inv_cancel hx0
        refine ⟨y, fun v => (a ^ n).injective ?_⟩
        rw [← LinearEquiv.mul_apply, zpow_neg, mul_inv_cancel, map_smul, hx, smul_smul, mul_comm y, hy, one_smul]; rfl }
  have h7 : (7 : ℤ) ∈ H := by
    obtain ⟨x, hx⟩ := pow_seven N h4 h5
    exact ⟨x, fun v => by rw [haYX]; exact hx v⟩
  have h1' : (1 : ℤ) ∉ H := fun ⟨x, hx⟩ => not_scalar N ⟨x, fun v => by rw [← haYX]; simpa using hx v⟩
  change n ∈ H ↔ 7 ∣ n
  constructor
  · intro hn
    by_contra hd
    have hcop : IsCoprime (7 : ℤ) n := (Int.prime_ofNat_iff.2 (by norm_num)).coprime_iff_not_dvd.2 hd
    obtain ⟨x, y, hxy⟩ := hcop
    exact h1' (hxy ▸ H.add_mem (by simpa using H.zsmul_mem h7 x) (by simpa using H.zsmul_mem hn y))
  · rintro ⟨m, rfl⟩
    have := H.zsmul_mem h7 m
    rwa [smul_eq_mul, mul_comm] at this

/-- **Over `ℂ`.** An irreducible, not projectively self-dual representation of `B₃` on `ℂ³`, finite up to scalars, in which
some odd power of `a` is a scalar, has conductor `7`. -/
theorem conductor_seven_of_odd_complex {V : Type*} [AddCommGroup V] [Module ℂ V] (hV : finrank ℂ V = 3) {a b : V ≃ₗ[ℂ] V}
    (hab : a * b * a = b * a * b) (hirr : IsIrreduciblePair a b) (hfin : FiniteUpToScalars (Subgroup.closure {a, b}))
    (hdual : ¬ IsProjectivelySelfDual a b) (hodd : ∃ m : ℕ, ∃ x : ℂ, ∀ v, (a ^ (2 * m + 1)) v = x • v) (n : ℤ) :
    (∃ x : ℂ, ∀ v, (a ^ n) v = x • v) ↔ 7 ∣ n := by
  haveI : FiniteDimensional ℂ V := Module.finite_of_finrank_pos (by omega)
  exact conductor_seven_of_odd (Field.toIsField ℂ) (fun x => IsAlgClosed.exists_pow_nat_eq x (by norm_num)) hV hab hirr
    (scalarCommutant_of_irreducible hirr) hfin hdual hodd n

end MathlibExt.BraidThreeDimThree
