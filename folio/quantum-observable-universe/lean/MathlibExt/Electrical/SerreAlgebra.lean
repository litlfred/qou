import Mathlib.Algebra.Lie.Derivation.Basic
import MathlibExt.Electrical.ElectricalLieSimplyLaced
import MathlibExt.Electrical.SerreStrings

/-!
# The Lie algebra of the Serre relations: weights, and the lowering operators

`SerreLie R a` is the Lie algebra over a commutative ring `R` with generators `e i` and the relations
`ad(e i)^(1 - a i j) (e j) = 0` for `i ≠ j`. For every `i` it has two linear operators: the derivation
`weightOp i`, which multiplies `e j` by `a i j`, and `lowerOp i`, which is the bracket with the
negative simple root vector. Neither the negative half nor a triangular decomposition is needed to
construct them. An operator `x ↦ D x` with
`D ⁅x, y⁆ = ⁅x, D y⁆ + ⁅D x, y⁆ + c x • H y - c y • H x` and `c ⁅x, y⁆ = 0` is the same as a
homomorphism to the Lie algebra `Thick` of the first order deformations `x + ε (y + c h)`, where `h`
acts by the derivation `H`; the universal property of the presentation gives it.

`mem_wsp_reflect`: for a weight `v` that is not a multiple of the simple root `i`, with
`p = ⟨v, i⟩ ≥ 0`, every element of weight `v` is `ad(e i)^p` of an element of weight `v - p αᵢ`, if the
positive integers are invertible in `R`.
-/

namespace MathlibExt.Electrical

noncomputable section

/-! ## First order deformations -/

section Thick

variable {R N : Type*} [CommRing R] [LieRing N] [LieAlgebra R N]

/-- The elements `x + ε (y + c h)`, where `h` acts on `N` by the derivation `H`. -/
@[nolint unusedArguments]
def Thick (_ : LieDerivation R N N) : Type _ := N × N × R

variable {H : LieDerivation R N N}

instance : AddCommGroup (Thick H) := inferInstanceAs (AddCommGroup (N × N × R))
instance : Module R (Thick H) := inferInstanceAs (Module R (N × N × R))

namespace Thick

/-- The value at `ε = 0`. -/
def base : Thick H →ₗ[R] N := LinearMap.fst R N (N × R)

/-- The coefficient of `ε` in `N`. -/
def slope : Thick H →ₗ[R] N := LinearMap.fst R N R ∘ₗ LinearMap.snd R N (N × R)

/-- The coefficient of `ε h`. -/
def cof : Thick H →ₗ[R] R := LinearMap.snd R N R ∘ₗ LinearMap.snd R N (N × R)

variable (H) in
/-- The element `x + ε (y + c h)`. -/
def mk (x y : N) (c : R) : Thick H := (x, y, c)

@[simp] theorem base_mk (x y : N) (c : R) : base (mk H x y c) = x := rfl
@[simp] theorem slope_mk (x y : N) (c : R) : slope (mk H x y c) = y := rfl
@[simp] theorem cof_mk (x y : N) (c : R) : cof (mk H x y c) = c := rfl

theorem ext {x y : Thick H} (h1 : base x = base y) (h2 : slope x = slope y) (h3 : cof x = cof y) :
    x = y := Prod.ext h1 (Prod.ext h2 h3)

instance : Bracket (Thick H) (Thick H) where
  bracket x y := mk H ⁅base x, base y⁆
    (⁅base x, slope y⁆ + ⁅slope x, base y⁆ + cof x • H (base y) - cof y • H (base x)) 0

@[simp] theorem base_lie (x y : Thick H) : base ⁅x, y⁆ = ⁅base x, base y⁆ := rfl
@[simp] theorem slope_lie (x y : Thick H) : slope ⁅x, y⁆ =
    ⁅base x, slope y⁆ + ⁅slope x, base y⁆ + cof x • H (base y) - cof y • H (base x) := rfl
@[simp] theorem cof_lie (x y : Thick H) : cof ⁅x, y⁆ = 0 := rfl

