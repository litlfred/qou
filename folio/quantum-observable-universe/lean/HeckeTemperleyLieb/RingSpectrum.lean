import HeckeTemperleyLieb.RingAroundStrands
import HeckeTemperleyLieb.TLRectBraided
import Mathlib.Algebra.Polynomial.AlgebraMap

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The spectrum of a ring around `n` strands

In the Temperley–Lieb category over a commutative ring with a unit `A`, `δ = -(A² + A⁻²)`, let `ring n` be one closed
strand around `n` strands and `s_k = -(a^{k+1} + a^{-(k+1)})`, `a = A²`.

* `ring_sub_mem`: `ring n = s_n` modulo the span `low n` of the morphisms that factor through `n - 2` strands.
* `aeval_ring_eq_zero`: `∏ (ring n - s_k) = 0`, over `k = n, n - 2, …`. In particular every polynomial divisible by
  this product vanishes. Reason: the last factor goes through `n - 2` strands, and the ring slides along that
  morphism, so the other factors act on `n - 2` strands.

This is the property `⟨R_n, z^{2i}⟩ = 0`, `i < n`, of Habiro 2000, §5, before closing the strands.

-- Ref: [habiro2000] §5.
-/

open CategoryTheory MonoidalCategory Polynomial

namespace QOU.HeckeTemperleyLieb.TLRect

open RTL RTL.Assoc RingAround

universe u

variable {K : Type u} [CommRing K] {δ : K}

/-- The two zigzag identities with the coherence composition, in any monoidal category. -/
theorem zigOf {C : Type*} [Category C] [MonoidalCategory C] (X Y : C) [ExactPairing X Y] :
    Y ◁ η_ X Y ⊗≫ ε_ X Y ▷ Y = (ρ_ Y).hom ≫ (λ_ Y).inv := by
  rw [← ExactPairing.coevaluation_evaluation X Y]; monoidal

theorem zagOf {C : Type*} [Category C] [MonoidalCategory C] (X Y : C) [ExactPairing X Y] :
    η_ X Y ▷ X ⊗≫ X ◁ ε_ X Y = (λ_ X).hom ≫ (ρ_ X).inv := by
  rw [← ExactPairing.evaluation_coevaluation X Y]; monoidal

/-- The endomorphisms of `n` strands that are sums of morphisms through `n - 2` strands. -/
def low (δ : K) (n : ℕ) : Submodule K (obj δ n ⟶ obj δ n) :=
  Submodule.span K {f | ∃ k, k + 2 = n ∧ ∃ (u : obj δ n ⟶ obj δ k) (v : obj δ k ⟶ obj δ n), f = u ≫ v}

theorem low_comp {n : ℕ} {f : obj δ n ⟶ obj δ n} (hf : f ∈ low δ n) (g : obj δ n ⟶ obj δ n) : f ≫ g ∈ low δ n := by
  induction hf using Submodule.span_induction with
  | mem x hx => obtain ⟨k, hk, u, v, rfl⟩ := hx; exact Submodule.subset_span ⟨k, hk, u, v ≫ g, by simp⟩
  | zero => simp
  | add x y _ _ hx hy => rw [Preadditive.add_comp]; exact add_mem hx hy
  | smul c x _ hx => rw [Linear.smul_comp]; exact Submodule.smul_mem _ _ hx

theorem comp_low {n : ℕ} {f : obj δ n ⟶ obj δ n} (hf : f ∈ low δ n) (g : obj δ n ⟶ obj δ n) : g ≫ f ∈ low δ n := by
  induction hf using Submodule.span_induction with
  | mem x hx => obtain ⟨k, hk, u, v, rfl⟩ := hx; exact Submodule.subset_span ⟨k, hk, g ≫ u, v, by simp⟩
  | zero => simp
  | add x y _ _ hx hy => rw [Preadditive.comp_add]; exact add_mem hx hy
  | smul c x _ hx => rw [Linear.comp_smul]; exact Submodule.smul_mem _ _ hx

theorem low_whisker {n : ℕ} {f : obj δ n ⟶ obj δ n} (hf : f ∈ low δ n) :
    (f ▷ obj δ 1 : obj δ (n + 1) ⟶ obj δ (n + 1)) ∈ low δ (n + 1) := by
  induction hf using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨k, hk, u, v, rfl⟩ := hx
    exact Submodule.subset_span ⟨k + 1, by omega, u ▷ obj δ 1, v ▷ obj δ 1, comp_whiskerRight u v (obj δ 1)⟩
  | zero => rw [MonoidalPreadditive.zero_whiskerRight]; exact zero_mem _
  | add x y _ _ hx hy => rw [MonoidalPreadditive.add_whiskerRight]; exact add_mem hx hy
  | smul c x _ hx => rw [MonoidalLinear.smul_whiskerRight]; exact Submodule.smul_mem _ _ hx

