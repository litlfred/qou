import QOU.BraidsAndKnots.PureBraidGenerators
import Mathlib.GroupTheory.CoprodI
import Mathlib.GroupTheory.NoncommCoprod
import Mathlib.GroupTheory.FreeGroup.NielsenSchreier
import Mathlib.Tactic.NormNum

/-!
# The pure braid group on three strands is a free group of rank two times `ℤ`

The map `F₂ × ℤ → P₃` that sends the free generators to `A₀₁ = σ₀²` and `A₁₂ = σ₁²` and the generator of `ℤ` to the
full twist is an isomorphism (`freeProdEquiv`). It is onto by Artin's generators. It is one-to-one because `σ₀` and
`σ₁` act on the nonzero integer pairs by `(u, v) ↦ (u + v, v)` and `(u, v) ↦ (u, v - u)`: the squares play ping-pong
(Sanov), and the full twist acts as `-1`.
-/

set_option autoImplicit false

namespace HeckeTemperleyLieb.PureBraidThree

open QOU.MathlibExt.Braid QOU.BraidsAndKnots.PureBraid
open QOU.HeckeTemperleyLieb.BraidedTensorPowerAction

/-- A free group has no torsion: the powers of `w` form a free group, and a free group with a generator maps
onto `ℤ`. -/
theorem free_pow_eq_one {α : Type} {w : FreeGroup α} {n : ℕ} (hn : n ≠ 0) (h : w ^ n = 1) : w = 1 := by
  let H := Subgroup.zpowers w
  let e : FreeGroup (IsFreeGroup.Generators H) ≃* H := IsFreeGroup.toFreeGroup H |>.symm
  have hH : ∀ x : H, x ^ n = 1 := by
    rintro ⟨x, k, rfl⟩
    exact Subtype.ext (by
      show (w ^ k) ^ n = 1
      rw [← zpow_natCast, ← zpow_mul, mul_comm, zpow_mul, zpow_natCast, h, one_zpow])
  by_cases hg : Nonempty (IsFreeGroup.Generators H)
  · obtain ⟨g⟩ := hg
    exfalso
    have h1 : FreeGroup.of g ^ n = 1 := e.injective (by rw [map_pow, hH, map_one])
    have h2 := congrArg (fun x => Multiplicative.toAdd (FreeGroup.lift (fun _ => Multiplicative.ofAdd (1 : ℤ)) x)) h1
    simp only [map_pow, FreeGroup.lift_apply_of, map_one, toAdd_pow, toAdd_ofAdd, toAdd_one, nsmul_eq_mul,
      mul_one] at h2
    exact hn (Int.natCast_eq_zero.1 h2)
  · haveI := not_nonempty_iff.1 hg
    have h1 : e.symm ⟨w, Subgroup.mem_zpowers w⟩ = e.symm 1 := Subsingleton.elim _ _
    exact congrArg Subtype.val (e.symm.injective h1)