instance : LieRing (Thick H) where
  add_lie x y z := ext (by simp) (by simp only [slope_lie, map_add, add_lie, add_smul, smul_add]; abel)
    (by simp)
  lie_add x y z := ext (by simp) (by simp only [slope_lie, map_add, lie_add, add_smul, smul_add]; abel)
    (by simp)
  lie_self x := ext (by rw [base_lie, lie_self, map_zero]) (by
    rw [slope_lie, ← lie_skew (slope x) (base x), map_zero]; abel) (by rw [cof_lie, map_zero])
  leibniz_lie x y z := ext (by rw [map_add]; exact leibniz_lie _ _ _) (by
    simp only [slope_lie, map_add, base_lie, cof_lie, zero_smul, lie_add, add_lie, lie_sub, sub_lie,
      LieDerivation.apply_lie_eq_add, lie_smul, smul_lie, smul_add]
    rw [leibniz_lie (base x) (base y) (slope z), leibniz_lie (base x) (slope y) (base z),
      leibniz_lie (slope x) (base y) (base z), ← lie_skew (base y) (H (base x))]
    simp only [smul_neg]
    abel) (by simp)

instance : LieAlgebra R (Thick H) where
  lie_smul c x y := ext (by simp) (by
    simp only [slope_lie, map_smul, lie_smul, smul_add, smul_sub, smul_eq_mul, mul_smul]
    rw [smul_comm c (cof x)]) (by simp)

variable (H) in
/-- The value at `ε = 0` is a homomorphism. -/
def baseHom : Thick H →ₗ⁅R⁆ N := { base (H := H) with map_lie' := rfl }

/-- The iterated bracket with an element `x`. -/
theorem iterate_lie (x y : Thick H) (n : ℕ) : base ((fun z => ⁅x, z⁆)^[n] y)
    = (fun z => ⁅base x, z⁆)^[n] (base y) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply', base_lie, ih, Function.iterate_succ_apply']

