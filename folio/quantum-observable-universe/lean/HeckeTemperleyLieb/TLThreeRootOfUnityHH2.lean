import HeckeTemperleyLieb.TemperleyLiebAlgebra

/-!
# `HH²` of `TL₃(δ)` does not vanish at `δ² = 1`

At generic `δ` every Hochschild 2-cocycle of `TL_{n+1}(δ)` is a coboundary
(`KaroubiTLRigidity.tl_hh2_eq_zero`, `tl_hh2_bimod_eq_zero`). At `δ = 0` the vanishing fails for
`TL₂` (`KaroubiTLRigidity.tl2_zero_hh2_ne_zero`). This file treats the next root of unity,
`δ² = 1` (`[3] = δ² − 1 = 0`), on three strands, over every nontrivial commutative ring.

* `chi`: at `δ² = 1` the assignment `eᵢ ↦ δ` respects the relations (`δ³ = δ`), so `TL₃(δ)` has a
  second character besides the augmentation `eᵢ ↦ 0`.
* `alpha`, `beta`: the corner entries of two triangular representations on `K × K`, with
  diagonals `(χ, ε)` and `(ε, χ)`, where `ε` is the augmentation. They are twisted derivations,
  `α(ab) = χ(a) α(b) + α(a) ε(b)` and `β(bc) = ε(b) β(c) + β(b) χ(c)`.
* `hh2_ne_zero`: `F(a, b) = α(a) β(b)` is a Hochschild 2-cocycle with coefficients in `K`, acted
  on by `χ` on both sides, and it is not a coboundary. Witness: with `u₁ = e₀ − δ`,
  `u₂ = e₁ − δ`, `u₂₁ = e₁e₀ − 1` (all in `ker χ`), `u₁u₁ − δ u₁u₂₁ − u₂u₁ + u₂u₂ = 0` in
  `TL₃(δ)`, so every coboundary sums to zero over these four pairs, while `F` sums to `1`.

So `HH²(TL₃(δ), K_χ) ≠ 0` at `δ² = 1`: the unit hypothesis on the quantum integers in the generic
vanishing cannot be dropped on three strands either. This is the class Marin–Wagner exhibit as a
non-split square-zero extension of `TL_n(±1)`, `n ≥ 3` (arXiv:1403.4021, §6.5). No field, no
`Matrix`, no `classical`.
-/

namespace QOU.HeckeTemperleyLieb.TLThreeRootOfUnityHH2

open QOU.MathlibExt.TemperleyLieb

variable {K : Type*} [CommRing K] {δ : K}

/-- The generator `eᵢ` of `TL₃(δ)`. -/
noncomputable abbrev g (i : Fin 2) : TLFin K δ 2 := e K δ (adjFin (n := 2)) i

theorem eq_of_not_adj {i j : Fin 2} (h : ¬ adjFin i j) : i = j := by
  fin_cases i <;> fin_cases j <;> first | rfl | (exfalso; exact h (by decide))

/-! ## The two characters -/

variable (hδ : δ * δ = 1)

include hδ in
/-- **The character `χ : eᵢ ↦ δ`**, which exists because `δ³ = δ`. -/
noncomputable def chi : TLFin K δ 2 →ₐ[K] K :=
  lift K δ (adjFin (n := 2)) (fun _ => δ) (fun _ => by simp)
    (fun _ _ _ => by rw [hδ, one_mul]) (fun _ _ _ => mul_comm _ _)

theorem chi_g (i : Fin 2) : chi hδ (g i) = δ := lift_e _ _ _ _ _ _ _ i

/-- The augmentation `ε : eᵢ ↦ 0`. -/
noncomputable abbrev aug : TLFin K δ 2 →ₐ[K] K := augmentation K δ (adjFin (n := 2))

/-! ## Triangular representations on `K × K` -/

theorem vec (x y : K) : ((x, y) : K × K) = x • ((1, 0) : K × K) + y • (0, 1) := by
  ext <;> simp