/-- A cap followed by a cup on the last two strands is low. -/
theorem whisker_capcup_mem (n : ℕ) :
    (obj δ n ◁ (capH 0 ≫ cupH 0) : obj δ (n + 2) ⟶ obj δ (n + 2)) ∈ low δ (n + 2) :=
  Submodule.subset_span ⟨n, rfl, obj δ n ◁ capH 0, obj δ n ◁ cupH 0, MonoidalCategory.whiskerLeft_comp _ _ _⟩

variable (A : Kˣ) (hδ : δ = -((A : K) ^ 2 + ((A⁻¹ : Kˣ) : K) ^ 2))

/-- `s_k = -(a^{k+1} + a^{-(k+1)})`. -/
def sVal (k : ℕ) : K := -((A : K) ^ (2 * (k + 1)) + ((A⁻¹ : Kˣ) : K) ^ (2 * (k + 1)))

/-- The cup and the cap of one strand, as morphisms from and to the unit object. -/
noncomputable abbrev cupU : 𝟙_ (TLCat K δ) ⟶ obj δ 1 ⊗ obj δ 1 := η_ (obj δ 1) (obj δ 1)
noncomputable abbrev capU : obj δ 1 ⊗ obj δ 1 ⟶ 𝟙_ (TLCat K δ) := ε_ (obj δ 1) (obj δ 1)

/-- One closed strand around `n` strands. -/
noncomputable def ring (n : ℕ) : obj δ n ⟶ obj δ n :=
  letI := kaufBraided A hδ
  ringAt cupU capU (obj δ n)

/-- The double crossing of `n` strands with one strand. -/
noncomputable def dbl (n : ℕ) : obj δ (n + 1) ⟶ obj δ (n + 1) :=
  letI := kaufBraided A hδ
  mono (obj δ n) (obj δ 1)

theorem ring_natural {n m : ℕ} (f : obj δ n ⟶ obj δ m) : f ≫ ring A hδ m = ring A hδ n ≫ f :=
  letI := kaufBraided A hδ
  ringAt_natural _ _ f

theorem kauf_eq : kauf δ A = (A : K) • 𝟙 (obj δ 1 ⊗ obj δ 1) + ((A⁻¹ : Kˣ) : K) • (capU ≫ cupU) := by
  have h : (capU ≫ cupU : obj δ 1 ⊗ obj δ 1 ⟶ obj δ 1 ⊗ obj δ 1) = Uh 2 0 (by omega) := by
    show dg (Cap 0) ≫ dg (Cup 0) = _
    rw [dg_comp Cap_comp_Cup, pow_zero, one_smul]
  rw [h]; rfl

theorem zig : obj δ 1 ◁ cupU ⊗≫ capU ▷ obj δ 1 = (ρ_ (obj δ 1)).hom ≫ (λ_ (obj δ 1)).inv := by
  have h := ExactPairing.coevaluation_evaluation (obj δ 1) (obj δ 1)
  rw [assoc_inv_comp] at h
  have e : (𝟙 (obj δ 1) ▷ (obj δ 1 ⊗ obj δ 1)) ≫ (capU ▷ obj δ 1) = (capU ▷ obj δ 1 : obj δ 3 ⟶ _) :=
    (congrArg (· ≫ _) (id_whiskerRight _ _)).trans (Category.id_comp _)
  exact (congrArg (obj δ 1 ◁ cupU ≫ ·) e).trans h

theorem zag : cupU ▷ obj δ 1 ⊗≫ obj δ 1 ◁ capU = (λ_ (obj δ 1)).hom ≫ (ρ_ (obj δ 1)).inv :=
  zagOf (obj δ 1) (obj δ 1)