theorem cof_iterate_lie (x y : Thick H) {n : ℕ} (hn : n ≠ 0) :
    cof ((fun z => ⁅x, z⁆)^[n] y) = 0 := by
  obtain ⟨n, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn
  rw [Function.iterate_succ_apply', cof_lie]

end Thick

end Thick

/-! ## The Lie algebra of the Serre relations -/

variable {R L ι : Type*} [CommRing R] [LieRing L] [LieAlgebra R L]

/-- The Serre relations for the matrix `a`. -/
def IsSerre (a : ι → ι → ℤ) (e : ι → L) : Prop :=
  ∀ i j, i ≠ j → (fun z => ⁅e i, z⁆)^[(1 - a i j).toNat] (e j) = 0

variable (R) in
open FreeLieAlgebra (of) in
/-- The relators of the Serre relations. -/
def serreRelators (a : ι → ι → ℤ) : Set (FreeLieAlgebra R ι) :=
  {z | ∃ i j, i ≠ j ∧ z = (fun z => ⁅of R i, z⁆)^[(1 - a i j).toNat] (of R j)}

variable (R) in
/-- The Lie algebra of the Serre relations. -/
abbrev SerreLie (a : ι → ι → ℤ) : Type _ := PresentedLie R (serreRelators R a)

namespace SerreLie

variable {a : ι → ι → ℤ}

variable (R) in
/-- The generators. -/
def gen (a : ι → ι → ℤ) (i : ι) : SerreLie R a := PresentedLie.mk R _ (FreeLieAlgebra.of R i)

variable (R) in
theorem isSerre (a : ι → ι → ℤ) : IsSerre a (gen R a) := fun i j hij => by
  rw [gen, gen, ← lieHom_iterate]; exact PresentedLie.mk_eq_zero ⟨i, j, hij, rfl⟩

variable (R) in
theorem lieSpan_gen (a : ι → ι → ℤ) :
    LieSubalgebra.lieSpan R (SerreLie R a) (Set.range (gen R a)) = ⊤ := PresentedLie.lieSpan_range

/-- The universal property. -/
def lift {e : ι → L} (h : IsSerre a e) : SerreLie R a →ₗ⁅R⁆ L :=
  PresentedLie.lift e fun z ⟨i, j, hij, hz⟩ => by
    rw [hz, lieHom_iterate, FreeLieAlgebra.lift_of_apply, FreeLieAlgebra.lift_of_apply]
    exact h i j hij

@[simp] theorem lift_gen {e : ι → L} (h : IsSerre a e) (i : ι) : lift (R := R) h (gen R a i) = e i :=
  PresentedLie.lift_of _ _ i

theorem hom_ext {f g : SerreLie R a →ₗ⁅R⁆ L} (h : ∀ i, f (gen R a i) = g (gen R a i)) : f = g :=
  PresentedLie.hom_ext h

/-! ## The operators -/

variable (R) in
/-- The generators `e j + ε a i j e j`. -/
def weightVec (a : ι → ι → ℤ) (i j : ι) : Thick (0 : LieDerivation R (SerreLie R a) (SerreLie R a)) :=
  Thick.mk _ (gen R a j) (a i j • gen R a j) 0

theorem isSerre_weightVec (i : ι) : IsSerre a (weightVec R a i) := by
  intro j k hjk
  have key : ∀ n : ℕ, Thick.slope ((fun z => ⁅weightVec R a i j, z⁆)^[n] (weightVec R a i k))
      = (n * a i j + a i k) • (fun z => ⁅gen R a j, z⁆)^[n] (gen R a k) := by
    intro n
    induction n with
    | zero => simp [weightVec]
    | succ n ih =>
      rw [Function.iterate_succ_apply', Thick.slope_lie, ih, Thick.iterate_lie,
        Function.iterate_succ_apply']
      simp only [weightVec, Thick.base_mk, Thick.slope_mk, Thick.cof_mk, LieDerivation.zero_apply,
        smul_zero, sub_zero, add_zero, lie_zsmul, zsmul_lie, ← add_smul]
      congr 1; push_cast; ring
  have h0 := isSerre R a j k hjk
  refine Thick.ext ?_ ?_ ?_
  · rw [Thick.iterate_lie, map_zero]; exact h0
  · rw [key, h0, smul_zero, map_zero]
  · by_cases hn : (1 - a j k).toNat = 0
    · rw [hn, map_zero]; rfl
    · rw [Thick.cof_iterate_lie _ _ hn, map_zero]

variable (R) in
/-- The derivation that multiplies `e j` by `a i j`. -/
def weightOp (a : ι → ι → ℤ) (i : ι) : LieDerivation R (SerreLie R a) (SerreLie R a) where
  toLinearMap := Thick.slope ∘ₗ (lift (isSerre_weightVec (R := R) (a := a) i)).toLinearMap
  leibniz' x y := by
    have hb : ∀ x, Thick.base (lift (isSerre_weightVec (R := R) (a := a) i) x) = x := fun x =>
      congrArg (fun f : SerreLie R a →ₗ⁅R⁆ SerreLie R a => f x)
        (hom_ext (f := (Thick.baseHom _).comp (lift (isSerre_weightVec (R := R) (a := a) i)))
          (g := LieHom.id) fun j => by rw [LieHom.comp_apply, lift_gen]; rfl)
    simp only [LinearMap.comp_apply, LieHom.coe_toLinearMap, LieHom.map_lie, Thick.slope_lie, hb,
      LieDerivation.zero_apply, smul_zero, sub_zero, add_zero]
    rw [← lie_skew y]; abel

theorem weightOp_gen (i j : ι) : weightOp R a i (gen R a j) = a i j • gen R a j := by
  change Thick.slope (lift (isSerre_weightVec (R := R) (a := a) i) (gen R a j)) = _
  rw [lift_gen]; rfl

theorem weightOp_iterate (i j k : ι) (n : ℕ) :
    weightOp R a i ((fun z => ⁅gen R a j, z⁆)^[n] (gen R a k))
      = (n * a i j + a i k) • (fun z => ⁅gen R a j, z⁆)^[n] (gen R a k) := by
  induction n with
  | zero => simp [weightOp_gen]
  | succ n ih =>
    rw [Function.iterate_succ_apply', LieDerivation.apply_lie_eq_add, ih, weightOp_gen, lie_zsmul,
      zsmul_lie, ← add_smul]
    congr 1; push_cast; ring

/-- The conditions on a generalised Cartan matrix. -/
structure IsCartan (a : ι → ι → ℤ) : Prop where
  diag : ∀ i, a i i = 2
  off : ∀ i j, i ≠ j → a i j ≤ 0
  zero : ∀ i j, a i j = 0 → a j i = 0

variable [DecidableEq ι]

variable (R) in
/-- The generators `e j`, with `e i - ε h` in place of `e i`. -/
def lowerVec (a : ι → ι → ℤ) (i j : ι) : Thick (weightOp R a i) :=
  Thick.mk _ (gen R a j) 0 (if j = i then -1 else 0)

theorem isSerre_lowerVec (ha : IsCartan a) (i : ι) : IsSerre a (lowerVec R a i) := by
  intro j k hjk
  have h0 := isSerre R a j k hjk
  have hb : ∀ n, Thick.base ((fun z => ⁅lowerVec R a i j, z⁆)^[n] (lowerVec R a i k))
      = (fun z => ⁅gen R a j, z⁆)^[n] (gen R a k) := fun n => Thick.iterate_lie _ _ n
  have hn0 : (1 - a j k).toNat ≠ 0 := by have := ha.off j k hjk; omega
  refine Thick.ext ((hb _).trans (h0.trans (map_zero _).symm)) ?_
    ((Thick.cof_iterate_lie _ _ hn0).trans (map_zero _).symm)
  rw [map_zero]
  by_cases hk : k = i
  · subst hk
    have hstep : ∀ n, Thick.slope ((fun z => ⁅lowerVec R a k j, z⁆)^[n + 2] (lowerVec R a k k)) = 0 := by
      have h1 : Thick.slope ((fun z => ⁅lowerVec R a k j, z⁆)^[1] (lowerVec R a k k))
          = a k j • gen R a j := by
        rw [Function.iterate_one, Thick.slope_lie]
        simp only [lowerVec, Thick.base_mk, Thick.slope_mk, Thick.cof_mk, if_neg hjk, lie_zero,
          zero_lie, zero_smul, if_true, weightOp_gen, neg_smul, one_smul, add_zero, zero_sub, neg_neg]
      intro n
      induction n with
      | zero =>
        rw [Function.iterate_succ_apply', Thick.slope_lie, h1, Thick.cof_iterate_lie _ _ one_ne_zero]
        simp only [lowerVec, Thick.base_mk, Thick.slope_mk, Thick.cof_mk, if_neg hjk, zero_lie,
          zero_smul, add_zero, sub_zero, lie_zsmul, lie_self, smul_zero]
      | succ n ih =>
        rw [Function.iterate_succ_apply', Thick.slope_lie, ih, Thick.cof_iterate_lie _ _ (by omega)]
        simp only [lowerVec, Thick.slope_mk, Thick.cof_mk, if_neg hjk, zero_lie,
          zero_smul, add_zero, sub_zero, lie_zero]
    by_cases h : a j k = 0
    · rw [h]
      change Thick.slope ⁅lowerVec R a k j, lowerVec R a k k⁆ = 0
      rw [Thick.slope_lie]
      simp only [lowerVec, Thick.base_mk, Thick.slope_mk, Thick.cof_mk, if_neg hjk, lie_zero,
        zero_lie, zero_smul, if_true, weightOp_gen, ha.zero j k h, smul_zero, add_zero, sub_zero]
    · obtain ⟨n, hn⟩ : ∃ n, (1 - a j k).toNat = n + 2 :=
        ⟨(1 - a j k).toNat - 2, by have := ha.off j k hjk; omega⟩
      rw [hn]; exact hstep n
  · have hc : ∀ n, Thick.cof ((fun z => ⁅lowerVec R a i j, z⁆)^[n] (lowerVec R a i k)) = 0 := by
      intro n
      by_cases hn : n = 0
      · subst hn; exact if_neg hk
      · exact Thick.cof_iterate_lie _ _ hn
    by_cases hj : j = i
    · subst hj
      have key : ∀ n : ℕ, Thick.slope ((fun z => ⁅lowerVec R a j j, z⁆)^[n] (lowerVec R a j k))
          = (-(n * (a j k + n - 1)) : ℤ) • (fun z => ⁅gen R a j, z⁆)^[n - 1] (gen R a k) := by
        intro n
        induction n with
        | zero => simp [lowerVec]
        | succ n ih =>
          rw [Function.iterate_succ_apply', Thick.slope_lie, ih, hb, hc]
          simp only [lowerVec, Thick.base_mk, Thick.slope_mk, Thick.cof_mk, if_true, zero_lie,
            zero_smul, add_zero, sub_zero, weightOp_iterate, neg_smul, one_smul,
            Nat.add_sub_cancel, ha.diag]
          rcases n with _ | n
          · simp
          · rw [lie_neg, lie_zsmul,
              ← Function.iterate_succ_apply' (fun z => ⁅gen R a j, z⁆),
              show (n + 1 - 1).succ = n + 1 from rfl, ← neg_add, ← add_smul]
            congr 2; push_cast; ring
      rw [key]
      have : ((1 - a j k).toNat : ℤ) = 1 - a j k := Int.toNat_of_nonneg (by
        have := ha.off j k hjk; omega)
      rw [this, show a j k + (1 - a j k) - 1 = 0 by ring, mul_zero, neg_zero, zero_smul]
    · have key : ∀ n : ℕ,
          Thick.slope ((fun z => ⁅lowerVec R a i j, z⁆)^[n] (lowerVec R a i k)) = 0 := by
        intro n
        induction n with
        | zero => rfl
        | succ n ih =>
          rw [Function.iterate_succ_apply', Thick.slope_lie, ih, hc]
          simp only [lowerVec, Thick.slope_mk, Thick.cof_mk, if_neg hj, zero_lie, lie_zero,
            zero_smul, add_zero, sub_zero]
      exact key _

variable (R) in
/-- The bracket with the negative of the simple root `i`, as far as it stays in the algebra. -/
def lowerOp (ha : IsCartan a) (i : ι) : Module.End R (SerreLie R a) :=
  Thick.slope ∘ₗ (lift (isSerre_lowerVec (R := R) ha i)).toLinearMap

variable (R) in
/-- The negative of the coefficient of `e i`. -/
def cofOp (ha : IsCartan a) (i : ι) : SerreLie R a →ₗ[R] R :=
  Thick.cof ∘ₗ (lift (isSerre_lowerVec (R := R) ha i)).toLinearMap

variable (ha : IsCartan a)

theorem lowerOp_gen (i j : ι) : lowerOp R ha i (gen R a j) = 0 := by
  change Thick.slope (lift (isSerre_lowerVec (R := R) ha i) (gen R a j)) = _
  rw [lift_gen]; rfl

theorem cofOp_gen (i j : ι) : cofOp R ha i (gen R a j) = if j = i then -1 else 0 := by
  change Thick.cof (lift (isSerre_lowerVec (R := R) ha i) (gen R a j)) = _
  rw [lift_gen]; rfl

theorem cofOp_lie (i : ι) (x y : SerreLie R a) : cofOp R ha i ⁅x, y⁆ = 0 := by
  change Thick.cof (lift (isSerre_lowerVec (R := R) ha i) ⁅x, y⁆) = _
  rw [LieHom.map_lie, Thick.cof_lie]

theorem lowerOp_lie (i : ι) (x y : SerreLie R a) : lowerOp R ha i ⁅x, y⁆ =
    ⁅x, lowerOp R ha i y⁆ + ⁅lowerOp R ha i x, y⁆ + cofOp R ha i x • weightOp R a i y
      - cofOp R ha i y • weightOp R a i x := by
  have hb : ∀ x, Thick.base (lift (isSerre_lowerVec (R := R) ha i) x) = x := fun x =>
    congrArg (fun f : SerreLie R a →ₗ⁅R⁆ SerreLie R a => f x)
      (hom_ext (f := (Thick.baseHom _).comp (lift (isSerre_lowerVec (R := R) ha i)))
        (g := LieHom.id) fun j => by rw [LieHom.comp_apply, lift_gen]; rfl)
  change Thick.slope (lift (isSerre_lowerVec (R := R) ha i) ⁅x, y⁆) = _
  rw [LieHom.map_lie, Thick.slope_lie, hb, hb]; rfl

end SerreLie

end

end MathlibExt.Electrical
