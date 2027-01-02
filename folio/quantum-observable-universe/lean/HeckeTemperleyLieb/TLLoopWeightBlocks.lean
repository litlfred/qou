import HeckeTemperleyLieb.TLLoopWeightCells
import HeckeTemperleyLieb.TLCoefficientFunctional
import HeckeTemperleyLieb.TLFullTwistScalar
import MathlibExt.CentralCornerRadical
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
import Mathlib.LinearAlgebra.Dual.Lemmas

/-!
# The loop-weight class on the blocks of the Temperley–Lieb algebra

Let `K` be a field in which `n!` is not zero, `δ ≠ 0` and `δ² ≠ 4`. On a block of `End(n) ≅ TL_n(δ)` that is not a semisimple ring
the loop-weight cocycle `Φ_δ` is not a coboundary (`not_isPrimitiveOn`). So its class in the second Hochschild cohomology of the
block is not zero.

The proof: over the algebraic closure `δ = -(A² + A⁻²)`, and `A` deforms to `A' = A + ε t` with `δ + ε = -(A'² + A'⁻²)`. The full
twist over the dual numbers acts on `u` strands by `A' ^ (u (u + 2))`. If `Φ_δ` were a coboundary on the block, these scalars would
agree in all cells of the block (`TLLoopWeightCells.family_scalars`), so `4 k (u + k + 1) = 0` in `K` for two cells `u` and `u + 2k`.
A block that is not semisimple has two cells.
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLLoopWeightBlocks

open CategoryTheory RTL TrivSqZeroExt _root_.MathlibExt
open QOU.HeckeTemperleyLieb.TLLoopWeightCocycle QOU.HeckeTemperleyLieb.TLRect QOU.HeckeTemperleyLieb.TLLoopWeightCells

universe u

