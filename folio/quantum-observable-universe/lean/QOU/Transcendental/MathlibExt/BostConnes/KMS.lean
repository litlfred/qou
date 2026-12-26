import QOU.Transcendental.MathlibExt.BostConnes.Sieve
import QOU.Transcendental.MathlibExt.BostConnes.Waves

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# KMS states of the rational Hecke algebra

`HeckeQ` is the rational Hecke algebra of `(P_ℚ⁺, P_ℤ⁺)`, spanned by the monomials `μ_a e(γ) μ_b*`. The time
evolution multiplies such a monomial by `(a/b)^{it}`. A state is a `ℚ`-linear `φ : HeckeQ → ℂ`, that is, a
`ℂ`-linear functional on the complexified algebra, with `φ 1 = 1` and `φ (x* x) ≥ 0` for every `x` with complex
coefficients. It is KMS at `β` if `φ (m x) = (a/b)^(-β) φ (x m)` for `m = μ_a e(γ) μ_b*` (`IsKMS`).

A KMS state vanishes on the monomials with `a ≠ b`, so it is determined by `γ ↦ φ (e γ)`. This gives a
bijection with the scaling states on the periodic functions: `toPer φ (wave γ) = φ (e γ)`, with inverse
`toHecke` (`isKMS_toHecke`, `isState_toPer`, `scales_toPer`, `toPer_toHecke`, `toHecke_toPer`).

## References
- [bost-connes1995] J.-B. Bost, A. Connes, Selecta Math. 1 (1995) 411–457
-/

set_option autoImplicit false

namespace BostConnes

open Per
open scoped ComplexOrder ComplexConjugate

theorem exists_coprime_factors {b c : ℕ} (hb : 0 < b) (hc : 0 < c) :
    ∃ g b' c' : ℕ, 0 < g ∧ 0 < b' ∧ 0 < c' ∧ b = g * b' ∧ c = g * c' ∧ Nat.Coprime b' c' := by
  obtain ⟨b', c', h, h1, h2⟩ := Nat.exists_coprime b c
  refine ⟨Nat.gcd b c, b', c', Nat.gcd_pos_of_pos_left _ hb, ?_, ?_, by rw [mul_comm]; exact h1,
    by rw [mul_comm]; exact h2, h⟩
  · exact Nat.pos_of_ne_zero (by rintro rfl; omega)
  · exact Nat.pos_of_ne_zero (by rintro rfl; omega)

