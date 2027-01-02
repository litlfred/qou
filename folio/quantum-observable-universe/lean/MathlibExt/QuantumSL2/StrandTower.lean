import MathlibExt.QuantumSL2.KauffmanCrossing
import MathlibExt.QuantumSL2.StrandPower
import MathlibExt.QuantumSL2.TensorTower

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Maps between the strands of a braided category are planar

Let `F` be a monoidal functor from a braided category to the modules over a commutative ring `R`, and let `F X` have a basis with
two elements in which the braiding of `X` has the matrix `r • braiding q`. Then the image of every map between tensor powers of
`X` is a planar map (`planar_strandMap`). If `X` has a coform and a form with a snake identity, and `F` is linear and injective,
every map between tensor powers of `X` is a combination of planar diagrams (`planarHom_of_braiding`).
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory

namespace MathlibExt.QuantumSL2

universe v₁ u₁ u

section Factors

variable {R : Type*} [CommRing R] {P V : Type*} [AddCommGroup P] [Module R P] [AddCommGroup V] [Module R V]
variable (b : Module.Basis (Fin 2) R V)

/-- The map `x ↦ x ⊗ b a`. -/
noncomputable def putLast (P : Type*) [AddCommGroup P] [Module R P] (a : Fin 2) : P →ₗ[R] P ⊗[R] V := (TensorProduct.mk R P V).flip (b a)

/-- The coordinate of index `a` of the last factor. -/
noncomputable def takeLast (P : Type*) [AddCommGroup P] [Module R P] (a : Fin 2) : P ⊗[R] V →ₗ[R] P :=
  (TensorProduct.rid R P).toLinearMap ∘ₗ (b.coord a).lTensor P

/-- The coordinate of index `a` of the first factor. -/
noncomputable def takeFirst (P : Type*) [AddCommGroup P] [Module R P] (a : Fin 2) : V ⊗[R] P →ₗ[R] P :=
  (TensorProduct.lid R P).toLinearMap ∘ₗ (b.coord a).rTensor P

@[simp] theorem putLast_apply (a : Fin 2) (x : P) : putLast b P a x = x ⊗ₜ[R] b a := rfl

theorem takeLast_tmul (a : Fin 2) (x : P) (y : V) : takeLast b P a (x ⊗ₜ[R] y) = b.repr y a • x := by simp [takeLast]

theorem takeFirst_tmul (a : Fin 2) (x : P) (y : V) : takeFirst b P a (y ⊗ₜ[R] x) = b.repr y a • x := by simp [takeFirst]

theorem takeLast_put (a c : Fin 2) (x : P) : takeLast b P a (x ⊗ₜ[R] b c) = if a = c then x else 0 := by
  rw [takeLast_tmul, b.repr_self, Finsupp.single_apply]
  by_cases h : a = c
  · simp [h]
  · simp [h, Ne.symm h]

theorem sum_takeLast (v : P ⊗[R] V) : takeLast b P 0 v ⊗ₜ[R] b 0 + takeLast b P 1 v ⊗ₜ[R] b 1 = v := by
  induction v with
  | add x y hx hy => rw [map_add, map_add, TensorProduct.add_tmul, TensorProduct.add_tmul, ← hx, ← hy]; simp [takeLast_put]; abel
  | tmul x y =>
    rw [takeLast_tmul, takeLast_tmul, TensorProduct.smul_tmul, TensorProduct.smul_tmul, ← TensorProduct.tmul_add]
    congr 1
    rw [← Fin.sum_univ_two (fun i => b.repr y i • b i), b.sum_repr]

