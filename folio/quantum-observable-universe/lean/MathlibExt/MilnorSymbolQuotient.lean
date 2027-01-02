import MathlibExt.AbelianHomologyGenerators
import MathlibExt.RationalKProduct
import MathlibExt.SuslinTheorem

/-!
# The indecomposable K-group is the quotient by the Milnor symbols

Let `R` be a commutative ring. For units `a_0, …, a_n` of `R` the Milnor symbol `{a_0, …, a_n}` is the product
of the classes of the units in `K_1(R)`, an element of `K_{n+1}(R)`.

* `MilnorSymbol.unitClass`: the class of a unit in `K_1(R)_k`.
* `MilnorSymbol.symbol`: the symbol `{a_0, …, a_n}` in `K_{n+1}(R)_k`, the iterated product of the classes of the
  units.
* `MilnorSymbol.mkQ_symbol`: modulo the additivity relations the symbol is the image of the product
  `a_0 ∧ … ∧ a_n ∈ H_{n+1}(Rˣ; k)` under `Rˣ = GL_1(R) → GL(R)`, because the tensor product of two automorphisms
  of `R` is their product.
* `MilnorSymbol.ker_toRationalKInd`: **the kernel of `K_{n+1}(R)_ℚ → K_{n+1}^ind(R)_ℚ` is the span of the symbols of
  `n + 1` units.**
* `MilnorSymbol.rationalKIndEquiv`: `K_{n+1}^ind(R)_ℚ` is `K_{n+1}(R)_ℚ` modulo the symbols. For `n = 2` this is the
  usual group `K_3^ind(R)`, the quotient of `K_3(R)` by the symbols, tensored with `ℚ`.
* `MilnorSymbol.suslinEquivSymbols`: **Suslin's theorem for `K_3(R)_ℚ` modulo the symbols `{a, b, c}`**: if `R` has many
  units, this quotient is `ℚ ⊗ B(R)`, with `B(R)` the Bloch group.
* `MilnorSymbol.exists_suslinEquiv`: the same with the value on the classes of `GL₂(R)`, the Bloch map.

Reference: A. A. Suslin (1991), *K_3 of a field, and the Bloch group*, Proc. Steklov Inst. Math. 183,
217-239.
-/

open TensorProduct groupHomology KTheory StableBloch TensorGL KProduct

universe u

namespace MilnorSymbol

local notation "GL" => LinearMap.GeneralLinearGroup

noncomputable section

section Scalar

variable {R : Type u} [CommRing R] {E F : Type u} [AddCommGroup E] [Module R E] [AddCommGroup F] [Module R F]

variable (R E) in
/-- The multiplications by units. -/
def scalar : Rˣ →* GL R E where
  toFun a := LinearMap.GeneralLinearGroup.ofLinearEquiv (LinearEquiv.smulOfUnit a)
  map_one' := Units.ext (LinearMap.ext fun x => one_smul R x)
  map_mul' a b := Units.ext (LinearMap.ext fun x => mul_smul (a : R) b x)

/-- **The tensor product of two scalars is their product.** -/
theorem tensorGL_scalar : (tensorGL R E F).comp ((scalar R E).prodMap (scalar R F)) =
    (scalar R (E ⊗[R] F)).comp (AbelianHomology.mulHom Rˣ) :=
  MonoidHom.ext fun x => Units.ext (TensorProduct.ext' fun v w =>
    (TensorProduct.smul_tmul_smul (x.1 : R) (x.2 : R) v w))

theorem congr_scalar (s : E ≃ₗ[R] F) :
    (LinearMap.GeneralLinearGroup.congrLinearEquiv s).toMonoidHom.comp (scalar R E) = scalar R F :=
  MonoidHom.ext fun a => Units.ext (LinearMap.ext fun x =>
    (map_smul s (a : R) _).trans (congrArg ((a : R) • ·) (s.apply_symm_apply x)))

