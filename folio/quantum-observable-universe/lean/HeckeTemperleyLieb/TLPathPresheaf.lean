import HeckeTemperleyLieb.TLPathVanishing
import HeckeTemperleyLieb.TLGluedMonoidal
import Mathlib.CategoryTheory.Preadditive.SingleObj

/-!
# The presheaf of path functions on the Temperley–Lieb category

Let a finite graph with edge weights be given on whose infinite paths the negligible elements act
by zero (`GraphAction`). Every morphism `f : [a] ⟶ [b]` of the glued Temperley–Lieb category gives
an operator `gMap f` on the functions on infinite paths, contravariantly:

* `gMap_comp`: `gMap (f ≫ g) = gMap f ∘ gMap g`; `gMap_id`, `gMap_eqToHom`, `gMap_add`, `gMap_smul`;
* `gMap_gl`: the operator of a morphism given on `N + 1` strands is the action between iterated
  cups and iterated normalised caps;
* `gMap_cup`, `gMap_cap`, `gMap_base`: the values on the generating morphisms.

-- Ref: [kirillov-ostrik2002] On a q-analogue of the McKay correspondence and the ADE classification
-- of sl₂ conformal field theories, §6 (module categories and graphs).
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLPathPresheaf

open CategoryTheory Finset MulOpposite
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.MathlibExt.TemperleyLiebPath
open QOU.HeckeTemperleyLieb.TLNegligible QOU.HeckeTemperleyLieb.TLRectHom
open QOU.HeckeTemperleyLieb.TLCupCap QOU.HeckeTemperleyLieb.TLGlued
open QOU.HeckeTemperleyLieb.TLGluedTensor QOU.HeckeTemperleyLieb.TLGluedAssoc

/-- The one-object category of an algebra is linear. -/
instance linearSingleObj {K B : Type*} [CommRing K] [Ring B] [Algebra K B] :
    Linear K (SingleObj B) where
  homModule _ _ := inferInstanceAs (Module K B)
  smul_comp _ _ _ r f g := mul_smul_comm r (g : B) (f : B)
  comp_smul _ _ _ f r g := smul_mul_assoc r (g : B) (f : B)

variable {K : Type*} [CommRing K] {δ ε : K} {V : Type*} [Fintype V] [DecidableEq V]

/-- **A graph with an action**: edge weights with `w a x * w x a = 1` and `Σ_{x ∼ a} w a x = δ`,
for which the negligible elements act by zero on the infinite paths. -/
structure GraphAction (T : MarkovTower δ ε) (A : V → V → Prop) [DecidableRel A]
    (w : V → V → K) : Prop where
  symm : ∀ a b, A a b → A b a
  inv : ∀ a x, A a x → w a x * w x a = 1
  sum : ∀ a, ∑ x ∈ univ.filter (A a), w a x = δ
  negl : ∀ N (x : TLFin K δ N), Negl T N x → act (A := A) symm inv sum N x = 0

variable {T : MarkovTower δ ε} {A : V → V → Prop} [DecidableRel A] {w : V → V → K}
  (H : GraphAction T A w)

/-- The operators of the quotient algebra. -/
noncomputable def actQ (N : ℕ) : Q T N → Module.End K (IPath A → K) :=
  Quotient.lift (fun x => act H.symm H.inv H.sum N x) fun x y h => by
    have h1 := H.negl N (x - y) h
    have h2 : act H.symm H.inv H.sum N (x - y) =
        act H.symm H.inv H.sum N x - act H.symm H.inv H.sum N y := by
      unfold act; rw [map_sub]; rfl
    exact sub_eq_zero.1 (h2.symm.trans h1)

theorem actQ_coe (N : ℕ) (x : TLFin K δ N) :
    actQ H N (x : Q T N) = act H.symm H.inv H.sum N x := rfl

theorem actQ_mul (N : ℕ) (φ ψ : Q T N) (z : IPath A → K) :
    actQ H N (φ * ψ) z = actQ H N ψ (actQ H N φ z) := by
  obtain ⟨x, rfl⟩ := coe_surj T φ
  obtain ⟨y, rfl⟩ := coe_surj T ψ
  rw [← RingCon.coe_mul, actQ_coe, act_mul]; rfl

theorem actQ_add (N : ℕ) (φ ψ : Q T N) : actQ H N (φ + ψ) = actQ H N φ + actQ H N ψ := by
  obtain ⟨x, rfl⟩ := coe_surj T φ
  obtain ⟨y, rfl⟩ := coe_surj T ψ
  exact LinearMap.ext fun z => act_add _ _ _ N x y z

theorem actQ_smul (N : ℕ) (r : K) (φ : Q T N) : actQ H N (r • φ) = r • actQ H N φ := by
  obtain ⟨x, rfl⟩ := coe_surj T φ
  exact LinearMap.ext fun z => act_smul _ _ _ N r x z

