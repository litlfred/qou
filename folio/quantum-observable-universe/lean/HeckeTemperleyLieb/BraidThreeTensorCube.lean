import HeckeTemperleyLieb.GaugeHeckeBraidThreeFaithful
import BraidKnotOctonion.TensorEmbedding

/-!
# Braids on three strands are determined by their action on `V^{⊗3}`

Let `R` be an integral domain and let `q` be a unit of `R` such that `ℤ[T, T⁻¹] → R`, `T ↦ q`, is
injective. Let `B₃` act on `V^{⊗3}`, `V = R²`, by `σ_j ↦ Ř_{j,j+1}`. `eq_one_of_strandBraid`: a
braid that acts as the identity is trivial.

The vector `e₀₀₀` is multiplied by `q` for each crossing, so the exponent sum of the braid is `0`.
The map `cube` embeds the block `[2, 1]` of `H₃(q)` in the span of `e₀₀₁, e₀₁₀, e₁₀₀`
(`strandBraid_cube`), so the braid acts trivially on that block. The two facts give `g = 1`
(`GaugeHeckeBraidThree.eq_one_of_blocks`).

-- Ref: [kassel2008] C. Kassel, V. Turaev, Braid Groups, GTM 247 (2008), §3.3.
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.BraidThreeTensorCube

open QOU.MathlibExt.Braid LaurentPolynomial QOU.IwahoriHecke.TensorEmbed
open QOU.IwahoriHecke.RMatrix
open QOU.HeckeTemperleyLieb.BurauTwoBlockEnd QOU.HeckeTemperleyLieb.GaugeHeckeBraidThree

variable {R : Type*} [CommRing R]

/-- The endomorphisms of `V^{⊗3}`. -/
abbrev E (R : Type*) [CommRing R] : Type _ := Module.End R ((Fin 3 → Fin 2) → R)

/-- The block `[2, 1]` inside `V^{⊗3}`. -/
def cube (q qi : R) (v : Fin 2 → R) (a : Fin 3 → Fin 2) : R :=
  if a = ![0, 0, 1] then -(q ^ 2 + 1) * v 0 + v 1
  else if a = ![0, 1, 0] then q ^ 3 * v 0 + qi * v 1
  else if a = ![1, 0, 0] then q ^ 2 * v 0 - (q ^ 2 + 1) * v 1 else 0

/-- The vector `e₀₀₀`. -/
def top (a : Fin 3 → Fin 2) : R := if a = ![0, 0, 0] then 1 else 0

lemma sum_cube (f : (Fin 3 → Fin 2) → R) : ∑ a, f a =
    f ![0, 0, 0] + f ![0, 0, 1] + f ![0, 1, 0] + f ![0, 1, 1] + f ![1, 0, 0] + f ![1, 0, 1] +
      f ![1, 1, 0] + f ![1, 1, 1] := by
  have : (Finset.univ : Finset (Fin 3 → Fin 2)) = {![0, 0, 0], ![0, 0, 1], ![0, 1, 0], ![0, 1, 1],
      ![1, 0, 0], ![1, 0, 1], ![1, 1, 0], ![1, 1, 1]} := by decide
  rw [this]
  repeat rw [Finset.sum_insert (by decide)]
  rw [Finset.sum_singleton]; ring

lemma exists_cube (a : Fin 3 → Fin 2) : ∃ i j k, a = ![i, j, k] :=
  ⟨a 0, a 1, a 2, by ext i; fin_cases i <;> rfl⟩

