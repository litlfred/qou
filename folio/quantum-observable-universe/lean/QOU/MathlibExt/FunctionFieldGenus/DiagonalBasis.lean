import QOU.MathlibExt.CurveZeta.Constants
import Mathlib.RingTheory.Polynomial.Basic
import Mathlib.LinearAlgebra.Quotient.Pi

/-!
# The genus from a basis adapted to both charts

Let `b` be a basis of `F / k(x)` such that `∑ cᵢ bᵢ` is integral over `k[x]` exactly when every
`cᵢ` is a polynomial, and integral at infinity exactly when every `cᵢ` has degree at most `Nᵢ`.
Then `H¹(0)` and `L(0)` are the sums of those of the line bundles `O(Nᵢ)` on the projective line:

* `genus_of_diagonal`: `genus k F = ∑ max(0, -1 - Nᵢ)`;
* `constDeg_of_diagonal`: `dim_k L(0) = ∑ max(0, Nᵢ + 1)`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain Polynomial

namespace RiemannRoch

section line

variable (k : Type*) [Field k]

/-- The polynomials in `k(x)`. -/
noncomputable def polySub : Submodule k (RatFunc k) :=
  LinearMap.range (IsScalarTower.toAlgHom k k[X] (RatFunc k)).toLinearMap

variable {k} in
theorem mem_polySub {c : RatFunc k} : c ∈ polySub k ↔ ∃ p : k[X], algebraMap k[X] (RatFunc k) p = c :=
  Iff.rfl

/-- The rational functions of degree at most `N`. -/
def degSub (N : ℤ) : Submodule k (RatFunc k) where
  carrier := {c | c = 0 ∨ c.intDegree ≤ N}
  zero_mem' := Or.inl rfl
  add_mem' {a b} ha hb := by
    by_cases hb0 : b = 0
    · rwa [hb0, add_zero]
    by_cases ha0 : a = 0
    · rwa [ha0, zero_add]
    by_cases hab : a + b = 0
    · exact Or.inl hab
    refine Or.inr ((RatFunc.intDegree_add_le hb0 hab).trans (max_le ?_ ?_))
    · exact ha.resolve_left ha0
    · exact hb.resolve_left hb0
  smul_mem' a c hc := by
    rcases hc with rfl | hc
    · exact Or.inl (smul_zero a)
    by_cases ha : a = 0
    · exact Or.inl (by rw [ha, zero_smul])
    by_cases hc0 : c = 0
    · exact Or.inl (by rw [hc0, smul_zero])
    refine Or.inr ?_
    rw [Algebra.smul_def, RatFunc.algebraMap_eq_C, RatFunc.intDegree_mul (by simpa using ha) hc0,
      RatFunc.intDegree_C, zero_add]
    exact hc

variable {k} in
theorem mem_degSub {N : ℤ} {c : RatFunc k} : c ∈ degSub k N ↔ c = 0 ∨ c.intDegree ≤ N := Iff.rfl

variable {k} in
theorem algebraMap_mem_degSub {N : ℤ} {p : k[X]} :
    algebraMap k[X] (RatFunc k) p ∈ degSub k N ↔ p ∈ degreeLT k (N + 1).toNat := by
  rw [mem_degSub, RatFunc.intDegree_algebraMap, mem_degreeLT,
    map_eq_zero_iff _ (IsFractionRing.injective k[X] (RatFunc k))]
  by_cases hp : p = 0
  · simp only [hp, degree_zero, true_or, true_iff]
    exact WithBot.bot_lt_coe _
  · rw [degree_eq_natDegree hp]
    simp only [hp, false_or, Nat.cast_lt]
    omega

theorem finrank_degreeLT (n : ℕ) : Module.finrank k (degreeLT k n) = n := by
  rw [(degreeLTEquiv k n).finrank_eq, Module.finrank_fin_fun]