end Scalar

variable (R : Type u) [CommRing R] (k : Type u) [CommRing k] {p q n : ℕ}

/-- The units as the group `GL_1(R)`. -/
def unitLevel : Rˣ →* levelGL R 1 := (levelGLEquiv R 1).symm.toMonoidHom.comp (scalar R (Fin 1 → R))

/-- The inclusion `Rˣ = GL_1(R) → GL(R)`. -/
def unitGL : Rˣ →* stableGL R := (inStable R 1).comp (unitLevel R)

theorem unitLevel_surjective : Function.Surjective (unitLevel R) := fun g => by
  obtain ⟨l, hl⟩ := diagUnits_bijective.2 (levelGLEquiv R 1 g)
  refine ⟨l 0, (levelGLEquiv R 1).injective ((MulEquiv.apply_symm_apply _ _).trans (Eq.trans ?_ hl))⟩
  refine Units.ext (LinearMap.ext fun v => funext fun i => ?_)
  rw [Subsingleton.elim i 0]
  rfl

theorem unitLevel_injective : Function.Injective (unitLevel R) := fun a b h => by
  have h := (levelGLEquiv R 1).symm.injective h
  have e := congrFun (LinearMap.congr_fun (congrArg Units.val h) fun _ => 1) 0
  exact Units.ext ((mul_one _).symm.trans (e.trans (mul_one _)))

theorem range_unitGL : LinearMap.range (homologyMap k (unitGL R) n) =
    LinearMap.range (homologyMap k (Subgroup.inclusion (levelGL_le_stableGL R 1)) n) := by
  let U := MulEquiv.ofBijective (unitLevel R) ⟨unitLevel_injective R, unitLevel_surjective R⟩
  refine le_antisymm ?_ ?_
  · rintro _ ⟨x, rfl⟩
    exact ⟨homologyMap k (unitLevel R) n x, (homologyMap_comp k _ _ n x).symm⟩
  · rintro _ ⟨x, rfl⟩
    refine ⟨homologyMap k U.symm.toMonoidHom n x, ?_⟩
    rw [← homologyMap_comp]
    refine congrArg (fun f => homologyMap k f n x) (MonoidHom.ext fun y => ?_)
    exact congrArg (inStable R 1) (U.apply_symm_apply y)

/-- **The product of two classes of the units** is the class of their Pontryagin product. -/
theorem stableProd_unit (h : p + q = n) (hp : p ≠ 0) (hq : q ≠ 0) (x) (y) :
    stableProd R k h hp hq (homologyMap k (unitGL R) p x) (homologyMap k (unitGL R) q y) =
      ((stableBlocks R).additivity k n).mkQ (homologyMap k (unitGL R) n (AbelianHomology.prod k h x y)) := by
  have hl (p : ℕ) (x) : levelMap R k 1 p (homologyMap k (unitLevel R) p x) =
      homologyMap k (scalar R (Fin 1 → R)) p x := by
    rw [levelMap, ← homologyMap_comp]
    exact congrArg (fun f => homologyMap k f p x) (MonoidHom.ext fun a => (levelGLEquiv R 1).apply_symm_apply _)
  have hs : (toStable (tensorBasis R 1 1)).comp (scalar R _) = unitGL R := by
    refine MonoidHom.ext fun a => ?_
    exact congrArg (fun g => inStable R 1 ((levelGLEquiv R 1).symm g))
      (DFunLike.congr_fun (congr_scalar (tensorBasis R 1 1)) a)
  rw [unitGL, homologyMap_comp, homologyMap_comp, stableProd_level, levelProd_apply, hl, hl, tensorClass_apply,
    ← homologyMap_cross, ← homologyMap_comp, tensorGL_scalar, homologyMap_comp, freeClass, LinearMap.comp_apply,
    ← homologyMap_comp, hs, ← AbelianHomology.prod_apply]
  rfl

variable [Algebra ℚ k]

