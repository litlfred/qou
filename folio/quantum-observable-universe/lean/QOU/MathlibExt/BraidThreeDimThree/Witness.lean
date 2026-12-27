/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.MathlibExt.BraidThreeDimThree.ConductorSeven

/-!
# A representation of conductor seven

Over a field of characteristic zero with an element `θ`, `θ² = θ - 2`, the parameters `s = θ`, `u = 1 - θ`, `c = ρ = 1` satisfy all
hypotheses of `conductor_seven`. The orbit of the root has `42` elements, and they are listed.
-/

set_option autoImplicit false

namespace MathlibExt.BraidThreeDimThree

open Module

section List

/-- Integers `m + n θ` as pairs. -/
abbrev Pt := (ℤ × ℤ) × (ℤ × ℤ) × (ℤ × ℤ)

/-- Multiplication by `θ`. -/
def thMul (a : ℤ × ℤ) : ℤ × ℤ := (-2 * a.2, a.1 + a.2)

/-- The reflection on integer coordinates. -/
def reflZ (v : Pt) : Pt := (-v.1 + thMul v.2.1 + (v.2.2 - thMul v.2.2), v.2.1, v.2.2)

/-- The cyclic permutation on integer coordinates. -/
def cycZ (v : Pt) : Pt := (v.2.2, v.1, v.2.1)

/-- One root out of each pair of opposite roots. -/
def halfOrbit : List Pt :=
  [((1, 0), (0, 0), (0, 0)), ((0, 0), (1, 0), (0, 0)), ((0, 1), (1, 0), (0, 0)), ((0, 0), (0, 0), (1, 0)),
   ((0, 0), (0, 1), (1, 0)), ((1, -1), (0, 0), (1, 0)), ((-1, 0), (0, 1), (1, 0)), ((1, 0), (0, 0), (0, 1)),
   ((1, 0), (1, -1), (0, 0)), ((1, 0), (-1, 0), (0, 1)), ((0, 0), (1, 0), (1, -1)), ((1, -1), (-1, 0), (0, 1)),
   ((0, 1), (1, 0), (-1, 0)), ((-1, 0), (1, 0), (1, -1)), ((0, 1), (1, -1), (-1, 0)), ((-1, 1), (1, 0), (-1, 0)),
   ((1, 0), (1, -1), (-1, 0)), ((-1, 0), (0, 1), (1, -1)), ((-2, 0), (0, 1), (1, -1)), ((1, -1), (-2, 0), (0, 1)),
   ((0, 1), (1, -1), (-2, 0))]

/-- The `42` roots. -/
def orbitZ : List Pt := halfOrbit ++ halfOrbit.map fun v => -v

theorem orbitZ_closed : ∀ v ∈ orbitZ, reflZ v ∈ orbitZ ∧ cycZ v ∈ orbitZ := by decide +kernel

end List

variable {k : Type*} [CommRing k]

/-- The value of an integer pair. -/
def ev (θ : k) (a : ℤ × ℤ) : k := a.1 + a.2 * θ

/-- The value of a triple of integer pairs. -/
def ev3 (θ : k) (v : Pt) : k × k × k := (ev θ v.1, ev θ v.2.1, ev θ v.2.2)

theorem reach_subset {θ : k} (hθ : θ ^ 2 = θ - 2) {v : k × k × k} (hv : Reach θ (1 - θ) v) : ∃ z ∈ orbitZ, v = ev3 θ z := by
  induction hv with
  | base => exact ⟨((1, 0), (0, 0), (0, 0)), by decide, by simp [ev3, ev]⟩
  | cyc _ ih =>
    obtain ⟨z, hz, rfl⟩ := ih
    exact ⟨cycZ z, (orbitZ_closed z hz).2, rfl⟩
  | refl _ ih =>
    obtain ⟨z, hz, rfl⟩ := ih
    refine ⟨reflZ z, (orbitZ_closed z hz).1, Prod.ext ?_ rfl⟩
    simp only [refl, ev3, ev, reflZ, thMul, Prod.fst_add, Prod.snd_add, Prod.fst_neg, Prod.snd_neg, Prod.fst_sub, Prod.snd_sub]
    push_cast
    linear_combination (z.2.1.2 - z.2.2.2 : k) * hθ