/-- A representation that is triangular on the generators, with diagonal characters `p` and
`q`, is triangular everywhere. -/
theorem triangular (ρ : TLFin K δ 2 →ₐ[K] Module.End K (K × K)) (p q : TLFin K δ 2 →ₐ[K] K)
    (h1 : ∀ i, ρ (g i) (1, 0) = (p (g i), 0)) (h2 : ∀ i, (ρ (g i) (0, 1)).2 = q (g i))
    (a : TLFin K δ 2) : ρ a (1, 0) = (p a, 0) ∧ (ρ a (0, 1)).2 = q a := by
  obtain ⟨y, rfl⟩ := RingQuot.mkAlgHom_surjective K (Rel K δ (adjFin (n := 2))) a
  induction y using FreeAlgebra.induction with
  | grade0 r =>
      have h : RingQuot.mkAlgHom K (Rel K δ (adjFin (n := 2))) (algebraMap K _ r) =
          algebraMap K (TLFin K δ 2) r := AlgHom.commutes _ r
      rw [h, ρ.commutes, p.commutes, q.commutes, Module.algebraMap_end_apply]
      exact ⟨by ext <;> simp, by simp⟩
  | grade1 i => exact ⟨h1 i, h2 i⟩
  | mul x y hx hy =>
      simp only [map_mul, Module.End.mul_apply]
      refine ⟨?_, ?_⟩
      · rw [hy.1, vec (p _) 0, map_add, map_smul, map_smul, hx.1]
        ext <;> simp [mul_comm]
      · rw [show ρ ((RingQuot.mkAlgHom K _) y) (0, 1) =
            ((ρ ((RingQuot.mkAlgHom K _) y) (0, 1)).1, q ((RingQuot.mkAlgHom K _) y)) from
              Prod.ext rfl hy.2,
          vec, map_add, map_smul, map_smul, hx.1]
        simp [hx.2, mul_comm]
  | add x y hx hy =>
      simp only [map_add, LinearMap.add_apply]
      exact ⟨by rw [hx.1, hy.1]; ext <;> simp, by simp [hx.2, hy.2]⟩

/-- `(x, y) ↦ (δ x + s y, 0)`: the generator image `[[δ, s], [0, 0]]`. -/
noncomputable def endA (s : K) : Module.End K (K × K) :=
  (LinearMap.inl K K K).comp (δ • LinearMap.fst K K K + s • LinearMap.snd K K K)

theorem endA_apply (s x y : K) : endA (δ := δ) s (x, y) = (δ * x + s * y, 0) := by
  simp [endA]

/-- `(x, y) ↦ (t y, δ y)`: the generator image `[[0, t], [0, δ]]`. -/
noncomputable def endB (t : K) : Module.End K (K × K) :=
  (t • LinearMap.snd K K K).prod (δ • LinearMap.snd K K K)

theorem endB_apply (t x y : K) : endB (δ := δ) t (x, y) = (t * y, δ * y) := by
  simp [endB]

include hδ in
/-- The representation with diagonal `(χ, ε)`: `e₀ ↦ [[δ, 0], [0, 0]]`, `e₁ ↦ [[δ, 1], [0, 0]]`. -/
noncomputable def repA : TLFin K δ 2 →ₐ[K] Module.End K (K × K) :=
  lift K δ (adjFin (n := 2)) (fun i => endA (δ := δ) (i.val : K))
    (fun i => LinearMap.ext fun ⟨x, y⟩ => by
      simp only [Module.End.mul_apply, endA_apply, Module.algebraMap_end_apply]
      ext <;> simp)
    (fun i j _ => LinearMap.ext fun ⟨x, y⟩ => by
      simp only [Module.End.mul_apply, endA_apply]
      ext
      · simp only [mul_zero, add_zero]; linear_combination (δ * x + (i.val : K) * y) * hδ
      · rfl)
    (fun i j h => by rw [eq_of_not_adj h])

include hδ in
/-- The representation with diagonal `(ε, χ)`: `e₀ ↦ [[0, 0], [0, δ]]`, `e₁ ↦ [[0, 1], [0, δ]]`. -/
noncomputable def repB : TLFin K δ 2 →ₐ[K] Module.End K (K × K) :=
  lift K δ (adjFin (n := 2)) (fun i => endB (δ := δ) (i.val : K))
    (fun i => LinearMap.ext fun ⟨x, y⟩ => by
      simp only [Module.End.mul_apply, endB_apply, Module.algebraMap_end_apply]
      ext <;> simp; ring)
    (fun i j _ => LinearMap.ext fun ⟨x, y⟩ => by
      simp only [Module.End.mul_apply, endB_apply]
      ext
      · simp only; linear_combination ((i.val : K) * y) * hδ
      · simp only; linear_combination (δ * y) * hδ)
    (fun i j h => by rw [eq_of_not_adj h])

