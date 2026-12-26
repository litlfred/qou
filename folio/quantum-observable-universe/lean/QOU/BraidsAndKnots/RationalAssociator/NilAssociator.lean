import QOU.BraidsAndKnots.RationalAssociator.DrinfeldKohno
import Mathlib.RingTheory.Ideal.Quotient.Operations
import Mathlib.RingTheory.Nilpotent.Basic

/-!
# Associators on the nilpotent elements of a class of algebras

Beans `qou-3fdg`, `qou-tnz5`. Let `P` be a property of `K`-algebras. A `NilAssociator K P` is a natural
rule `Φ(a, b)` for nilpotent `a`, `b` in the `K`-algebras with property `P`, with inversion, the
pentagon, the hexagon with `exp(x/2)`, and `Φ(a + a', b + b') = Φ(a, b) Φ(a', b')` when `a, b` commute
with `a', b'`.

* `NilAssociator.map_lift`: an element that represents `Φ(x, y)` modulo an ideal is carried to
  `Φ(f x, f y)` by every homomorphism that kills the ideal.
* `NilAssociator.group_like`: such an element is group-like modulo an ideal, for any three homomorphisms
  `D`, `i₁`, `i₂` with `D = i₁ + i₂` on `x` and `y` and commuting images of `i₁` and `i₂`.

If `P` holds for the algebras that are finitely generated modules, the values at the generators of the
free algebra modulo words of length `N` are a group-like `K`-associator modulo `N`
(`NilAssociator.exists_assoc`, in `KZTowerTarget.lean`).

Base ring (§7c): a commutative `ℚ`-algebra `K`. Sorry-free.
-/

namespace QOU.BraidsAndKnots.RationalAssociator

universe u

/-- `exp(x/2)` truncated at degree `N`, with coefficients in `K`. -/
noncomputable def expHalfK (K : Type*) [CommRing K] [Algebra ℚ K] {B : Type*} [Ring B] [Algebra K B]
    (N : ℕ) (x : B) : B :=
  ∑ n ∈ Finset.range N, algebraMap ℚ K (((2 ^ n * n.factorial : ℕ) : ℚ)⁻¹) • x ^ n