theorem reach_finite_witness {θ : k} (hθ : θ ^ 2 = θ - 2) : {v | Reach θ (1 - θ) v}.Finite :=
  ((orbitZ.map (ev3 θ)).finite_toSet).subset fun v hv => by
    obtain ⟨z, hz, h⟩ := reach_subset hθ hv
    exact List.mem_map.2 ⟨z, hz, h.symm⟩

/-- The reflection as an automorphism. -/
def reflL (s u : k) : (k × k × k) ≃ₗ[k] k × k × k where
  toFun := refl s u
  invFun := refl s u
  left_inv := refl_refl s u
  right_inv := refl_refl s u
  map_add' x y := by refine Prod.ext ?_ rfl; simp only [refl, Prod.fst_add, Prod.snd_add]; ring
  map_smul' t x := by
    refine Prod.ext ?_ rfl; simp only [refl, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, RingHom.id_apply]; ring

/-- The cyclic permutation as an automorphism. -/
def cycL (k : Type*) [CommRing k] : (k × k × k) ≃ₗ[k] k × k × k where
  toFun := cyc
  invFun v := cyc (cyc v)
  left_inv _ := rfl
  right_inv _ := rfl
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem reflL_sq (s u : k) : reflL s u * reflL s u = 1 := LinearEquiv.ext (refl_refl s u)
theorem cycL_cube : cycL k * cycL k * cycL k = 1 := rfl

theorem inv_reflL (s u : k) : (reflL s u)⁻¹ = reflL s u := inv_eq_of_mul_eq_one_left (reflL_sq s u)
theorem inv_cycL : (cycL k)⁻¹ = cycL k * cycL k := inv_eq_of_mul_eq_one_left cycL_cube

/-- Every vector is a combination of the root and its two images. -/
theorem triple_eq (v : k × k × k) :
    v = v.1 • ((1, 0, 0) : k × k × k) + v.2.1 • ((0, 1, 0) : k × k × k) + v.2.2 • ((0, 0, 1) : k × k × k) := by
  refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp

/-- A linear map is determined by its values at the root and its two images. -/
theorem finite_of_finite_orbit {s u : k} (h : {v | Reach s u v}.Finite) :
    FiniteUpToScalars (Subgroup.closure {cycL k * reflL s u, reflL s u * cycL k}) := by
  have h1 : ∀ g ∈ Subgroup.closure {cycL k * reflL s u, reflL s u * cycL k}, ∀ v, Reach s u v → Reach s u (g v) := by
    intro g hg
    induction hg using Subgroup.closure_induction'' with
    | one => exact fun v hv => hv
    | mem x hx =>
      rcases hx with rfl | rfl
      · exact fun v hv => hv.refl.cyc
      · exact fun v hv => hv.cyc.refl
    | inv_mem x hx =>
      rcases hx with rfl | rfl
      · rw [mul_inv_rev, inv_reflL, inv_cycL]; exact fun v hv => hv.cyc.cyc.refl
      · rw [mul_inv_rev, inv_reflL, inv_cycL]; exact fun v hv => hv.refl.cyc.cyc
    | mul x y _ _ h1 h2 => exact fun v hv => h1 _ (h2 _ hv)
  let q : ((k × k × k) →ₗ[k] k × k × k) → (k × k × k) × (k × k × k) × (k × k × k) := fun f => (f (1, 0, 0), f (0, 1, 0), f (0, 0, 1))
  have hq : Function.Injective q := fun f g hfg => by
    simp only [q, Prod.mk.injEq] at hfg
    refine LinearMap.ext fun v => ?_
    rw [triple_eq v]
    simp only [map_add, map_smul, hfg.1, hfg.2.1, hfg.2.2]
  refine ⟨q ⁻¹' ({v | Reach s u v} ×ˢ {v | Reach s u v} ×ˢ {v | Reach s u v}), (h.prod (h.prod h)).preimage hq.injOn, fun g hg =>
    ⟨1, g, ⟨h1 g hg _ .base, h1 g hg _ (Reach.base.cyc), h1 g hg _ (Reach.base.cyc.cyc)⟩, (one_smul _ _).symm⟩⟩