/-- The nonzero integer pairs. -/
abbrev Pairs : Type := {p : ℤ × ℤ // p ≠ 0}

/-- `(u, v) ↦ (u + c v, v)`. -/
def upper (c : ℤ) : Equiv.Perm Pairs where
  toFun p := ⟨(p.1.1 + c * p.1.2, p.1.2), fun h => p.2 (by
    simp only [Prod.mk_eq_zero] at h
    exact Prod.ext (by simpa [h.2] using h.1) h.2)⟩
  invFun p := ⟨(p.1.1 - c * p.1.2, p.1.2), fun h => p.2 (by
    simp only [Prod.mk_eq_zero] at h
    exact Prod.ext (by simpa [h.2] using h.1) h.2)⟩
  left_inv p := by ext <;> simp
  right_inv p := by ext <;> simp

/-- `(u, v) ↦ (u, v - c u)`. -/
def lower (c : ℤ) : Equiv.Perm Pairs where
  toFun p := ⟨(p.1.1, p.1.2 - c * p.1.1), fun h => p.2 (by
    simp only [Prod.mk_eq_zero] at h
    exact Prod.ext h.1 (by simpa [h.1] using h.2))⟩
  invFun p := ⟨(p.1.1, p.1.2 + c * p.1.1), fun h => p.2 (by
    simp only [Prod.mk_eq_zero] at h
    exact Prod.ext h.1 (by simpa [h.1] using h.2))⟩
  left_inv p := by ext <;> simp
  right_inv p := by ext <;> simp

theorem upper_lower_braid : upper 1 * lower 1 * upper 1 = lower 1 * upper 1 * lower 1 := by
  ext p <;> simp [upper, lower]

/-- The braid group on three strands acts on the nonzero integer pairs. -/
def act : BraidGroup 2 →* Equiv.Perm Pairs :=
  PresentedGroup.toGroup (f := fun i : Fin 2 => if i = 0 then upper 1 else lower 1) <| by
    rintro r (⟨i, j, h, rfl⟩ | ⟨i, h, rfl⟩)
    · exact absurd h (by omega)
    · obtain rfl : i = 0 := by omega
      simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      exact mul_inv_eq_one.2 upper_lower_braid

theorem act_zero : act (σ 0) = upper 1 := PresentedGroup.toGroup.of _
theorem act_one : act (σ 1) = lower 1 := PresentedGroup.toGroup.of _

theorem act_A_zero (p : Pairs) : (act (A 2 0 0) p).1 = (p.1.1 + 2 * p.1.2, p.1.2) := by
  rw [A_zero, map_mul, act_zero]
  ext <;> simp [upper] <;> ring

theorem act_A_one (p : Pairs) : (act (A 2 1 0) p).1 = (p.1.1, p.1.2 - 2 * p.1.1) := by
  rw [A_one, map_mul, act_one]
  ext <;> simp [lower] <;> ring

theorem act_A_zero_inv (p : Pairs) : ((act (A 2 0 0))⁻¹ p).1 = (p.1.1 - 2 * p.1.2, p.1.2) := by
  rw [A_zero, map_mul, act_zero, mul_inv_rev]
  ext <;> simp [upper, Equiv.Perm.inv_def] <;> ring

theorem act_A_one_inv (p : Pairs) : ((act (A 2 1 0))⁻¹ p).1 = (p.1.1, p.1.2 + 2 * p.1.1) := by
  rw [A_one, map_mul, act_one, mul_inv_rev]
  ext <;> simp [lower, Equiv.Perm.inv_def] <;> ring

/-- The full twist acts as `-1`, so its square acts trivially. -/
theorem act_fullTwist_sq : act fullTwist * act fullTwist = 1 := by
  simp only [fullTwist, map_mul, act_zero, act_one]
  ext p <;> simp [upper, lower]

/-- The two generators `A₀₁`, `A₁₂`. -/
def two (i : Fin 2) : BraidGroup 2 := if i = 0 then A 2 0 0 else A 2 1 0

/-- **Sanov's theorem as ping-pong.** The words in `A₀₁` and `A₁₂` act faithfully on the pairs. -/
theorem lift_act_injective : Function.Injective (FreeGroup.lift fun i => act (two i)) := by
  let X : Fin 2 → Set Pairs := fun i =>
    if i = 0 then {p | p.1.2 = 0 ∨ p.1.2 ^ 2 ≤ p.1.1 * p.1.2} else {p | p.1.1 ≠ 0 ∧ p.1.1 * p.1.2 ≤ -p.1.1 ^ 2}
  let Y : Fin 2 → Set Pairs := fun i =>
    if i = 0 then {p | p.1.2 ≠ 0 ∧ p.1.1 * p.1.2 < -p.1.2 ^ 2} else {p | p.1.1 = 0 ∨ p.1.1 ^ 2 < p.1.1 * p.1.2}
  have pos : ∀ {a : ℤ}, a ≠ 0 → 0 < a ^ 2 := fun h => by positivity
  have nz : ∀ p : Pairs, p.1.1 = 0 → p.1.2 = 0 → False := fun p h1 h2 => p.2 (Prod.ext h1 h2)
  have hX0 : ∀ p, p ∈ X 0 ↔ p.1.2 = 0 ∨ p.1.2 ^ 2 ≤ p.1.1 * p.1.2 := fun p => Iff.rfl
  have hX1 : ∀ p, p ∈ X 1 ↔ p.1.1 ≠ 0 ∧ p.1.1 * p.1.2 ≤ -p.1.1 ^ 2 := fun p => Iff.rfl
  have hY0 : ∀ p, p ∈ Y 0 ↔ p.1.2 ≠ 0 ∧ p.1.1 * p.1.2 < -p.1.2 ^ 2 := fun p => Iff.rfl
  have hY1 : ∀ p, p ∈ Y 1 ↔ p.1.1 = 0 ∨ p.1.1 ^ 2 < p.1.1 * p.1.2 := fun p => Iff.rfl
  have d1 : Disjoint (X 0) (X 1) := Set.disjoint_left.2 fun p h1 h2 => by
    rw [hX0] at h1; rw [hX1] at h2
    have := pos h2.1
    rcases h1 with h | h
    · rw [h] at h2; nlinarith [h2.2]
    · nlinarith [h2.2, sq_nonneg p.1.2]
  have d2 : Disjoint (Y 0) (Y 1) := Set.disjoint_left.2 fun p h1 h2 => by
    rw [hY0] at h1; rw [hY1] at h2
    have := pos h1.1
    rcases h2 with h | h
    · rw [h] at h1; nlinarith [h1.2]
    · nlinarith [h1.2, sq_nonneg p.1.1]
  have d3 : Disjoint (X 0) (Y 0) := Set.disjoint_left.2 fun p h1 h2 => by
    rw [hX0] at h1; rw [hY0] at h2
    have := pos h2.1
    rcases h1 with h | h
    · exact h2.1 h
    · nlinarith [h2.2]
  have d4 : Disjoint (X 1) (Y 1) := Set.disjoint_left.2 fun p h1 h2 => by
    rw [hX1] at h1; rw [hY1] at h2
    have := pos h1.1
    rcases h2 with h | h
    · exact h1.1 h
    · nlinarith [h1.2]
  have d5 : Disjoint (X 0) (Y 1) := Set.disjoint_left.2 fun p h1 h2 => by
    rw [hX0] at h1; rw [hY1] at h2
    rcases h1 with h | h <;> rcases h2 with h' | h'
    · exact nz p h' h
    · rw [h] at h'; nlinarith [sq_nonneg p.1.1]
    · have : p.1.2 ≠ 0 := fun h0 => nz p h' h0
      have := pos this
      rw [h'] at h; nlinarith
    · nlinarith [sq_nonneg (p.1.1 - p.1.2)]
  have d6 : Disjoint (X 1) (Y 0) := Set.disjoint_left.2 fun p h1 h2 => by
    rw [hX1] at h1; rw [hY0] at h2
    nlinarith [h1.2, h2.2, sq_nonneg (p.1.1 + p.1.2)]
  have x0 : ∀ p : Pairs, p ∉ Y 0 → act (A 2 0 0) p ∈ X 0 := fun p h => by
    rw [hY0] at h
    rw [hX0, act_A_zero]
    by_cases h0 : p.1.2 = 0
    · exact Or.inl h0
    · refine Or.inr ?_
      have h1 : -p.1.2 ^ 2 ≤ p.1.1 * p.1.2 := not_lt.1 fun h2 => h ⟨h0, h2⟩
      show p.1.2 ^ 2 ≤ (p.1.1 + 2 * p.1.2) * p.1.2
      nlinarith
  have y0 : ∀ p : Pairs, p ∉ X 0 → (act (A 2 0 0))⁻¹ p ∈ Y 0 := fun p h => by
    rw [hX0, not_or, not_le] at h
    rw [hY0, act_A_zero_inv]
    refine ⟨h.1, ?_⟩
    show (p.1.1 - 2 * p.1.2) * p.1.2 < -p.1.2 ^ 2
    nlinarith [h.2]
  have x1 : ∀ p : Pairs, p ∉ Y 1 → act (A 2 1 0) p ∈ X 1 := fun p h => by
    rw [hY1, not_or, not_lt] at h
    rw [hX1, act_A_one]
    refine ⟨h.1, ?_⟩
    show p.1.1 * (p.1.2 - 2 * p.1.1) ≤ -p.1.1 ^ 2
    nlinarith [h.2]
  have y1 : ∀ p : Pairs, p ∉ X 1 → (act (A 2 1 0))⁻¹ p ∈ Y 1 := fun p h => by
    rw [hX1] at h
    rw [hY1, act_A_one_inv]
    by_cases h0 : p.1.1 = 0
    · exact Or.inl h0
    · refine Or.inr ?_
      have h1 : -p.1.1 ^ 2 < p.1.1 * p.1.2 := not_le.1 fun h2 => h ⟨h0, h2⟩
      show p.1.1 ^ 2 < p.1.1 * (p.1.2 + 2 * p.1.1)
      nlinarith
  refine FreeGroup.injective_lift_of_ping_pong (α := Pairs) (a := fun i => act (two i)) X Y ?_ ?_ ?_ ?_ ?_ ?_
  · intro i
    fin_cases i
    · exact ⟨⟨(1, 0), by decide⟩, Or.inl rfl⟩
    · exact ⟨⟨(1, -1), by decide⟩, (hX1 _).2 ⟨one_ne_zero, by norm_num⟩⟩
  · intro i j hij
    fin_cases i <;> fin_cases j
    exacts [absurd rfl hij, d1, d1.symm, absurd rfl hij]
  · intro i j hij
    fin_cases i <;> fin_cases j
    exacts [absurd rfl hij, d2, d2.symm, absurd rfl hij]
  · intro i j
    fin_cases i <;> fin_cases j
    exacts [d3, d5, d6, d4]
  · intro i
    fin_cases i
    · rintro _ ⟨p, hp, rfl⟩; exact x0 p hp
    · rintro _ ⟨p, hp, rfl⟩; exact x1 p hp
  · intro i
    fin_cases i
    · rintro _ ⟨p, hp, rfl⟩; exact y0 p hp
    · rintro _ ⟨p, hp, rfl⟩; exact y1 p hp

/-- The two generators as elements of `P₃`. -/
def twoP (i : Fin 2) : P₃ := if i = 0 then ⟨A 2 0 0, mem_P₃ (by decide)⟩ else ⟨A 2 1 0, mem_P₃ (by decide)⟩

/-- The full twist as an element of `P₃`. -/
def twistP : P₃ := ⟨fullTwist, fullTwist_mem⟩

theorem twistP_comm (g : P₃) : g * twistP = twistP * g := Subtype.ext (fullTwist_central g)

/-- The map `F₂ × ℤ → P₃`. -/
def freeProdHom : FreeGroup (Fin 2) × Multiplicative ℤ →* P₃ :=
  (FreeGroup.lift twoP).noncommCoprod (zpowersHom P₃ twistP) fun x n =>
    (show Commute _ _ from twistP_comm _).zpow_right _

theorem freeProdHom_apply (w : FreeGroup (Fin 2)) (n : ℤ) :
    freeProdHom (w, Multiplicative.ofAdd n) = FreeGroup.lift twoP w * twistP ^ n := rfl

theorem freeProdHom_injective : Function.Injective freeProdHom := by
  rw [injective_iff_map_eq_one]
  rintro ⟨w, n⟩ h
  obtain ⟨n, rfl⟩ := Multiplicative.ofAdd.surjective n
  rw [freeProdHom_apply] at h
  have hact : ∀ u, act (FreeGroup.lift twoP u : P₃) = FreeGroup.lift (fun i => act (two i)) u := fun u => by
    have e : (act.comp P₃.subtype).comp (FreeGroup.lift twoP) = FreeGroup.lift (fun i => act (two i)) := by
      ext i : 1
      simp only [MonoidHom.comp_apply, FreeGroup.lift_apply_of]
      fin_cases i <;> rfl
    exact DFunLike.congr_fun e u
  have hw2 : w * w = 1 := by
    apply lift_act_injective
    rw [map_one, map_mul, ← hact]
    have h1 := congrArg (fun g : P₃ => act g) h
    simp only [Subgroup.coe_mul, Subgroup.coe_zpow, map_mul, map_zpow, Subgroup.coe_one, map_one] at h1
    have h2 : act (FreeGroup.lift twoP w : P₃) = (act fullTwist ^ n)⁻¹ := mul_eq_one_iff_eq_inv.1 h1
    rw [h2, ← mul_inv_rev, ← (Commute.refl _).mul_zpow, act_fullTwist_sq, one_zpow, inv_one]
  have hw : w = 1 := free_pow_eq_one two_ne_zero (by rw [pow_two]; exact hw2)
  rw [hw, map_one, one_mul] at h
  have h3 := congrArg (fun g : P₃ => exponentSum 2 g) h
  simp only [Subgroup.coe_zpow, map_zpow, Subgroup.coe_one, map_one] at h3
  have h4 : exponentSum 2 (twistP : BraidGroup 2) = Multiplicative.ofAdd 6 := by
    show exponentSum 2 fullTwist = _
    simp only [fullTwist, map_mul, exponentSum_σ]; rfl
  rw [h4, ← ofAdd_zsmul, ofAdd_eq_one, smul_eq_mul] at h3
  obtain rfl : n = 0 := by omega
  rw [hw]; rfl

theorem freeProdHom_surjective : Function.Surjective freeProdHom := by
  rw [← MonoidHom.range_eq_top, eq_top_iff, ← closure_P₃, Subgroup.closure_le]
  rintro _ (rfl | rfl | rfl)
  · exact ⟨(FreeGroup.of 0, 1), by
      show FreeGroup.lift twoP (FreeGroup.of 0) * twistP ^ (0 : ℤ) = _
      rw [FreeGroup.lift_apply_of, zpow_zero, mul_one]; rfl⟩
  · exact ⟨(FreeGroup.of 1, 1), by
      show FreeGroup.lift twoP (FreeGroup.of 1) * twistP ^ (0 : ℤ) = _
      rw [FreeGroup.lift_apply_of, zpow_zero, mul_one]; rfl⟩
  · exact ⟨(1, Multiplicative.ofAdd 1), by
      rw [freeProdHom_apply, map_one, one_mul, zpow_one]; rfl⟩

/-- **`P₃ ≅ F₂ × ℤ`.** The free generators go to `A₀₁` and `A₁₂`, the generator of `ℤ` to the full twist. -/
noncomputable def freeProdEquiv : FreeGroup (Fin 2) × Multiplicative ℤ ≃* P₃ :=
  MulEquiv.ofBijective freeProdHom ⟨freeProdHom_injective, freeProdHom_surjective⟩

end HeckeTemperleyLieb.PureBraidThree
