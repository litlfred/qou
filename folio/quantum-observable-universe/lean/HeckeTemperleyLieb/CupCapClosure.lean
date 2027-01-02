import HeckeTemperleyLieb.StrandTangle
import HeckeTemperleyLieb.MarkovTraceUnique
import HeckeTemperleyLieb.MarkovTraceUniqueness
import Mathlib.CategoryTheory.Monoidal.Linear

/-!
# Closing strands with a cup and a cap is the Markov trace

Let `C` be a `K`-linear monoidal category, `K` a commutative ring, and let `X` be its own dual, with
cup `η : 𝟙 ⟶ X ⊗ X` and cap `ε : X ⊗ X ⟶ 𝟙`. Suppose the circle is `η ≫ ε = q + q⁻¹`. No braiding,
no pivotal structure and no trace is assumed.

* `crossing`: `q - ε ≫ η` on two strands, the resolution of a crossing into identity and cap-cup.
* `heckeAct n : H_n → End X^{⊗(n+1)}`: the crossings satisfy the Hecke relations.
* `ptr`: closing one strand of `f : X ⊗ Y ⟶ X ⊗ Y` with a cup and a cap. It gives `q + q⁻¹` times the
  identity on the identity, and the identity on a cap-cup at that strand (`ptr_id`, `ptr_head`);
  the second is the pair of snake identities.
* `closure n`: closing all strands, one after another.
* `closure_heckeAct`: `closure (heckeAct x) = (q + q⁻¹)^{n+1} · tr x`, for every Markov trace family
  `tr` with `z (q + q⁻¹) = q²`. The trace property is not assumed of `closure`; it is a consequence
  (`closure_mul_comm`).

The strand that is closed is the first one, so the generator `σ_i` acts on the strands counted from
the other end (`Fin.rev`).

Base ring (§7c): any commutative ring `K`.

-- Ref: [jones1987] https://doi.org/10.2307/1971403
-- Ref: [kauffman-lins1994] Temperley–Lieb Recoupling Theory and Invariants of 3-Manifolds
-/

set_option autoImplicit false

universe v u

namespace QOU.HeckeTemperleyLieb.CupCapClosure

open CategoryTheory MonoidalCategory QOU.SchurWeyl QOU.SchurWeyl.HeckeInclusion
open QOU.SchurWeyl.HeckeCoset (MarkovTraceFamily)
open QOU.HeckeTemperleyLieb.BraidedTensorPowerAction

/-! ## Closing one strand -/

section OneStrand

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] (X : C) [ExactPairing X X]

/-- Close the first strand of `f` with a cup and a cap. -/
def ptr {Y Z : C} (f : X ⊗ Y ⟶ X ⊗ Z) : Y ⟶ Z :=
  (λ_ Y).inv ≫ η_ X X ▷ Y ≫ (α_ X X Y).hom ≫ X ◁ f ≫ (α_ X X Z).inv ≫ ε_ X X ▷ Z ≫ (λ_ Z).hom

/-- What happens on the other strands passes out of the closure. -/
theorem ptr_slide {W Y Z T : C} (b : W ⟶ Y) (f : X ⊗ Y ⟶ X ⊗ Z) (c : Z ⟶ T) :
    ptr X (X ◁ b ≫ f ≫ X ◁ c) = b ≫ ptr X f ≫ c := by
  have h1 : (λ_ W).inv ≫ η_ X X ▷ W ≫ (α_ X X W).hom ≫ X ◁ X ◁ b
      = b ≫ (λ_ Y).inv ≫ η_ X X ▷ Y ≫ (α_ X X Y).hom := by
    rw [← associator_naturality_right, ← whisker_exchange_assoc]
    simp
  have h2 : X ◁ X ◁ c ≫ (α_ X X T).inv ≫ ε_ X X ▷ T ≫ (λ_ T).hom
      = (α_ X X Z).inv ≫ ε_ X X ▷ Z ≫ (λ_ Z).hom ≫ c := by
    rw [associator_inv_naturality_right_assoc, whisker_exchange_assoc]
    simp
  simp only [ptr, MonoidalCategory.whiskerLeft_comp, Category.assoc]
  rw [reassoc_of% h1, h2]