/-- The normal form of the example is the identity. -/
def witnessForm [Nontrivial k] (s u : k) : NormalForm (reflL s u) (cycL k) where
  Ψ := LinearEquiv.refl k _
  c := 1
  ρ := 1
  s := s
  u := u
  c_ne := one_ne_zero
  ρ_ne := one_ne_zero
  hX v := (one_smul k (refl s u v)).symm
  hY v := by
    change (v.2.2, v.1, v.2.1) = (1 * v.2.2, v.1, v.2.1)
    rw [one_mul]

section Example
variable {θ : k}

theorem irreducible_witness [IsDomain k] [CharZero k] (hk : IsField k) (hθ : θ ^ 2 = θ - 2) :
    IsIrreduciblePair (cycL k * reflL θ (1 - θ)) (reflL θ (1 - θ) * cycL k) := by
  intro W ha hb
  have hab : ∀ v ∈ W, cyc (cyc v) ∈ W := fun v hv => by
    have : (cycL k * reflL θ (1 - θ)) ((reflL θ (1 - θ) * cycL k) v) = cyc (cyc v) :=
      congrArg cyc (refl_refl θ (1 - θ) (cyc v))
    exact this ▸ ha _ (hb _ hv)
  have hY : ∀ v ∈ W, cyc v ∈ W := fun v hv => hab _ (hab _ hv)
  have hX : ∀ v ∈ W, refl θ (1 - θ) v ∈ W := fun v hv => hab _ (ha _ hv)
  have key : ∀ v ∈ W, (-2 * v.1 + θ * v.2.1 + (1 - θ) * v.2.2) • ((1, 0, 0) : k × k × k) ∈ W := fun v hv => by
    convert W.sub_mem (hX v hv) hv using 1
    refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only [refl, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Prod.fst_sub,
      Prod.snd_sub] <;> ring
  by_cases h : ((1, 0, 0) : k × k × k) ∈ W
  · right
    refine eq_top_iff.2 fun v _ => ?_
    rw [triple_eq v]
    exact W.add_mem (W.add_mem (W.smul_mem _ h) (W.smul_mem _ (hY _ h))) (W.smul_mem _ (hY _ (hY _ h)))
  · left
    refine eq_bot_iff.2 fun v hv => ?_
    have h0 : ∀ w ∈ W, -2 * w.1 + θ * w.2.1 + (1 - θ) * w.2.2 = 0 := fun w hw => by
      by_contra hne
      obtain ⟨t, ht⟩ := hk.mul_inv_cancel hne
      apply h
      have := W.smul_mem t (key w hw)
      rwa [smul_smul, mul_comm t, ht, one_smul] at this
    obtain ⟨p, q, r⟩ := v
    have e1 := h0 _ hv
    have e2 := h0 _ (hY _ hv)
    have e3 := h0 _ (hY _ (hY _ hv))
    simp only [cyc] at e1 e2 e3
    rw [Submodule.mem_bot]
    refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only [Prod.fst_zero, Prod.snd_zero]
    · linear_combination (-2) * e1 + (θ) * e2 + (1 - θ) * e3 - (2 * p - q - r) * hθ
    · linear_combination (θ) * e1 + (1 - θ) * e2 + (-2) * e3 - (2 * q - p - r) * hθ
    · linear_combination (1 - θ) * e1 + (-2) * e2 + (θ) * e3 - (2 * r - p - q) * hθ