theorem actQ_zero (N : ℕ) : actQ H N 0 = 0 := by
  have := actQ_smul H N 0 0; rwa [zero_smul, zero_smul] at this

theorem actQ_one (N : ℕ) (z : IPath A → K) : actQ H N 1 z = z := act_one _ _ _ N z

/-! ### Iterated cups and caps -/

variable (K A) in
/-- `k` nested pairs of additional strands: iterated cups. -/
def upD (b : ℕ) : ℕ → Module.End K (IPath A → K)
  | 0 => 1
  | k + 1 => cup K A (b + 2 * k + 1) * upD b k

variable (ε) in
/-- Iterated caps, normalised by `ε = δ⁻¹`. -/
def dnC (hA : ∀ a b, A a b → A b a) (w : V → V → K) (b : ℕ) : ℕ → Module.End K (IPath A → K)
  | 0 => 1
  | k + 1 => dnC hA w b k * (ε • cap hA w (b + 2 * k + 1))

include H in
theorem cap_cup' (i : ℕ) (z : IPath A → K) :
    cap H.symm w i (cup K A i z) = δ • z := cap_cup H.symm H.sum i z

theorem dnC_upD (hε : δ * ε = 1) (b : ℕ) :
    ∀ k (z : IPath A → K), dnC ε H.symm w b k (upD K A b k z) = z
  | 0, z => rfl
  | k + 1, z => by
    show dnC ε H.symm w b k (ε • cap H.symm w _ (cup K A _ (upD K A b k z))) = z
    rw [cap_cup' H, smul_smul, mul_comm ε δ, hε, one_smul, dnC_upD hε b k z]

theorem ring_inverse_eq (hε : δ * ε = 1) : Ring.inverse δ = ε := by
  have hδ : IsUnit δ := IsUnit.of_mul_eq_one (a := δ) ε hε
  calc Ring.inverse δ = Ring.inverse δ * (δ * ε) := by rw [hε, mul_one]
    _ = ε := by rw [← mul_assoc, Ring.inverse_mul_cancel _ hδ, one_mul]

theorem act_cup_comm (N : ℕ) (x : TLFin K δ N) {j : ℕ} (hj : N + 1 ≤ j) (z : IPath A → K) :
    act H.symm H.inv H.sum N x (cup K A j z) = cup K A j (act H.symm H.inv H.sum N x z) := by
  refine act_induction H.symm H.inv H.sum
    (fun f => ∀ z, f (cup K A j z) = cup K A j (f z)) (fun i hi z => ?_)
    (fun r z => ?_) (fun f g hf hg z => ?_) (fun f g hf hg z => ?_) x z
  · exact cc_cup_far H.symm (by omega) z
  · exact ((cup K A j).map_smul r z).symm
  · rw [LinearMap.add_apply, LinearMap.add_apply, hf, hg, map_add]
  · rw [Module.End.mul_apply, Module.End.mul_apply, hg, hf]

theorem act_cap_comm (N : ℕ) (x : TLFin K δ N) {j : ℕ} (hj : N + 1 ≤ j) (z : IPath A → K) :
    act H.symm H.inv H.sum N x (cap H.symm w j z) =
      cap H.symm w j (act H.symm H.inv H.sum N x z) := by
  refine act_induction H.symm H.inv H.sum
    (fun f => ∀ z, f (cap H.symm w j z) = cap H.symm w j (f z)) (fun i hi z => ?_)
    (fun r z => ?_) (fun f g hf hg z => ?_) (fun f g hf hg z => ?_) x z
  · exact (cap_cc_right H.symm (by omega) z).symm
  · exact ((cap H.symm w j).map_smul r z).symm
  · rw [LinearMap.add_apply, LinearMap.add_apply, hf, hg, map_add]
  · rw [Module.End.mul_apply, Module.End.mul_apply, hg, hf]

theorem act_capEmb (hε : δ * ε = 1) (N : ℕ) (x : TLFin K δ N) (z : IPath A → K) :
    act H.symm H.inv H.sum (N + 1 + 1) (capEmb δ N x) z =
      ε • cc H.symm w (N + 1) (act H.symm H.inv H.sum N x z) := by
  rw [capEmb, act_smul, act_mul, act_incl, act_incl, act_e, ring_inverse_eq hε]; rfl

theorem upD_dnC (hε : δ * ε = 1) (b : ℕ) : ∀ k (z : IPath A → K),
    upD K A b k (dnC ε H.symm w b k z) = act H.symm H.inv H.sum (b + 2 * k) (P δ b (b + 2 * k)) z
  | 0, z => by
    show z = act _ _ _ b (P δ b b) z
    rw [P_self, act_one]
  | k + 1, z => by
    show cup K A _ (upD K A b k (dnC ε H.symm w b k (ε • cap H.symm w _ z))) = _
    rw [upD_dnC hε b k]
    show _ = act _ _ _ (b + 2 * k + 1 + 1) (P δ b (b + 2 * k + 1 + 1)) z
    rw [P_succ_succ δ (by omega), act_capEmb H hε, map_smul, map_smul,
      act_cap_comm H _ _ le_rfl]
    rfl

/-! ### The functor -/

/-- The operator of an element on `N + 1` strands, between `[a]` and `[b]`. -/
noncomputable def lvl (N a b : ℕ) (φ : Q T N) : Module.End K (IPath A → K) :=
  dnC ε H.symm w a ((N - a) / 2) * actQ H N φ * upD K A b ((N - b) / 2)

theorem lvl_apply (N a b : ℕ) (φ : Q T N) (z : IPath A → K) : lvl H N a b φ z =
    dnC ε H.symm w a ((N - a) / 2) (actQ H N φ (upD K A b ((N - b) / 2) z)) := rfl

theorem actQ_capQ (hε : δ * ε = 1) (N : ℕ) (φ : Q T N) (z : IPath A → K) :
    actQ H (N + 1 + 1) (capQ T hε N φ) z = ε • cc H.symm w (N + 1) (actQ H N φ z) := by
  obtain ⟨x, rfl⟩ := coe_surj T φ
  exact act_capEmb H hε N x z

theorem actQ_cup (N : ℕ) (φ : Q T N) (z : IPath A → K) :
    actQ H N φ (cup K A (N + 1) z) = cup K A (N + 1) (actQ H N φ z) := by
  obtain ⟨x, rfl⟩ := coe_surj T φ
  exact act_cup_comm H N x le_rfl z

variable (hε : δ * ε = 1)

/-- The linear cocone of the action. -/
noncomputable def cocone : LinCocone T hε (SingleObj (Module.End K (IPath A → K))ᵐᵒᵖ) where
  O _ := SingleObj.star _
  Φ N a b :=
    { toFun := fun φ => (op (lvl H N a b φ) : (Module.End K (IPath A → K))ᵐᵒᵖ)
      map_add' := fun φ ψ => by
        unfold lvl; rw [actQ_add, mul_add, add_mul, MulOpposite.op_add]
      map_smul' := fun r φ => by
        unfold lvl; rw [actQ_smul, mul_smul_comm, smul_mul_assoc, op_smul]; rfl }
  Φ_id N a ha hp := by
    refine unop_injective (LinearMap.ext fun z => ?_)
    show lvl H N a a (PQ T a N) z = z
    obtain ⟨k, rfl⟩ : ∃ k, N = a + 2 * k := ⟨(N - a) / 2, by omega⟩
    rw [lvl_apply, show (a + 2 * k - a) / 2 = k by omega, PQ, actQ_coe, ← upD_dnC H hε,
      dnC_upD H hε]
    exact dnC_upD H hε a k z
  Φ_comp N a b c φ ψ ha hb hc hp hφ hψ := by
    refine unop_injective (LinearMap.ext fun z => ?_)
    show lvl H N a c (ψ * φ) z = lvl H N a b φ (lvl H N b c ψ z)
    by_cases hpb : b % 2 = N % 2
    · obtain ⟨k, rfl⟩ : ∃ k, N = b + 2 * k := ⟨(N - b) / 2, by omega⟩
      rw [lvl_apply, lvl_apply, lvl_apply, show (b + 2 * k - b) / 2 = k by omega, upD_dnC H hε,
        ← actQ_coe H, ← actQ_mul, ← actQ_mul, ← mul_assoc, right_mul_of_mem T hε hψ]
    · rw [eq_zero_of_mem_parity T hφ (Or.inr (by omega)), mul_zero]
      simp only [lvl_apply, actQ_zero, LinearMap.zero_apply, map_zero]
  Φ_stab N a b φ ha hb hφ := by
    refine unop_injective (LinearMap.ext fun z => ?_)
    show lvl H (N + 1 + 1) a b (capQ T hε N φ) z = lvl H N a b φ z
    by_cases hpa : a % 2 = N % 2
    swap
    · rw [eq_zero_of_mem_parity T hφ (Or.inl (by omega)), capQ_zero]
      simp only [lvl_apply, actQ_zero, LinearMap.zero_apply, map_zero]
    by_cases hpb : b % 2 = N % 2
    swap
    · rw [eq_zero_of_mem_parity T hφ (Or.inr (by omega)), capQ_zero]
      simp only [lvl_apply, actQ_zero, LinearMap.zero_apply, map_zero]
    rw [lvl_apply, lvl_apply, show (N + 1 + 1 - a) / 2 = (N - a) / 2 + 1 by omega,
      show (N + 1 + 1 - b) / 2 = (N - b) / 2 + 1 by omega]
    show dnC ε H.symm w a _ (ε • cap H.symm w (a + 2 * ((N - a) / 2) + 1)
      (actQ H _ _ (cup K A (b + 2 * ((N - b) / 2) + 1) _))) = _
    rw [show a + 2 * ((N - a) / 2) + 1 = N + 1 by omega,
      show b + 2 * ((N - b) / 2) + 1 = N + 1 by omega, actQ_capQ, actQ_cup, cc_apply, cap_cup' H,
      map_smul, map_smul, map_smul, cap_cup' H, smul_smul, smul_smul, map_smul, smul_smul]
    rw [show ε * ε * (δ * δ) = 1 by linear_combination (δ * ε + 1) * hε, one_smul]

/-- **The operator of a morphism** of the glued category, contravariant. -/
noncomputable def gMap {X Y : GObj T hε} (f : X ⟶ Y) : Module.End K (IPath A → K) :=
  unop ((desc (cocone H hε)).map f : (Module.End K (IPath A → K))ᵐᵒᵖ)

theorem gMap_comp {X Y Z : GObj T hε} (f : X ⟶ Y) (g : Y ⟶ Z) (z : IPath A → K) :
    gMap H hε (f ≫ g) z = gMap H hε f (gMap H hε g z) := by
  unfold gMap; rw [Functor.map_comp]; rfl

theorem gMap_id (X : GObj T hε) (z : IPath A → K) : gMap H hε (𝟙 X) z = z := by
  unfold gMap; rw [CategoryTheory.Functor.map_id]; rfl

theorem gMap_add {X Y : GObj T hε} (f g : X ⟶ Y) :
    gMap H hε (f + g) = gMap H hε f + gMap H hε g :=
  congrArg unop ((desc_additive (cocone H hε)).map_add (f := f) (g := g))

theorem gMap_zero {X Y : GObj T hε} : gMap H hε (0 : X ⟶ Y) = 0 := by
  have := gMap_add H hε (0 : X ⟶ Y) 0
  rwa [add_zero, left_eq_add] at this

theorem gMap_smul {X Y : GObj T hε} (r : K) (f : X ⟶ Y) :
    gMap H hε (r • f) = r • gMap H hε f :=
  congrArg unop ((desc_linear (cocone H hε)).map_smul f r)

theorem gMap_eqToHom {X Y : GObj T hε} (h : X = Y) (z : IPath A → K) :
    gMap H hε (eqToHom h) z = z := by
  subst h; exact gMap_id H hε X z

/-- **The operator of a morphism given on `N + 1` strands.** -/
theorem gMap_gl (N : ℕ) {a b : ℕ} (ha : a ≤ N) (pa : a % 2 = N % 2) (hb : b ≤ N)
    (pb : b % 2 = N % 2) (φ : Q T N) (hφ : φ ∈ HomSp T N a b) :
    gMap H hε (gl T hε N ha pa hb pb φ hφ) = lvl H N a b φ :=
  congrArg unop (desc_leg (cocone H hε) (X := ⟨a, ha, pa⟩) (Y := ⟨b, hb, pb⟩) (lmk φ hφ))

/-- On the level of its source and target, a morphism acts by its operator. -/
theorem gMap_base (N : ℕ) (φ : Q T N) (z : IPath A → K) :
    gMap H hε (gl T hε N le_rfl rfl le_rfl rfl φ (mem_top N φ)) z = actQ H N φ z := by
  rw [gMap_gl, lvl_apply, Nat.sub_self]; rfl

/-- A morphism one level above its source acts by a normalised cap after its operator. -/
theorem gMap_up (M : ℕ) {N : ℕ} (hN : N = M + 2) (φ : Q T N) (hφ : φ ∈ HomSp T N M N)
    (z : IPath A → K) :
    gMap H hε (gl T hε N (a := M) (b := N) (by omega) (by omega) le_rfl rfl φ hφ) z =
      ε • cap H.symm w (M + 1) (actQ H N φ z) := by
  subst hN
  rw [gMap_gl, lvl_apply, Nat.sub_self, show (M + 2 - M) / 2 = 0 + 1 by omega]; rfl

/-- A morphism one level above its target acts by a cup before its operator. -/
theorem gMap_down (M : ℕ) {N : ℕ} (hN : N = M + 2) (φ : Q T N) (hφ : φ ∈ HomSp T N N M)
    (z : IPath A → K) :
    gMap H hε (gl T hε N (a := N) (b := M) le_rfl rfl (by omega) (by omega) φ hφ) z =
      actQ H N φ (cup K A (M + 1) z) := by
  subst hN
  rw [gMap_gl, lvl_apply, Nat.sub_self, show (M + 2 - M) / 2 = 0 + 1 by omega]; rfl

end QOU.HeckeTemperleyLieb.TLPathPresheaf