theorem ring_succ (n : ℕ) : ring A hδ (n + 1) =
    (1 - (A : K) ^ 4) • dbl A hδ n + ((A⁻¹ : Kˣ) : K) ^ 2 • (ring A hδ n ▷ obj δ 1 : obj δ (n + 1) ⟶ obj δ (n + 1)) := by
  letI := kaufBraided A hδ
  have hab : (A : K) * ((A⁻¹ : Kˣ) : K) = 1 := A.mul_inv
  have hσ : (β_ (obj δ 1) (obj δ 1)).hom = (A : K) • 𝟙 (obj δ 1 ⊗ obj δ 1) + ((A⁻¹ : Kˣ) : K) • (capU ≫ cupU) :=
    (kaufBraided_one_one A hδ).trans (kauf_eq A)
  have hl : (cupU ≫ capU : 𝟙_ (TLCat K δ) ⟶ 𝟙_ (TLCat K δ)) = δ • 𝟙 (𝟙_ (TLCat K δ)) := cupH_capH 0
  have h := ringAt_tensor (K := K) (η := cupU) (ε := capU) hl
    (zigOf (obj δ 1) (obj δ 1)) (zagOf (obj δ 1) (obj δ 1)) hσ (obj δ n)
  have e1 : (A : K) * A * δ + 2 * ((A : K) * ((A⁻¹ : Kˣ) : K)) = 1 - (A : K) ^ 4 := by
    rw [hδ]; linear_combination (-(A : K) * ((A⁻¹ : Kˣ) : K) + 1) * hab
  rw [e1, ← sq] at h
  exact h

theorem dbl_succ (n : ℕ) : dbl A hδ (n + 1) = (obj δ n ◁ kauf δ A : obj δ (n + 2) ⟶ obj δ (n + 2)) ≫
    (dbl A hδ n ▷ obj δ 1 : obj δ (n + 2) ⟶ obj δ (n + 2)) ≫ (obj δ n ◁ kauf δ A : obj δ (n + 2) ⟶ obj δ (n + 2)) := by
  letI := kaufBraided A hδ
  have h : mono (obj δ n ⊗ obj δ 1) (obj δ 1) = (α_ (obj δ n) (obj δ 1) (obj δ 1)).hom ≫
      obj δ n ◁ (β_ (obj δ 1) (obj δ 1)).hom ≫ (α_ (obj δ n) (obj δ 1) (obj δ 1)).inv ≫
      mono (obj δ n) (obj δ 1) ▷ obj δ 1 ≫ (α_ (obj δ n) (obj δ 1) (obj δ 1)).hom ≫
      obj δ n ◁ (β_ (obj δ 1) (obj δ 1)).hom ≫ (α_ (obj δ n) (obj δ 1) (obj δ 1)).inv := by
    rw [mono_tensor]; monoidal
  rw [assoc_hom_comp, assoc_inv_comp, assoc_hom_comp, comp_assoc_inv] at h
  rw [show (β_ (obj δ 1) (obj δ 1)).hom = kauf δ A from kaufBraided_one_one A hδ] at h
  exact h

/-- The crossing is `A` modulo low morphisms. -/
theorem kauf_low (n : ℕ) : (obj δ n ◁ kauf δ A : obj δ (n + 2) ⟶ obj δ (n + 2)) - (A : K) • 𝟙 _ ∈ low δ (n + 2) := by
  have h : (obj δ n ◁ kauf δ A : obj δ (n + 2) ⟶ obj δ (n + 2)) - (A : K) • 𝟙 _ =
      ((A⁻¹ : Kˣ) : K) • (obj δ n ◁ (capH 0 ≫ cupH 0) : obj δ (n + 2) ⟶ obj δ (n + 2)) := by
    have e : (obj δ n ◁ kauf δ A : obj δ (n + 2) ⟶ obj δ (n + 2)) = (A : K) • 𝟙 _ +
        ((A⁻¹ : Kˣ) : K) • (obj δ n ◁ (capH 0 ≫ cupH 0) : obj δ (n + 2) ⟶ obj δ (n + 2)) := by
      have := congrArg (fun f => obj δ n ◁ f) (kauf_eq (δ := δ) A)
      refine this.trans ?_
      simp only [MonoidalPreadditive.whiskerLeft_add, MonoidalLinear.whiskerLeft_smul]
      exact congrArg₂ (· + ·) (congrArg ((A : K) • ·) (MonoidalCategory.whiskerLeft_id (obj δ n) (obj δ 1 ⊗ obj δ 1))) rfl
    rw [e]; abel
  rw [h]
  exact Submodule.smul_mem _ _ (whisker_capcup_mem n)

/-- Products of elements that are scalars modulo low morphisms. -/
theorem mul_low {n : ℕ} {f g : obj δ n ⟶ obj δ n} {x y : K} (hf : f - x • 𝟙 _ ∈ low δ n) (hg : g - y • 𝟙 _ ∈ low δ n) :
    f ≫ g - (x * y) • 𝟙 _ ∈ low δ n := by
  have e : f ≫ g - (x * y) • 𝟙 _ = (f - x • 𝟙 _) ≫ g + x • (g - y • 𝟙 _) := by
    simp only [Preadditive.sub_comp, Linear.smul_comp, Category.id_comp, smul_sub, smul_smul]; abel
  rw [e]; exact add_mem (low_comp hf _) (Submodule.smul_mem _ _ hg)