/-- One more strand under a crossing strand: the coordinates of the crossing of `P ⊗ V`. -/
theorem takeFirst_pass (B : P ⊗[R] V →ₗ[R] V ⊗[R] P) (c : V ⊗[R] V →ₗ[R] V ⊗[R] V) {C : Fin 2 × Fin 2 → Fin 2 × Fin 2 → R}
    (hc : ∀ i j, c (b i ⊗ₜ[R] b j) = ∑ k, ∑ l, C (k, l) (i, j) • (b k ⊗ₜ[R] b l)) (i a j : Fin 2) (v : P) :
    takeFirst b (P ⊗[R] V) i (TensorProduct.assoc R V P V (B.rTensor V ((TensorProduct.assoc R P V V).symm
      (c.lTensor P (TensorProduct.assoc R P V V ((v ⊗ₜ[R] b a) ⊗ₜ[R] b j)))))) =
      ∑ k, ∑ l, C (k, l) (a, j) • (takeFirst b P i (B (v ⊗ₜ[R] b k)) ⊗ₜ[R] b l) := by
  have h : ∀ (w : V ⊗[R] P) (y : V), takeFirst b (P ⊗[R] V) i (TensorProduct.assoc R V P V (w ⊗ₜ[R] y)) =
      takeFirst b P i w ⊗ₜ[R] y := fun w y => by
    induction w with
    | add x z hx hz => simp only [TensorProduct.add_tmul, map_add, hx, hz]
    | tmul x z => rw [TensorProduct.assoc_tmul, takeFirst_tmul, takeFirst_tmul, TensorProduct.smul_tmul']
  rw [TensorProduct.assoc_tmul, LinearMap.lTensor_tmul, hc]
  simp only [TensorProduct.tmul_sum, TensorProduct.tmul_smul, map_sum, map_smul, TensorProduct.assoc_symm_tmul,
    LinearMap.rTensor_tmul, h]

end Factors

section Strands

variable {R : Type u} [CommRing R] {Y : ModuleCat.{u} R} (b : Module.Basis (Fin 2) R Y)

/-- The module of a tensor power. -/
abbrev StrandMod (Y : ModuleCat.{u} R) (m : ℕ) : Type u := ((strands Y m : ModuleCat.{u} R) : Type u)

/-- The tensor powers of a module with two basis vectors. -/
noncomputable def strandTower : TensorTower R (StrandMod Y) where
  i₀ m := putLast b (StrandMod Y m) 0
  i₁ m := putLast b (StrandMod Y m) 1
  p₀ m := takeLast b (StrandMod Y m) 0
  p₁ m := takeLast b (StrandMod Y m) 1
  p₀_i₀ m x := by exact (takeLast_put b 0 0 x).trans (if_pos rfl)
  p₀_i₁ m x := by exact (takeLast_put b 0 1 x).trans (if_neg (by decide))
  p₁_i₀ m x := by exact (takeLast_put b 1 0 x).trans (if_neg (by decide))
  p₁_i₁ m x := by exact (takeLast_put b 1 1 x).trans (if_pos rfl)
  sum_eq m v := sum_takeLast b v
  u := (1 : R)
  exists_smul v := ⟨v, (mul_one (M := R) v).symm⟩
  smul_u r h := (mul_one r).symm.trans h

/-- The operators on `m` strands that a further strand gives when it enters in the state `j`, passes the `m` strands with the
crossing `c`, and leaves in the state `i`. -/
noncomputable def passCoeff (c : Y ⊗ Y ⟶ Y ⊗ Y) (m : ℕ) (i j : Fin 2) : StrandMod Y m →ₗ[R] StrandMod Y m :=
  takeFirst b (StrandMod Y m) i ∘ₗ (passStrands Y c m).hom ∘ₗ putLast b (StrandMod Y m) j

theorem passCoeff_zero (c : Y ⊗ Y ⟶ Y ⊗ Y) (i j : Fin 2) (v : StrandMod Y 0) :
    passCoeff b c 0 i j v = if i = j then v else 0 := by
  have key : ∀ r : R, takeFirst b R i ((r • b j) ⊗ₜ[R] (1 : R)) = if i = j then r else 0 := fun r => by
    rw [takeFirst_tmul, map_smul, Finsupp.smul_apply, b.repr_self, Finsupp.single_apply, smul_eq_mul, smul_eq_mul, mul_one]
    by_cases h : i = j
    · rw [if_pos h, if_pos h.symm, mul_one]
    · rw [if_neg h, if_neg (Ne.symm h), mul_zero]
  exact key v

theorem passCoeff_succ (c : Y ⊗ Y ⟶ Y ⊗ Y) (m : ℕ) (i a j : Fin 2) (v : StrandMod Y m) :
    passCoeff b c (m + 1) i j (putLast b (StrandMod Y m) a v) =
      ∑ k, ∑ l, pairCoeff b c (k, l) (a, j) • putLast b (StrandMod Y m) l (passCoeff b c m i k v) :=
  takeFirst_pass b (passStrands Y c m).hom c.hom (fun i j => hom_tmul b c i j) i a j v

/-- If a map slides past a further strand, it commutes with these operators. -/
theorem passCoeff_comm {c : Y ⊗ Y ⟶ Y ⊗ Y} {n m : ℕ} {g : strands Y n ⟶ strands Y m}
    (h : g ▷ Y ≫ passStrands Y c m = passStrands Y c n ≫ Y ◁ g) (i j : Fin 2) (v : StrandMod Y n) :
    passCoeff b c m i j (g.hom v) = g.hom (passCoeff b c n i j v) := by
  have h1 := congrArg (fun t => takeFirst b (StrandMod Y m) i (t.hom (v ⊗ₜ[R] b j))) h
  refine Eq.trans h1 ?_
  have h2 : ∀ w : Y ⊗[R] (StrandMod Y n), takeFirst b (StrandMod Y m) i (g.hom.lTensor Y w) = g.hom (takeFirst b (StrandMod Y n) i w) :=
    fun w => by
      induction w with
      | add x y hx hy => simp only [map_add, hx, hy]
      | tmul x y => rw [LinearMap.lTensor_tmul, takeFirst_tmul, takeFirst_tmul, map_smul]
  exact h2 _

theorem isPass_passCoeff (c : Y ⊗ Y ⟶ Y ⊗ Y) : (strandTower b).IsPass (pairCoeff b c) (passCoeff b c) where
  zero i j v := passCoeff_zero b c i j v
  succ m i a j v := by
    have h : ∀ a m, (strandTower b).put a m = putLast b (StrandMod Y m) a := fun a m => by fin_cases a <;> rfl
    simp only [h]
    exact passCoeff_succ b c m i a j v

end Strands

section Transcription

variable {R : Type u} [CommRing R] {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C] [BraidedCategory C]
variable (F : C ⥤ ModuleCat.{u} R) [F.Monoidal] (X : C) (b : Module.Basis (Fin 2) R (F.obj X)) {q r : Rˣ}

/-- If the braiding of `X` has the matrix `r • braiding q` and `q² - 1` is not a zero divisor, the image of every map between
tensor powers of `X` commutes with the torus, the raising and the lowering operator. -/
theorem equivariant_strandMap (hc : fibreCoeff F X b (β_ X X).hom = (r : R) • braiding q)
    (h2 : (q : R) ^ 2 - 1 ∈ nonZeroDivisors R) {n m : ℕ} (f : strands X n ⟶ strands X m) :
    (strandTower b).Equivariant q (strandMap F X f).hom := by
  have h := isPass_passCoeff b (fibreEnd F X (β_ X X).hom)
  have h' := isPass_passCoeff b (fibreEnd F X (β_ X X).inv)
  rw [show pairCoeff b (fibreEnd F X (β_ X X).hom) = _ from hc] at h
  rw [pairCoeff_inv b hc (fibreEnd_braiding_inv_comp F X)] at h'
  exact TensorTower.equivariant_of_isPass h2 h h' (passCoeff_comm b (strandMap_natural F X f))
    (passCoeff_comm b (strandMap_natural_inv F X f))

/-- **Maps between strands are planar.** Let `n + m = 2l`, and let `q²ʲ - 1` not be a zero divisor for `j = 1` and for
`j ≥ 2` with `2j ≤ l + 1`. The image of every map from `n` to `m` tensor factors `X` is a planar map. -/
theorem planar_strandMap (hc : fibreCoeff F X b (β_ X X).hom = (r : R) • braiding q)
    (h2 : (q : R) ^ 2 - 1 ∈ nonZeroDivisors R) {n m l : ℕ} (hl : n + m = 2 * l)
    (hq : ∀ j : ℕ, 2 ≤ j → 2 * j ≤ l + 1 → (q : R) ^ (2 * j) - 1 ∈ nonZeroDivisors R) (f : strands X n ⟶ strands X m) :
    (strandTower b).Planar q (strandMap F X f).hom :=
  (equivariant_strandMap F X b hc h2 f).planar h2 hl hq

/-- If `n + m` is odd and `qʲ - 1` is not a zero divisor for the odd `j ≥ 3` with `3j ≤ n + m + 2`, the image is zero. -/
theorem strandMap_eq_zero (hc : fibreCoeff F X b (β_ X X).hom = (r : R) • braiding q)
    (h2 : (q : R) ^ 2 - 1 ∈ nonZeroDivisors R) {n m : ℕ} (hl : (n + m) % 2 = 1)
    (hq : ∀ j : ℕ, j % 2 = 1 → 3 ≤ j → 3 * j ≤ n + m + 2 → (q : R) ^ j - 1 ∈ nonZeroDivisors R) (f : strands X n ⟶ strands X m) :
    strandMap F X f = 0 :=
  ModuleCat.hom_ext ((equivariant_strandMap F X b hc h2 f).eq_zero h2 hl hq)

end Transcription

section Cups

variable {R : Type u} [CommRing R] {Y : ModuleCat.{u} R} (b : Module.Basis (Fin 2) R Y)

theorem strandCup_apply (g : 𝟙_ (ModuleCat.{u} R) ⟶ Y ⊗ Y) {w : Fin 2 × Fin 2 → R}
    (hw : g.hom (1 : R) = ∑ k, ∑ l, w (k, l) • (b k ⊗ₜ[R] b l)) (m : ℕ) (v : StrandMod Y m) :
    (strandCup g m).hom v =
      ∑ k, ∑ l, w (k, l) • putLast b (StrandMod Y (m + 1)) l (putLast b (StrandMod Y m) k v) := by
  obtain ⟨A, hA⟩ : ∃ A : StrandMod Y m ⊗[R] (Y ⊗[R] Y) →ₗ[R] (StrandMod Y m ⊗[R] Y) ⊗[R] Y,
      A = (TensorProduct.assoc R (StrandMod Y m) Y Y).symm.toLinearMap := ⟨_, rfl⟩
  have h : (strandCup g m).hom v = A (v ⊗ₜ[R] (g.hom (1 : R) : Y ⊗[R] Y)) := by rw [hA]; rfl
  have h' : A (v ⊗ₜ[R] ∑ k, ∑ l, w (k, l) • (b k ⊗ₜ[R] b l)) = ∑ k, ∑ l, w (k, l) • ((v ⊗ₜ[R] b k) ⊗ₜ[R] b l) := by
    rw [hA]
    simp only [TensorProduct.tmul_sum, TensorProduct.tmul_smul, map_sum, map_smul]
    rfl
  exact h.trans ((congrArg (fun t => A (v ⊗ₜ[R] t)) hw).trans h')

theorem strandCap_apply (e : Y ⊗ Y ⟶ 𝟙_ (ModuleCat.{u} R)) (m : ℕ) (k l : Fin 2) (v : StrandMod Y m) :
    (strandCap e m).hom (putLast b (StrandMod Y (m + 1)) l (putLast b (StrandMod Y m) k v)) =
      (e.hom (b k ⊗ₜ[R] b l) : R) • v := rfl

variable {q : Rˣ}

theorem strandCup_eq {g : 𝟙_ (ModuleCat.{u} R) ⟶ Y ⊗ Y} {w : Fin 2 × Fin 2 → R}
    (hw : g.hom (1 : R) = ∑ k, ∑ l, w (k, l) • (b k ⊗ₜ[R] b l)) (h0 : w (0, 0) = 0) (h1 : w (1, 1) = 0)
    (h : w (0, 1) + (q : R) * w (1, 0) = 0) (m : ℕ) :
    (strandCup g m).hom = w (0, 1) • (strandTower b).cupLast q m := by
  have e : w (1, 0) = -(w (0, 1) * ((q⁻¹ : Rˣ) : R)) := by
    linear_combination ((q⁻¹ : Rˣ) : R) * h - w (1, 0) * q.mul_inv
  refine LinearMap.ext fun v => (strandCup_apply b g hw m v).trans ?_
  have e2 : (strandTower b).cupLast q m v = putLast b (StrandMod Y (m + 1)) 1 (putLast b (StrandMod Y m) 0 v) -
      ((q⁻¹ : Rˣ) : R) • putLast b (StrandMod Y (m + 1)) 0 (putLast b (StrandMod Y m) 1 v) := rfl
  rw [LinearMap.smul_apply, e2]
  simp only [Fin.sum_univ_two, h0, h1, e]
  module

theorem strandCap_eq {e : Y ⊗ Y ⟶ 𝟙_ (ModuleCat.{u} R)} {c : Fin 2 × Fin 2 → R}
    (hc : c = fun x => e.hom (b x.1 ⊗ₜ[R] b x.2)) (h0 : c (0, 0) = 0) (h1 : c (1, 1) = 0)
    (h : c (0, 1) + (q : R) * c (1, 0) = 0) (m : ℕ) :
    (strandCap e m).hom = c (0, 1) • (strandTower b).capLast q m := by
  have e1 : c (1, 0) = -(c (0, 1) * ((q⁻¹ : Rˣ) : R)) := by
    linear_combination ((q⁻¹ : Rˣ) : R) * h - c (1, 0) * q.mul_inv
  have key : ∀ k l v, (strandCap e m).hom (putLast b (StrandMod Y (m + 1)) l (putLast b (StrandMod Y m) k v)) =
      c (k, l) • v := fun k l v => by rw [hc]; exact strandCap_apply b e m k l v
  let T := strandTower b
  have k0 : ∀ v, (strandCap e m).hom (T.i₀ (m + 1) (T.i₀ m v)) = c (0, 0) • v := key 0 0
  have k1 : ∀ v, (strandCap e m).hom (T.i₁ (m + 1) (T.i₀ m v)) = c (0, 1) • v := key 0 1
  have k2 : ∀ v, (strandCap e m).hom (T.i₀ (m + 1) (T.i₁ m v)) = c (1, 0) • v := key 1 0
  have k3 : ∀ v, (strandCap e m).hom (T.i₁ (m + 1) (T.i₁ m v)) = c (1, 1) • v := key 1 1
  refine LinearMap.ext fun v => ?_
  conv_lhs => rw [← T.sum_eq (m + 1) v, ← T.sum_eq m (T.p₀ (m + 1) v), ← T.sum_eq m (T.p₁ (m + 1) v)]
  simp only [map_add, k0, k1, k2, k3, h0, h1, e1]
  have e2 : T.capLast q m v = T.p₀ m (T.p₁ (m + 1) v) - ((q⁻¹ : Rˣ) : R) • T.p₁ m (T.p₀ (m + 1) v) := rfl
  rw [LinearMap.smul_apply, e2]
  module

theorem whiskerRight_eq {n m : ℕ} (f : strands Y n ⟶ strands Y m) : (f ▷ Y).hom = (strandTower b).whisker f.hom :=
  LinearMap.ext fun v => by
    have h1 : ∀ i (x : StrandMod Y n), (f ▷ Y).hom (putLast b (StrandMod Y n) i x) = putLast b (StrandMod Y m) i (f.hom x) :=
      fun i x => rfl
    have h2 : (strandTower b).whisker f.hom v = putLast b (StrandMod Y m) 0 (f.hom ((strandTower b).p₀ n v)) +
        putLast b (StrandMod Y m) 1 (f.hom ((strandTower b).p₁ n v)) := rfl
    refine Eq.trans ?_ h2.symm
    refine Eq.trans ?_ (congrArg₂ (· + ·) (h1 0 _) (h1 1 _))
    exact (congrArg (f ▷ Y).hom ((strandTower b).sum_eq n v)).symm.trans (map_add _ _ _)

end Cups

section Category

variable {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C] [Preadditive C] {R : Type u} [CommRing R] [Linear R C] {X : C}

/-- The planar maps between tensor powers of `X`: the linear combinations of composites of the maps `1 ⊗ coev ⊗ 1` and
`1 ⊗ ev ⊗ 1`. -/
inductive PlanarHom (R : Type u) [CommRing R] [Linear R C] (coev : 𝟙_ C ⟶ X ⊗ X) (ev : X ⊗ X ⟶ 𝟙_ C) :
    ∀ {n m : ℕ}, (strands X n ⟶ strands X m) → Prop
  | zero (n m : ℕ) : PlanarHom R coev ev (0 : strands X n ⟶ strands X m)
  | id (n : ℕ) : PlanarHom R coev ev (𝟙 (strands X n))
  | cup (n : ℕ) : PlanarHom R coev ev (strandCup coev n)
  | cap (n : ℕ) : PlanarHom R coev ev (strandCap ev n)
  | whisker {n m : ℕ} {f : strands X n ⟶ strands X m} : PlanarHom R coev ev f →
      PlanarHom R coev ev (n := n + 1) (m := m + 1) (f ▷ X)
  | comp {n m l : ℕ} {f : strands X n ⟶ strands X m} {g : strands X m ⟶ strands X l} : PlanarHom R coev ev f →
      PlanarHom R coev ev g → PlanarHom R coev ev (f ≫ g)
  | add {n m : ℕ} {f g : strands X n ⟶ strands X m} : PlanarHom R coev ev f → PlanarHom R coev ev g → PlanarHom R coev ev (f + g)
  | smul {n m : ℕ} (r : R) {f : strands X n ⟶ strands X m} : PlanarHom R coev ev f → PlanarHom R coev ev (r • f)

variable [BraidedCategory C] (F : C ⥤ ModuleCat.{u} R) [F.Monoidal] [F.Additive] [F.Linear R]
  (b : Module.Basis (Fin 2) R (F.obj X)) {q r : Rˣ}

omit [BraidedCategory C] [F.Additive] in
theorem strandMap_smul {n m : ℕ} (s : R) (f : strands X n ⟶ strands X m) : strandMap F X (s • f) = s • strandMap F X f := by
  simp [strandMap, F.map_smul]

/-- Every planar map between the tensor powers of the image is the image of a planar map. -/
theorem exists_planarHom (hc : fibreCoeff F X b (β_ X X).hom = (r : R) • braiding q)
    (h2 : (q : R) ^ 2 - 1 ∈ nonZeroDivisors R) (coev : 𝟙_ C ⟶ X ⊗ X) (ev : X ⊗ X ⟶ 𝟙_ C)
    (h : coev ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev = (λ_ X).hom ≫ (ρ_ X).inv) {n m : ℕ}
    {g : StrandMod (F.obj X) n →ₗ[R] StrandMod (F.obj X) m} (hg : (strandTower b).Planar q g) :
    ∃ f : strands X n ⟶ strands X m, PlanarHom R coev ev f ∧ (strandMap F X f).hom = g := by
  obtain ⟨w, hw⟩ := exists_coform_coord b (fibreCoform F X coev)
  obtain ⟨c, hc'⟩ : ∃ c : Fin 2 × Fin 2 → R, c = fun x => (fibreForm F X ev).hom (b x.1 ⊗ₜ[R] b x.2) := ⟨_, rfl⟩
  obtain ⟨w0, w1, w2⟩ := coform_of_slides h2 (slides_of_coform_natural b hc _ (fibreCoform_natural F X coev) w hw)
  have hs : ∀ m k, ∑ n, w (m, n) * c (n, k) = if m = k then 1 else 0 := by
    rw [hc']; exact sum_mul_of_snake b _ _ (fibreCoform_snake F X coev ev h) w hw
  have s0 : w (0, 1) * c (1, 0) = 1 := by simpa [Fin.sum_univ_two, w0] using hs 0 0
  have s1 : w (0, 1) * c (1, 1) = 0 := by simpa [Fin.sum_univ_two, w0] using hs 0 1
  have s2 : w (1, 0) * c (0, 0) = 0 := by simpa [Fin.sum_univ_two, w1] using hs 1 0
  have s3 : w (1, 0) * c (0, 1) = 1 := by simpa [Fin.sum_univ_two, w1] using hs 1 1
  have c1 : c (1, 1) = 0 := by linear_combination c (1, 0) * s1 - c (1, 1) * s0
  have c0 : c (0, 0) = 0 := by linear_combination c (0, 1) * s2 - c (0, 0) * s3
  have c2 : c (0, 1) + (q : R) * c (1, 0) = 0 := by
    linear_combination c (0, 1) * c (1, 0) * w2 - c (0, 1) * s0 - (q : R) * c (1, 0) * s3
  induction hg with
  | zero a b => exact ⟨0, .zero _ _, by simp [strandMap]⟩
  | id a => exact ⟨𝟙 _, .id _, by rw [strandMap_id]; rfl⟩
  | cup a =>
    refine ⟨c (1, 0) • strandCup coev a, (PlanarHom.cup a).smul _, ?_⟩
    rw [strandMap_smul, strandMap_cup, ModuleCat.hom_smul, strandCup_eq b hw w0 w1 w2, smul_smul, mul_comm, s0, one_smul]
  | cap a =>
    refine ⟨w (1, 0) • strandCap ev a, (PlanarHom.cap a).smul _, ?_⟩
    rw [strandMap_smul, strandMap_cap, ModuleCat.hom_smul, strandCap_eq b hc' c0 c1 c2, smul_smul, s3, one_smul]
  | whisker _ ih =>
    obtain ⟨f, hf, rfl⟩ := ih
    exact ⟨f ▷ X, hf.whisker, by rw [strandMap_whisker]; erw [whiskerRight_eq b]⟩
  | comp _ _ ih ih' =>
    obtain ⟨f, hf, rfl⟩ := ih
    obtain ⟨g, hg, rfl⟩ := ih'
    exact ⟨f ≫ g, hf.comp hg, by rw [strandMap_comp]; rfl⟩
  | add _ _ ih ih' =>
    obtain ⟨f, hf, rfl⟩ := ih
    obtain ⟨g, hg, rfl⟩ := ih'
    exact ⟨f + g, hf.add hg, by simp [strandMap]⟩
  | smul s _ ih =>
    obtain ⟨f, hf, rfl⟩ := ih
    exact ⟨s • f, hf.smul s, by rw [strandMap_smul]; rfl⟩

/-- **There are no other maps.** Let `X` have a coform and a form with a snake identity, and let `F` be linear and injective on
the maps from `n` to `m` factors `X`, with `n + m = 2l`. If `q²ʲ - 1` is not a zero divisor for `j = 1` and for `j ≥ 2` with
`2j ≤ l + 1`, every map from `n` to `m` factors `X` is planar. -/
theorem planarHom_of_braiding (hc : fibreCoeff F X b (β_ X X).hom = (r : R) • braiding q)
    (h2 : (q : R) ^ 2 - 1 ∈ nonZeroDivisors R) (coev : 𝟙_ C ⟶ X ⊗ X) (ev : X ⊗ X ⟶ 𝟙_ C)
    (h : coev ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev = (λ_ X).hom ≫ (ρ_ X).inv) {n m l : ℕ} (hl : n + m = 2 * l)
    (hq : ∀ j : ℕ, 2 ≤ j → 2 * j ≤ l + 1 → (q : R) ^ (2 * j) - 1 ∈ nonZeroDivisors R)
    (hF : ∀ f g : strands X n ⟶ strands X m, F.map f = F.map g → f = g) (f : strands X n ⟶ strands X m) :
    PlanarHom R coev ev f := by
  obtain ⟨g, hg, h1⟩ := exists_planarHom F b hc h2 coev ev h (planar_strandMap F X b hc h2 hl hq f)
  have h3 : F.map g = F.map f := by
    have := congrArg (fun t => (strandsIso F X n).hom ≫ t ≫ (strandsIso F X m).inv) (ModuleCat.hom_ext h1)
    simpa [strandMap] using this
  exact hF g f h3 ▸ hg

end Category

end MathlibExt.QuantumSL2