theorem scalarCommutant_witness [IsDomain k] [CharZero k] :
    HasScalarCommutant (cycL k * reflL θ (1 - θ)) (reflL θ (1 - θ) * cycL k) := by
  intro z ha hb
  have hab : ∀ v, z (cyc (cyc v)) = cyc (cyc (z v)) := fun v => by
    have h : ∀ v, (cycL k * reflL θ (1 - θ)) ((reflL θ (1 - θ) * cycL k) v) = cyc (cyc v) := fun v =>
      congrArg cyc (refl_refl θ (1 - θ) (cyc v))
    rw [← h, ha, hb, h]
  have hY : ∀ v, z (cyc v) = cyc (z v) := fun v =>
    calc z (cyc v) = z (cyc (cyc (cyc (cyc v)))) := rfl
      _ = cyc (cyc (z (cyc (cyc v)))) := hab _
      _ = cyc (cyc (cyc (cyc (z v)))) := by rw [hab]
  have hX : ∀ v, z (refl θ (1 - θ) v) = refl θ (1 - θ) (z v) := fun v => by
    have h : ∀ v, cyc (cyc ((cycL k * reflL θ (1 - θ)) v)) = refl θ (1 - θ) v := fun _ => rfl
    rw [← h, hab, ha, h]
  have h1 := hX (1, 0, 0)
  have h2 : refl θ (1 - θ) ((1, 0, 0) : k × k × k) = -(1, 0, 0) := by simp [refl]
  rw [h2, map_neg] at h1
  have e2 := congrArg (fun t => t.2.1) h1
  have e3 := congrArg (fun t => t.2.2) h1
  simp only [refl, Prod.snd_neg, Prod.fst_neg] at e2 e3
  have two : (2 : k) ≠ 0 := two_ne_zero
  have f2 : (z (1, 0, 0)).2.1 = 0 := (mul_eq_zero.1 (by linear_combination -e2 : (2 : k) * (z (1, 0, 0)).2.1 = 0)).resolve_left two
  have f3 : (z (1, 0, 0)).2.2 = 0 := (mul_eq_zero.1 (by linear_combination -e3 : (2 : k) * (z (1, 0, 0)).2.2 = 0)).resolve_left two
  have g1 : z (1, 0, 0) = (z (1, 0, 0)).1 • ((1, 0, 0) : k × k × k) := by
    refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp [f2, f3]
  have g2 : z (0, 1, 0) = (z (1, 0, 0)).1 • ((0, 1, 0) : k × k × k) := by
    have := hY (1, 0, 0)
    rw [g1] at this
    exact this.trans (by simp [cyc])
  have g3 : z (0, 0, 1) = (z (1, 0, 0)).1 • ((0, 0, 1) : k × k × k) := by
    have := hY (0, 1, 0)
    rw [g2] at this
    exact this.trans (by simp [cyc])
  refine ⟨(z (1, 0, 0)).1, fun v => ?_⟩
  conv_lhs => rw [triple_eq v]
  rw [map_add, map_add, map_smul, map_smul, map_smul, g2, g3]
  nth_rewrite 1 [g1]
  refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp [mul_comm]