theorem dbl_low : ∀ n, dbl A hδ n - (A : K) ^ (2 * n) • 𝟙 _ ∈ low δ (n + 1)
  | 0 => by
    letI := kaufBraided A hδ
    have h : dbl A hδ 0 = 𝟙 (obj δ 1) := by
      show bK A hδ (obj δ 0) (obj δ 1) ≫ bK A hδ (obj δ 1) (obj δ 0) = _
      rw [bK_zero_one, bK_one_zero]; exact Category.id_comp _
    rw [h]; simp
  | n + 1 => by
    have h1 := low_whisker (dbl_low n)
    have h2 : (dbl A hδ n ▷ obj δ 1 : obj δ (n + 2) ⟶ obj δ (n + 2)) - (A : K) ^ (2 * n) • 𝟙 _ ∈ low δ (n + 2) := by
      have e : ((dbl A hδ n - (A : K) ^ (2 * n) • 𝟙 _) ▷ obj δ 1 : obj δ (n + 2) ⟶ obj δ (n + 2)) =
          (dbl A hδ n ▷ obj δ 1 : obj δ (n + 2) ⟶ obj δ (n + 2)) - (A : K) ^ (2 * n) • 𝟙 _ := by
        rw [sub_eq_add_neg, MonoidalPreadditive.add_whiskerRight, ← neg_smul, MonoidalLinear.smul_whiskerRight,
          MonoidalCategory.id_whiskerRight, neg_smul, ← sub_eq_add_neg]
      rw [← e]; exact h1
    have h3 := mul_low (kauf_low A n) (mul_low h2 (kauf_low A n))
    rw [dbl_succ]
    convert h3 using 3
    ring

theorem ring_sub_mem : ∀ n, ring A hδ n - sVal A n • 𝟙 _ ∈ low δ n
  | 0 => by
    letI := kaufBraided A hδ
    have hl : (cupU ≫ capU : 𝟙_ (TLCat K δ) ⟶ 𝟙_ (TLCat K δ)) = δ • 𝟙 (𝟙_ (TLCat K δ)) := cupH_capH 0
    have h : ring A hδ 0 = sVal A 0 • 𝟙 _ := by
      refine (ringAt_unit cupU capU).trans (hl.trans ?_)
      rw [show δ = sVal A 0 from hδ]; rfl
    rw [h, sub_self]; exact zero_mem _
  | n + 1 => by
    have h1 := low_whisker (ring_sub_mem n)
    have e : ((ring A hδ n - sVal A n • 𝟙 _) ▷ obj δ 1 : obj δ (n + 1) ⟶ obj δ (n + 1)) =
        (ring A hδ n ▷ obj δ 1 : obj δ (n + 1) ⟶ obj δ (n + 1)) - sVal A n • 𝟙 _ := by
      rw [sub_eq_add_neg, MonoidalPreadditive.add_whiskerRight, ← neg_smul, MonoidalLinear.smul_whiskerRight,
        MonoidalCategory.id_whiskerRight, neg_smul, ← sub_eq_add_neg]
    rw [e] at h1
    have h2 := add_mem (Submodule.smul_mem _ (1 - (A : K) ^ 4) (dbl_low A hδ n))
      (Submodule.smul_mem _ (((A⁻¹ : Kˣ) : K) ^ 2) h1)
    have hab : (A : K) * ((A⁻¹ : Kˣ) : K) = 1 := A.mul_inv
    have hs : sVal A (n + 1) = (1 - (A : K) ^ 4) * (A : K) ^ (2 * n) + ((A⁻¹ : Kˣ) : K) ^ 2 * sVal A n := by
      unfold sVal
      have : ((A⁻¹ : Kˣ) : K) ^ 2 * (A : K) ^ (2 * (n + 1)) = (A : K) ^ (2 * n) := by
        have : (A : K) ^ (2 * (n + 1)) = (A : K) ^ (2 * n) * (A : K) ^ 2 := by ring
        rw [this]; linear_combination (A : K) ^ (2 * n) * (((A⁻¹ : Kˣ) : K) * A + 1) * hab
      linear_combination this
    rw [ring_succ, hs]
    convert h2 using 1
    simp only [smul_sub, smul_smul, add_smul]; abel