/-- **The two snake identities**: closing the first strand of the cap-cup on the first two strands
straightens it to the identity. -/
theorem ptr_head (Y : C) : ptr X (head (capCup X) Y) = 𝟙 (X ⊗ Y) := by
  have h1 := ExactPairing.coevaluation_evaluation'' (X := X) (Y := X)
  have h2 := ExactPairing.evaluation_coevaluation'' (X := X) (Y := X)
  calc ptr X (head (capCup X) Y)
      = 𝟙 _ ⊗≫ (η_ X X ▷ X ⊗≫ X ◁ ε_ X X) ▷ Y ⊗≫ (X ◁ η_ X X ⊗≫ ε_ X X ▷ X) ▷ Y ⊗≫ 𝟙 _ := by
        simp only [ptr, head, capCup]; monoidal
    _ = 𝟙 _ := by rw [h1, h2]; monoidal

end OneStrand

/-! ## The linear case -/

section Linear

variable {K : Type*} [CommRing K]
variable {C : Type u} [Category.{v} C] [Preadditive C] [Linear K C] [MonoidalCategory C]
  [MonoidalPreadditive C] [MonoidalLinear K C] (X : C) [ExactPairing X X]

/-- Closing the first strand of the identity gives the value of the circle. -/
theorem ptr_id {d : K} (hd : η_ X X ≫ ε_ X X = d • 𝟙 (𝟙_ C)) (Y : C) :
    ptr X (𝟙 (X ⊗ Y)) = d • 𝟙 Y := by
  simp only [ptr, MonoidalCategory.whiskerLeft_id, Category.id_comp, Iso.hom_inv_id_assoc]
  rw [← comp_whiskerRight_assoc, hd, MonoidalLinear.smul_whiskerRight]
  simp

theorem ptr_add {Y Z : C} (f g : X ⊗ Y ⟶ X ⊗ Z) : ptr X (f + g) = ptr X f + ptr X g := by
  simp [ptr]

theorem ptr_smul {Y Z : C} (k : K) (f : X ⊗ Y ⟶ X ⊗ Z) : ptr X (k • f) = k • ptr X f := by
  simp [ptr]

omit [ExactPairing X X] in
theorem head_add (f g : X ⊗ X ⟶ X ⊗ X) (Y : C) : head (f + g) Y = head f Y + head g Y := by
  simp [head]

omit [ExactPairing X X] in
theorem head_smul (k : K) (f : X ⊗ X ⟶ X ⊗ X) (Y : C) : head (k • f) Y = k • head f Y := by
  simp [head]

variable (K) in
/-- `ptr` as a linear map. -/
def ptrL (Y : C) : End (X ⊗ Y) →ₗ[K] End Y where
  toFun f := End.of (ptr X f.asHom)
  map_add' f g := End.ext (ptr_add X f.asHom g.asHom)
  map_smul' k f := End.ext (by simpa using ptr_smul X k f.asHom)

variable (K) in
/-- Close all strands of an endomorphism of `X^{⊗n}`, one after another. -/
def closure : (n : ℕ) → End (strandPow X n) →ₗ[K] End (𝟙_ C)
  | 0 => LinearMap.id
  | n + 1 => closure n ∘ₗ ptrL K X (strandPow X n)

/-- `strand` as an algebra map. -/
def strandAlg (n : ℕ) (i : Fin n) : End (X ⊗ X) →ₐ[K] End (strandPow X (n + 1)) :=
  AlgHom.ofLinearMap
    { toFun := fun f => End.of (strand f.asHom n i)
      map_add' := by
        induction n with
        | zero => exact i.elim0
        | succ n ih =>
          intro f g
          rcases Fin.eq_zero_or_eq_succ i with rfl | ⟨i, rfl⟩
          · exact End.ext (head_add X f.asHom g.asHom _)
          · refine End.ext ?_
            change X ◁ strand (f.asHom + g.asHom) n i = X ◁ strand f.asHom n i + X ◁ strand g.asHom n i
            rw [← MonoidalPreadditive.whiskerLeft_add]
            exact congrArg (X ◁ ·) (congrArg End.asHom (ih i f g))
      map_smul' := by
        induction n with
        | zero => exact i.elim0
        | succ n ih =>
          intro k f
          rcases Fin.eq_zero_or_eq_succ i with rfl | ⟨i, rfl⟩
          · refine End.ext ?_
            change head (k • f.asHom) (strandPow X n) = k • head f.asHom (strandPow X n)
            exact head_smul X k f.asHom (strandPow X n)
          · refine End.ext ?_
            change X ◁ strand (k • f.asHom) n i = k • X ◁ strand f.asHom n i
            rw [← MonoidalLinear.whiskerLeft_smul]
            exact congrArg (X ◁ ·) (congrArg End.asHom (ih i k f)) }
    (End.ext (strand_id X n i)) (fun f g => End.ext (strand_comp g.asHom f.asHom n i).symm)

