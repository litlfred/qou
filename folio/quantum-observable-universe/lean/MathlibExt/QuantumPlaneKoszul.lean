/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import MathlibExt.QuantumPlanePBW

/-!
# The quantum plane is Koszul

For the quantum plane `A = R⟨u, v⟩ / (u v − q v u)` over any commutative ring `R` and **any**
`q ∈ R` (not necessarily a unit), the Koszul complex of free left `A`-modules

  `0 → A --d₂--> A² --d₁--> A --ε--> R → 0`,
  `d₂ h = (q · h v, −h u)`,  `d₁ (f, g) = f u + g v`,  `ε` = augmentation,

is exact (`koszul_d2_injective`, `koszul_exact_mid`, `koszul_exact_low`, `augmentation_surjective`,
with `koszul_d1_d2` and `augmentation_d1` the complex identities). The ranks `1, 2, 1` of the
terms are the ranks of the quadratic dual `Λ_q` (`QuadraticDualCup.quantumPlane_dualRank`), so
this is the Koszul resolution of the trivial module `R`; it also gives the Hilbert identity
`h_A(t) · (1 − 2t + t²) = 1` (`QuadraticDualCup.hilbert_identity`).

Proof: coefficient comparison in the PBW basis `vᵇ uᵃ` (`QuantumPlane.basis`). Right
multiplication by `u` shifts `a`; right multiplication by `v` shifts `b` with weight `qᵃ`.
Literature: Manin, *Quantum groups and noncommutative geometry* (1988), §4; Polishchuk–
Positselski, *Quadratic algebras* (2005), Ch. 2. Mathlib-generic: no `QOU` import.
-/

namespace QuantumPlane

open Finsupp

variable {R : Type*} [CommRing R] (q : R)

/-! ## Right multiplication on ordered monomials -/

/-- `uᵃ v = qᵃ v uᵃ`. -/
theorem gen0_pow_mul_gen1 (a : ℕ) :
    gen q 0 ^ a * gen q 1 = q ^ a • (gen q 1 * gen q 0 ^ a) := by
  induction a with
  | zero => simp
  | succ a ih =>
    rw [pow_succ, mul_assoc, gen_rel, mul_smul_comm, ← mul_assoc, ih, smul_mul_assoc, smul_smul,
      mul_assoc, ← pow_succ, pow_succ q a, mul_comm q]

theorem mono_mul_gen0 (a b : ℕ) : mono q (a, b) * gen q 0 = mono q (a + 1, b) := by
  simp [mono, mul_assoc, pow_succ]

theorem mono_mul_gen1 (a b : ℕ) : mono q (a, b) * gen q 1 = q ^ a • mono q (a, b + 1) := by
  simp only [mono]
  rw [mul_assoc, gen0_pow_mul_gen1, mul_smul_comm, ← mul_assoc, ← pow_succ]

/-! ## Coordinates in the PBW basis -/

/-- The coefficient of `vᵇ uᵃ`. -/
noncomputable def coord (p : ℕ × ℕ) : QPlane q →ₗ[R] R :=
  (Finsupp.lapply p).comp (basis q).repr.toLinearMap

theorem coord_mono (p p' : ℕ × ℕ) : coord q p (mono q p') = if p' = p then 1 else 0 := by
  simp [coord, ← basis_apply, Finsupp.single_apply]

theorem ext_coord {x y : QPlane q} (h : ∀ p, coord q p x = coord q p y) : x = y :=
  (basis q).ext_elem h

/-- Two linear functionals agreeing on the ordered monomials agree. -/
theorem lin_ext {f g : QPlane q →ₗ[R] R} (h : ∀ a b, f (mono q (a, b)) = g (mono q (a, b)))
    (x : QPlane q) : f x = g x := by
  have : f = g := (basis q).ext fun p => by rw [basis_apply]; exact h p.1 p.2
  rw [this]

theorem coord_mul_gen0_succ (a b : ℕ) (x : QPlane q) :
    coord q (a + 1, b) (x * gen q 0) = coord q (a, b) x :=
  lin_ext q (f := (coord q (a + 1, b)).comp (LinearMap.mulRight R (gen q 0)))
    (g := coord q (a, b)) (fun a' b' => by simp [mono_mul_gen0, coord_mono]) x

theorem coord_mul_gen0_zero (b : ℕ) (x : QPlane q) : coord q (0, b) (x * gen q 0) = 0 :=
  lin_ext q (f := (coord q (0, b)).comp (LinearMap.mulRight R (gen q 0))) (g := 0)
    (fun a' b' => by simp [mono_mul_gen0, coord_mono]) x