theorem repA_g (i : Fin 2) : repA hδ (g i) = endA (δ := δ) (i.val : K) := lift_e _ _ _ _ _ _ _ i
theorem repB_g (i : Fin 2) : repB hδ (g i) = endB (δ := δ) (i.val : K) := lift_e _ _ _ _ _ _ _ i

theorem triA (a : TLFin K δ 2) :
    repA hδ a (1, 0) = (chi hδ a, 0) ∧ (repA hδ a (0, 1)).2 = aug a :=
  triangular _ _ _ (fun i => by rw [repA_g, endA_apply, chi_g]; simp)
    (fun i => by rw [repA_g, endA_apply]; simp) a

theorem triB (a : TLFin K δ 2) :
    repB hδ a (1, 0) = (aug a, 0) ∧ (repB hδ a (0, 1)).2 = chi hδ a :=
  triangular _ _ _ (fun i => by rw [repB_g, endB_apply]; simp)
    (fun i => by rw [repB_g, endB_apply, chi_g]; simp) a

/-- The corner entry `α` of `repA`. -/
noncomputable def alpha (a : TLFin K δ 2) : K := (repA hδ a (0, 1)).1

/-- The corner entry `β` of `repB`. -/
noncomputable def beta (a : TLFin K δ 2) : K := (repB hδ a (0, 1)).1

theorem alpha_mul (a b : TLFin K δ 2) :
    alpha hδ (a * b) = chi hδ a * alpha hδ b + alpha hδ a * aug b := by
  have hb : repA hδ b (0, 1) = (alpha hδ b, aug b) := Prod.ext rfl (triA hδ b).2
  rw [alpha, map_mul, Module.End.mul_apply, hb, vec, map_add, map_smul, map_smul, (triA hδ a).1]
  simp [alpha, mul_comm]

theorem beta_mul (b c : TLFin K δ 2) :
    beta hδ (b * c) = aug b * beta hδ c + beta hδ b * chi hδ c := by
  have hc : repB hδ c (0, 1) = (beta hδ c, chi hδ c) := Prod.ext rfl (triB hδ c).2
  rw [beta, map_mul, Module.End.mul_apply, hc, vec, map_add, map_smul, map_smul, (triB hδ b).1]
  simp [beta, mul_comm]

/-! ## The class -/

/-- The 2-cochain `F(a, b) = α(a) β(b)`. -/
noncomputable def F (a b : TLFin K δ 2) : K := alpha hδ a * beta hδ b

include hδ in
/-- The relation behind the witness: `u₁u₁ − δ u₁u₂₁ − u₂u₁ + u₂u₂ = 0`. -/
theorem witness_rel :
    (g 0 - algebraMap K _ δ) * (g 0 - algebraMap K _ δ)
      - algebraMap K (TLFin K δ 2) δ * ((g 0 - algebraMap K _ δ) * (g 1 * g 0 - 1))
      - (g 1 - algebraMap K _ δ) * (g 0 - algebraMap K _ δ)
      + (g 1 - algebraMap K _ δ) * (g 1 - algebraMap K _ δ) = 0 := by
  have h0 : g (δ := δ) 0 * g 0 = algebraMap K _ δ * g 0 := e_sq_fin 0
  have h1 : g (δ := δ) 1 * g 1 = algebraMap K _ δ * g 1 := e_sq_fin 1
  have h010 : g (δ := δ) 0 * (g 1 * g 0) = g 0 := by
    rw [← mul_assoc]; exact e_adjacent_fin (Or.inl rfl)
  have hdd : algebraMap K (TLFin K δ 2) δ * algebraMap K _ δ = 1 := by
    rw [← map_mul, hδ, map_one]
  have hc : ∀ x : TLFin K δ 2, x * algebraMap K _ δ = algebraMap K _ δ * x :=
    fun x => (Algebra.commutes δ x).symm
  simp only [mul_sub, sub_mul, mul_one, one_mul, hc, h0, h1, h010, ← mul_assoc, hdd]
  rw [mul_assoc (algebraMap K (TLFin K δ 2) δ * g 0), mul_assoc (algebraMap K (TLFin K δ 2) δ), h010]
  abel

