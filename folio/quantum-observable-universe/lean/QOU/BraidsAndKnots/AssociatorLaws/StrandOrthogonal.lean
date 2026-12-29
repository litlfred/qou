import QOU.BraidsAndKnots.AssociatorLaws.StrandHecke
import QOU.BraidsAndKnots.AssociatorLaws.Duals
import HeckeTemperleyLieb.StrandBMW

/-!
# Drinfeld's braids on an orthogonal or symplectic object satisfy the BMW relations

Bean `qou-kzjb`. Let `C` be a `K`-linear symmetric category with infinitesimal braiding `t`, and `X`
an object with a self-duality `η : 𝟙 ⟶ X ⊗ X`, `ε : X ⊗ X ⟶ 𝟙`, which is symmetric or
alternating: `η ≫ β = s η` and `β ≫ ε = s ε` with `s² = 1`. Suppose that

  `t_{X,X} = λ (β − s ε ≫ η)`.

For the vector representation of `so(N)`, `s = 1`, and for that of `sp(N)`, `s = −1`; the loop
`η ≫ ε` is `s N`.

* `brauerHom`: the three eigenspaces of `β` and `ε ≫ η`, as a ring homomorphism from `K × K × K`.
* `drinfeld_cup`: `η` is an eigenvector of the deformed braiding, with eigenvalue
  `r = s E(hλ s (1 − δ₀))`, `δ₀` the loop.
* `drinfeld_skein`: `β̃ − β̃⁻¹ = z + a (ε ≫ η)` with `z = E(hλ) − E(−hλ)`.
* `isBMWRep_drinfeld`: **for every formal associator**, the braids of the deformed category and the
  cups and caps of the corrected self-duality satisfy the relations of the
  Birman–Murakami–Wenzl algebra on `X^{⊗(n+1)}`, for every `n`.

No monodromy is computed and no analysis is used. The associator enters only through the pentagon and
the hexagon, that is, through the statement that the deformed category is braided.

Base ring (§7c): an arbitrary commutative `ℚ`-algebra `K`, with `h ^ N = 0`. Sorry-free.

-- Ref: [drinfeld1990] Leningrad Math. J. 1 (1990) 1419–1457, §2–3
-- Ref: [birmanwenzl1989] Trans. Amer. Math. Soc. 313 (1989) 249–273
-/

universe v u w

namespace QOU.KZ.AssociatorLaws

open CategoryTheory MonoidalCategory QOU.BraidsAndKnots.RationalAssociator
open QOU.HeckeTemperleyLieb.BraidedTensorPowerAction QOU.KohnoBCD

/-! ## 1. The algebra of `P` and `Q` -/

section Brauer

variable {K R : Type*} [CommRing K] [Algebra ℚ K] [Ring R] [Algebra K R]