/-- An irreducible pair whose generators have a scalar seventh power is not monomial. -/
theorem not_monomial_of_pow_seven {V : Type*} [AddCommGroup V] [Module k V] [IsDomain k] {a b : V ≃ₗ[k] V}
    (hirr : IsIrreduciblePair a b) (ha : ∃ x : k, ∀ v, (a ^ 7) v = x • v) (hb : ∃ x : k, ∀ v, (b ^ 7) v = x • v) :
    ¬ IsMonomialPair a b := by
  rintro ⟨w, hw, π, τ, h1, h2⟩
  have key : ∀ (g : V ≃ₗ[k] V) (π : Equiv.Perm (Fin 3)), (∃ x : k, ∀ v, (g ^ 7) v = x • v) →
      (∀ i, ∃ x : k, g (w i) = x • w (π i)) → ∀ i, ∃ x : k, g (w i) = x • w i := by
    intro g π ⟨x, hx⟩ h
    have hn : ∀ (n : ℕ) i, ∃ y : k, (g ^ n) (w i) = y • w ((π ^ n) i) := fun n => by
      induction n with
      | zero => exact fun i => ⟨1, (one_smul _ _).symm⟩
      | succ n ih =>
        intro i
        obtain ⟨y, hy⟩ := ih i
        obtain ⟨t, ht⟩ := h ((π ^ n) i)
        refine ⟨y * t, ?_⟩
        rw [pow_succ', LinearEquiv.mul_apply, hy, map_smul, ht, smul_smul, pow_succ']; rfl
    have h7 : π ^ 7 = 1 := Equiv.ext fun i => by
      obtain ⟨y, hy⟩ := hn 7 i
      by_contra hne'
      have hne : (π ^ 7) i ≠ i := hne'
      have h3 : x • w i = y • w ((π ^ 7) i) := (hx _).symm.trans hy
      have h4 : x = 0 := by
        have h5 := (Fintype.linearIndependent_iff.1 hw) (fun j => (if j = i then x else 0) - if j = (π ^ 7) i then y else 0) (by
          simp only [sub_smul, ite_smul, zero_smul, Finset.sum_sub_distrib, Finset.sum_ite_eq', Finset.mem_univ, if_true]
          rw [h3, sub_self]) i
        rw [if_pos rfl, if_neg (Ne.symm hne), sub_zero] at h5
        exact h5
      have h6 := hx (w i)
      rw [h4, zero_smul] at h6
      exact hw.ne_zero i ((g ^ 7).injective (by rw [h6, map_zero]))
    have h1 : π = 1 := by
      have : ∀ π : Equiv.Perm (Fin 3), π ^ 7 = 1 → π = 1 := by decide +kernel
      exact this π h7
    intro i
    have := h i
    rwa [h1] at this
  have ha' := key a π ha h1
  have hb' := key b τ hb h2
  have hinv : ∀ g : V ≃ₗ[k] V, (∃ x : k, g (w 0) = x • w 0) → ∀ v ∈ Submodule.span k {w 0}, g v ∈ Submodule.span k {w 0} := by
    rintro g ⟨x, hx⟩ v hv
    obtain ⟨t, rfl⟩ := Submodule.mem_span_singleton.1 hv
    rw [map_smul, hx]
    exact Submodule.smul_mem _ _ (Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self _))
  rcases hirr _ (hinv a (ha' 0)) (hinv b (hb' 0)) with h | h
  · exact hw.ne_zero 0 (Submodule.span_singleton_eq_bot.1 h)
  · have h3 : w 1 ∈ Submodule.span k {w 0} := h ▸ Submodule.mem_top
    obtain ⟨t, ht⟩ := Submodule.mem_span_singleton.1 h3
    have h5 := (Fintype.linearIndependent_iff.1 hw) ![t, -1, 0] (by
      rw [Fin.sum_univ_three]
      change t • w 0 + (-1 : k) • w 1 + (0 : k) • w 2 = 0
      rw [ht]; module) 1
    exact one_ne_zero (neg_eq_zero.1 h5)