/-- **`HH²(TL₃(δ), K_χ) ≠ 0` at `δ² = 1`.** `F(a, b) = α(a) β(b)` is a Hochschild 2-cocycle
with coefficients in `K`, acted on by `χ` on both sides, and no linear `g` has `F = dg`. Over
every nontrivial commutative ring. -/
theorem hh2_ne_zero [Nontrivial K] :
    (∀ a b c, chi hδ a * F hδ b c - F hδ (a * b) c + F hδ a (b * c) - F hδ a b * chi hδ c = 0) ∧
    ¬ ∃ γ : TLFin K δ 2 →ₗ[K] K, ∀ a b,
        F hδ a b = chi hδ a * γ b - γ (a * b) + γ a * chi hδ b := by
  refine ⟨fun a b c => ?_, fun ⟨γ, hγ⟩ => ?_⟩
  · simp only [F, alpha_mul, beta_mul]; ring
  · set u1 : TLFin K δ 2 := g 0 - algebraMap K _ δ
    set u2 : TLFin K δ 2 := g 1 - algebraMap K _ δ
    set u21 : TLFin K δ 2 := g 1 * g 0 - 1
    have c1 : chi hδ u1 = 0 := by simp [u1, chi_g]
    have c2 : chi hδ u2 = 0 := by simp [u2, chi_g]
    have hcob : ∀ x y, chi hδ x = 0 → chi hδ y = 0 → F hδ x y = -γ (x * y) := by
      intro x y hx hy; rw [hγ, hx, hy]; ring
    have a0 : alpha hδ (g 0) = 0 := by simp [alpha, repA_g, endA_apply]
    have a1 : alpha hδ (g 1) = 1 := by simp [alpha, repA_g, endA_apply]
    have b0 : beta hδ (g 0) = 0 := by simp [beta, repB_g, endB_apply]
    have b1 : beta hδ (g 1) = 1 := by simp [beta, repB_g, endB_apply]
    have aone : alpha hδ (algebraMap K _ δ) = 0 := by
      simp [alpha, AlgHom.commutes, Module.algebraMap_end_apply]
    have bone : beta hδ (algebraMap K _ δ) = 0 := by
      simp [beta, AlgHom.commutes, Module.algebraMap_end_apply]
    have alin : ∀ x y, alpha hδ (x - y) = alpha hδ x - alpha hδ y := by
      intro x y; simp [alpha, map_sub]
    have blin : ∀ x y, beta hδ (x - y) = beta hδ x - beta hδ y := by
      intro x y; simp [beta, map_sub]
    have au1 : alpha hδ u1 = 0 := by rw [alin, a0, aone, sub_zero]
    have au2 : alpha hδ u2 = 1 := by rw [alin, a1, aone, sub_zero]
    have bu1 : beta hδ u1 = 0 := by rw [blin, b0, bone, sub_zero]
    have bu2 : beta hδ u2 = 1 := by rw [blin, b1, bone, sub_zero]
    have c21 : chi hδ u21 = 0 := by simp [u21, chi_g, hδ]
    have key : F hδ u1 u1 - δ * F hδ u1 u21 - F hδ u2 u1 + F hδ u2 u2 = 0 := by
      rw [hcob _ _ c1 c1, hcob _ _ c1 c21, hcob _ _ c2 c1, hcob _ _ c2 c2]
      have := congrArg γ (witness_rel hδ)
      simp only [map_add, map_sub, map_zero, ← Algebra.smul_def, map_smul, smul_eq_mul] at this
      linear_combination -this
    simp only [F, au1, au2, bu1, bu2] at key
    exact one_ne_zero (by linear_combination key)

/-! ## Non-vacuity -/

/-- Over `ℤ` at `δ = −1`, `TL₃` is not rigid. -/
example := hh2_ne_zero (K := ℤ) (δ := -1) (by norm_num)

/-- Over `ℚ` at `δ = 1`. -/
example := hh2_ne_zero (K := ℚ) (δ := 1) (by norm_num)

end QOU.HeckeTemperleyLieb.TLThreeRootOfUnityHH2