lemma strandBraid_zero (q qi : R) (i j k i' j' k' : Fin 2) :
    strandBraid q qi (0 : Fin 2) ![i, j, k] ![i', j', k'] =
      if k = k' then rCheck q qi (i, j) (i', j') else 0 := by
  rw [strandBraid, braidAt, embedPair_apply]
  refine if_congr ⟨fun h => h 2 (by decide) (by decide), fun h l h0 h1 => ?_⟩ rfl rfl
  fin_cases l
  exacts [absurd rfl h0, absurd rfl h1, h]

lemma strandBraid_one (q qi : R) (i j k i' j' k' : Fin 2) :
    strandBraid q qi (1 : Fin 2) ![i, j, k] ![i', j', k'] =
      if i = i' then rCheck q qi (j, k) (j', k') else 0 := by
  rw [strandBraid, braidAt, embedPair_apply]
  refine if_congr ⟨fun h => h 0 (by decide) (by decide), fun h l h0 h1 => ?_⟩ rfl rfl
  fin_cases l
  exacts [h, absurd rfl h0, absurd rfl h1]

/-- **`cube` intertwines the block `[2, 1]` with `Ř`.** -/
theorem strandBraid_cube {q qi : R} (h : q * qi = 1) (j : Fin 2) (v : Fin 2 → R) :
    (strandBraid q qi j).mulVec (cube q qi v) = cube q qi (gen q qi j v) := by
  funext a
  obtain ⟨a, b, c, rfl⟩ := exists_cube a
  change ∑ x : Fin 3 → Fin 2, _ * _ = _
  rw [sum_cube]
  fin_cases j <;> fin_cases a <;> fin_cases b <;> fin_cases c <;>
    simp [strandBraid_zero, strandBraid_one, cube, gen] <;>
    first
      | ring1
      | linear_combination (-q * v 1) * h
      | linear_combination (v 1 - q ^ 2 * v 0 + q ^ 2 * v 1) * h
      | linear_combination (q ^ 2 * v 0 + v 0 - v 1) * h
      | linear_combination (q * v 0) * h

theorem strandBraid_top (q qi : R) (j : Fin 2) :
    (strandBraid q qi j).mulVec top = q • top := by
  funext a
  obtain ⟨a, b, c, rfl⟩ := exists_cube a
  change ∑ x : Fin 3 → Fin 2, _ * _ = _
  rw [sum_cube]
  fin_cases j <;> fin_cases a <;> fin_cases b <;> fin_cases c <;>
    simp [strandBraid_zero, strandBraid_one, top]

/-- If each `σ_j` acts on the vectors `ι v` through `τ (σ_j)`, so does every braid. -/
lemma intertwine {V G : Type*} [Group G] [MulAction G V] {θ : BraidGroup 2 →* (E R)ˣ}
    (τ : BraidGroup 2 →* G) (ι : V → (Fin 3 → Fin 2) → R)
    (h : ∀ j v, θ (σ j) • ι v = ι (τ (σ j) • v)) (g : BraidGroup 2) :
    ∀ v, θ g • ι v = ι (τ g • v) := by
  have hg : g ∈ Subgroup.closure (Set.range fun j : Fin 2 => (σ j : BraidGroup 2)) := by
    rw [show Subgroup.closure (Set.range fun j : Fin 2 => (σ j : BraidGroup 2)) = ⊤ from
      PresentedGroup.closure_range_of _]; trivial
  induction hg using Subgroup.closure_induction with
  | mem x hx => obtain ⟨j, rfl⟩ := hx; exact h j
  | one => intro v; simp
  | mul x y _ _ hx hy =>
    intro v
    rw [map_mul, mul_smul, hy, hx, map_mul, mul_smul]
  | inv x _ hx =>
    intro v
    rw [map_inv, inv_smul_eq_iff, hx, map_inv, smul_inv_smul]

/-- **A braid on three strands that acts trivially on `V^{⊗3}` is trivial**, for `q` generic. -/
theorem eq_one_of_strandBraid [IsDomain R] (q : Rˣ)
    (hq : Function.Injective (eval₂ (Int.castRingHom R) q)) {θ : BraidGroup 2 →* (E R)ˣ}
    (hθ : ∀ j, (θ (σ j) : E R) = (strandBraid (q : R) (q⁻¹ : Rˣ) j).toLin') {g : BraidGroup 2}
    (hg : θ g = 1) : g = 1 := by
  set φ := eval₂ (Int.castRingHom R) q with hφ
  have hT : ∀ n : ℤ, φ (T n) = ((q ^ n : Rˣ) : R) := fun n => eval₂_T _ _ _
  have huq : Units.map (φ : L →* R) uq = q := Units.ext ((hT 1).trans (by rw [zpow_one]))
  refine eq_one_of_blocks ?_ (LinearMap.ext fun v => ?_)
  · have h := intertwine (θ := θ) ((zpowersHom Rˣ q).comp (exponentSum 2))
      (fun r : R => r • top) (fun j r => by
        change (θ (σ j) : E R) _ = _
        have e : ((zpowersHom Rˣ q).comp (exponentSum 2)) (σ j) = q := by simp
        rw [hθ, map_smul]
        change r • (strandBraid _ _ j).mulVec top = _
        rw [strandBraid_top, e, smul_smul, Units.smul_def, smul_eq_mul,
          mul_comm]) g 1
    rw [hg, one_smul] at h
    have h0 := congrFun h ![0, 0, 0]
    simp only [top, Pi.smul_apply, ite_true, smul_eq_mul, mul_one, Units.smul_def,
      MonoidHom.comp_apply, zpowersHom_apply] at h0
    rw [← hT, ← map_one φ] at h0
    exact T_eq_one (hq h0).symm
  · have h := intertwine (θ := θ) (burauEnd q) (cube (q : R) (q⁻¹ : Rˣ)) (fun j v => by
      change (θ (σ j) : E R) _ = _
      rw [hθ]
      change (strandBraid _ _ j).mulVec _ = _
      rw [strandBraid_cube q.mul_inv, burauEnd_σ]; rfl) g (φ ∘ v)
    rw [hg, one_smul] at h
    have hn := burauEnd_natural φ uq g v
    rw [huq] at hn
    have h3 : (q : R) ^ 4 + q ^ 2 + 1 ≠ 0 := fun h0 => by
      have : φ (T 4 + T 2 + T 0) = φ 0 := by
        rw [map_add, map_add, hT, hT, hT, map_zero, ← h0, zpow_zero, Units.val_one]; norm_cast
      have := congrArg (fun p : L => p.coeff 4) (hq this)
      simp only [T, AddMonoidAlgebra.coeff_add, AddMonoidAlgebra.coeff_single, Finsupp.add_apply,
        Finsupp.single_apply, AddMonoidAlgebra.coeff_zero, Finsupp.zero_apply] at this
      norm_num at this
    have hinj : Function.Injective (cube (q : R) (q⁻¹ : Rˣ)) := fun x y e => by
      have e0 := congrFun e ![0, 0, 1]
      have e1 := congrFun e ![0, 1, 0]
      simp [cube] at e0 e1
      have hqi : (q : R) * (q⁻¹ : Rˣ) = 1 := q.mul_inv
      have k : ((q : R) ^ 4 + q ^ 2 + 1) * (x 0 - y 0) = 0 := by
        linear_combination q * e1 - e0 - (x 1 - y 1) * hqi
      have k0 := sub_eq_zero.mp ((mul_eq_zero.mp k).resolve_left h3)
      have k1 : x 1 = y 1 := by rw [k0] at e0; exact add_left_cancel e0
      funext i; fin_cases i
      exacts [k0, k1]
    have h4 := (hinj h).trans hn
    funext i
    exact (hq (congrFun h4 i)).symm

end QOU.HeckeTemperleyLieb.BraidThreeTensorCube