theorem not_selfDual_witness [IsDomain k] [CharZero k] (hθ : θ ^ 2 = θ - 2) :
    ¬ IsProjectivelySelfDual (cycL k * reflL θ (1 - θ)) (reflL θ (1 - θ) * cycL k) := by
  rintro ⟨β, hnd, x, ha, hb⟩
  have two : (2 : k) ≠ 0 := two_ne_zero
  -- the multipliers of `Y` and `X`
  have hYY : ∀ v w, β (cyc (cyc v)) (cyc (cyc w)) = x ^ 2 * β v w := fun v w => by
    have h : ∀ v, (cycL k * reflL θ (1 - θ)) ((reflL θ (1 - θ) * cycL k) v) = cyc (cyc v) := fun v =>
      congrArg cyc (refl_refl θ (1 - θ) (cyc v))
    rw [← h, ← h, ha, hb]; ring
  have hY : ∀ v w, β (cyc v) (cyc w) = x ^ 4 * β v w := fun v w =>
    calc β (cyc v) (cyc w) = β (cyc (cyc (cyc (cyc v)))) (cyc (cyc (cyc (cyc w)))) := rfl
      _ = x ^ 2 * β (cyc (cyc v)) (cyc (cyc w)) := hYY _ _
      _ = x ^ 4 * β v w := by rw [hYY]; ring
  have hX : ∀ v w, β (refl θ (1 - θ) v) (refl θ (1 - θ) w) = x ^ 3 * β v w := fun v w => by
    have h : ∀ v, cyc (cyc ((cycL k * reflL θ (1 - θ)) v)) = refl θ (1 - θ) v := fun _ => rfl
    rw [← h, ← h, hYY, ha]; ring
  obtain ⟨e₀, he0⟩ : ∃ e₀ : k × k × k, e₀ = (1, 0, 0) := ⟨_, rfl⟩
  obtain ⟨e₁, he1⟩ : ∃ e₁ : k × k × k, e₁ = (0, 1, 0) := ⟨_, rfl⟩
  obtain ⟨e₂, he2⟩ : ∃ e₂ : k × k × k, e₂ = (0, 0, 1) := ⟨_, rfl⟩
  have c0 : cyc e₀ = e₁ := by rw [he0, he1]; rfl
  have c1 : cyc e₁ = e₂ := by rw [he1, he2]; rfl
  have c2 : cyc e₂ = e₀ := by rw [he2, he0]; rfl
  have r0 : refl θ (1 - θ) e₀ = -e₀ := by rw [he0]; simp [refl]
  have r1 : refl θ (1 - θ) e₁ = e₁ + θ • e₀ := by rw [he0, he1]; simp [refl]
  have r2 : refl θ (1 - θ) e₂ = e₂ + (1 - θ) • e₀ := by rw [he0, he2]; simp [refl]
  have hv : ∀ v : k × k × k, v = v.1 • e₀ + v.2.1 • e₁ + v.2.2 • e₂ := fun v => by rw [he0, he1, he2]; exact triple_eq v
  have ne0 : e₀ ≠ 0 := fun h => by rw [he0] at h; exact one_ne_zero (congrArg Prod.fst h)
  have ext0 : ∀ v, β v e₀ = 0 → β v e₁ = 0 → β v e₂ = 0 → v = 0 := fun v h0 h1 h2 => hnd v fun w => by
    rw [hv w, map_add, map_add, map_smul, map_smul, map_smul, h0, h1, h2]; simp
  -- relations
  have y00 : β e₁ e₁ = x ^ 4 * β e₀ e₀ := by have := hY e₀ e₀; rwa [c0] at this
  have y11 : β e₂ e₂ = x ^ 4 * β e₁ e₁ := by have := hY e₁ e₁; rwa [c1] at this
  have y01 : β e₁ e₂ = x ^ 4 * β e₀ e₁ := by have := hY e₀ e₁; rwa [c0, c1] at this
  have y12 : β e₂ e₀ = x ^ 4 * β e₁ e₂ := by have := hY e₁ e₂; rwa [c1, c2] at this
  have y20 : β e₀ e₁ = x ^ 4 * β e₂ e₀ := by have := hY e₂ e₀; rwa [c2, c0] at this
  have y10 : β e₂ e₁ = x ^ 4 * β e₁ e₀ := by have := hY e₁ e₀; rwa [c1, c0] at this
  have y21 : β e₀ e₂ = x ^ 4 * β e₂ e₁ := by have := hY e₂ e₁; rwa [c2, c1] at this
  have y02 : β e₁ e₀ = x ^ 4 * β e₀ e₂ := by have := hY e₀ e₂; rwa [c0, c2] at this
  have x00 : β e₀ e₀ = x ^ 3 * β e₀ e₀ := by have := hX e₀ e₀; rw [r0] at this; simpa using this
  have x10 : -(β e₁ e₀ + θ * β e₀ e₀) = x ^ 3 * β e₁ e₀ := by have := hX e₁ e₀; rw [r0, r1] at this; simp at this; linear_combination this
  have x01 : -(β e₀ e₁ + θ * β e₀ e₀) = x ^ 3 * β e₀ e₁ := by have := hX e₀ e₁; rw [r0, r1] at this; simp at this; linear_combination this
  have x20 : -(β e₂ e₀ + (1 - θ) * β e₀ e₀) = x ^ 3 * β e₂ e₀ := by
    have := hX e₂ e₀; rw [r0, r2] at this
    simp at this; linear_combination this
  have x02 : -(β e₀ e₂ + (1 - θ) * β e₀ e₀) = x ^ 3 * β e₀ e₂ := by
    have := hX e₀ e₂; rw [r0, r2] at this
    simp at this; linear_combination this
  have x11 : β e₁ e₁ + θ * β e₀ e₁ + θ * (β e₁ e₀ + θ * β e₀ e₀) = x ^ 3 * β e₁ e₁ := by
    have := hX e₁ e₁; rw [r1] at this
    simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul] at this
    linear_combination this
  by_cases hg : β e₀ e₀ = 0
  · -- the form is skew, and a skew form on three coordinates is degenerate
    have hθ0 : θ ≠ 0 := fun h => two (by rw [h] at hθ; linear_combination hθ)
    have g11 : β e₁ e₁ = 0 := by rw [y00, hg, mul_zero]
    have g22 : β e₂ e₂ = 0 := by rw [y11, g11, mul_zero]
    have s01 : β e₁ e₀ = -β e₀ e₁ := by
      have : θ * (β e₀ e₁ + β e₁ e₀) = 0 := by
        rw [hg, g11] at x11
        linear_combination x11
      linear_combination (mul_eq_zero.1 this).resolve_left hθ0
    have s12 : β e₂ e₁ = -β e₁ e₂ := by rw [y10, s01, y01]; ring
    have s20 : β e₀ e₂ = -β e₂ e₀ := by rw [y21, s12, y12]; ring
    have h0 : β e₁ e₂ • e₀ + β e₂ e₀ • e₁ + β e₀ e₁ • e₂ = 0 := by
      apply ext0 <;> simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul]
      · rw [hg, s01]; ring
      · rw [g11, s12]; ring
      · rw [g22, s20]; ring
    rw [he0, he1, he2] at h0
    have h1 := congrArg (fun t => t.2.1) h0
    have h2 := congrArg (fun t => t.2.2) h0
    simp at h1 h2
    rw [← he0, ← he2] at h1
    rw [← he0, ← he1] at h2
    exact ne0 (ext0 e₀ hg h2 (by rw [s20, h1, neg_zero]))
  · -- the parameters would satisfy `(1 - θ)³ = θ³`
    have hm : x ^ 3 = 1 := by
      have : β e₀ e₀ * (x ^ 3 - 1) = 0 := by linear_combination -x00
      linear_combination (mul_eq_zero.1 this).resolve_left hg
    have t01 : 2 * β e₀ e₁ = -(θ * β e₀ e₀) := by rw [hm] at x01; linear_combination -x01
    have t20 : 2 * β e₂ e₀ = -((1 - θ) * β e₀ e₀) := by rw [hm] at x20; linear_combination -x20
    have q1 : β e₂ e₀ = x ^ 8 * β e₀ e₁ := by rw [y12, y01]; ring
    have q2 : (1 - θ) = x ^ 8 * θ := by
      have : β e₀ e₀ * ((1 - θ) - x ^ 8 * θ) = 0 := by linear_combination t20 - x ^ 8 * t01 - 2 * q1
      linear_combination (mul_eq_zero.1 this).resolve_left hg
    have q3 : (1 - θ) ^ 3 = θ ^ 3 := by
      rw [q2]
      calc (x ^ 8 * θ) ^ 3 = (x ^ 3) ^ 8 * θ ^ 3 := by ring
        _ = θ ^ 3 := by rw [hm]; ring
    have q4 : 2 * θ - 1 = 0 := by linear_combination q3 + (2 * θ - 1) * hθ
    have q5 : (7 : k) = 0 := by linear_combination 4 * hθ - (2 * θ - 1) * q4
    exact (by norm_num : (7 : k) ≠ 0) q5