/-- `H⁰` of `O(N)`. -/
theorem finrank_poly_inf_deg (N : ℤ) :
    Module.finrank k (polySub k ⊓ degSub k N : Submodule k (RatFunc k)) = (N + 1).toNat ∧
      Module.Finite k (polySub k ⊓ degSub k N : Submodule k (RatFunc k)) := by
  haveI : Module.Finite k (degreeLT k (N + 1).toNat) :=
    Module.Finite.equiv (degreeLTEquiv k _).symm
  rw [← finrank_degreeLT k (N + 1).toNat]
  have hinj : Function.Injective (IsScalarTower.toAlgHom k k[X] (RatFunc k)).toLinearMap :=
    IsFractionRing.injective k[X] (RatFunc k)
  have e : (polySub k ⊓ degSub k N : Submodule k (RatFunc k)) =
      (degreeLT k (N + 1).toNat).map (IsScalarTower.toAlgHom k k[X] (RatFunc k)).toLinearMap := by
    ext c
    constructor
    · rintro ⟨⟨p, rfl⟩, h⟩
      exact ⟨p, algebraMap_mem_degSub.1 h, rfl⟩
    · rintro ⟨p, hp, rfl⟩
      exact ⟨⟨p, rfl⟩, algebraMap_mem_degSub.2 hp⟩
  rw [e]
  exact ⟨(Submodule.equivMapOfInjective _ hinj _).finrank_eq.symm,
    Module.Finite.equiv (Submodule.equivMapOfInjective _ hinj _)⟩

theorem mul_X_pow_mem_degSub {N : ℤ} {c : RatFunc k} (m : ℕ) :
    c * RatFunc.X ^ m ∈ degSub k N ↔ c ∈ degSub k (N - m) := by
  rw [mem_degSub, mem_degSub]
  have hX : (RatFunc.X : RatFunc k) ^ m ≠ 0 := pow_ne_zero _ RatFunc.X_ne_zero
  by_cases hc : c = 0
  · simp [hc]
  · rw [RatFunc.intDegree_mul hc hX, RatFunc.intDegree_X_pow]
    simp only [mul_eq_zero, hc, hX, false_or]
    omega

theorem exists_poly_add' (c : RatFunc k) :
    ∃ p : k[X], c - algebraMap k[X] (RatFunc k) p ∈ degSub k (-1) := by
  obtain ⟨p, hp⟩ := RatFunc.exists_poly_add c
  exact ⟨p, hp.imp id fun h => by omega⟩