variable {R} in
/-- The class of a unit in `K_1(R)_k`. -/
def unitClass (a : Rˣ) : primitiveHomology k (stableGL R) 1 :=
  ⟨classOne k (unitGL R a) 1, primitiveHomology_one k (stableGL R) ▸ Submodule.mem_top⟩

variable {R} in
/-- **The Milnor symbol** `{a_0, …, a_n}` in `K_{n+1}(R)_k`. -/
def symbol : (n : ℕ) → (Fin (n + 1) → Rˣ) → primitiveHomology k (stableGL R) (n + 1)
  | 0, a => unitClass k (a 0)
  | n + 1, a => kProd R k rfl n.succ_ne_zero one_ne_zero (symbol n (Fin.init a)) (unitClass k (a (Fin.last (n + 1))))

/-- **The symbol is the class of the product of the units** in the homology of `Rˣ`, modulo the additivity
relations. -/
theorem mkQ_symbol (n : ℕ) (a : Fin (n + 1) → Rˣ) :
    ((stableBlocks R).additivity k (n + 1)).mkQ (symbol k n a) =
      ((stableBlocks R).additivity k (n + 1)).mkQ (homologyMap k (unitGL R) (n + 1) (AbelianHomology.wedge k n a)) := by
  induction n with
  | zero => exact congrArg _ (homologyMap_classOne k (unitGL R) (a 0) 1).symm
  | succ n ih =>
    have h₁ := stableProd_additivity R k (rfl : n + 1 + 1 = n + 2) n.succ_ne_zero one_ne_zero
      ((Submodule.Quotient.eq _).1 (ih (Fin.init a))) (unitClass k (a (Fin.last (n + 1))))
    rw [map_sub, LinearMap.sub_apply, sub_eq_zero] at h₁
    refine (mkQ_kProd R k rfl n.succ_ne_zero one_ne_zero _ _).trans (h₁.trans ?_)
    rw [AbelianHomology.wedge_succ, ← stableProd_unit R k _ n.succ_ne_zero one_ne_zero, homologyMap_classOne]
    rfl

/-- The span of the symbols, modulo the additivity relations, is the image of the homology of the units. -/
theorem map_span_symbol (n : ℕ) : (Submodule.span k (Set.range (symbol (R := R) k n))).map
    (((stableBlocks R).additivity k (n + 1)).mkQ ∘ₗ Submodule.subtype _) =
      (LinearMap.range (homologyMap k (unitGL R) (n + 1))).map ((stableBlocks R).additivity k (n + 1)).mkQ := by
  rw [LinearMap.range_eq_map, ← AbelianHomology.span_wedge k n, ← Submodule.map_comp, Submodule.map_span,
    Submodule.map_span, ← Set.range_comp, ← Set.range_comp]
  exact congrArg (fun f => Submodule.span k (Set.range f)) (funext fun a => mkQ_symbol R k n a)

section Rational

variable (R : Type) [CommRing R]

/-- **The kernel of `K_{n+1}(R)_ℚ → K_{n+1}^ind(R)_ℚ` is the span of the Milnor symbols.** -/
theorem ker_toRationalKInd (n : ℕ) : LinearMap.ker (toRationalKInd R (n + 1)) =
    Submodule.span ℚ (Set.range (symbol (R := R) ℚ n)) := by
  let π := ((stableBlocks R).additivity ℚ (n + 1)).mkQ
  have hπ : Function.Injective (π ∘ₗ Submodule.subtype (primitiveHomology ℚ (stableGL R) (n + 1))) :=
    ((stableBlocks R).primitiveEquiv ℚ n.succ_ne_zero).injective
  refine Submodule.map_injective_of_injective hπ ?_
  rw [map_span_symbol, range_unitGL]
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩
    obtain ⟨u, hu, v, hv, e⟩ := Submodule.mem_sup.1 ((Submodule.Quotient.mk_eq_zero _).1 hx)
    refine ⟨v, hv, ?_⟩
    change π v = π x
    rw [← show u + v = x from e, map_add, show π u = 0 from (Submodule.Quotient.mk_eq_zero _).2 hu, zero_add]
  · rintro ⟨v, hv, rfl⟩
    obtain ⟨x, hx⟩ := ((stableBlocks R).primitiveEquiv ℚ n.succ_ne_zero).surjective (π v)
    refine ⟨x, (Submodule.Quotient.mk_eq_zero _).2 ?_, hx⟩
    have h := (Submodule.Quotient.eq _).1 (show π x = π v from hx)
    refine Submodule.mem_sup.2 ⟨_, h, v, hv, sub_add_cancel _ _⟩