/-- A natural associator on the nilpotent elements of the `K`-algebras with property `P`. -/
structure NilAssociator (K : Type u) [CommRing K] [Algebra ℚ K]
    (P : ∀ (B : Type u) [Ring B] [Algebra K B], Prop) where
  /-- The value at two nilpotent elements. -/
  Φ : ∀ {B : Type u} [Ring B] [Algebra K B] [Fact (P B)] (a b : B),
    IsNilpotent a → IsNilpotent b → B
  /-- Naturality. -/
  map : ∀ {B B' : Type u} [Ring B] [Algebra K B] [Fact (P B)] [Ring B'] [Algebra K B']
    [Fact (P B')] (f : B →ₐ[K] B') (a b : B) (ha : IsNilpotent a) (hb : IsNilpotent b),
    f (Φ a b ha hb) = Φ (f a) (f b) (ha.map f) (hb.map f)
  /-- Inversion. -/
  swap : ∀ {B : Type u} [Ring B] [Algebra K B] [Fact (P B)] (a b : B) (ha : IsNilpotent a)
    (hb : IsNilpotent b), Φ a b ha hb * Φ b a hb ha = 1
  /-- Group-likeness. -/
  mul : ∀ {B : Type u} [Ring B] [Algebra K B] [Fact (P B)] (a b a' b' : B)
    (ha : IsNilpotent a) (hb : IsNilpotent b) (ha' : IsNilpotent a') (hb' : IsNilpotent b')
    (haa : IsNilpotent (a + a')) (hbb : IsNilpotent (b + b')),
    Commute a a' → Commute a b' → Commute b a' → Commute b b' →
      Φ (a + a') (b + b') haa hbb = Φ a b ha hb * Φ a' b' ha' hb'
  /-- The pentagon. -/
  pentagon : ∀ {B : Type u} [Ring B] [Algebra K B] [Fact (P B)]
    (t12 t13 t14 t23 t24 t34 : B), DK4 t12 t13 t14 t23 t24 t34 →
    ∀ (h12 : IsNilpotent t12) (h23 : IsNilpotent t23) (h34 : IsNilpotent t34)
      (h1213 : IsNilpotent (t12 + t13)) (h2434 : IsNilpotent (t24 + t34))
      (h2324 : IsNilpotent (t23 + t24)) (h1323 : IsNilpotent (t13 + t23)),
      IsNilpotent (t12 + t13 + t23) → IsNilpotent (t23 + t24 + t34) →
      Φ t12 (t23 + t24) h12 h2324 * Φ (t13 + t23) t34 h1323 h34 =
        Φ t23 t34 h23 h34 * Φ (t12 + t13) (t24 + t34) h1213 h2434 * Φ t12 t23 h12 h23
  /-- The hexagon. -/
  hexagon : ∀ {B : Type u} [Ring B] [Algebra K B] [Fact (P B)] (t12 t13 t23 : B),
    DK3 t12 t13 t23 → ∀ (h12 : IsNilpotent t12) (h13 : IsNilpotent t13) (h23 : IsNilpotent t23),
      IsNilpotent (t12 + t23) → ∀ N : ℕ, t12 ^ N = 0 → t13 ^ N = 0 → t23 ^ N = 0 →
        (t13 + t23) ^ N = 0 →
        expHalfK K N (t13 + t23) = Φ t13 t12 h13 h12 * expHalfK K N t13 * Φ t23 t13 h23 h13 *
          expHalfK K N t23 * Φ t12 t23 h12 h23

namespace NilAssociator

variable {K : Type u} [CommRing K] [Algebra ℚ K]
  {P : ∀ (B : Type u) [Ring B] [Algebra K B], Prop}

lemma congr (Ψ : NilAssociator K P) {B : Type u} [Ring B] [Algebra K B] [Fact (P B)]
    {a b a' b' : B} (e : a = a') (e' : b = b') (ha : IsNilpotent a) (hb : IsNilpotent b)
    (ha' : IsNilpotent a') (hb' : IsNilpotent b') : Ψ.Φ a b ha hb = Ψ.Φ a' b' ha' hb' := by
  subst e e'; rfl

/-- `Φ(0, 0) = 1`. -/
lemma zero (Ψ : NilAssociator K P) {B : Type u} [Ring B] [Algebra K B] [Fact (P B)]
    (h : IsNilpotent (0 : B)) : Ψ.Φ (0 : B) 0 h h = 1 := by
  have h1 := Ψ.mul (0 : B) 0 0 0 h h h h (by rwa [add_zero]) (by rwa [add_zero])
    (Commute.refl _) (Commute.refl _) (Commute.refl _) (Commute.refl _)
  rw [Ψ.congr (add_zero 0) (add_zero 0) _ _ h h] at h1
  have h2 := Ψ.swap (0 : B) 0 h h
  rw [h2] at h1; exact h1

end NilAssociator

namespace NilAssociator

variable {K : Type u} [CommRing K] [Algebra ℚ K]
  {P : ∀ (B : Type u) [Ring B] [Algebra K B], Prop} (Ψ : NilAssociator K P)

/-- An element of `A` whose value modulo `I` is `Φ(x, y)` is carried to `Φ(f x, f y)` by every
homomorphism `f` that kills `I`. -/
theorem map_lift {A B : Type u} [Ring A] [Algebra K A] (I : Ideal A) [I.IsTwoSided]
    [Fact (P (A ⧸ I))] [Ring B] [Algebra K B] [Fact (P B)] {x y z : A}
    {hx : IsNilpotent (Ideal.Quotient.mk I x)} {hy : IsNilpotent (Ideal.Quotient.mk I y)}
    (hz : Ideal.Quotient.mk I z = Ψ.Φ _ _ hx hy) (f : A →ₐ[K] B) (hf : ∀ a ∈ I, f a = 0)
    (hfx : IsNilpotent (f x)) (hfy : IsNilpotent (f y)) : f z = Ψ.Φ (f x) (f y) hfx hfy := by
  have h := congrArg (Ideal.Quotient.liftₐ I f hf) hz
  rw [Ψ.map] at h
  exact h

/-- Group-likeness, for homomorphisms `D`, `i₁`, `i₂` with `D = i₁ + i₂` on `x` and `y`. -/
theorem group_like {A B : Type u} [Ring A] [Algebra K A] (I : Ideal A) [I.IsTwoSided]
    [Fact (P (A ⧸ I))] [Ring B] [Algebra K B] (J : Ideal B) [J.IsTwoSided]
    [Fact (P (B ⧸ J))] {x y z : A}
    {hx : IsNilpotent (Ideal.Quotient.mk I x)} {hy : IsNilpotent (Ideal.Quotient.mk I y)}
    (hz : Ideal.Quotient.mk I z = Ψ.Φ _ _ hx hy) (D i₁ i₂ : A →ₐ[K] B) (hD : ∀ a ∈ I, D a ∈ J)
    (h₁ : ∀ a ∈ I, i₁ a ∈ J) (h₂ : ∀ a ∈ I, i₂ a ∈ J) (hDx : D x = i₁ x + i₂ x)
    (hDy : D y = i₁ y + i₂ y) (hc : ∀ a b, Commute (i₁ a) (i₂ b)) : D z - i₁ z * i₂ z ∈ J := by
  let π := Ideal.Quotient.mkₐ K J
  have hπ (f : A →ₐ[K] B) (hf : ∀ a ∈ I, f a ∈ J) (a : A) (ha : a ∈ I) : (π.comp f) a = 0 :=
    Ideal.Quotient.eq_zero_iff_mem.mpr (hf a ha)
  have hn (f : A →ₐ[K] B) (hf : ∀ a ∈ I, f a ∈ J) {a : A} (ha : IsNilpotent (Ideal.Quotient.mk I a)) :
      IsNilpotent ((π.comp f) a) := ha.map (Ideal.Quotient.liftₐ I (π.comp f) (hπ f hf))
  have key (f : A →ₐ[K] B) (hf : ∀ a ∈ I, f a ∈ J) :=
    Ψ.map_lift I hz (π.comp f) (hπ f hf) (hn f hf hx) (hn f hf hy)
  have e (a) (ha : D a = i₁ a + i₂ a) : (π.comp D) a = (π.comp i₁) a + (π.comp i₂) a :=
    (congrArg π ha).trans (map_add π _ _)
  have hc' (a b) : Commute ((π.comp i₁) a) ((π.comp i₂) b) := (hc a b).map π
  refine Ideal.Quotient.eq.mp (show π (D z) = π (i₁ z * i₂ z) from ?_)
  rw [map_mul]
  refine (key D hD).trans (Eq.trans ?_ (congrArg₂ (· * ·) (key i₁ h₁) (key i₂ h₂)).symm)
  rw [Ψ.congr (e x hDx) (e y hDy) _ _ (e x hDx ▸ hn D hD hx) (e y hDy ▸ hn D hD hy)]
  exact Ψ.mul _ _ _ _ _ _ _ _ _ _ (hc' _ _) (hc' _ _) (hc' _ _) (hc' _ _)

end NilAssociator

end QOU.BraidsAndKnots.RationalAssociator