theorem coord_mul_gen1_succ (a b : ℕ) (x : QPlane q) :
    coord q (a, b + 1) (x * gen q 1) = q ^ a * coord q (a, b) x :=
  lin_ext q (f := (coord q (a, b + 1)).comp (LinearMap.mulRight R (gen q 1)))
    (g := q ^ a • coord q (a, b)) (fun a' b' => by
      simp only [LinearMap.comp_apply, LinearMap.mulRight_apply, mono_mul_gen1, map_smul,
        coord_mono, LinearMap.smul_apply, Prod.mk.injEq, smul_eq_mul]
      by_cases ha : a' = a
      · subst ha; by_cases hb : b' = b <;> simp [hb]
      · simp [ha]) x

theorem coord_mul_gen1_zero (a : ℕ) (x : QPlane q) : coord q (a, 0) (x * gen q 1) = 0 :=
  lin_ext q (f := (coord q (a, 0)).comp (LinearMap.mulRight R (gen q 1))) (g := 0)
    (fun a' b' => by simp [mono_mul_gen1, coord_mono]) x

/-! ## Right division by `u` and by `v` -/

/-- `vᵇ uᵃ ↦ vᵇ uᵃ⁻¹` (zero when `a = 0`). -/
noncomputable def divU : QPlane q →ₗ[R] QPlane q :=
  (basis q).constr R fun p => if p.1 = 0 then 0 else mono q (p.1 - 1, p.2)

/-- `vᵇ ↦ vᵇ⁻¹` on the `a = 0` column (zero elsewhere). -/
noncomputable def divV : QPlane q →ₗ[R] QPlane q :=
  (basis q).constr R fun p => if p.1 = 0 ∧ p.2 ≠ 0 then mono q (0, p.2 - 1) else 0

theorem divU_mono (a b : ℕ) :
    divU q (mono q (a, b)) = if a = 0 then 0 else mono q (a - 1, b) := by
  rw [divU, ← basis_apply, Module.Basis.constr_basis]

theorem divV_mono (a b : ℕ) :
    divV q (mono q (a, b)) = if a = 0 ∧ b ≠ 0 then mono q (0, b - 1) else 0 := by
  rw [divV, ← basis_apply, Module.Basis.constr_basis]

theorem coord_divU (a b : ℕ) (x : QPlane q) : coord q (a, b) (divU q x) = coord q (a + 1, b) x :=
  lin_ext q (f := (coord q (a, b)).comp (divU q)) (g := coord q (a + 1, b)) (fun a' b' => by
    simp only [LinearMap.comp_apply, divU_mono]
    rcases a' with _ | a'
    · simp [coord_mono]
    · simp [coord_mono]) x

theorem coord_divV_zero (b : ℕ) (x : QPlane q) :
    coord q (0, b) (divV q x) = coord q (0, b + 1) x :=
  lin_ext q (f := (coord q (0, b)).comp (divV q)) (g := coord q (0, b + 1)) (fun a' b' => by
      simp only [LinearMap.comp_apply, divV_mono]
      rcases a' with _ | a' <;> rcases b' with _ | b' <;> simp [coord_mono]) x

theorem coord_divV_succ (a b : ℕ) (x : QPlane q) : coord q (a + 1, b) (divV q x) = 0 :=
  lin_ext q (f := (coord q (a + 1, b)).comp (divV q)) (g := 0) (fun a' b' => by
      simp only [LinearMap.comp_apply, divV_mono]
      rcases a' with _ | a' <;> rcases b' with _ | b' <;> simp [coord_mono]) x

/-! ## The augmentation -/

/-- The augmentation `ε : A → R`, `u, v ↦ 0`. -/
noncomputable def augmentation : QPlane q →ₐ[R] R :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R (fun _ => (0 : R)), by
    rintro _ _ ⟨⟩
    simp⟩

theorem augmentation_gen (i : Fin 2) : augmentation q (gen q i) = 0 := by
  simp [augmentation, gen, RingQuot.liftAlgHom_mkAlgHom_apply]

theorem augmentation_eq_coord (x : QPlane q) : augmentation q x = coord q (0, 0) x :=
  lin_ext q (f := (augmentation q).toLinearMap) (g := coord q (0, 0)) (fun a b => by
    simp only [AlgHom.toLinearMap_apply, coord_mono]
    rcases a with _ | a <;> rcases b with _ | b <;> simp [mono, augmentation_gen]) x

/-! ## Exactness of the Koszul complex -/

/-- `d₁ ∘ d₂ = 0`: `(q h v) u + (−h u) v = 0`. -/
theorem koszul_d1_d2 (h : QPlane q) :
    q • (h * gen q 1) * gen q 0 + -(h * gen q 0) * gen q 1 = 0 := by
  have e : h * gen q 0 * gen q 1 = q • (h * gen q 1) * gen q 0 := by
    rw [mul_assoc, gen_rel, mul_smul_comm, smul_mul_assoc, mul_assoc]
  rw [← e, show -(h * gen q 0) * gen q 1 = -(h * gen q 0 * gen q 1) from neg_mul (h * gen q 0) (gen q 1)]
  exact add_neg_cancel _

