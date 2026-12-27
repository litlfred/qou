/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.MathlibExt.BraidThreeDimThree.NormalForm
import Mathlib.Data.Nat.Prime.Int
import Mathlib.Tactic.NormNum.Prime

/-!
# Primitive three-dimensional representations of the three-strand braid group

Let `k` be a field of characteristic zero and `a b a = b a b` in `GL(V)`, `dim V = 3`, absolutely irreducible, and finite up to
scalars. If the representation is primitive (no three independent lines are permuted by `a` and `b`) and not projectively
self-dual (no nondegenerate bilinear form is multiplied by the same scalar by `a` and by `b`), then `aⁿ` is a scalar if and only
if `7 ∣ n`. No classification of finite groups is used.
-/

set_option autoImplicit false

namespace MathlibExt.BraidThreeDimThree

open Module

variable {k V : Type*} [CommRing k] [AddCommGroup V] [Module k V]

/-- Three independent lines are permuted by `a` and by `b`. -/
def IsMonomialPair (a b : V ≃ₗ[k] V) : Prop :=
  ∃ w : Fin 3 → V, LinearIndependent k w ∧ ∃ π τ : Equiv.Perm (Fin 3),
    (∀ i, ∃ x : k, a (w i) = x • w (π i)) ∧ ∀ i, ∃ x : k, b (w i) = x • w (τ i)

/-- The representation is isomorphic to its dual up to a character: a nondegenerate bilinear form is multiplied by the same scalar
by `a` and by `b`. -/
def IsProjectivelySelfDual (a b : V ≃ₗ[k] V) : Prop :=
  ∃ β : V →ₗ[k] V →ₗ[k] k, (∀ v, (∀ w, β v w = 0) → v = 0) ∧ ∃ x : k,
    (∀ v w, β (a v) (a w) = x * β v w) ∧ ∀ v w, β (b v) (b w) = x * β v w

section Cases
variable {X Y : V ≃ₗ[k] V}

/-- Independence of three vectors from their coordinates. -/
theorem linearIndependent_of_coords (Ψ : V ≃ₗ[k] k × k × k) (w : Fin 3 → V)
    (h : ∀ x y z : k, x • Ψ (w 0) + y • Ψ (w 1) + z • Ψ (w 2) = 0 → x = 0 ∧ y = 0 ∧ z = 0) : LinearIndependent k w := by
  rw [Fintype.linearIndependent_iff]
  intro g hg
  rw [Fin.sum_univ_three] at hg
  have h1 := congrArg Ψ hg
  rw [map_add, map_add, map_smul, map_smul, map_smul, map_zero] at h1
  obtain ⟨h2, h3, h4⟩ := h _ _ _ h1
  intro i
  fin_cases i
  exacts [h2, h3, h4]