/-! ## The product that vanishes -/

/-- The ring as an element of the endomorphism algebra. -/
noncomputable def ringE (n : ℕ) : End (obj δ n) := End.of (ring A hδ n)

/-- Every polynomial in the ring slides along every morphism. -/
theorem aeval_natural {n m : ℕ} (p : K[X]) (f : obj δ n ⟶ obj δ m) :
    f ≫ (aeval (ringE A hδ m) p).asHom = (aeval (ringE A hδ n) p).asHom ≫ f := by
  induction p using Polynomial.induction_on' with
  | add p q hp hq =>
    rw [map_add, map_add]
    refine Eq.trans (Preadditive.comp_add _ _ _ f _ _) (Eq.trans ?_ (Preadditive.add_comp _ _ _ _ _ f).symm)
    exact congrArg₂ (· + ·) hp hq
  | monomial k c =>
    rw [← C_mul_X_pow_eq_monomial, ← smul_eq_C_mul, map_smul, map_smul, map_pow, map_pow, aeval_X, aeval_X]
    refine Eq.trans (Linear.comp_smul _ _ _ f c _) (Eq.trans (congrArg (c • ·) ?_) (Linear.smul_comp _ _ _ c _ f).symm)
    induction k with
    | zero => rw [pow_zero, pow_zero]; exact (Category.comp_id f).trans (Category.id_comp f).symm
    | succ k ih =>
      have ih' : f ≫ (ringE A hδ m ^ k).asHom = (ringE A hδ n ^ k).asHom ≫ f := ih
      change f ≫ (ringE A hδ m ^ (k + 1)).asHom = (ringE A hδ n ^ (k + 1)).asHom ≫ f
      rw [pow_succ, pow_succ, End.mul_asHom, End.mul_asHom, Category.assoc, ← ih', ← Category.assoc, ← Category.assoc]
      exact congrArg (· ≫ _) (ring_natural A hδ f)

/-- `∏ (X - s_k)` over `k = n, n - 2, …`. -/
noncomputable def ann : ℕ → K[X]
  | 0 => X - C (sVal A 0)
  | 1 => X - C (sVal A 1)
  | n + 2 => ann n * (X - C (sVal A (n + 2)))

theorem aeval_low {n : ℕ} {p : K[X]} (hp : (aeval (ringE A hδ n) p : End (obj δ n)) = 0)
    {f : obj δ (n + 2) ⟶ obj δ (n + 2)} (hf : f ∈ low δ (n + 2)) :
    f ≫ (aeval (ringE A hδ (n + 2)) p).asHom = 0 := by
  induction hf using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨k, hk, u, v, rfl⟩ := hx
    obtain rfl : k = n := by omega
    rw [Category.assoc, aeval_natural, hp]
    exact (congrArg (u ≫ ·) Limits.zero_comp).trans Limits.comp_zero
  | zero => exact Limits.zero_comp
  | add x y _ _ hx hy => rw [Preadditive.add_comp, hx, hy, add_zero]
  | smul c x _ hx => rw [Linear.smul_comp, hx, smul_zero]

/-- **`∏ (ring n - s_k) = 0`**, over `k = n, n - 2, …`. -/
theorem aeval_ring_eq_zero : ∀ n, (aeval (ringE A hδ n) (ann A n) : End (obj δ n)) = 0
  | 0 => by
    have h := ring_sub_mem A hδ 0
    have : low δ 0 = ⊥ := by
      rw [low, Submodule.span_eq_bot]; rintro x ⟨k, hk, -⟩; omega
    rw [this, Submodule.mem_bot] at h
    rw [ann, map_sub, aeval_X, aeval_C, Algebra.algebraMap_eq_smul_one]; exact End.ext h
  | 1 => by
    have h := ring_sub_mem A hδ 1
    have : low δ 1 = ⊥ := by
      rw [low, Submodule.span_eq_bot]; rintro x ⟨k, hk, -⟩; omega
    rw [this, Submodule.mem_bot] at h
    rw [ann, map_sub, aeval_X, aeval_C, Algebra.algebraMap_eq_smul_one]; exact End.ext h
  | n + 2 => by
    have h := aeval_low A hδ (aeval_ring_eq_zero n) (ring_sub_mem A hδ (n + 2))
    rw [ann, map_mul, map_sub, aeval_X, aeval_C, Algebra.algebraMap_eq_smul_one]; exact End.ext h

end QOU.HeckeTemperleyLieb.TLRect