/-- `ε ∘ d₁ = 0`. -/
theorem augmentation_d1 (f g : QPlane q) :
    augmentation q (f * gen q 0 + g * gen q 1) = 0 := by
  simp [augmentation_gen]

/-- **Exactness at `A(−2)`:** `d₂` is injective (right multiplication by `u` is). -/
theorem koszul_d2_injective (h : QPlane q) (hu : h * gen q 0 = 0) : h = 0 := by
  apply ext_coord q
  rintro ⟨a, b⟩
  rw [← coord_mul_gen0_succ q a b h, hu]
  simp

/-- **Exactness at `A(−1)²`:** `f u + g v = 0` iff `(f, g) = (q h v, −h u)` for some `h`. -/
theorem koszul_exact_mid (f g : QPlane q) :
    f * gen q 0 + g * gen q 1 = 0 ↔ ∃ h, f = q • (h * gen q 1) ∧ g = -(h * gen q 0) := by
  constructor
  · intro H
    have hc : ∀ p, coord q p (f * gen q 0) + coord q p (g * gen q 1) = 0 := fun p => by
      rw [← map_add, H, map_zero]
    -- coefficient comparison
    have hg0 : ∀ b, coord q (0, b) g = 0 := fun b => by
      have := hc (0, b + 1)
      rwa [coord_mul_gen0_zero, coord_mul_gen1_succ, pow_zero, one_mul, zero_add] at this
    have hf0 : ∀ a, coord q (a, 0) f = 0 := fun a => by
      have := hc (a + 1, 0)
      rwa [coord_mul_gen0_succ, coord_mul_gen1_zero, add_zero] at this
    have hfg : ∀ a b, coord q (a, b + 1) f + q ^ (a + 1) * coord q (a + 1, b) g = 0 :=
      fun a b => by
        have := hc (a + 1, b + 1)
        rwa [coord_mul_gen0_succ, coord_mul_gen1_succ] at this
    refine ⟨-divU q g, ?_, ?_⟩
    · apply ext_coord q
      rintro ⟨a, b⟩
      rw [map_smul, smul_eq_mul]
      rcases b with _ | b
      · rw [coord_mul_gen1_zero, hf0, mul_zero]
      · rw [coord_mul_gen1_succ, map_neg, coord_divU]
        linear_combination hfg a b
    · apply ext_coord q
      rintro ⟨a, b⟩
      rw [show -(-(divU q) g * gen q 0) = (divU q) g * gen q 0 by
        rw [show -(divU q) g * gen q 0 = -((divU q) g * gen q 0) from neg_mul ((divU q) g) (gen q 0)]
        exact neg_neg _]
      rcases a with _ | a
      · rw [coord_mul_gen0_zero, hg0]
      · rw [coord_mul_gen0_succ, coord_divU]
  · rintro ⟨h, rfl, rfl⟩
    exact koszul_d1_d2 q h

/-- **Exactness at `A`:** the kernel of `ε` is `A u + A v`. -/
theorem koszul_exact_low (x : QPlane q) :
    augmentation q x = 0 ↔ ∃ f g, x = f * gen q 0 + g * gen q 1 := by
  constructor
  · intro hx
    rw [augmentation_eq_coord] at hx
    refine ⟨divU q x, divV q x, ext_coord q ?_⟩
    rintro ⟨a, b⟩
    rw [map_add]
    rcases a with _ | a <;> rcases b with _ | b
    · rw [coord_mul_gen0_zero, coord_mul_gen1_zero, hx, add_zero]
    · rw [coord_mul_gen0_zero, coord_mul_gen1_succ, coord_divV_zero]; simp
    · rw [coord_mul_gen0_succ, coord_mul_gen1_zero, coord_divU, add_zero]
    · rw [coord_mul_gen0_succ, coord_mul_gen1_succ, coord_divU, coord_divV_succ]; simp
  · rintro ⟨f, g, rfl⟩
    exact augmentation_d1 q f g

/-- **Exactness at `R`:** the augmentation is onto. -/
theorem augmentation_surjective : Function.Surjective (augmentation q) :=
  fun r => ⟨algebraMap R (QPlane q) r, (augmentation q).commutes r⟩

/-- **The quantum plane is Koszul** (for every `q`): its Koszul complex
`0 → A → A² → A → R → 0` is exact at every term. -/
theorem koszul :
    (∀ h : QPlane q, h * gen q 0 = 0 → h = 0) ∧
    (∀ f g : QPlane q,
      f * gen q 0 + g * gen q 1 = 0 ↔ ∃ h, f = q • (h * gen q 1) ∧ g = -(h * gen q 0)) ∧
    (∀ x : QPlane q, augmentation q x = 0 ↔ ∃ f g, x = f * gen q 0 + g * gen q 1) ∧
    Function.Surjective (augmentation q) :=
  ⟨koszul_d2_injective q, koszul_exact_mid q, koszul_exact_low q, augmentation_surjective q⟩

end QuantumPlane