/-- Pairs of coprime positive integers. -/
abbrev RedPair : Type := {p : ℕ × ℕ // 0 < p.1 ∧ 0 < p.2 ∧ Nat.Coprime p.1 p.2}

/-- The rational structure of the periodic functions. -/
@[reducible] noncomputable def perModuleRat : Module ℚ Per := Module.compHom Per (algebraMap ℚ ℂ)

attribute [local instance 2000] perModuleRat

theorem smulCommClass_per : SMulCommClass ℚ ℕ (RedPair →₀ Per) :=
  ⟨fun a n h => map_nsmul (DistribSMul.toAddMonoidHom (RedPair →₀ Per) a) n h⟩

attribute [local instance 2000] smulCommClass_per

theorem ratCast_smul_per (a : ℚ) (h : Per) : a • h = (a : ℂ) • h := by
  rfl

/-- Complex conjugation of functions. -/
noncomputable def cj' (h : Per) : Per := comp conj h

theorem cj'_add (h k : Per) : cj' (h + k) = cj' h + cj' k := by ext x; simp [cj']
theorem cj'_smul (c : ℂ) (h : Per) : cj' (c • h) = conj c • cj' h := by ext x; simp [cj']
theorem cj'_zero : cj' 0 = 0 := by ext x; simp [cj']
theorem cj'_wave (γ : QmodZ) : cj' (wave γ) = wave (-γ) := by
  ext x
  rw [cj', comp_apply, wave_apply, wave_apply, map_zpow₀, conj_rt]

/-- An algebra with the relations of the Hecke algebra in which the reduced monomials are a basis. The
Hecke algebra `HeckeQ` is one (`heckeBasis`), and every other one is isomorphic to it by Prop. 18. -/
structure HeckeBasis {H : Type*} [Ring H] [StarRing H] [Algebra ℚ H] [StarModule ℚ H] (μ : ℕ → H)
    (e : QmodZ → H) where
  rel : HeckeRelations H QmodZ μ e
  basis : Module.Basis RedIdx ℚ H
  basis_apply : ∀ i, basis i = redMon μ e i

/-- The basis of reduced monomials of the Hecke algebra. -/
noncomputable def heckeBasis : HeckeBasis muH eH where
  rel := heckeRelations
  basis := .mk linearIndependent_redMon span_redMon
  basis_apply i := Module.Basis.mk_apply _ _ i

variable {H : Type*} [Ring H] [StarRing H] [Algebra ℚ H] [StarModule ℚ H] {μ : ℕ → H} {e : QmodZ → H}

/-- **KMS_β states** of the Hecke algebra for `σ_t (μ_a e(γ) μ_b*) = (a/b)^{it} μ_a e(γ) μ_b*`. -/
structure IsKMS (μ : ℕ → H) (e : QmodZ → H) (β : ℝ) (φ : H →ₗ[ℚ] ℂ) : Prop where
  one : φ 1 = 1
  /-- `φ (x* x) ≥ 0` for `x = Σ c_i x_i`, `c_i ∈ ℂ`. -/
  nonneg : ∀ (n : ℕ) (c : Fin n → ℂ) (x : Fin n → H),
    0 ≤ ∑ i, ∑ j, conj (c i) * c j * φ (star (x i) * x j)
  kms : ∀ (a b : ℕ) (_ : 0 < a) (_ : 0 < b) (γ : QmodZ) (x : H),
    φ (mon μ e a b γ * x) = (((a : ℝ) / b) ^ (-β) : ℝ) * φ (x * mon μ e a b γ)

/-- The functional on the Hecke algebra of a functional on the periodic functions. -/
noncomputable def toHecke (B : HeckeBasis μ e) (F : Per →ₗ[ℂ] ℂ) : H →ₗ[ℚ] ℂ :=
  B.basis.constr ℚ fun i => if i.1.1.1 = i.1.1.2 then F (wave i.2) else 0

/-- The functional on the periodic functions of a functional on the Hecke algebra. -/
noncomputable def toPer (e : QmodZ → H) (φ : H →ₗ[ℚ] ℂ) : Per →ₗ[ℂ] ℂ :=
  waveBasis.constr ℂ fun γ => φ (e γ)

omit [StarRing H] [StarModule ℚ H] in
@[simp] theorem toPer_wave (φ : H →ₗ[ℚ] ℂ) (γ : QmodZ) : toPer e φ (wave γ) = φ (e γ) := by
  rw [← waveBasis_apply, toPer, Module.Basis.constr_basis]

theorem mon_one_one (B : HeckeBasis μ e) (γ : QmodZ) : mon μ e 1 1 γ = e γ := by
  rw [mon, B.rel.mu_one, star_one, one_mul, mul_one]

variable {β : ℝ}

/-! ### From scaling states to KMS states -/

section toHecke

variable {F : Per →ₗ[ℂ] ℂ} (B : HeckeBasis μ e)
include B

/-- **Values on all monomials.** -/
theorem toHecke_mon (hs : Scales β F) {a b : ℕ} (ha : 0 < a) (hb : 0 < b) (γ : QmodZ) :
    toHecke B F (mon μ e a b γ) = if a = b then (((a : ℝ) ^ (-β) : ℝ) : ℂ) * F (wave γ) else 0 := by
  obtain ⟨a', b', hk, hab, ea, eb⟩ : ∃ a' b' : ℕ, 0 < Nat.gcd a b ∧ Nat.Coprime a' b' ∧
      a = a' * Nat.gcd a b ∧ b = b' * Nat.gcd a b := by
    obtain ⟨a', b', h, h1, h2⟩ := Nat.exists_coprime a b
    exact ⟨a', b', Nat.gcd_pos_of_pos_left _ ha, h, h1, h2⟩
  set k := Nat.gcd a b
  have ha' : 0 < a' := Nat.pos_of_ne_zero (by rintro rfl; omega)
  have hb' : 0 < b' := Nat.pos_of_ne_zero (by rintro rfl; omega)
  have hval : ∀ δ, toHecke B F (mon μ e a' b' δ) = if a' = b' then F (wave δ) else 0 := fun δ => by
    have := B.basis.constr_basis ℚ (fun i => if i.1.1.1 = i.1.1.2 then F (wave i.2) else 0)
      (⟨(a', b'), ha', hb', hab⟩, δ)
    rw [B.basis_apply] at this
    exact this
  have hiff : a = b ↔ a' = b' := by
    rw [ea, eb]; exact ⟨fun h => Nat.eq_of_mul_eq_mul_right hk h, fun h => by rw [h]⟩
  have h1 : mon μ e a b γ = (k : ℚ)⁻¹ • ∑ δ ∈ divs k hk γ, mon μ e a' b' δ := by
    conv_lhs => rw [ea, eb]
    exact B.rel.mon_reduce hk ha' hb' γ (finite_division k hk γ)
  rw [h1, map_smul, map_sum, Finset.sum_congr rfl fun δ _ => hval δ]
  simp only [hiff]
  split_ifs with h
  · subst h
    have ha1 : a' = 1 := by simpa using hab
    have hak : a = k := by rw [ea, ha1, one_mul]
    rw [hak, ← hs k hk, shift_wave, map_smul, map_sum, smul_eq_mul, Rat.smul_def]
    push_cast
    rfl
  · simp

/-- Values on products of monomials. -/
theorem toHecke_mon_mul (hs : Scales β F) {a b c d g b' c' : ℕ} (ha : 0 < a) (hd : 0 < d) (hg : 0 < g)
    (hb' : 0 < b') (hc' : 0 < c') (eb : b = g * b') (ec : c = g * c') (hbc : Nat.Coprime b' c')
    (γ δ : QmodZ) :
    toHecke B F (mon μ e a b γ * mon μ e c d δ) =
      if a * c = d * b then (((a * c' : ℝ) ^ (-β) : ℝ) : ℂ) * F (wave (c' • γ + b' • δ)) else 0 := by
  subst eb ec
  rw [B.rel.mon_mul ha hb' hg hc' hd hbc,
    toHecke_mon B hs (Nat.mul_pos ha hc') (Nat.mul_pos hd hb')]
  have : a * c' = d * b' ↔ a * (g * c') = d * (g * b') := by
    rw [mul_left_comm, mul_left_comm d]
    exact ⟨fun h => by rw [h], fun h => Nat.eq_of_mul_eq_mul_left hg h⟩
  simp only [this, Nat.cast_mul]

/-- **The KMS condition.** -/
theorem kms_toHecke (hs : Scales β F) {a b : ℕ} (ha : 0 < a) (hb : 0 < b) (γ : QmodZ) (x : H) :
    toHecke B F (mon μ e a b γ * x) =
      (((a : ℝ) / b) ^ (-β) : ℝ) * toHecke B F (x * mon μ e a b γ) := by
  have key : (toHecke B F) ∘ₗ LinearMap.mulLeft ℚ (mon μ e a b γ) =
      (LinearMap.mulLeft ℚ (((((a : ℝ) / b) ^ (-β) : ℝ)) : ℂ)) ∘ₗ
        (toHecke B F) ∘ₗ LinearMap.mulRight ℚ (mon μ e a b γ) := by
    refine B.basis.ext fun i => ?_
    obtain ⟨⟨⟨c, d⟩, hc, hd, -⟩, δ⟩ := i
    simp only at hc hd
    simp only [LinearMap.comp_apply, LinearMap.mulLeft_apply, LinearMap.mulRight_apply, B.basis_apply,
      redMon]
    obtain ⟨g, b', c', hg, hb', hc', eb, ec, hbc⟩ := exists_coprime_factors hb hc
    obtain ⟨h, d', a', hh, hd', ha', ed, ea, hda⟩ := exists_coprime_factors hd ha
    rw [toHecke_mon_mul B hs ha hd hg hb' hc' eb ec hbc, toHecke_mon_mul B hs hc hb hh hd' ha' ed ea hda]
    by_cases hiff : a * c = d * b
    · rw [if_pos hiff, if_pos (by rw [mul_comm c, hiff, mul_comm])]
      -- the cofactors agree
      have h1 : a' * c' = d' * b' := by
        have : (h * g) * (a' * c') = (h * g) * (d' * b') := by
          rw [ea, ec, ed, eb] at hiff; linarith
        exact Nat.eq_of_mul_eq_mul_left (Nat.mul_pos hh hg) this
      have h2 : a' = b' := Nat.dvd_antisymm
        (hda.symm.dvd_of_dvd_mul_left ⟨c', h1.symm⟩)
        (hbc.dvd_of_dvd_mul_right ⟨d', by rw [h1, mul_comm]⟩)
      have h3 : d' = c' := by
        rw [h2, mul_comm d'] at h1
        exact (Nat.eq_of_mul_eq_mul_left hb' h1).symm
      have hb0 : (b' : ℝ) ≠ 0 := by exact_mod_cast hb'.ne'
      have hg0 : (g : ℝ) ≠ 0 := by exact_mod_cast hg.ne'
      have harg : (a : ℝ) / b * (c * b') = a * c' := by
        rw [eb, ec]
        push_cast
        field_simp
      rw [h2, h3, ← mul_assoc, ← Complex.ofReal_mul, ← Real.mul_rpow (by positivity) (by positivity),
        harg, add_comm (b' • δ)]
    · rw [if_neg hiff, if_neg (fun h => hiff (by rw [mul_comm a, h, mul_comm])), mul_zero]
  exact LinearMap.congr_fun key x

/-! Positivity: the form `φ (x* y)` is a sum of forms `F (conj h · k)` over the pairs `(a, b)`. -/

/-- The part of `x` on the monomials of a pair `(a, b)`, as periodic functions. -/
noncomputable def part (B : HeckeBasis μ e) : H →ₗ[ℚ] (RedPair →₀ Per) :=
  B.basis.constr ℕ fun i => Finsupp.single i.1 (wave i.2)

theorem part_basis (i : RedIdx) : part B (B.basis i) = Finsupp.single i.1 (wave i.2) :=
  B.basis.constr_basis ℕ _ i

/-- The form on two reduced monomials. -/
theorem toHecke_star_mul_basis (hs : Scales β F) (i j : RedIdx) :
    toHecke B F (star (B.basis i) * B.basis j) =
      (((j.1.1.2 : ℝ) ^ (-β) : ℝ) : ℂ) * F (cj' (part B (B.basis i) j.1) * wave j.2) := by
  obtain ⟨⟨⟨p, q⟩, hp, hq, hpq⟩, γ⟩ := i
  obtain ⟨⟨⟨p', q'⟩, hp', hq', hpq'⟩, δ⟩ := j
  rw [part_basis, B.basis_apply, B.basis_apply, redMon, redMon]
  simp only at hp hq hpq hp' hq' hpq' ⊢
  rw [B.rel.star_mon]
  obtain ⟨g, b', c', hg, hb', hc', eb, ec, hbc⟩ := exists_coprime_factors hp hp'
  rw [toHecke_mon_mul B hs hq hq' hg hb' hc' eb ec hbc]
  by_cases h : q * p' = q' * p
  · -- reduced pairs with the same ratio agree
    have h1 : p' = p := Nat.dvd_antisymm
      (hpq'.dvd_of_dvd_mul_left ⟨q, by rw [← h, mul_comm]⟩)
      (hpq.dvd_of_dvd_mul_left ⟨q', by rw [h, mul_comm]⟩)
    subst h1
    have h2 : q = q' := Nat.eq_of_mul_eq_mul_right hp h
    subst h2
    have h3 : b' = c' := Nat.eq_of_mul_eq_mul_left hg (eb.symm.trans ec)
    subst h3
    have h4 : b' = 1 := by simpa using hbc
    subst h4
    rw [if_pos rfl, Finsupp.single_eq_same, cj'_wave, ← wave_add, one_nsmul, one_nsmul, Nat.cast_one,
      mul_one]
  · rw [if_neg h, Finsupp.single_eq_of_ne, cj'_zero, zero_mul, map_zero, mul_zero]
    intro h'
    have := congrArg Subtype.val h'
    simp only [Prod.mk.injEq] at this
    exact h (by rw [this.1, this.2])

omit B in
/-- `k ↦ w F(h k)`, as an additive map. -/
noncomputable def formAt (F : Per →ₗ[ℂ] ℂ) (w : ℂ) (h : Per) : Per →+ ℂ :=
  (AddMonoidHom.mulLeft w).comp (F.toAddMonoidHom.comp (AddMonoidHom.mulLeft h))

omit B in
theorem formAt_apply (F : Per →ₗ[ℂ] ℂ) (w : ℂ) (h k : Per) : formAt F w h k = w * F (h * k) := rfl

theorem toHecke_star_mul_right (hs : Scales β F) (j : RedIdx) (x : H) :
    toHecke B F (star x * B.basis j) =
      (((j.1.1.2 : ℝ) ^ (-β) : ℝ) : ℂ) * F (cj' (part B x j.1) * wave j.2) := by
  have hx : x ∈ Submodule.span ℚ (Set.range B.basis) := by rw [B.basis.span_eq]; trivial
  induction hx using Submodule.span_induction with
  | mem x hx => obtain ⟨i, rfl⟩ := hx; exact toHecke_star_mul_basis B hs i j
  | zero => simp [cj'_zero]
  | add x y _ _ hx hy =>
    rw [star_add, add_mul, map_add, hx, hy, map_add, Finsupp.add_apply, cj'_add, add_mul, map_add,
      mul_add]
  | smul a x _ hx =>
    rw [star_smul, star_trivial, smul_mul_assoc, map_smul, hx, map_smul, Finsupp.smul_apply,
      ratCast_smul_per, cj'_smul, smul_mul_eq, map_smul, Rat.smul_def, smul_eq_mul]
    simp only [map_ratCast]
    ring

theorem toHecke_star_mul (hs : Scales β F) (x y : H) :
    toHecke B F (star x * y) = (part B y).sum fun r k =>
      (((r.1.2 : ℝ) ^ (-β) : ℝ) : ℂ) * F (cj' (part B x r) * k) := by
  -- the right side is additive in `part B y`
  let K : (RedPair →₀ Per) →+ ℂ := Finsupp.liftAddHom (M := Per) (N := ℂ) fun r =>
    formAt F (((r.1.2 : ℝ) ^ (-β) : ℝ) : ℂ) (cj' (part B x r))
  show toHecke B F (star x * y) = K (part B y)
  let K' : H →+ ℂ := K.comp (part B).toAddMonoidHom
  let L : H →+ ℂ := (toHecke B F).toAddMonoidHom.comp (AddMonoidHom.mulLeft (star x))
  let K₁ : H →ₗ[ℚ] ℂ := { K' with map_smul' := fun c z => map_rat_smul K' c z }
  let L₁ : H →ₗ[ℚ] ℂ := { L with map_smul' := fun c z => map_rat_smul L c z }
  have h2 : L₁ = K₁ := by
    refine B.basis.ext fun j => ?_
    have h3 : K (Finsupp.single j.1 (wave j.2)) =
        formAt F (((j.1.1.2 : ℝ) ^ (-β) : ℝ) : ℂ) (cj' (part B x j.1)) (wave j.2) :=
      Finsupp.liftAddHom_apply_single (M := Per) (N := ℂ) _ _ _
    show toHecke B F (star x * B.basis j) = K (part B (B.basis j))
    rw [toHecke_star_mul_right B hs, part_basis, h3, formAt_apply]
  exact LinearMap.congr_fun h2 y

omit B in
/-- A sum of positive forms, regrouped as squares. -/
theorem positive_aux (F : Per →ₗ[ℂ] ℂ) {n : ℕ} (T : Finset RedPair) (w : RedPair → ℂ)
    (p : Fin n → RedPair → Per) (c : Fin n → ℂ) (G : Fin n → Fin n → ℂ)
    (hG : ∀ i j, G i j = ∑ r ∈ T, w r * F (cj' (p i r) * p j r)) :
    ∑ i, ∑ j, conj (c i) * c j * G i j =
      ∑ r ∈ T, w r * F (cj' (∑ i, c i • p i r) * ∑ j, c j • p j r) := by
  have h3 : ∀ r : RedPair, F (cj' (∑ i, c i • p i r) * ∑ j, c j • p j r) =
      ∑ i, ∑ j, conj (c i) * c j * F (cj' (p i r) * p j r) := by
    intro r
    have h4 : cj' (∑ i, c i • p i r) = ∑ i, conj (c i) • cj' (p i r) := by
      ext y; simp [cj']
    rw [h4, Finset.sum_mul, map_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.mul_sum, map_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [smul_mul_eq, mul_comm (cj' _), smul_mul_eq, map_smul, map_smul, smul_eq_mul, smul_eq_mul,
      mul_comm (p j r), mul_assoc]
  rw [Finset.sum_congr rfl fun r (_ : r ∈ T) => by rw [h3 r]]
  simp only [hG, Finset.mul_sum]
  rw [Finset.sum_comm (s := T)]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Finset.sum_comm (s := T)]
  exact Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun r _ => by ring

/-- **A scaling state gives a KMS state.** -/
theorem isKMS_toHecke (hF : IsState F) (hs : Scales β F) : IsKMS μ e β (toHecke B F) where
  one := by
    have h1 : (1 : H) = mon μ e 1 1 0 := by rw [mon_one_one B, B.rel.e_zero]
    rw [h1, toHecke_mon B hs one_pos one_pos, if_pos rfl, wave_zero, hF.one]
    simp
  nonneg n c x := by
    -- a common support
    set T : Finset RedPair := Finset.univ.biUnion fun i => (part B (x i)).support with hT
    have h1 : ∀ i j, toHecke B F (star (x i) * x j) = ∑ r ∈ T,
        (((r.1.2 : ℝ) ^ (-β) : ℝ) : ℂ) * F (cj' (part B (x i) r) * part B (x j) r) := fun i j => by
      rw [toHecke_star_mul B hs]
      refine Finsupp.sum_of_support_subset _ (Finset.subset_biUnion_of_mem
        (fun i => (part B (x i)).support) (Finset.mem_univ j)) _ fun r _ => ?_
      rw [mul_zero, map_zero, mul_zero]
    rw [positive_aux F T _ (fun i => part B (x i)) c _ h1]
    refine Finset.sum_nonneg fun r _ => mul_nonneg (Complex.zero_le_real.2 (by positivity))
      (hF.nonneg _ fun y => ?_)
    rw [mul_apply, cj', comp_apply, mul_comm, Complex.mul_conj]
    exact Complex.zero_le_real.2 (Complex.normSq_nonneg _)
  kms a b ha hb γ x := kms_toHecke B hs ha hb γ x

end toHecke

end BostConnes