/-- **The deformed parameter.** If `2` and `A⁴ - 1` are units, `A` deforms to a unit `A'` with `δ + ε = -(A'² + A'⁻²)`. -/
theorem exists_deformed_unit {L : Type u} [CommRing L] (A : Lˣ) {δ : L} (hδ : δ = -((A : L) ^ 2 + ((A⁻¹ : Lˣ) : L) ^ 2))
    (h2 : IsUnit (2 : L)) (h4 : IsUnit ((A : L) ^ 4 - 1)) : ∃ A' : (DualNumber L)ˣ, fst (A' : DualNumber L) = A ∧
      IsUnit (snd (A' : DualNumber L)) ∧ δε δ = -((A' : DualNumber L) ^ 2 + ((A'⁻¹ : (DualNumber L)ˣ) : DualNumber L) ^ 2) := by
  obtain ⟨w, hw⟩ := h2.mul h4
  set B : L := ((A⁻¹ : Lˣ) : L) with hB
  have hAB : (A : L) * B = 1 := A.mul_inv
  set t : L := -((A : L) ^ 3 * ((w⁻¹ : Lˣ) : L)) with ht
  have hw' : 2 * ((A : L) ^ 4 - 1) * ((w⁻¹ : Lˣ) : L) = 1 := by rw [← hw]; exact w.mul_inv
  have e1 : ((inl (A : L) + inr t : DualNumber L)) * (inl B - inr (B ^ 2 * t)) = 1 := by
    ext
    · simp [hAB]
    · simp only [snd_mul, fst_add, fst_inl, fst_inr, add_zero, snd_sub, snd_inl, snd_inr, zero_sub, smul_eq_mul, fst_sub, sub_zero,
        snd_add, zero_add, MulOpposite.smul_eq_mul_unop, MulOpposite.unop_op, snd_one]
      linear_combination (-(B * t)) * hAB
  refine ⟨⟨_, _, e1, by rw [mul_comm]; exact e1⟩, by simp, ?_, ?_⟩
  · change IsUnit (snd (inl (A : L) + inr t : DualNumber L))
    simp only [snd_add, snd_inl, snd_inr, zero_add, ht]
    exact ((A.isUnit.pow 3).mul w⁻¹.isUnit).neg
  · change _ = -((inl (A : L) + inr t : DualNumber L) ^ 2 + (inl B - inr (B ^ 2 * t)) ^ 2)
    ext
    · simp [hδ]
    · simp only [δε, snd_add, snd_inl, DualNumber.snd_eps, zero_add, snd_neg, pow_two, snd_mul, fst_add, fst_inl, fst_inr, add_zero,
        snd_sub, snd_inr, zero_sub, smul_eq_mul, fst_sub, sub_zero, MulOpposite.smul_eq_mul_unop, MulOpposite.unop_op]
      have h3 : (A : L) ^ 3 * B ^ 3 = 1 := by rw [← mul_pow, hAB, one_pow]
      linear_combination (-1 : L) * hw' + (2 * ((w⁻¹ : Lˣ) : L)) * h3

/-- A functional on the coefficients, on dual numbers. -/
def dualMap {K L : Type u} [CommRing K] [CommRing L] [Algebra K L] (φ : L →ₗ[K] K) : DualNumber L →+ DualNumber K where
  toFun x := inl (φ (fst x)) + inr (φ (snd x))
  map_zero' := by simp
  map_add' x y := by ext <;> simp

/-- The dual numbers of an algebra. -/
def dualIncl (K L : Type u) [CommRing K] [CommRing L] [Algebra K L] : DualNumber K →+* DualNumber L where
  toFun x := inl (algebraMap K L (fst x)) + inr (algebraMap K L (snd x))
  map_zero' := by simp
  map_one' := by simp
  map_add' x y := by ext <;> simp [Algebra.smul_def]
  map_mul' x y := by
    ext
    · simp
    · simp only [snd_add, snd_inl, snd_inr, zero_add, snd_mul, fst_add, fst_inl, fst_inr, add_zero, smul_eq_mul,
        MulOpposite.smul_eq_mul_unop, MulOpposite.unop_op, map_add, map_mul]

theorem dualMap_mul {K L : Type u} [CommRing K] [CommRing L] [Algebra K L] (φ : L →ₗ[K] K) (r : DualNumber K)
    (s : DualNumber L) : dualMap φ (dualIncl K L r * s) = r * dualMap φ s := by
  have h : ∀ (a : K) (b : L), φ (algebraMap K L a * b) = a * φ b := fun a b => by
    rw [← Algebra.smul_def, map_smul, smul_eq_mul]
  have h' : ∀ (a : K) (b : L), φ (b * algebraMap K L a) = a * φ b := fun a b => by rw [mul_comm, h]
  ext
  · simp [dualMap, dualIncl, h]
  · simp [dualMap, dualIncl, h', mul_comm, add_comm]

/-- Positive numbers up to `n` are not zero in a field in which `n!` is not zero. -/
theorem cast_ne_zero_of_factorial {K : Type u} [CommRing K] {n : ℕ} (hn : (n.factorial : K) ≠ 0) {k : ℕ} (h1 : 0 < k)
    (hk : k ≤ n) : (k : K) ≠ 0 := by
  obtain ⟨m, hm⟩ := Nat.dvd_factorial h1 hk
  intro h
  rw [hm, Nat.cast_mul, h, zero_mul] at hn
  exact hn rfl

/-- The parameter of the braiding over the algebraic closure. -/
theorem exists_parameter {L : Type u} [CommRing L] (hL : IsField L) (hroot : ∀ x : L, ∃ y, y ^ 2 = x) (h2 : (2 : L) ≠ 0)
    {δ : L} (hδ : δ ^ 2 ≠ 4) : ∃ A : Lˣ, δ = -((A : L) ^ 2 + ((A⁻¹ : Lˣ) : L) ^ 2) ∧ (A : L) ^ 4 - 1 ≠ 0 := by
  obtain ⟨h, hh⟩ := hL.mul_inv_cancel h2
  obtain ⟨s, hs⟩ := hroot (δ ^ 2 - 4)
  obtain ⟨x, hx⟩ := hroot ((-δ + s) * h)
  have h1 : x * (x * ((-δ - s) * h)) = 1 := by
    linear_combination ((-δ - s) * h) * hx - h ^ 2 * hs + (2 * h + 1) * hh
  let A : Lˣ := ⟨x, x * ((-δ - s) * h), h1, by rw [mul_comm]; exact h1⟩
  have hinv : (x * ((-δ - s) * h)) ^ 2 = (-δ - s) * h := by linear_combination ((-δ - s) * h) * h1
  have hδA : δ = -((A : L) ^ 2 + ((A⁻¹ : Lˣ) : L) ^ 2) := by
    change δ = -(x ^ 2 + (x * ((-δ - s) * h)) ^ 2)
    rw [hinv, hx]
    linear_combination (-δ) * hh
  refine ⟨A, hδA, fun h4 => hδ ?_⟩
  have e : (A : L) * ((A⁻¹ : Lˣ) : L) = 1 := A.mul_inv
  have e2 : ((A⁻¹ : Lˣ) : L) ^ 2 = (A : L) ^ 2 := by
    linear_combination (-((A⁻¹ : Lˣ) : L) ^ 2) * h4 + ((A : L) ^ 2 * ((A : L) * ((A⁻¹ : Lˣ) : L) + 1)) * e
  rw [hδA, e2]
  linear_combination 4 * h4

/-- **The loop-weight class does not vanish on a block that is not semisimple.** Let `K` be a field with `n! ≠ 0`, `δ ≠ 0` and
`δ² ≠ 4`. Let `β` be a primitive idempotent of the centre of `End(n) ≅ TL_n(δ)` whose block `β End(n)` is not a semisimple ring.
Then the loop-weight cocycle `Φ_δ` is not the coboundary of a linear map on this block. -/
theorem not_isPrimitiveOn {K : Type u} [CommRing K] (hK : IsField K) {δ : K} (hδ : δ ≠ 0) (hδ4 : δ ^ 2 ≠ 4) {n : ℕ}
    (hn : (n.factorial : K) ≠ 0) {β : End (obj δ n)} (hβ : ∀ x, β * x = x * β) (h2 : IsIdempotentElem β)
    (hprim : ∀ g : End (obj δ n), (∀ x, g * x = x * g) → g * g = g → β * g = g → g = 0 ∨ g = β)
    (hB : ¬ IsSemisimpleRing h2.Corner) (ψ : End (obj δ n) →ₗ[K] End (obj δ n)) : ¬ IsPrimitiveOn β (phiEnd δ n) ψ := by
  intro hψ
  letI := hK.toField
  have hδu : IsUnit δ := isUnit_iff_ne_zero.2 hδ
  haveI : Module.Finite K (End (obj δ n)) := Module.Finite.equiv (M := TLDiagram n n → K) (End.linearEquiv (R := K) (X := obj δ n)).symm
  haveI : IsArtinianRing (End (obj δ n)) := IsArtinianRing.of_finite K _
  obtain ⟨a, b, hab⟩ := exists_pairs hδu n
  obtain ⟨N, hl, hr, hN, hNβ, hN0⟩ := exists_nil_ideal_of_corner hβ h2 hB
  obtain ⟨u, t, hut, hu, ht⟩ := (cellChainOf n (fun u => G0 (a u)) (fun u => G0 (b u)) hab).exists_two_meets hK hβ h2 hl hr hN hNβ hN0
  -- the two cells are cells of `n` strands
  have hcell : ∀ v, (cellChainOf n (fun u => G0 (a u)) (fun u => G0 (b u)) hab).Meets β v → v ≤ n ∧ (n + v) % 2 = 0 := by
    intro v hv
    have hne : G0 (a v) ≠ 0 := fun h0 => hv (by
      have : (cellChainOf n (fun u => G0 (a u)) (fun u => G0 (b u)) hab).e v = 0 := by
        change End.of (G0 (a v) ≫ G0 (b v)) = 0
        rw [h0, Limits.zero_comp]; rfl
      rw [this, mul_zero]
      exact zero_mem _)
    refine ⟨CellChain.le_of_meets _ hv, ?_⟩
    by_contra hodd
    exact hne (hom_zero_of_odd (by omega) _)
  -- the deformed parameter over the algebraic closure
  let L := AlgebraicClosure K
  have hinj : Function.Injective (algebraMap K L) := (algebraMap K L).injective
  have hn2 : 2 ≤ n := by
    have := hcell u hu; have := hcell t ht; omega
  have h20 : (2 : K) ≠ 0 := by simpa using cast_ne_zero_of_factorial hn (k := 2) (by norm_num) hn2
  have h2L : (2 : L) ≠ 0 := by
    have := (map_ne_zero_iff _ hinj).2 h20
    rwa [map_ofNat] at this
  have hδL : (algebraMap K L δ) ^ 2 ≠ 4 := fun h => hδ4 (hinj (by rw [map_pow, h, map_ofNat]))
  obtain ⟨A, hA, hA4⟩ := exists_parameter (Field.toIsField L) (fun x => IsAlgClosed.exists_pow_nat_eq x (by norm_num)) h2L hδL
  obtain ⟨A', hA0, hA1, hA'⟩ := exists_deformed_unit A hA (isUnit_iff_ne_zero.2 h2L) (isUnit_iff_ne_zero.2 hA4)
  have hι : dualIncl K L (δε δ) = δε (algebraMap K L δ) := by
    ext <;> simp [dualIncl, δε]
  have hA'' : dualIncl K L (δε δ) = -((A' : DualNumber L) ^ 2 + ((A'⁻¹ : (DualNumber L)ˣ) : DualNumber L) ^ 2) := hι.trans hA'
  -- every functional on the coefficients gives a natural family over `K`
  have key : ∀ φ : L →ₗ[K] K, dualMap φ ((A' : DualNumber L) ^ (u * (u + 2))) = dualMap φ ((A' : DualNumber L) ^ (t * (t + 2))) := by
    intro φ
    refine family_scalars hK hδu hab hβ h2 hprim hψ
      (fun m => red (dualIncl K L) (dualMap φ) (tw A' hA'' (obj _ m))) (c := fun m => dualMap φ ((A' : DualNumber L) ^ (m * (m + 2))))
      (fun f => ?_) (fun m => ?_) hu ht
    · rw [← red_comp_ext (dualMap_mul φ), ← red_ext_comp (dualMap_mul φ), tw_naturality]
    · rw [← red_smul_id, ← red_sub]
      exact red_mem_thr (dualMap_mul φ) (tw_mod_thr A' hA'' (obj _ m))
  have hpow : (A' : DualNumber L) ^ (u * (u + 2)) = (A' : DualNumber L) ^ (t * (t + 2)) := by
    have h : ∀ φ : L →ₗ[K] K, φ (fst ((A' : DualNumber L) ^ (u * (u + 2)))) = φ (fst ((A' : DualNumber L) ^ (t * (t + 2)))) ∧
        φ (snd ((A' : DualNumber L) ^ (u * (u + 2)))) = φ (snd ((A' : DualNumber L) ^ (t * (t + 2)))) := fun φ => by
      have h1 := congrArg fst (key φ)
      have h2 := congrArg snd (key φ)
      simp only [dualMap, AddMonoidHom.coe_mk, ZeroHom.coe_mk, fst_add, fst_inl, fst_inr, add_zero, snd_add, snd_inl, snd_inr,
        zero_add] at h1 h2
      exact ⟨h1, h2⟩
    refine TrivSqZeroExt.ext (sub_eq_zero.1 ((Module.forall_dual_apply_eq_zero_iff K _).1 fun φ => ?_))
      (sub_eq_zero.1 ((Module.forall_dual_apply_eq_zero_iff K _).1 fun φ => ?_))
    · rw [map_sub, (h φ).1, sub_self]
    · rw [map_sub, (h φ).2, sub_self]
  -- the exponents agree in `L`
  have hexp : ∀ m : ℕ, snd ((A' : DualNumber L) ^ m) * A = (m : L) * fst ((A' : DualNumber L) ^ m) * snd (A' : DualNumber L) := by
    intro m
    rw [snd_pow, fst_pow, hA0]
    rcases m with _ | m
    · simp
    · simp only [Nat.pred_succ, smul_eq_mul, nsmul_eq_mul, pow_succ]; ring
  have hE : ((u * (u + 2) : ℕ) : L) = ((t * (t + 2) : ℕ) : L) := by
    have h1 := hexp (u * (u + 2))
    rw [hpow, hexp] at h1
    have hu1 : IsUnit (fst ((A' : DualNumber L) ^ (t * (t + 2))) * snd (A' : DualNumber L)) := by
      rw [fst_pow, hA0]; exact (A.isUnit.pow _).mul hA1
    refine (hu1.mul_right_cancel ?_).symm
    linear_combination h1
  have hEK : ((u * (u + 2) : ℕ) : K) = ((t * (t + 2) : ℕ) : K) := hinj (by rw [map_natCast, map_natCast, hE])
  -- but they are different in `K`
  have main : ∀ {x y : ℕ}, x < y → y ≤ n → (n + x) % 2 = 0 → (n + y) % 2 = 0 → ((x * (x + 2) : ℕ) : K) ≠ ((y * (y + 2) : ℕ) : K) := by
    intro x y hxy hyn hx hy h
    obtain ⟨k, rfl⟩ : ∃ k, y = x + 2 * k := ⟨(y - x) / 2, by omega⟩
    have h1 := cast_ne_zero_of_factorial hn (k := k) (by omega) (by omega)
    have h3 := cast_ne_zero_of_factorial hn (k := x + k + 1) (by omega) (by omega)
    refine mul_ne_zero (mul_ne_zero (mul_ne_zero h20 h20) h1) h3 ?_
    push_cast at h ⊢
    linear_combination -h
  rcases lt_or_gt_of_ne hut with h | h
  · exact main h (hcell t ht).1 (hcell u hu).2 (hcell t ht).2 hEK
  · exact main h (hcell u hu).1 (hcell t ht).2 (hcell u hu).2 hEK.symm

/-- **The loop-weight class.** Over every commutative ring and for every loop value the loop-weight cochain satisfies the identity of
a Hochschild 2-cocycle. Over a field with `n! ≠ 0`, `δ ≠ 0` and `δ² ≠ 4`, it is not a coboundary on a block of `End(n) ≅ TL_n(δ)`
that is not a semisimple ring: there is no linear `ψ` with `β Φ(f, g) = f ψ(g) - ψ(f g) + ψ(f) g` for all `f`, `g` in the block of
`β`. (Composition `≫` is the stacking of diagrams; in `End(n)`, `x * y` is `y` followed by `x`.) -/
theorem loop_weight_class :
    (∀ {K : Type u} [CommRing K] (δ : K) {n m k l : ℕ} (f : Hom (𝕜 := K) n m) (g : Hom (𝕜 := K) m k) (h : Hom (𝕜 := K) k l),
      compLin δ (Phi δ f g) h + Phi δ (compLin δ f g) h = compLin δ f (Phi δ g h) + Phi δ f (compLin δ g h)) ∧
    ∀ {K : Type u} [CommRing K], IsField K → ∀ {δ : K}, δ ≠ 0 → δ ^ 2 ≠ 4 → ∀ {n : ℕ}, (n.factorial : K) ≠ 0 →
      ∀ {β : End (obj δ n)}, (∀ x, β * x = x * β) → ∀ h2 : IsIdempotentElem β,
      (∀ g : End (obj δ n), (∀ x, g * x = x * g) → g * g = g → β * g = g → g = 0 ∨ g = β) → ¬ IsSemisimpleRing h2.Corner →
      ¬ ∃ ψ : (obj δ n ⟶ obj δ n) →ₗ[K] (obj δ n ⟶ obj δ n), ∀ f g : obj δ n ⟶ obj δ n, f ≫ β.asHom = f → g ≫ β.asHom = g →
        (Phi δ f g : obj δ n ⟶ obj δ n) ≫ β.asHom = f ≫ ψ g - ψ (f ≫ g) + ψ f ≫ g :=
  ⟨phi_cocycle, fun hK _ hδ hδ4 _ hn _ hβ h2 hprim hB ⟨ψ, hψ⟩ => not_isPrimitiveOn hK hδ hδ4 hn hβ h2 hprim hB
    ((End.linearEquiv).symm.toLinearMap ∘ₗ ψ ∘ₗ End.linearEquiv.toLinearMap)
    fun x y hx hy => End.ext ((hψ y.asHom x.asHom (congrArg End.asHom hy) (congrArg End.asHom hx)).trans (by
      change y.asHom ≫ ψ x.asHom - ψ (y.asHom ≫ x.asHom) + ψ y.asHom ≫ x.asHom =
        ψ y.asHom ≫ x.asHom - ψ (y.asHom ≫ x.asHom) + y.asHom ≫ ψ x.asHom
      abel))⟩

end QOU.HeckeTemperleyLieb.TLLoopWeightBlocks