/-- The case `s u = c`, `u³ ≠ c s³`: the representation is monomial. -/
theorem monomial_of_eq [IsDomain k] (hk : IsField k) (N : NormalForm X Y) (h : N.s * N.u = N.c)
    (h3 : N.u ^ 3 ≠ N.c * N.s ^ 3) : IsMonomialPair (Y * X) (X * Y) := by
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
  have x2 : X (Y (Y w₀)) = (ρ * s) • Y w₀ := Ψ.injective (by
    rw [hX, map_smul, p1, p2]
    refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only [refl, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
    · linear_combination ρ * u * h
    · linear_combination -(ρ * s) * h
    · ring)
  have hus : u - s ^ 2 ≠ 0 := fun h0 => h3 (by
    have : u = s ^ 2 := sub_eq_zero.1 h0
    rw [← h, this]; ring)
  refine ⟨![w₀, Y w₀, Y (Y w₀)], linearIndependent_of_coords Ψ _ fun x y z hxyz => ?_, Equiv.swap 0 1, Equiv.swap 0 2, ?_, ?_⟩
  · change x • Ψ w₀ + y • Ψ (Y w₀) + z • Ψ (Y (Y w₀)) = 0 at hxyz
    rw [p0, p1, p2] at hxyz
    have e1 := congrArg Prod.fst hxyz
    have e2 := congrArg (fun t => t.2.1) hxyz
    have e3 := congrArg (fun t => t.2.2) hxyz
    simp only [Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Prod.fst_zero, Prod.snd_zero] at e1 e2 e3
    rw [← h] at e1 e2
    have f1 : u * (x + y * s + z * s ^ 2) = 0 := by linear_combination e2
    have f2 : x + y * s + z * s ^ 2 = 0 := (mul_eq_zero.1 f1).resolve_left hu
    have f3 : (u - s ^ 2) * y + s * (u - s ^ 2) * z = 0 := by linear_combination e3 - s * f2
    have f4 : (u - s ^ 2) * (y + s * z) = 0 := by linear_combination f3
    have f5 : y + s * z = 0 := (mul_eq_zero.1 f4).resolve_left hus
    have f6 : x = 0 := by linear_combination f2 - s * f5
    have f7 : s * u * (u - s ^ 2) * z = 0 := by linear_combination e1 - s * u * f6 - s ^ 2 * u * f5
    have f8 : z = 0 := (mul_eq_zero.1 f7).resolve_left (mul_ne_zero (mul_ne_zero hs hu) hus)
    exact ⟨f6, by rw [f8, mul_zero, add_zero] at f5; exact f5, f8⟩
  · intro i
    fin_cases i
    · exact ⟨ρ, show Y (X w₀) = ρ • Y w₀ by rw [x0, map_smul]⟩
    · exact ⟨ρ * si * c, show Y (X (Y w₀)) = (ρ * si * c) • w₀ by rw [x1, map_smul, y2, smul_smul]⟩
    · exact ⟨ρ * s, show Y (X (Y (Y w₀))) = (ρ * s) • Y (Y w₀) by rw [x2, map_smul]⟩
  · intro i
    fin_cases i
    · exact ⟨ρ * si, x1⟩
    · exact ⟨ρ * s, x2⟩
    · exact ⟨c * ρ, show X (Y (Y (Y w₀))) = (c * ρ) • w₀ by rw [y2, map_smul, x0, smul_smul]⟩

/-- The case `s = u = 0`: the representation is monomial. -/
theorem monomial_of_zero (N : NormalForm X Y) (hs : N.s = 0) (hu : N.u = 0) : IsMonomialPair (Y * X) (X * Y) := by
  obtain ⟨Ψ, c, ρ, s, u, hc, hρ, hX, hY⟩ := N
  dsimp only at hs hu
  subst hs hu
  obtain ⟨w₀, hw⟩ : ∃ w₀, w₀ = Ψ.symm (1, 0, 0) := ⟨_, rfl⟩
  have p0 : Ψ w₀ = (1, 0, 0) := by rw [hw, LinearEquiv.apply_symm_apply]
  have p1 : Ψ (Y w₀) = (0, 1, 0) := by rw [hY, p0, mul_zero]
  have p2 : Ψ (Y (Y w₀)) = (0, 0, 1) := by rw [hY, p1, mul_zero]
  have y2 : Y (Y (Y w₀)) = c • w₀ := Ψ.injective (by rw [hY, p2, map_smul, p0]; simp)
  have x0 : X w₀ = (-ρ) • w₀ := Ψ.injective (by rw [hX, map_smul, p0]; simp [refl])
  have x1 : X (Y w₀) = ρ • Y w₀ := Ψ.injective (by rw [hX, map_smul, p1]; simp [refl])
  have x2 : X (Y (Y w₀)) = ρ • Y (Y w₀) := Ψ.injective (by rw [hX, map_smul, p2]; simp [refl])
  refine ⟨![w₀, Y w₀, Y (Y w₀)], linearIndependent_of_coords Ψ _ fun x y z hxyz => ?_, finRotate 3, finRotate 3, ?_, ?_⟩
  · change x • Ψ w₀ + y • Ψ (Y w₀) + z • Ψ (Y (Y w₀)) = 0 at hxyz
    rw [p0, p1, p2] at hxyz
    simpa using hxyz
  · intro i
    fin_cases i
    · exact ⟨-ρ, show Y (X w₀) = (-ρ) • Y w₀ by rw [x0, map_smul]⟩
    · exact ⟨ρ, show Y (X (Y w₀)) = ρ • Y (Y w₀) by rw [x1, map_smul]⟩
    · exact ⟨ρ * c, show Y (X (Y (Y w₀))) = (ρ * c) • w₀ by rw [x2, map_smul, y2, smul_smul]⟩
  · intro i
    fin_cases i
    · exact ⟨ρ, x1⟩
    · exact ⟨ρ, x2⟩
    · exact ⟨c * -ρ, show X (Y (Y (Y w₀))) = (c * -ρ) • w₀ by rw [y2, map_smul, x0, smul_smul]⟩

/-- The symmetric form with Gram matrix `(-2, s, u; s, -2 μ, μ s; u, μ s, -2 μ²)`. -/
def gram (s u μ : k) : (k × k × k) →ₗ[k] (k × k × k) →ₗ[k] k :=
  LinearMap.mk₂ k (fun x y => -2 * (x.1 * y.1) + s * (x.1 * y.2.1 + x.2.1 * y.1) + u * (x.1 * y.2.2 + x.2.2 * y.1)
    - 2 * μ * (x.2.1 * y.2.1) + μ * s * (x.2.1 * y.2.2 + x.2.2 * y.2.1) - 2 * μ ^ 2 * (x.2.2 * y.2.2))
    (fun _ _ _ => by simp only [Prod.fst_add, Prod.snd_add]; ring)
    (fun _ _ _ => by simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring)
    (fun _ _ _ => by simp only [Prod.fst_add, Prod.snd_add]; ring)
    (fun _ _ _ => by simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring)

theorem gram_apply (s u μ : k) (x y : k × k × k) : gram s u μ x y =
    -2 * (x.1 * y.1) + s * (x.1 * y.2.1 + x.2.1 * y.1) + u * (x.1 * y.2.2 + x.2.2 * y.1)
    - 2 * μ * (x.2.1 * y.2.1) + μ * s * (x.2.1 * y.2.2 + x.2.2 * y.2.1) - 2 * μ ^ 2 * (x.2.2 * y.2.2) := rfl

/-- The case `u³ = c s³`, `s ≠ 0`: the representation is projectively self-dual. -/
theorem selfDual_of_eq [IsDomain k] [CharZero k] (hk : IsField k) (N : NormalForm X Y) (h : N.u ^ 3 = N.c * N.s ^ 3)
    (hs : N.s ≠ 0) (hirr : IsIrreduciblePair (Y * X) (X * Y)) : IsProjectivelySelfDual (Y * X) (X * Y) := by
  obtain ⟨Ψ, c, ρ, s, u, hc, hρ, hX, hY⟩ := N
  dsimp only at h hs
  obtain ⟨si, hsi⟩ := hk.mul_inv_cancel hs
  obtain ⟨t, ht⟩ : ∃ t, t = u * si := ⟨_, rfl⟩
  have hu : u = t * s := by rw [ht]; linear_combination -u * hsi
  have ht3 : t ^ 3 = c := by
    have h1 : s ^ 3 * (t ^ 3 - c) = 0 := by rw [hu] at h; linear_combination h
    exact sub_eq_zero.1 ((mul_eq_zero.1 h1).resolve_left (pow_ne_zero 3 hs))
  subst hu
  let β : V →ₗ[k] V →ₗ[k] k := (gram s (t * s) (t ^ 2)).compl₁₂ (Ψ : V →ₗ[k] k × k × k) (Ψ : V →ₗ[k] k × k × k)
  have hβ : ∀ v w, β v w = gram s (t * s) (t ^ 2) (Ψ v) (Ψ w) := fun _ _ => rfl
  have hβX : ∀ v w, β (X v) (X w) = ρ ^ 2 * β v w := fun v w => by
    rw [hβ, hβ, hX, hX, gram_apply, gram_apply]
    simp only [refl, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
    ring
  have hβY : ∀ v w, β (Y v) (Y w) = t ^ 2 * β v w := fun v w => by
    rw [hβ, hβ, hY, hY, gram_apply, gram_apply, ← ht3]
    ring
  have ha : ∀ v w, β ((Y * X) v) ((Y * X) w) = t ^ 2 * ρ ^ 2 * β v w := fun v w => by
    change β (Y (X v)) (Y (X w)) = _
    rw [hβY, hβX, mul_assoc]
  have hb : ∀ v w, β ((X * Y) v) ((X * Y) w) = t ^ 2 * ρ ^ 2 * β v w := fun v w => by
    change β (X (Y v)) (X (Y w)) = _
    rw [hβX, hβY]; ring
  refine ⟨β, ?_, t ^ 2 * ρ ^ 2, ha, hb⟩
  -- the kernel is invariant
  have hker : ∀ g : V ≃ₗ[k] V, (∀ v w, β (g v) (g w) = t ^ 2 * ρ ^ 2 * β v w) →
      ∀ v ∈ LinearMap.ker β, g v ∈ LinearMap.ker β := fun g hg v hv => by
    rw [LinearMap.mem_ker] at hv ⊢
    refine LinearMap.ext fun w => ?_
    rw [← g.apply_symm_apply w, hg, hv]; simp
  intro v hv
  rcases hirr (LinearMap.ker β) (hker _ ha) (hker _ hb) with h1 | h1
  · have : v ∈ LinearMap.ker β := LinearMap.mem_ker.2 (LinearMap.ext hv)
    rwa [h1, Submodule.mem_bot] at this
  · exfalso
    have h2 : Ψ.symm (1, 0, 0) ∈ LinearMap.ker β := h1 ▸ Submodule.mem_top
    have h3 := congrArg (fun f : V →ₗ[k] k => f (Ψ.symm (1, 0, 0))) (LinearMap.mem_ker.1 h2)
    change β _ _ = 0 at h3
    rw [hβ, LinearEquiv.apply_symm_apply, gram_apply] at h3
    simp at h3

/-- The case `s u = 2 c`, `s³ c + u³ = -5 c²`: the seventh power of `Y X` is a scalar. -/
theorem pow_seven [IsDomain k] (N : NormalForm X Y) (h1 : N.s * N.u = 2 * N.c) (h2 : N.s ^ 3 * N.c + N.u ^ 3 = -5 * N.c ^ 2) :
    ∃ x : k, ∀ v, ((Y * X) ^ 7) v = x • v := by
  obtain ⟨Ψ, c, ρ, s, u, hc, hρ, hX, hY⟩ := N
  dsimp only at h1 h2
  have h3 : s ^ 4 + 5 * c * s + 2 * u ^ 2 = 0 := by
    have : c * (s ^ 4 + 5 * c * s + 2 * u ^ 2) = 0 := by linear_combination s * h2 - u ^ 2 * h1
    exact (mul_eq_zero.1 this).resolve_left hc
  let T : (k × k × k) → k × k × k := fun p => (c * p.2.2, -p.1 + s * p.2.1 + u * p.2.2, p.2.1)
  have hT : ∀ v, Ψ ((Y * X) v) = ρ • T (Ψ v) := fun v => by
    change Ψ (Y (X v)) = _
    rw [hY, hX]
    refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only [T, refl, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
    ring
  have hTs : ∀ (x : k) p, T (x • p) = x • T p := fun x p => by
    refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only [T, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] <;> ring
  have hTn : ∀ (n : ℕ) v, Ψ (((Y * X) ^ n) v) = ρ ^ n • T^[n] (Ψ v) := fun n => by
    induction n with
    | zero => intro v; simp
    | succ n ih =>
      intro v
      rw [pow_succ', Function.iterate_succ_apply', LinearEquiv.mul_apply, hT, ih, hTs, smul_smul, pow_succ']
  have h7 : ∀ p, T^[7] p = (c ^ 2 * s + c * u ^ 2) • p := fun p => by
    have key : ∀ q : k × k × k → k, (∀ p, q (T (T (T p))) = s * q (T (T p)) + u * q (T p) - c * q p) →
        q (T (T (T (T (T (T (T p))))))) = (c ^ 2 * s + c * u ^ 2) * q p := fun q hq => by
      have e3 := hq p
      have e4 := hq (T p)
      have e5 := hq (T (T p))
      have e6 := hq (T (T (T p)))
      have e7 := hq (T (T (T (T p))))
      rw [e7, e6, e5, e4, e3]
      linear_combination (((4 * s ^ 2 + u) * q (T (T p)) + (2 * c + s ^ 3 + 3 * s * u) * q (T p)
        + (-3 * c * s + u ^ 2) * q p)) * h1 + (q (T p) - s * q p) * h2 + s * q (T (T p)) * h3
    change T (T (T (T (T (T (T p)))))) = _
    refine Prod.ext ?_ (Prod.ext ?_ ?_)
    · exact key (fun p => p.1) fun p => by simp only [T]; ring
    · exact key (fun p => p.2.1) fun p => by simp only [T]; ring
    · exact key (fun p => p.2.2) fun p => by simp only [T]; ring
  refine ⟨ρ ^ 7 * (c ^ 2 * s + c * u ^ 2), fun v => Ψ.injective ?_⟩
  rw [hTn, h7, map_smul, smul_smul]

/-- `Y X` is not a scalar. -/
theorem not_scalar [Nontrivial k] (N : NormalForm X Y) : ¬ ∃ x : k, ∀ v, (Y * X) v = x • v := by
  obtain ⟨Ψ, c, ρ, s, u, hc, hρ, hX, hY⟩ := N
  rintro ⟨x, hx⟩
  have h := congrArg Ψ (hx (Ψ.symm (1, 0, 0)))
  change Ψ (Y (X _)) = _ at h
  rw [hY, hX, map_smul, LinearEquiv.apply_symm_apply] at h
  have h1 := congrArg (fun t => t.2.1) h
  simp [refl] at h1
  exact hρ h1

end Cases

/-- **Conductor seven.** An absolutely irreducible, primitive representation of the three-strand braid group on a
three-dimensional space over a field of characteristic zero, with finite projective image and not projectively self-dual: the
image of a standard generator has projective order `7`. -/
theorem conductor_seven [CharZero k] (hk : IsField k) (hV : finrank k V = 3) {a b : V ≃ₗ[k] V} (hab : a * b * a = b * a * b)
    (hirr : IsIrreduciblePair a b) (hcom : HasScalarCommutant a b) (hfin : FiniteUpToScalars (Subgroup.closure {a, b}))
    (hprim : ¬ IsMonomialPair a b) (hdual : ¬ IsProjectivelySelfDual a b) (n : ℤ) :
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
  rw [haYX, hbXY] at hirr hprim hdual
  have h3 : N.u ^ 3 ≠ N.c * N.s ^ 3 := fun h => by
    by_cases hs : N.s = 0
    · refine hprim (monomial_of_zero N hs ?_)
      rw [hs] at h
      exact pow_eq_zero_iff (three_ne_zero) |>.1 (by rw [h]; ring)
    · exact hdual (selfDual_of_eq hk N h hs hirr)
  have h1 : N.s * N.u ≠ N.c := fun h => hprim (monomial_of_eq hk N h h3)
  obtain ⟨h4, h5⟩ := (hpar.resolve_left h1).resolve_left h3
  -- the powers of `a` that are scalars form a subgroup of `ℤ`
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

end MathlibExt.BraidThreeDimThree