/-- The cap-cup on the strands `i`, `i + 1`. -/
def cc (n : ℕ) (i : Fin n) : End (strandPow X (n + 1)) := End.of (strand (capCup X) n i)

/-- **The crossing** `q - ε ≫ η` on the strands `i`, `i + 1`. -/
def crossing (q : K) (n : ℕ) (i : Fin n) : End (strandPow X (n + 1)) := q • 1 - cc X n i

theorem cc_sq {d : K} (hd : η_ X X ≫ ε_ X X = d • 𝟙 (𝟙_ C)) (n : ℕ) (i : Fin n) :
    cc X n i * cc X n i = d • cc X n i := by
  have h : End.of (capCup X) * End.of (capCup X) = d • End.of (capCup X) := by
    refine End.ext ?_
    show (ε_ X X ≫ η_ X X) ≫ ε_ X X ≫ η_ X X = d • (ε_ X X ≫ η_ X X)
    rw [Category.assoc, reassoc_of% hd]
    simp
  exact (map_mul (M := End (X ⊗ X)) (strandAlg (K := K) X n i) (End.of (capCup X)) (End.of (capCup X))).symm.trans
    ((congrArg (strandAlg (K := K) X n i) h).trans (map_smul (X := End (X ⊗ X)) (strandAlg (K := K) X n i) d (End.of (capCup X))))

omit [Preadditive C] [MonoidalPreadditive C] in
theorem cc_braid {n : ℕ} {i j : Fin n} (h : (i : ℕ) + 1 = j) :
    cc X n i * cc X n j * cc X n i = cc X n i ∧ cc X n j * cc X n i * cc X n j = cc X n j :=
  ⟨End.ext (capCup_capCup X h).1, End.ext (capCup_capCup X h).2⟩

omit [Preadditive C] [MonoidalPreadditive C] in
theorem cc_far {n : ℕ} {i j : Fin n} (h : (i : ℕ) + 2 ≤ j) :
    cc X n i * cc X n j = cc X n j * cc X n i :=
  End.ext (strand_comm (capCup X) (capCup X) n i j h).symm

/-- The crossings satisfy the braid relation, in any algebra with the Temperley–Lieb relations. -/
theorem braid_of_tl {A : Type*} [Ring A] [Algebra K A] {q qi : K} (hq : q * qi = 1) {e f : A}
    (he : e * e = (q + qi) • e) (hf : f * f = (q + qi) • f) (hefe : e * f * e = e)
    (hfef : f * e * f = f) :
    (q • 1 - e) * (q • 1 - f) * (q • 1 - e) = (q • 1 - f) * (q • 1 - e) * (q • 1 - f) := by
  have hc : q ^ 2 - q * (q + qi) + 1 = 0 := by linear_combination -hq
  have key : ∀ a b : A, a * a = (q + qi) • a → a * b * a = a →
      (q • 1 - a) * (q • 1 - b) * (q • 1 - a)
        = q ^ 3 • (1 : A) - q ^ 2 • a - q ^ 2 • b + q • (a * b) + q • (b * a) := by
    intro a b ha hab
    have : (q • 1 - a) * (q • 1 - b) * (q • 1 - a)
        = q ^ 3 • (1 : A) - (2 * q ^ 2) • a - q ^ 2 • b + q • (a * b) + q • (b * a)
          + q • (a * a) - a * b * a := by
      simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_sub,
        smul_smul]
      module
    rw [this, ha, hab]
    linear_combination (norm := module) (-hc) • a
  rw [key e f he hefe, key f e hf hfef]
  module

variable {q qi : K} (hq : q * qi = 1) (hd : η_ X X ≫ ε_ X X = (q + qi) • 𝟙 (𝟙_ C))

/-- **The Hecke algebra acts by crossings.** `σ_i ↦ q - ε ≫ η` on the strands counted from the far
end. -/
def heckeAct (n : ℕ) : Hecke K q qi n →ₐ[K] End (strandPow X (n + 1)) :=
  Hecke.lift K q qi n (fun i => crossing X q n i.rev)
    (fun i => by
      have h := cc_sq X hd n i.rev
      simp only [crossing, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, h,
        smul_sub, smul_smul]
      module)
    (fun i hi => by
      have h : ((⟨(i : ℕ) + 1, hi⟩ : Fin n).rev : ℕ) + 1 = i.rev := by
        simp only [Fin.val_rev]; omega
      obtain ⟨h1, h2⟩ := cc_braid X h
      exact braid_of_tl hq (cc_sq X hd n _) (cc_sq X hd n _) h2 h1)
    (fun i j hij => by
      have h : ((i.rev : Fin n) : ℕ) + 2 ≤ j.rev := by simp only [Fin.val_rev]; omega
      have e := cc_far X h
      simp only [crossing, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, e]
      module)