/-- `H¹` of `O(N)`. -/
theorem finrank_quot_poly_sup_deg (N : ℤ) :
    Module.finrank k (RatFunc k ⧸ (polySub k ⊔ degSub k N)) = (-1 - N).toNat ∧
      Module.Finite k (RatFunc k ⧸ (polySub k ⊔ degSub k N)) := by
  set m := (-1 - N).toNat with hm
  set W := polySub k ⊔ degSub k N with hW
  have hX : (RatFunc.X : RatFunc k) ^ m ≠ 0 := pow_ne_zero _ RatFunc.X_ne_zero
  let ψ : k[X] →ₗ[k] RatFunc k :=
    (LinearMap.mulRight k ((RatFunc.X : RatFunc k) ^ m)⁻¹) ∘ₗ
      (IsScalarTower.toAlgHom k k[X] (RatFunc k)).toLinearMap
  have hψ : ∀ s, ψ s = algebraMap k[X] (RatFunc k) s * ((RatFunc.X : RatFunc k) ^ m)⁻¹ :=
    fun _ => rfl
  let Φ : degreeLT k m →ₗ[k] RatFunc k ⧸ W := W.mkQ ∘ₗ ψ ∘ₗ (degreeLT k m).subtype
  have hinj : Function.Injective Φ := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    rintro ⟨s, hs⟩ h
    refine Subtype.ext ?_
    change s = 0
    have h1 : ψ s ∈ W := (Submodule.Quotient.mk_eq_zero W).1 h
    obtain ⟨_, ⟨p, rfl⟩, d, hd, e⟩ := Submodule.mem_sup.1 h1
    change algebraMap k[X] (RatFunc k) p + d = ψ s at e
    by_cases hm0 : m = 0
    · rw [hm0, mem_degreeLT] at hs
      exact degree_eq_bot.1 (Nat.WithBot.lt_zero_iff.1 (by simpa using hs))
    have h2 : algebraMap k[X] (RatFunc k) (s - p * X ^ m) = d * RatFunc.X ^ m := by
      rw [hψ] at e
      rw [map_sub, map_mul, map_pow, RatFunc.algebraMap_X, eq_sub_iff_add_eq'.2 e]
      linear_combination (-(algebraMap k[X] (RatFunc k)) s) * mul_inv_cancel₀ hX
    have h3 : s - p * X ^ m = 0 := by
      have h4 : algebraMap k[X] (RatFunc k) (s - p * X ^ m) ∈ degSub k (-1) := by
        rw [h2, mul_X_pow_mem_degSub]
        have : N ≤ -1 - m := by omega
        exact hd.imp id fun h => h.trans this
      rw [algebraMap_mem_degSub, mem_degreeLT] at h4
      exact degree_eq_bot.1 (Nat.WithBot.lt_zero_iff.1 (by simpa using h4))
    have h5 : s = p * X ^ m := sub_eq_zero.1 h3
    by_cases hp : p = 0
    · rw [h5, hp, zero_mul]
    · rw [mem_degreeLT, h5, degree_mul, degree_X_pow, degree_eq_natDegree hp] at hs
      exfalso
      have : p.natDegree + m < m := by exact_mod_cast hs
      omega
  have hsurj : Function.Surjective Φ := by
    intro q
    obtain ⟨c, rfl⟩ := W.mkQ_surjective q
    obtain ⟨p, hp⟩ := exists_poly_add' k c
    obtain ⟨s, hs⟩ := exists_poly_add' k ((c - algebraMap k[X] (RatFunc k) p) * RatFunc.X ^ m)
    have hs' : s ∈ degreeLT k m := by
      have h1 : algebraMap k[X] (RatFunc k) s ∈ degSub k ((m : ℤ) - 1) := by
        have h2 : (c - algebraMap k[X] (RatFunc k) p) * RatFunc.X ^ m ∈ degSub k ((m : ℤ) - 1) := by
          rw [mul_X_pow_mem_degSub]
          exact hp.imp id fun h => by omega
        have h3 := (degSub k ((m : ℤ) - 1)).sub_mem h2
          (show _ ∈ degSub k ((m : ℤ) - 1) from hs.imp id fun h => by omega)
        rwa [sub_sub_cancel] at h3
      rwa [algebraMap_mem_degSub, sub_add_cancel, Int.toNat_natCast] at h1
    refine ⟨⟨s, hs'⟩, ?_⟩
    change W.mkQ (ψ s) = W.mkQ c
    rw [Submodule.mkQ_apply, Submodule.mkQ_apply, Submodule.Quotient.eq]
    have h4 : ψ s - c = algebraMap k[X] (RatFunc k) (-p) -
        ((c - algebraMap k[X] (RatFunc k) p) * RatFunc.X ^ m - algebraMap k[X] (RatFunc k) s) *
          (RatFunc.X ^ m)⁻¹ := by
      rw [hψ, map_neg]
      linear_combination (c - (algebraMap k[X] (RatFunc k)) p) * mul_inv_cancel₀ hX
    rw [h4]
    refine W.sub_mem (Submodule.mem_sup_left ⟨-p, rfl⟩) (Submodule.mem_sup_right ?_)
    have h5 : ((c - algebraMap k[X] (RatFunc k) p) * RatFunc.X ^ m - algebraMap k[X] (RatFunc k) s) *
          (RatFunc.X ^ m)⁻¹ ∈ degSub k (-1 - m) := by
      rw [← mul_X_pow_mem_degSub, inv_mul_cancel_right₀ hX]; exact hs
    by_cases hN : N ≤ -1
    · exact h5.imp id fun h => by omega
    · exact h5.imp id fun h => by omega
  let e := LinearEquiv.ofBijective Φ ⟨hinj, hsurj⟩
  haveI : Module.Finite k (degreeLT k m) := Module.Finite.equiv (degreeLTEquiv k m).symm
  exact ⟨by rw [← e.finrank_eq, finrank_degreeLT], Module.Finite.equiv e⟩

end line

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

section diagonal

variable {ι : Type*} [Fintype ι] (b : Module.Basis ι (RatFunc k) F) (N : ι → ℤ)

/-- Coordinates in the basis, over `k`. -/
noncomputable def coordEquiv : F ≃ₗ[k] (ι → RatFunc k) := b.equivFun.restrictScalars k

variable {b N}
  (h₁ : ∀ c : ι → RatFunc k, IsIntegral k[X] (∑ i, c i • b i) ↔ ∀ i, c i ∈ polySub k)
  (h₂ : ∀ c : ι → RatFunc k,
    IsIntegral (RatFunc.inftyRing k) (∑ i, c i • b i) ↔ ∀ i, c i ∈ degSub k (N i))

include h₁ in
theorem U₁_diagonal : (U₁ k F (0 : Divisor (chart₁ k F) (chart₂ k F))).map
    (coordEquiv b).toLinearMap = Submodule.pi Set.univ fun _ => polySub k := by
  ext c
  rw [Submodule.mem_map_equiv, mem_U₁_zero, Submodule.mem_pi]
  have : (coordEquiv b).symm c = ∑ i, c i • b i := b.equivFun_symm_apply c
  rw [this]
  simp only [Set.mem_univ, true_implies, ← h₁]
  exact ⟨fun ⟨y, hy⟩ => hy ▸ y.2, fun h => ⟨⟨_, h⟩, rfl⟩⟩

include h₂ in
theorem U₂_diagonal : (U₂ k F (0 : Divisor (chart₁ k F) (chart₂ k F))).map
    (coordEquiv b).toLinearMap = Submodule.pi Set.univ fun i => degSub k (N i) := by
  ext c
  rw [Submodule.mem_map_equiv, mem_U₂_zero, Submodule.mem_pi]
  have : (coordEquiv b).symm c = ∑ i, c i • b i := b.equivFun_symm_apply c
  rw [this]
  simp only [Set.mem_univ, true_implies, ← h₂]
  exact ⟨fun ⟨y, hy⟩ => hy ▸ y.2, fun h => ⟨⟨_, h⟩, rfl⟩⟩

theorem pi_sup_pi {M : ι → Type*} [∀ i, AddCommGroup (M i)] [∀ i, Module k (M i)]
    (p q : ∀ i, Submodule k (M i)) :
    Submodule.pi Set.univ p ⊔ Submodule.pi Set.univ q = Submodule.pi Set.univ fun i => p i ⊔ q i := by
  apply le_antisymm
  · exact sup_le (fun x hx i hi => Submodule.mem_sup_left (hx i hi))
      fun x hx i hi => Submodule.mem_sup_right (hx i hi)
  · intro x hx
    choose y hy z hz e using fun i => Submodule.mem_sup.1 (hx i trivial)
    exact Submodule.mem_sup.2 ⟨y, fun i _ => hy i, z, fun i _ => hz i, funext e⟩

include h₁ h₂ in
/-- **The genus from an adapted basis.** -/
theorem genus_of_diagonal [DecidableEq ι] : genus k F = ∑ i, (-1 - N i).toNat := by
  have e1 : genus k F = Module.finrank k ((ι → RatFunc k) ⧸
      Submodule.pi Set.univ fun i => polySub k ⊔ degSub k (N i)) := by
    refine (Submodule.Quotient.equiv _ _ (coordEquiv b) ?_).finrank_eq
    change Submodule.map (coordEquiv b).toLinearMap (_ ⊔ _) = _
    rw [Submodule.map_sup, U₁_diagonal h₁, U₂_diagonal h₂, pi_sup_pi]
  rw [e1, (Submodule.quotientPi _).finrank_eq]
  haveI := fun i => (finrank_quot_poly_sup_deg k (N i)).2
  rw [Module.finrank_pi_fintype]
  exact Finset.sum_congr rfl fun i _ => (finrank_quot_poly_sup_deg k (N i)).1

include h₁ h₂ in
/-- **The constants from an adapted basis.** -/
theorem constDeg_of_diagonal : constDeg k F = ∑ i, (N i + 1).toNat := by
  have e0 : (L k F (0 : Divisor (chart₁ k F) (chart₂ k F))).map (coordEquiv b).toLinearMap =
      Submodule.pi Set.univ fun i => polySub k ⊓ degSub k (N i) := by
    rw [L, Submodule.map_inf (coordEquiv b).toLinearMap (coordEquiv b).injective, U₁_diagonal h₁, U₂_diagonal h₂]
    ext c
    simp only [Submodule.mem_inf, Submodule.mem_pi, Set.mem_univ, true_implies, forall_and]
  have e1 : (Submodule.pi Set.univ fun i => polySub k ⊓ degSub k (N i) :
      Submodule k (ι → RatFunc k)) ≃ₗ[k] ∀ i, (polySub k ⊓ degSub k (N i) : Submodule k _) :=
    { toFun := fun c i => ⟨c.1 i, c.2 i trivial⟩
      invFun := fun c => ⟨fun i => c i, fun i _ => (c i).2⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  rw [constDeg, ((coordEquiv b).submoduleMap _).finrank_eq, e0, e1.finrank_eq]
  haveI := fun i => (finrank_poly_inf_deg k (N i)).2
  rw [Module.finrank_pi_fintype]
  exact Finset.sum_congr rfl fun i _ => (finrank_poly_inf_deg k (N i)).1

end diagonal

end RiemannRoch