/-- `(x, y, w) ↦ (x (1 + P)/2 + y (1 − P)/2) (1 − p) + w p` for an involution `P` and an idempotent
`p` with `P p = p P = s p`, `s² = 1`. -/
def brauerHom {P p : R} {s : K} (hP : P * P = 1) (hp : p * p = p) (h1 : P * p = s • p)
    (h2 : p * P = s • p) : K × K × K →+* R where
  toFun a := flipHom hP (a.1, a.2.1) * (1 - p) + a.2.2 • p
  map_one' := by
    have : flipHom (K := K) hP (1, 1) = 1 := map_one (flipHom hP)
    simp [this]
  map_mul' a b := by
    have hc : ∀ c : K × K, Commute (flipHom hP c) p := fun c => by
      rw [flipHom_apply]
      refine ((Commute.add_left ((Commute.one_left p).smul_left _)
        (Commute.smul_left ?_ _))).smul_left _
      exact h1.trans h2.symm
    have h0 : (1 - p) * (1 - p) = 1 - p := by
      rw [mul_sub, mul_one, sub_mul, one_mul, hp, sub_self, sub_zero]
    have h3 : (1 - p) * p = 0 := by rw [sub_mul, one_mul, hp, sub_self]
    have h4 : p * (1 - p) = 0 := by rw [mul_sub, mul_one, hp, sub_self]
    have hc' : ∀ c : K × K, Commute (1 - p) (flipHom hP c) := fun c =>
      ((Commute.one_right _).sub_right (hc c)).symm
    have hm : flipHom hP ((a * b).1, (a * b).2.1) =
        flipHom hP (a.1, a.2.1) * flipHom hP (b.1, b.2.1) :=
      map_mul (flipHom hP) (a.1, a.2.1) (b.1, b.2.1)
    rw [hm]
    have k1 : flipHom hP (a.1, a.2.1) * (1 - p) * (flipHom hP (b.1, b.2.1) * (1 - p)) =
        flipHom hP (a.1, a.2.1) * flipHom hP (b.1, b.2.1) * (1 - p) := by
      rw [mul_assoc, ← mul_assoc (1 - p), (hc' _).eq, mul_assoc _ (1 - p), h0, ← mul_assoc]
    have k2 : p * (flipHom hP (b.1, b.2.1) * (1 - p)) = 0 := by
      rw [← mul_assoc, ← (hc _).eq, mul_assoc, h4, mul_zero]
    have k3 : flipHom hP (a.1, a.2.1) * (1 - p) * p = 0 := by rw [mul_assoc, h3, mul_zero]
    rw [mul_add, add_mul, add_mul, k1, mul_smul_comm, k3, smul_mul_assoc, k2, smul_mul_smul_comm,
      hp, smul_zero, smul_zero, add_zero, zero_add]
    rfl
  map_zero' := by
    have : flipHom (K := K) hP (0, 0) = 0 := map_zero (flipHom hP)
    simp [this]
  map_add' a b := by
    have : flipHom hP ((a + b).1, (a + b).2.1) =
        flipHom hP (a.1, a.2.1) + flipHom hP (b.1, b.2.1) :=
      map_add (flipHom hP) (a.1, a.2.1) (b.1, b.2.1)
    rw [this, add_mul, Prod.snd_add, Prod.snd_add, add_smul]; abel

variable {P p : R} {s : K} (hP : P * P = 1) (hp : p * p = p) (h1 : P * p = s • p)
  (h2 : p * P = s • p)

theorem brauerHom_apply (a : K × K × K) : brauerHom hP hp h1 h2 a =
    flipHom hP (a.1, a.2.1) * (1 - p) + a.2.2 • p := rfl

/-- `x P + y + (w − x s − y) p`. -/
theorem brauerHom_eq (x y w : K) : brauerHom hP hp h1 h2 (y + x, y - x, w) =
    x • P + y • (1 : R) + (w - x * s - y) • p := by
  rw [brauerHom_apply]
  simp only [flipHom_add_sub, mul_sub, mul_one, add_mul, smul_mul_assoc, one_mul, h1]
  module

theorem eval_brauerHom [Algebra ℚ R] (E : FreeAlgebra ℚ (Fin 2)) (a : K × K × K) :
    eval (brauerHom hP hp h1 h2 a) 0 E =
      brauerHom hP hp h1 h2 (eval a.1 0 E, eval a.2.1 0 E, eval a.2.2 0 E) := by
  have h := map_eval (brauerHom hP hp h1 h2).toRatAlgHom a 0 E
  have e1 := map_eval (RingHom.fst K (K × K)).toRatAlgHom a 0 E
  have e2 := map_eval ((RingHom.fst K K).comp (RingHom.snd K (K × K))).toRatAlgHom a 0 E
  have e3 := map_eval ((RingHom.snd K K).comp (RingHom.snd K (K × K))).toRatAlgHom a 0 E
  rw [map_zero] at h e1 e2 e3
  exact h.symm.trans (congrArg _ (Prod.ext e1 (Prod.ext e2 e3)))

include hP hp h1 h2 in
/-- **The skein relation of `P E(T (P − s Q))`** with `Q = δ₀ p`. -/
theorem brauer_exp_skein [Algebra ℚ R] (E : FreeAlgebra ℚ (Fin 2)) (T δ₀ : K) :
    P * eval (T • (P - (s * δ₀) • p)) 0 E - eval (-(T • (P - (s * δ₀) • p))) 0 E * P =
      (eval T 0 E - eval (-T) 0 E) • (1 : R) +
        (s * eval (T * (s * (1 - δ₀))) 0 E - s * eval (-(T * (s * (1 - δ₀)))) 0 E -
          (eval T 0 E - eval (-T) 0 E)) • p := by
  set φ := brauerHom hP hp h1 h2
  have e : T • (P - (s * δ₀) • p) = φ (T, -T, T * (s * (1 - δ₀))) := by
    have := brauerHom_eq hP hp h1 h2 T 0 (T * (s * (1 - δ₀)))
    rw [zero_add, zero_sub] at this
    rw [this]; module
  have eP : P = φ (1, -1, s) := by
    have := brauerHom_eq hP hp h1 h2 1 0 s
    rw [zero_add, zero_sub] at this
    rw [this]; module
  have e1 : ∀ x w : K, x • (1 : R) + (w - x) • p = φ (x, x, w) := fun x w => by
    have := brauerHom_eq hP hp h1 h2 0 x w
    rw [add_zero, sub_zero] at this
    rw [this]; module
  have eL : ∀ c, P * φ c = φ ((1, -1, s) * c) := fun c => by
    rw [map_mul]; exact congrArg (· * _) eP
  have eR : ∀ c, φ c * P = φ (c * (1, -1, s)) := fun c => by
    rw [map_mul]; exact congrArg (_ * ·) eP
  rw [e, ← map_neg, eval_brauerHom, eval_brauerHom, e1, eL, eR, ← map_sub]
  congr 1
  simp only [Prod.mk_mul_mk, Prod.neg_mk, neg_neg, Prod.mk_sub_mk]
  ext <;> simp only <;> ring

end Brauer

/-! ## 2. The deformed category -/

section Linear

variable {K : Type w} [CommRing K] {C : Type u} [Category.{v} C] [Preadditive C] [Linear K C]
  [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear K C] [SymmetricCategory C]
  {Ψ : CatAssociator C} {I : InfBraiding C} (F : AdmFamily Ψ I)

instance : Preadditive (Deformed F) := inferInstanceAs (Preadditive C)

instance : Linear K (Deformed F) := inferInstanceAs (Linear K C)

instance : MonoidalPreadditive (Deformed F) where
  whiskerLeft_zero {X _ _} := MonoidalPreadditive.whiskerLeft_zero (C := C) (X := X)
  zero_whiskerRight {X _ _} := MonoidalPreadditive.zero_whiskerRight (C := C) (X := X)
  whiskerLeft_add {X _ _} f g := MonoidalPreadditive.whiskerLeft_add (C := C) (X := X) f g
  add_whiskerRight {X _ _} f g := MonoidalPreadditive.add_whiskerRight (C := C) (X := X) f g

instance : MonoidalLinear K (Deformed F) where
  whiskerLeft_smul X _ _ r f := MonoidalLinear.whiskerLeft_smul (C := C) X r f
  smul_whiskerRight r _ _ f X := MonoidalLinear.smul_whiskerRight (C := C) r f X

end Linear

/-! ## 3. Orthogonal and symplectic objects -/

section Formal

variable {K : Type w} [CommRing K] [Algebra ℚ K] {C : Type u} [Category.{v} C] [Preadditive C]
  [Linear K C] [Linear ℚ C] [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear K C]
  [SymmetricCategory C] {N : ℕ} {E Φ : FreeAlgebra ℚ (Fin 2)}
  (hE : FreeAlgebra.algebraMapInv E = 1) (hΦ : AssocU4 N E Φ) (I : InfBraiding C) {h : K}
  (hN : h ^ N = 0)

omit [Algebra ℚ K] in
/-- `Φ` is the identity modulo `h`. -/
theorem drinfeld_unipotent :
    (drinfeld hE hΦ I hN).Unipotent (NilIdeal.ofNilpotent C h ⟨N, hN⟩) := by
  intro X A B hA hB
  have h' := eval_sub_mem (NilIdeal.ofNilpotent C h ⟨N, hN⟩) hA hB Φ
  rwa [formal_commute hΦ (NilIdeal.ofNilpotent_words hN X) (zero_mem _) (zero_mem _)
    (Commute.refl _)] at h'

/-- `E(x)` is a unit with inverse `E(−x)`. -/
def expUnit (hN : h ^ N = 0) (x : K) : Kˣ where
  val := eval (h * x) 0 E
  inv := eval (-(h * x)) 0 E
  val_inv := by
    have hx : h * x ∈ (multiples K h).toAddSubgroup := ⟨x, rfl⟩
    rw [← formal_add hΦ (multiples_wordsVanish hN) hx (neg_mem hx) (Commute.all _ _),
      add_neg_cancel, eval_zero_zero, hE, map_one]
  inv_val := by
    have hx : h * x ∈ (multiples K h).toAddSubgroup := ⟨x, rfl⟩
    rw [← formal_add hΦ (multiples_wordsVanish hN) (neg_mem hx) hx (Commute.all _ _),
      neg_add_cancel, eval_zero_zero, hE, map_one]

variable {X : C} [ExactPairing X X] {s δ₀ l : K}

omit [Algebra ℚ K] [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear K C]
  [SymmetricCategory C] in
/-- An eigenvector of `A` is an eigenvector of `E(A)`. -/
theorem comp_eval_of_eigen [Algebra ℚ K] {Y Z : C} (f : Y ⟶ Z) {A : End Z} {c : K}
    (hf : f ≫ A.asHom = c • f) (p : FreeAlgebra ℚ (Fin 2)) :
    f ≫ (eval A 0 p).asHom = eval c 0 p • f := by
  have h1 := eval_comp f (A := c • (1 : End Y)) (B := 0) (A' := A) (B' := 0)
    (by rw [hf]; exact (Linear.smul_comp _ _ _ _ _ _).trans (by rw [show End.addEquiv.toFun (1 : End Y) = 𝟙 Y from rfl,
      Category.id_comp]))
    (by exact (Limits.zero_comp).trans (Limits.comp_zero).symm) p
  have h2 := map_eval (algebraMap K (End Y)).toRatAlgHom c 0 p
  have h3 : eval (c • (1 : End Y)) 0 p = eval c 0 p • (1 : End Y) := by
    rw [Algebra.smul_def, Algebra.smul_def, mul_one, mul_one]
    exact ((h2.trans (by rw [map_zero]; rfl)).symm)
  rw [← h1, h3]
  exact (Linear.smul_comp _ _ _ _ _ _).trans (by rw [show End.addEquiv.toFun (1 : End Y) = 𝟙 Y from rfl,
    Category.id_comp])

/-- **The cup is an eigenvector of the deformed braiding.** -/
theorem drinfeld_cup (hη : η_ X X ≫ (β_ X X).hom = s • η_ X X)
    (hδ : η_ X X ≫ ε_ X X = δ₀ • 𝟙 (𝟙_ C))
    (ht : (I.t X X).asHom = l • ((β_ X X).hom - s • (ε_ X X ≫ η_ X X))) :
    η_ X X ≫ ((drinfeld hE hΦ I hN).braid X X).hom =
      (s * eval (h * (l * (s * (1 - δ₀)))) 0 E) • η_ X X := by
  have h1 : η_ X X ≫ (h • I.t X X).asHom =
      (h * (l * (s * (1 - δ₀)))) • η_ X X := by
    refine (Linear.comp_smul _ _ _ _ _ _).trans ?_
    rw [show End.addEquiv.toFun (I.t X X) = (I.t X X).asHom from rfl, ht, Linear.comp_smul,
      Preadditive.comp_sub, hη, Linear.comp_smul, ← Category.assoc, hδ,
      Linear.smul_comp, Category.id_comp]
    module
  rw [drinfeld_braid, ← Category.assoc, comp_eval_of_eigen _ h1, Linear.smul_comp, hη, smul_smul,
    mul_comm]

/-- **The deformed braiding minus its inverse** is a scalar plus a multiple of `ε ≫ η`. -/
theorem drinfeld_skein (hη : η_ X X ≫ (β_ X X).hom = s • η_ X X)
    (hε : (β_ X X).hom ≫ ε_ X X = s • ε_ X X)
    (hδ : η_ X X ≫ ε_ X X = δ₀ • 𝟙 (𝟙_ C)) (hu : IsUnit δ₀)
    (ht : (I.t X X).asHom = l • ((β_ X X).hom - s • (ε_ X X ≫ η_ X X))) :
    ∃ a : K, ((drinfeld hE hΦ I hN).braid X X).hom - ((drinfeld hE hΦ I hN).braid X X).inv =
      (eval (h * l) 0 E - eval (-(h * l)) 0 E) • 𝟙 (X ⊗ X) + a • (ε_ X X ≫ η_ X X) := by
  obtain ⟨d, hd⟩ := hu.exists_left_inv
  let P : End (X ⊗ X) := End.of (β_ X X).hom
  let p : End (X ⊗ X) := End.of (d • (ε_ X X ≫ η_ X X))
  have hP : P * P = 1 := End.ext (SymmetricCategory.symmetry X X)
  have hQ : (ε_ X X ≫ η_ X X) ≫ (ε_ X X ≫ η_ X X) = δ₀ • (ε_ X X ≫ η_ X X) := by
    rw [Category.assoc, ← Category.assoc (η_ X X), hδ, Linear.smul_comp, Category.id_comp,
      Linear.comp_smul]
  have hp : p * p = p := by
    refine End.ext ?_
    change (d • _) ≫ (d • _) = d • _
    rw [Linear.smul_comp, Linear.comp_smul, hQ, smul_smul d δ₀, hd, one_smul]
  have h1 : P * p = s • p := by
    refine End.ext ?_
    change (d • _) ≫ _ = s • d • _
    rw [Linear.smul_comp, Category.assoc, hη, Linear.comp_smul, smul_comm]
  have h2 : p * P = s • p := by
    refine End.ext ?_
    change _ ≫ (d • _) = s • d • _
    rw [Linear.comp_smul, ← Category.assoc, hε, Linear.smul_comp, smul_comm]
  have e : h • (I.t X X : End (X ⊗ X)) = (h * l) • (P - (s * δ₀) • p) := by
    have : (s * δ₀) • p = End.of (s • (ε_ X X ≫ η_ X X)) := by
      refine End.ext ?_
      change (s * δ₀) • d • _ = _
      rw [smul_smul, mul_assoc, mul_comm δ₀, hd, mul_one]
    rw [this, mul_smul]
    exact congrArg (h • ·) (End.ext ht)
  have key := brauer_exp_skein hP hp h1 h2 E (h * l) δ₀
  rw [← e] at key
  have hinv : ((drinfeld hE hΦ I hN).braid X X).inv =
      (β_ X X).hom ≫ (eval (-(h • I.t X X)) 0 E).asHom := by
    rw [SymmetricCategory.braiding_swap_eq_inv_braiding]
    rfl
  refine ⟨(s * eval (h * l * (s * (1 - δ₀))) 0 E - s * eval (-(h * l * (s * (1 - δ₀)))) 0 E -
    (eval (h * l) 0 E - eval (-(h * l)) 0 E)) * d, ?_⟩
  rw [mul_smul, drinfeld_braid, hinv]
  exact congrArg End.asHom key

/-- The relations of `isBMWRep_drinfeld` for the self-duality `dualPairing` of `X`. -/
theorem isBMWRep_dualPairing (hs : s * s = 1) (hη : η_ X X ≫ (β_ X X).hom = s • η_ X X)
    (hδ : η_ X X ≫ ε_ X X = δ₀ • 𝟙 (𝟙_ C)) (hu : IsUnit δ₀) (hu' : IsUnit (1 + δ₀))
    (hK : ∀ f : 𝟙_ C ⟶ 𝟙_ C, ∃ c : K, f = c • 𝟙 _)
    (ht : (I.t X X).asHom = l • ((β_ X X).hom - s • (ε_ X X ≫ η_ X X))) :
    ∃ (r : Kˣ) (δ : K),
      (r : K) = s * eval (h * (l * (s * (1 - δ₀)))) 0 E ∧ δ - δ₀ ∈ multiples K h ∧
      ∀ n : ℕ, IsBMWRep (K := K)
        (A := End (strandPow (C := Deformed (drinfeld hE hΦ I hN)) X (n + 1)))
        n (eval (h * l) 0 E - eval (-(h * l)) 0 E) r ((r⁻¹ : Kˣ) : K) δ
        (crossing (C := Deformed (drinfeld hE hΦ I hN)) X n)
        (@capCupAt (Deformed (drinfeld hE hΦ I hN)) _ _ X
          (dualPairing (drinfeld hE hΦ I hN) (drinfeld_unipotent hE hΦ I hN) X X) n) := by
  set J := NilIdeal.ofNilpotent C h ⟨N, hN⟩
  set F := drinfeld hE hΦ I hN with hF
  let su : Kˣ := ⟨s, s, hs, hs⟩
  have hε : (β_ X X).hom ≫ ε_ X X = s • ε_ X X := braiding_cap X (r := su) hη
  let P : ExactPairing (C := Deformed F) X X := dualPairing F (drinfeld_unipotent hE hΦ I hN) X X
  let r : Kˣ := su * expUnit hE hΦ hN (l * (s * (1 - δ₀)))
  have hP2 : (show X ⊗ X ⟶ 𝟙_ C from P.evaluation') - ε_ X X ∈ J.J _ _ :=
    dualPairing_evaluation_sub_mem F (drinfeld_unipotent hE hΦ I hN) X X
  obtain ⟨g, hg⟩ := hP2
  obtain ⟨c, hc⟩ := hK (η_ X X ≫ g)
  have hloop : η_ X X ≫ (show X ⊗ X ⟶ 𝟙_ C from P.evaluation') = (δ₀ + h * c) • 𝟙 (𝟙_ C) := by
    rw [sub_eq_iff_eq_add.1 hg, Preadditive.comp_add, hδ, add_smul, mul_smul, ← hc,
      Linear.comp_smul, add_comm]
  have hr : η_ X X ≫ (F.braid X X).hom = (r : K) • η_ X X := drinfeld_cup hE hΦ I hN hη hδ ht
  obtain ⟨a, ha⟩ := drinfeld_skein hE hΦ I hN hη hε hδ hu ht
  have hu1 : IsUnit (1 + (δ₀ + h * c)) := by
    obtain ⟨w, hw⟩ := hu'
    have h1 : IsUnit (1 + (w⁻¹ : Kˣ) * (h * c)) := by
      refine isUnit_one_add_of_mem_multiples (A := K) (h := h) ⟨N, hN⟩ ⟨(w⁻¹ : Kˣ) * c, ?_⟩
      rw [smul_eq_mul]; ring
    have h2 : 1 + (δ₀ + h * c) = w * (1 + (w⁻¹ : Kˣ) * (h * c)) := by
      rw [mul_add, ← mul_assoc (w : K), Units.mul_inv, hw]; ring
    rw [h2]; exact w.isUnit.mul h1
  refine ⟨r, δ₀ + h * c, rfl, ⟨c, by rw [smul_eq_mul]; ring⟩, fun n => ?_⟩
  exact @isBMWRep_strand K _ (Deformed F) _ _ _ _ _ _ X P _ r _ _ hr hloop
    (@skein_of_cap K _ (Deformed F) _ _ _ _ _ _ X P _ r hr _ _ a hloop hu1 (ε_ X X) ha) n

/-- **Drinfeld's braids satisfy the relations of the Birman–Murakami–Wenzl algebra**, for every
formal associator and every number of strands. The cups are those of `C`, the caps `ε'` are corrected so
that the zigzags hold in the deformed category, and the crossings are those of the deformed category.
The parameters are `z = E(hλ) − E(−hλ)`, `r = s E(hλ s (1 − δ₀))`, and the loop `δ ≡ δ₀` modulo
`h`. The scalars `1`, `δ₀` and `1 + δ₀` are units, and every endomorphism of the unit object is a scalar. -/
theorem isBMWRep_drinfeld (hs : s * s = 1) (hη : η_ X X ≫ (β_ X X).hom = s • η_ X X)
    (hδ : η_ X X ≫ ε_ X X = δ₀ • 𝟙 (𝟙_ C)) (hu : IsUnit δ₀) (hu' : IsUnit (1 + δ₀))
    (hK : ∀ f : 𝟙_ C ⟶ 𝟙_ C, ∃ c : K, f = c • 𝟙 _)
    (ht : (I.t X X).asHom = l • ((β_ X X).hom - s • (ε_ X X ≫ η_ X X))) :
    ∃ (P : ExactPairing (C := Deformed (drinfeld hE hΦ I hN)) X X) (r : Kˣ) (δ : K),
      (r : K) = s * eval (h * (l * (s * (1 - δ₀)))) 0 E ∧ δ - δ₀ ∈ multiples K h ∧
      (show 𝟙_ C ⟶ X ⊗ X from P.coevaluation') = η_ X X ∧
      (show X ⊗ X ⟶ 𝟙_ C from P.evaluation') - ε_ X X ∈ (NilIdeal.ofNilpotent C h ⟨N, hN⟩).J _ _ ∧
      ∀ n : ℕ, IsBMWRep (K := K)
        (A := End (strandPow (C := Deformed (drinfeld hE hΦ I hN)) X (n + 1)))
        n (eval (h * l) 0 E - eval (-(h * l)) 0 E) r ((r⁻¹ : Kˣ) : K) δ
        (crossing (C := Deformed (drinfeld hE hΦ I hN)) X n)
        (@capCupAt (Deformed (drinfeld hE hΦ I hN)) _ _ X P n) := by
  obtain ⟨r, δ, hr, hδ', h'⟩ := isBMWRep_dualPairing hE hΦ I hN hs hη hδ hu hu' hK ht
  exact ⟨dualPairing (drinfeld hE hΦ I hN) (drinfeld_unipotent hE hΦ I hN) X X, r, δ, hr, hδ', rfl,
    dualPairing_evaluation_sub_mem _ (drinfeld_unipotent hE hΦ I hN) X X, h'⟩

end Formal

end QOU.KZ.AssociatorLaws