@[simp] theorem heckeAct_σ (n : ℕ) (i : Fin n) :
    heckeAct X hq hd n (Hecke.σ K q qi n i) = crossing X q n i.rev :=
  Hecke.lift_σ K q qi n _ _ _ _ i

/-- Adding a strand to the Hecke algebra is adding an untouched strand in front. -/
theorem heckeAct_incl (n : ℕ) (x : Hecke K q qi n) :
    heckeAct X hq hd (n + 1) (heckeIncl K q qi n x) = End.of (X ◁ (heckeAct X hq hd n x).asHom) := by
  let W : End (strandPow X (n + 1)) →ₐ[K] End (strandPow X (n + 1 + 1)) :=
    AlgHom.ofLinearMap
      { toFun := fun f => End.of (X ◁ f.asHom)
        map_add' := fun f g => End.ext (MonoidalPreadditive.whiskerLeft_add f.asHom g.asHom)
        map_smul' := fun k f => End.ext (MonoidalLinear.whiskerLeft_smul X k f.asHom) }
      (End.ext (MonoidalCategory.whiskerLeft_id X _))
      (fun f g => End.ext (MonoidalCategory.whiskerLeft_comp X g.asHom f.asHom))
  have h : (heckeAct X hq hd (n + 1)).comp (heckeIncl K q qi n) = W.comp (heckeAct X hq hd n) := by
    refine Hecke.hom_ext K q qi n fun i => ?_
    rw [AlgHom.comp_apply, AlgHom.comp_apply, heckeIncl_σ, heckeAct_σ, heckeAct_σ, crossing,
      crossing, map_sub, map_smul, map_one, Fin.rev_castSucc]
    rfl
  exact DFunLike.congr_fun h x

/-- **Closing with cups and caps is the Markov trace.** For every Markov trace family with
`z (q + q⁻¹) = q²`, closing the `n + 1` strands of `x` gives `(q + q⁻¹)^{n+1} tr(x)`. -/
theorem closure_heckeAct {z : K} (hz : z * (q + qi) = q ^ 2) (T : MarkovTraceFamily K q qi z) :
    ∀ (n : ℕ) (x : Hecke K q qi n),
      closure K X (n + 1) (heckeAct X hq hd n x) = ((q + qi) ^ (n + 1) * T.tr n x) • (1 : End (𝟙_ C))
  | 0, x => by
      obtain ⟨k, rfl⟩ := Algebra.mem_bot.mp
        (_root_.HeckeTemperleyLieb.MarkovTraceUniqueness.mem_bot_zero K q qi x)
      rw [Algebra.algebraMap_eq_smul_one, map_smul, map_smul, map_smul, map_one, T.tr_one]
      refine End.ext ?_
      change k • ptr X (𝟙 (X ⊗ 𝟙_ C)) = _
      rw [ptr_id X hd, smul_smul, smul_eq_mul, End.smul_asHom, End.one_asHom]
      congr 1; ring
  | n + 1, x => by
      have ih := closure_heckeAct hz T n
      have H : closure K X (n + 1 + 1) ∘ₗ (heckeAct X hq hd (n + 1)).toLinearMap
          = (LinearMap.toSpanSingleton K (End (𝟙_ C)) (1 : End (𝟙_ C))) ∘ₗ
              ((q + qi) ^ (n + 1 + 1) • T.tr (n + 1)) := by
        refine LinearMap.ext_on
          (_root_.HeckeTemperleyLieb.MarkovTraceUniqueness.span_eq_top K q qi n) ?_
        rintro y (⟨a, rfl⟩ | ⟨⟨b, c⟩, rfl⟩)
        · show closure K X (n + 1) (ptrL K X (strandPow X (n + 1)) (heckeAct X hq hd (n + 1) (heckeIncl K q qi n a)))
            = ((q + qi) ^ (n + 1 + 1) • T.tr (n + 1) (heckeIncl K q qi n a)) • (1 : End (𝟙_ C))
          have e : ptrL K X (strandPow X (n + 1)) (End.of (X ◁ (heckeAct X hq hd n a).asHom))
              = (q + qi) • heckeAct X hq hd n a := by
            refine End.ext ?_
            have := ptr_slide X (heckeAct X hq hd n a).asHom (𝟙 _) (𝟙 _)
            simp only [MonoidalCategory.whiskerLeft_id, Category.comp_id, ptr_id X hd] at this
            change ptr X (X ◁ (heckeAct X hq hd n a).asHom) = (q + qi) • (heckeAct X hq hd n a).asHom
            rw [this]; simp
          rw [heckeAct_incl, e, map_smul, ih, T.tr_incl, smul_smul, smul_eq_mul]
          congr 1; ring
        · show closure K X (n + 1) (ptrL K X (strandPow X (n + 1)) (heckeAct X hq hd (n + 1)
              (heckeIncl K q qi n b * Hecke.σ K q qi (n + 1) (Fin.last n) * heckeIncl K q qi n c)))
            = ((q + qi) ^ (n + 1 + 1) • T.tr (n + 1)
              (heckeIncl K q qi n b * Hecke.σ K q qi (n + 1) (Fin.last n)
                * heckeIncl K q qi n c)) • (1 : End (𝟙_ C))
          have e1 : ptr X (crossing X q (n + 1) 0).asHom = (q * (q + qi) - 1) • 𝟙 _ := by
            have p : ptr X (Y := strandPow X (n + 1)) (Z := strandPow X (n + 1)) (cc X (n + 1) 0).asHom
                = 𝟙 _ := ptr_head X (strandPow X n)
            have hsub := congrArg End.asHom (map_sub (ptrL K X (strandPow X (n + 1))) (q • 1) (cc X (n + 1) 0))
            refine hsub.trans ?_
            change ptr X (q • 𝟙 (X ⊗ strandPow X (n + 1))) - ptr X (cc X (n + 1) 0).asHom = _
            rw [p, ptr_smul, ptr_id X hd, smul_smul, sub_smul, one_smul]
          have e : ptrL K X (strandPow X (n + 1)) (heckeAct X hq hd (n + 1)
              (heckeIncl K q qi n b * Hecke.σ K q qi (n + 1) (Fin.last n) * heckeIncl K q qi n c))
              = (q * (q + qi) - 1) • heckeAct X hq hd n (b * c) := by
            rw [map_mul, map_mul, heckeAct_incl, heckeAct_incl, heckeAct_σ, Fin.rev_last]
            refine End.ext ?_
            change ptr X (X ◁ (heckeAct X hq hd n c).asHom ≫ (crossing X q (n + 1) 0).asHom ≫ X ◁ (heckeAct X hq hd n b).asHom)
              = ((q * (q + qi) - 1) • heckeAct X hq hd n (b * c)).asHom
            have hslide := ptr_slide X (heckeAct X hq hd n c).asHom
              ((crossing X q (n + 1) 0).asHom : X ⊗ strandPow X (n + 1) ⟶ X ⊗ strandPow X (n + 1))
              (heckeAct X hq hd n b).asHom
            refine hslide.trans ?_
            rw [e1, map_mul, End.smul_asHom, End.mul_asHom]
            simp
          have t : T.tr (n + 1) (heckeIncl K q qi n b * Hecke.σ K q qi (n + 1) (Fin.last n)
              * heckeIncl K q qi n c) = z * T.tr n (b * c) := by
            rw [T.tr_cyclic, ← mul_assoc, ← map_mul, T.tr_markov, T.tr_cyclic]
          rw [e, map_smul, ih, t, smul_smul, smul_eq_mul]
          congr 1
          linear_combination ((q + qi) ^ (n + 1) * T.tr n (b * c)) * (hq - hz)
      exact DFunLike.congr_fun H x

/-- **The closure does not see the order of a product of braids.** Not assumed anywhere: it follows
from the snake identities and the value of the circle. -/
theorem closure_mul_comm {z : K} (hz : z * (q + qi) = q ^ 2) (T : MarkovTraceFamily K q qi z)
    (n : ℕ) (x y : Hecke K q qi n) :
    closure K X (n + 1) (heckeAct X hq hd n x * heckeAct X hq hd n y)
      = closure K X (n + 1) (heckeAct X hq hd n y * heckeAct X hq hd n x) := by
  rw [← map_mul, ← map_mul, closure_heckeAct X hq hd hz T, closure_heckeAct X hq hd hz T,
    T.tr_cyclic]

end Linear

end QOU.HeckeTemperleyLieb.CupCapClosure