/-- **The hypotheses of `conductor_seven` hold together.** -/
theorem witness [IsDomain k] [CharZero k] (hk : IsField k) (hθ : θ ^ 2 = θ - 2) : ∃ a b : (k × k × k) ≃ₗ[k] k × k × k,
    a * b * a = b * a * b ∧ IsIrreduciblePair a b ∧ HasScalarCommutant a b ∧ FiniteUpToScalars (Subgroup.closure {a, b}) ∧
      ¬ IsMonomialPair a b ∧ ¬ IsProjectivelySelfDual a b := by
  have h7 : ∃ x : k, ∀ v, ((cycL k * reflL θ (1 - θ)) ^ 7) v = x • v :=
    pow_seven (witnessForm θ (1 - θ)) (by change θ * (1 - θ) = 2 * 1; linear_combination -hθ)
      (by change θ ^ 3 * 1 + (1 - θ) ^ 3 = -5 * 1 ^ 2; linear_combination 3 * hθ)
  refine ⟨cycL k * reflL θ (1 - θ), reflL θ (1 - θ) * cycL k, ?_, irreducible_witness hk hθ, scalarCommutant_witness,
    finite_of_finite_orbit (reach_finite_witness hθ), not_monomial_of_pow_seven (irreducible_witness hk hθ) h7 ?_,
    not_selfDual_witness hθ⟩
  · have h1 := reflL_sq θ (1 - θ)
    calc cycL k * reflL θ (1 - θ) * (reflL θ (1 - θ) * cycL k) * (cycL k * reflL θ (1 - θ))
        = cycL k * (reflL θ (1 - θ) * reflL θ (1 - θ)) * cycL k * cycL k * reflL θ (1 - θ) := by group
      _ = reflL θ (1 - θ) := by rw [h1, mul_one, cycL_cube, one_mul]
      _ = reflL θ (1 - θ) * (cycL k * cycL k * cycL k) := by rw [cycL_cube, mul_one]
      _ = reflL θ (1 - θ) * cycL k * cycL k * (reflL θ (1 - θ) * reflL θ (1 - θ)) * cycL k := by rw [h1]; group
      _ = reflL θ (1 - θ) * cycL k * (cycL k * reflL θ (1 - θ)) * (reflL θ (1 - θ) * cycL k) := by group
  · obtain ⟨x, hx⟩ := h7
    refine ⟨x, fun v => ?_⟩
    have h2 : (reflL θ (1 - θ) * cycL k) ^ 7 = (cycL k)⁻¹ * (cycL k * reflL θ (1 - θ)) ^ 7 * cycL k := by
      simp only [pow_succ, pow_zero]; group
    rw [h2, LinearEquiv.mul_apply, LinearEquiv.mul_apply, hx, map_smul, ← LinearEquiv.mul_apply, inv_mul_cancel]; rfl

end Example

end MathlibExt.BraidThreeDimThree