/-- **The indecomposable K-group is the K-group modulo the Milnor symbols.** -/
def rationalKIndEquiv (n : ℕ) : (RationalK R (n + 1) ⧸ Submodule.span ℚ (Set.range (symbol (R := R) ℚ n))) ≃ₗ[ℚ]
    RationalKInd R (n + 1) :=
  (Submodule.quotEquivOfEq _ _ (ker_toRationalKInd R n).symm).trans
    ((toRationalKInd R (n + 1)).quotKerEquivOfSurjective (toRationalKInd_surjective R n.succ_ne_zero))

theorem rationalKIndEquiv_mk (n : ℕ) (x : RationalK R (n + 1)) :
    rationalKIndEquiv R n (Submodule.Quotient.mk x) = toRationalKInd R (n + 1) x := rfl

/-- **Suslin's theorem**: for a commutative ring with many units, `K_3(R)_ℚ` modulo the Milnor symbols of three units is
the Bloch group tensored with `ℚ`. -/
def suslinEquivSymbols [ManyUnits R] [DecidableEq R] :
    (RationalK R 3 ⧸ Submodule.span ℚ (Set.range (symbol (R := R) ℚ 2))) ≃ₗ[ℚ]
      ℚ ⊗[ℤ] MathlibExt.BlochSuslinAndGoncharovB3.BlochGroup₂ R :=
  (rationalKIndEquiv R 2).trans (SuslinTheorem.suslinEquiv R)

/-- **Suslin's theorem, with the value on `GL₂(R)`**: if `R` has many units, there is an isomorphism of `K_3(R)_ℚ`
modulo the Milnor symbols of three units with `ℚ ⊗ B(R)`. It takes every element whose class in `K_3^ind(R)_ℚ` is that of
`x ∈ H_3(GL₂(R); ℤ)` to the Bloch map of `x`, given by the cross-ratio of four vectors. -/
theorem exists_suslinEquiv [ManyUnits R] [DecidableEq R] :
    ∃ e : (RationalK R 3 ⧸ Submodule.span ℚ (Set.range (symbol (R := R) ℚ 2))) ≃ₗ[ℚ]
        ℚ ⊗[ℤ] MathlibExt.BlochSuslinAndGoncharovB3.BlochGroup₂ R,
      ∀ (y) (x : groupHomology (Rep.trivial ℤ (GL R (Fin 2 → R)) ℤ) 3),
        rationalKIndEquiv R 2 y = levelToInd R 3 2 (homologyMap ℚ (levelGLEquiv R 2).symm.toMonoidHom 3
          (ConfigurationComparison.Comparison.scalarMap ℤ ℚ (GL R (Fin 2 → R)) 3 x)) →
        e y = 1 ⊗ₜ ⟨MathlibExt.PlaneConfiguration.blochMap x, MathlibExt.PlaneConfiguration.blochMap_mem x⟩ :=
  ⟨suslinEquivSymbols R, fun _ x hy =>
    (congrArg (SuslinTheorem.suslinEquiv R) hy).trans (SuslinTheorem.suslinEquiv_levelToInd x)⟩

end Rational

end

end MilnorSymbol
