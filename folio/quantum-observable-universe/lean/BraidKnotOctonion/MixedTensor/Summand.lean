import BraidKnotOctonion.QuantumGLHWBranching
import BraidKnotOctonion.QuantumGLCommutantEnd

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Representations in coordinates, and direct summands

A representation in coordinates (`URep R d A`) is the free module `A → R` with operators `up i j`, `dn i j` for the
Chevalley pairs `j = i + 1` of `U_q(gl_d)` and a diagonal weight `wt h : A → R` for each diagonal element `h` of the
torus. Tensor products (`tens`) use the coproduct `Δ(X) = X ⊗ κ + 1 ⊗ X`, `κ = kap q qi i j`.

* `word q qi n`: the tensor power `V^{⊗n}`, `V = R^d`.
* `Summand S T`: maps `S → T → S` with composite `1` that commute with all operators and weights.
* `Summand.tens`, `Summand.trans`: summands are closed under tensor products and composition.
* `wordSnoc`, `wordAppend`: `V^{⊗(n+1)} ≅ V^{⊗n} ⊗ V` and `V^{⊗a} ⊗ V^{⊗b} ≅ V^{⊗(a+b)}`.

The base ring is any commutative ring.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MixedTensor

open Finset QOU.IwahoriHecke.TensorEmbedGL QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.QuantumGL

variable {R : Type*} [CommRing R] {d : ℕ}
variable {A A' A'' B B' C : Type*}

/-! ## Operators on one of two factors -/

/-- `f ⊗ 1` in coordinates. -/
def ext1 (B : Type*) (f : (A → R) →ₗ[R] (A' → R)) : (A × B → R) →ₗ[R] (A' × B → R) where
  toFun v x := f (fun a => v (a, x.2)) x.1
  map_add' v w := funext fun x => congrFun (map_add f (fun a => v (a, x.2)) fun a => w (a, x.2)) x.1
  map_smul' c v := funext fun x => congrFun (map_smul f c fun a => v (a, x.2)) x.1

/-- `1 ⊗ f` in coordinates. -/
def ext2 (A : Type*) (f : (B → R) →ₗ[R] (B' → R)) : (A × B → R) →ₗ[R] (A × B' → R) where
  toFun v x := f (fun b => v (x.1, b)) x.2
  map_add' v w := funext fun x => congrFun (map_add f (fun b => v (x.1, b)) fun b => w (x.1, b)) x.2
  map_smul' c v := funext fun x => congrFun (map_smul f c fun b => v (x.1, b)) x.2

theorem ext1_apply (f : (A → R) →ₗ[R] (A' → R)) (v : A × B → R) (a : A') (b : B) :
    ext1 B f v (a, b) = f (fun a => v (a, b)) a := rfl

theorem ext2_apply (f : (B → R) →ₗ[R] (B' → R)) (v : A × B → R) (a : A) (b : B') :
    ext2 A f v (a, b) = f (fun b => v (a, b)) b := rfl

/-- `f u` in terms of the values of `f` on the standard basis. -/
theorem apply_eq_sum_basis [Fintype A] (f : (A → R) →ₗ[R] (A' → R)) (u : A → R) (a' : A') :
    f u a' = ∑ a, u a * f (Pi.basisFun R A a) a' := by
  conv_lhs => rw [← (Pi.basisFun R A).sum_repr u]
  rw [map_sum, Finset.sum_apply]
  exact sum_congr rfl fun a _ => by rw [map_smul, Pi.smul_apply, smul_eq_mul, Pi.basisFun_repr]

/-- Operators on different factors commute. -/
theorem ext1_ext2 [Finite A] (f : (A → R) →ₗ[R] (A' → R)) (g : (B → R) →ₗ[R] (B' → R)) (v : A × B → R) :
    ext1 B' f (ext2 A g v) = ext2 A' g (ext1 B f v) := by
  have := Fintype.ofFinite A
  funext ⟨a', b'⟩
  have h := fun u : A → R => apply_eq_sum_basis f u a'
  rw [ext1_apply, ext2_apply, h]
  have h2 : (fun b => ext1 B f v (a', b)) = ∑ a, f (Pi.basisFun R A a) a' • fun b => v (a, b) := by
    funext b
    rw [ext1_apply, h, Finset.sum_apply]
    exact sum_congr rfl fun a _ => mul_comm _ _
  rw [h2, map_sum, Finset.sum_apply]
  refine sum_congr rfl fun a _ => ?_
  rw [map_smul, Pi.smul_apply, smul_eq_mul, mul_comm, ext2_apply]

/-! ## Representations in coordinates -/

/-- Operators for the Chevalley pairs and weights for the torus, on the free module with basis `A`. -/
structure URep (R : Type*) [CommRing R] (d : ℕ) (A : Type*) where
  /-- The raising operators. -/
  up : Fin d → Fin d → (A → R) →ₗ[R] (A → R)
  /-- The lowering operators. -/
  dn : Fin d → Fin d → (A → R) →ₗ[R] (A → R)
  /-- The weights. -/
  wt : (Fin d → R) → A → R

/-- `Δ(X) = X ⊗ κ + 1 ⊗ X`. -/
def cop (k : B → R) (X : (A → R) →ₗ[R] (A → R)) (Y : (B → R) →ₗ[R] (B → R)) :
    (A × B → R) →ₗ[R] (A × B → R) where
  toFun v x := k x.2 * ext1 B X v x + ext2 A Y v x
  map_add' v w := funext fun x => by simp only [map_add, Pi.add_apply]; ring
  map_smul' c v := funext fun x => by
    simp only [map_smul, Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem cop_apply (k : B → R) (X : (A → R) →ₗ[R] (A → R)) (Y : (B → R) →ₗ[R] (B → R)) (v : A × B → R) (a : A) (b : B) :
    cop k X Y v (a, b) = k b * X (fun a => v (a, b)) a + Y (fun b => v (a, b)) b := rfl

/-- The tensor product. -/
def tens (q qi : R) (S : URep R d A) (T : URep R d B) : URep R d (A × B) where
  up i j := cop (T.wt (kap q qi i j)) (S.up i j) (T.up i j)
  dn i j := cop (T.wt (kap q qi i j)) (S.dn i j) (T.dn i j)
  wt h x := S.wt h x.1 * T.wt h x.2

/-- A map that commutes with the operators and the weights. -/
structure IsHom (S : URep R d A) (T : URep R d B) (f : (A → R) →ₗ[R] (B → R)) : Prop where
  up : ∀ i j : Fin d, (j : ℕ) = i + 1 → ∀ v, f (S.up i j v) = T.up i j (f v)
  dn : ∀ i j : Fin d, (j : ℕ) = i + 1 → ∀ v, f (S.dn i j v) = T.dn i j (f v)
  wt : ∀ h v, f (fun a => S.wt h a * v a) = fun b => T.wt h b * f v b

theorem IsHom.comp {S : URep R d A} {T : URep R d B} {W : URep R d C} {g : (B → R) →ₗ[R] (C → R)}
    {f : (A → R) →ₗ[R] (B → R)} (hg : IsHom T W g) (hf : IsHom S T f) : IsHom S W (g ∘ₗ f) where
  up i j hij v := by rw [LinearMap.comp_apply, hf.up i j hij, hg.up i j hij, LinearMap.comp_apply]
  dn i j hij v := by rw [LinearMap.comp_apply, hf.dn i j hij, hg.dn i j hij, LinearMap.comp_apply]
  wt h v := by rw [LinearMap.comp_apply, hf.wt, hg.wt, LinearMap.comp_apply]

theorem cop_ext1 [Finite A] (k : B → R) {X : (A → R) →ₗ[R] (A → R)} {X' : (A' → R) →ₗ[R] (A' → R)}
    (Y : (B → R) →ₗ[R] (B → R)) {f : (A → R) →ₗ[R] (A' → R)} (hf : ∀ v, f (X v) = X' (f v)) (v : A × B → R) :
    ext1 B f (cop k X Y v) = cop k X' Y (ext1 B f v) := by
  funext ⟨a, b⟩
  have h1 := congrFun (ext1_ext2 (B := B) (B' := B) f Y v) (a, b)
  rw [ext1_apply, ext2_apply] at h1
  rw [cop_apply, ext1_apply]
  have h2 : (fun a => cop k X Y v (a, b)) =
      k b • X (fun a => v (a, b)) + fun a => ext2 A Y v (a, b) := rfl
  rw [h2, map_add, map_smul, hf, Pi.add_apply, h1]
  rfl

theorem cop_ext2 [Finite A] (k : B → R) (k' : B' → R) (X : (A → R) →ₗ[R] (A → R)) {Y : (B → R) →ₗ[R] (B → R)}
    {Y' : (B' → R) →ₗ[R] (B' → R)} {g : (B → R) →ₗ[R] (B' → R)} (hg : ∀ v, g (Y v) = Y' (g v))
    (hk : ∀ v, g (fun b => k b * v b) = fun b => k' b * g v b) (v : A × B → R) :
    ext2 A g (cop k X Y v) = cop k' X Y' (ext2 A g v) := by
  funext ⟨a, b⟩
  have h1 := congrFun (ext1_ext2 (B := B) (B' := B') X g v) (a, b)
  rw [ext1_apply, ext2_apply] at h1
  rw [cop_apply, ext2_apply]
  have h2 : (fun b => cop k X Y v (a, b)) =
      (fun b => k b * ext1 B X v (a, b)) + Y (fun b => v (a, b)) := rfl
  rw [h2, map_add, hk fun b => ext1 B X v (a, b), hg, Pi.add_apply, ← h1]
  rfl

theorem IsHom.ext1 [Finite A] (q qi : R) {S : URep R d A} {S' : URep R d A'} {f : (A → R) →ₗ[R] (A' → R)}
    (hf : IsHom S S' f) (T : URep R d B) : IsHom (MixedTensor.tens q qi S T) (MixedTensor.tens q qi S' T) (ext1 B f) where
  up i j hij v := cop_ext1 _ _ (hf.up i j hij) v
  dn i j hij v := cop_ext1 _ _ (hf.dn i j hij) v
  wt h v := funext fun ⟨a, b⟩ => by
    have h1 := congrFun (hf.wt h fun a => T.wt h b * v (a, b)) a
    have h2 : f (fun a => T.wt h b * v (a, b)) = T.wt h b • f (fun a => v (a, b)) := map_smul f _ _
    rw [h2] at h1
    rw [ext1_apply, ext1_apply]
    refine Eq.trans (congrFun (congrArg f (funext fun a => ?_)) a) (h1.trans ?_)
    · exact mul_assoc _ _ _
    · exact (mul_assoc _ _ _).symm

theorem IsHom.ext2 [Finite A] (q qi : R) (S : URep R d A) {T : URep R d B} {T' : URep R d B'}
    {g : (B → R) →ₗ[R] (B' → R)} (hg : IsHom T T' g) :
    IsHom (MixedTensor.tens q qi S T) (MixedTensor.tens q qi S T') (ext2 A g) where
  up i j hij v := cop_ext2 _ _ _ (hg.up i j hij) (hg.wt _) v
  dn i j hij v := cop_ext2 _ _ _ (hg.dn i j hij) (hg.wt _) v
  wt h v := funext fun ⟨a, b⟩ => by
    have h1 := congrFun (hg.wt h fun b => S.wt h a * v (a, b)) b
    have h2 : g (fun b => S.wt h a * v (a, b)) = S.wt h a • g (fun b => v (a, b)) := map_smul g _ _
    rw [h2] at h1
    rw [ext2_apply, ext2_apply]
    refine Eq.trans (congrFun (congrArg g (funext fun b => ?_)) b) (h1.trans ?_)
    · change S.wt h a * T.wt h b * _ = _; ring
    · change _ * (S.wt h a * _) = S.wt h a * T'.wt h b * _; ring

/-! ## Summands -/

/-- `S` is a direct summand of `T`. -/
structure Summand (S : URep R d A) (T : URep R d B) where
  /-- The inclusion. -/
  inc : (A → R) →ₗ[R] (B → R)
  /-- The projection. -/
  prj : (B → R) →ₗ[R] (A → R)
  prj_inc : ∀ v, prj (inc v) = v
  inc_hom : IsHom S T inc
  prj_hom : IsHom T S prj

/-- Summands compose. -/
def Summand.trans {S : URep R d A} {T : URep R d B} {W : URep R d C} (f : Summand S T) (g : Summand T W) :
    Summand S W where
  inc := g.inc ∘ₗ f.inc
  prj := f.prj ∘ₗ g.prj
  prj_inc v := by simp only [LinearMap.comp_apply, g.prj_inc, f.prj_inc]
  inc_hom := g.inc_hom.comp f.inc_hom
  prj_hom := f.prj_hom.comp g.prj_hom

/-- Tensor products of summands. -/
def Summand.tens [Finite A] [Finite A'] (q qi : R) {S : URep R d A} {S' : URep R d A'} {T : URep R d B}
    {T' : URep R d B'} (f : Summand S S') (g : Summand T T') :
    Summand (MixedTensor.tens q qi S T) (MixedTensor.tens q qi S' T') where
  inc := ext2 A' g.inc ∘ₗ ext1 B f.inc
  prj := ext1 B f.prj ∘ₗ ext2 A' g.prj
  prj_inc v := by
    simp only [LinearMap.comp_apply]
    have h1 : ∀ w : A' × B → R, ext2 A' g.prj (ext2 A' g.inc w) = w := fun w =>
      funext fun ⟨a, b⟩ => congrFun (g.prj_inc fun b => w (a, b)) b
    rw [h1]
    exact funext fun ⟨a, b⟩ => congrFun (f.prj_inc fun a => v (a, b)) a
  inc_hom := (IsHom.ext2 q qi S' g.inc_hom).comp (IsHom.ext1 q qi f.inc_hom T)
  prj_hom := (IsHom.ext1 q qi f.prj_hom T).comp (IsHom.ext2 q qi S' g.prj_hom)

/-- An isomorphism given by a bijection of the bases. -/
def Summand.ofEquiv {S : URep R d A} {T : URep R d B} (e : A ≃ B)
    (hup : ∀ i j : Fin d, (j : ℕ) = i + 1 → ∀ v a, S.up i j (fun a => v (e a)) a = T.up i j v (e a))
    (hdn : ∀ i j : Fin d, (j : ℕ) = i + 1 → ∀ v a, S.dn i j (fun a => v (e a)) a = T.dn i j v (e a))
    (hwt : ∀ h a, S.wt h a = T.wt h (e a)) : Summand S T where
  inc := LinearMap.funLeft R R e.symm
  prj := LinearMap.funLeft R R e
  prj_inc v := funext fun a => congrArg v (e.symm_apply_apply a)
  inc_hom :=
    { up := fun i j hij v => funext fun b => by
        have := hup i j hij (fun b => v (e.symm b)) (e.symm b)
        simp only [e.symm_apply_apply, e.apply_symm_apply] at this
        exact this
      dn := fun i j hij v => funext fun b => by
        have := hdn i j hij (fun b => v (e.symm b)) (e.symm b)
        simp only [e.symm_apply_apply, e.apply_symm_apply] at this
        exact this
      wt := fun h v => funext fun b => by
        change S.wt h (e.symm b) * _ = _
        rw [hwt, e.apply_symm_apply]; rfl }
  prj_hom :=
    { up := fun i j hij v => funext fun a => (hup i j hij v a).symm
      dn := fun i j hij v => funext fun a => (hdn i j hij v a).symm
      wt := fun h v => funext fun a => by
        change T.wt h (e a) * _ = _
        rw [← hwt]; rfl }

/-- The inverse direction of `Summand.ofEquiv`. -/
def Summand.ofEquivSymm {S : URep R d A} {T : URep R d B} (e : A ≃ B)
    (hup : ∀ i j : Fin d, (j : ℕ) = i + 1 → ∀ v a, S.up i j (fun a => v (e a)) a = T.up i j v (e a))
    (hdn : ∀ i j : Fin d, (j : ℕ) = i + 1 → ∀ v a, S.dn i j (fun a => v (e a)) a = T.dn i j v (e a))
    (hwt : ∀ h a, S.wt h a = T.wt h (e a)) : Summand T S where
  inc := (Summand.ofEquiv e hup hdn hwt).prj
  prj := (Summand.ofEquiv e hup hdn hwt).inc
  prj_inc v := funext fun a => congrArg v (e.apply_symm_apply a)
  inc_hom := (Summand.ofEquiv e hup hdn hwt).prj_hom
  prj_hom := (Summand.ofEquiv e hup hdn hwt).inc_hom

/-- The tensor product is associative. -/
def Summand.assoc [Finite A] [Finite B] (q qi : R) (S : URep R d A) (T : URep R d B) (W : URep R d C) :
    Summand (MixedTensor.tens q qi S (MixedTensor.tens q qi T W)) (MixedTensor.tens q qi (MixedTensor.tens q qi S T) W) :=
  Summand.ofEquiv (Equiv.prodAssoc A B C).symm
    (fun i j _ v => fun ⟨a, b, c⟩ => by
      change (T.wt _ b * W.wt _ c) * _ + (W.wt _ c * _ + _) = W.wt _ c * (T.wt _ b * _ + _) + _
      rw [mul_add, ← add_assoc, ← mul_assoc, mul_comm (T.wt _ b)]; rfl)
    (fun i j _ v => fun ⟨a, b, c⟩ => by
      change (T.wt _ b * W.wt _ c) * _ + (W.wt _ c * _ + _) = W.wt _ c * (T.wt _ b * _ + _) + _
      rw [mul_add, ← add_assoc, ← mul_assoc, mul_comm (T.wt _ b)]; rfl)
    (fun h ⟨a, b, c⟩ => (mul_assoc _ _ _).symm)

/-! ## Tensor powers -/

/-- The operator `v ↦ v_i e_j` on `V`. -/
def unitEnd (R : Type*) [CommRing R] {d : ℕ} (i j : Fin d) : Module.End R (Fin d → R) where
  toFun v x := if x = j then v i else 0
  map_add' v w := funext fun x => by by_cases h : x = j <;> simp [h]
  map_smul' c v := funext fun x => by by_cases h : x = j <;> simp [h]

theorem unitEnd_apply (i j : Fin d) (v : Fin d → R) (x : Fin d) : unitEnd R i j v x = if x = j then v i else 0 := rfl

theorem raiseOp_eq (q qi : R) {n : ℕ} (i j : Fin d) :
    raiseOp (n := n) q qi i j = siteOp (unitEnd R i j).toMatrix' (kap q qi i j) := by
  rw [raiseOp]; congr 1; ext x y
  simp [LinearMap.toMatrix'_apply, unitEnd_apply, single_apply', ite_and, eq_comm, Pi.single_apply]

theorem lowerOp_eq (q qi : R) {n : ℕ} (i j : Fin d) :
    lowerOp (n := n) q qi i j = siteOp (unitEnd R j i).toMatrix' (kap q qi i j) := by
  rw [lowerOp]; congr 1; ext x y
  simp [LinearMap.toMatrix'_apply, unitEnd_apply, single_apply', ite_and, eq_comm, Pi.single_apply]

/-- `Δ⁽ⁿ⁾(f)` on words, one letter at a time. -/
theorem siteOp_snoc {n : ℕ} (f : Module.End R (Fin d → R)) (w : Fin d → R) (v : Tensor R d (n + 1))
    (a : Fin n → Fin d) (x : Fin d) :
    endOf R d (n + 1) (siteOp f.toMatrix' w) v (Fin.snoc a x) =
      w x * endOf R d n (siteOp f.toMatrix' w) (fun b => v (Fin.snoc b x)) a + f (fun y => v (Fin.snoc a y)) x := by
  rw [← LinearMap.toMatrix'_mulVec f]
  change _ = _ + ∑ y, f.toMatrix' x y * v (Fin.snoc a y)
  rw [endOf_apply, endOf_apply, sum_snoc]
  simp only [siteOp_succ_apply, Fin.init_snoc, Fin.snoc_last, add_mul, sum_add_distrib]
  congr 1
  · rw [mul_sum]
    refine sum_congr rfl fun b _ => ?_
    rw [Finset.sum_eq_single x (fun y _ hy => by rw [if_neg (Ne.symm hy)]; ring) (fun h => absurd (mem_univ x) h),
      if_pos rfl]
    ring
  · rw [Finset.sum_eq_single a (fun b _ hb => Finset.sum_eq_zero fun y _ => by rw [if_neg (Ne.symm hb)]; ring)
      (fun h => absurd (mem_univ a) h)]
    exact sum_congr rfl fun y _ => by rw [if_pos rfl]

/-- `V^{⊗n}`. -/
noncomputable def word (q qi : R) (n : ℕ) : URep R d (Fin n → Fin d) where
  up i j := raiseEnd q qi n i j
  dn i j := lowerEnd q qi n i j
  wt h a := ∏ k, h (a k)

/-- `V`. -/
def letter : URep R d (Fin d) where
  up i j := unitEnd R i j
  dn i j := unitEnd R j i
  wt h := h

theorem raiseEnd_snoc' (q qi : R) {n : ℕ} (i j : Fin d) (v : Tensor R d (n + 1)) (a : Fin n → Fin d) (x : Fin d) :
    raiseEnd q qi (n + 1) i j v (Fin.snoc a x) =
      kap q qi i j x * raiseEnd q qi n i j (fun b => v (Fin.snoc b x)) a +
        if x = j then v (Fin.snoc a i) else 0 := by
  rw [raiseEnd, raiseOp_eq, siteOp_snoc, ← raiseOp_eq]; rfl

theorem lowerEnd_snoc' (q qi : R) {n : ℕ} (i j : Fin d) (v : Tensor R d (n + 1)) (a : Fin n → Fin d) (x : Fin d) :
    lowerEnd q qi (n + 1) i j v (Fin.snoc a x) =
      kap q qi i j x * lowerEnd q qi n i j (fun b => v (Fin.snoc b x)) a +
        if x = i then v (Fin.snoc a j) else 0 := by
  rw [lowerEnd, lowerOp_eq, siteOp_snoc, ← lowerOp_eq]; rfl

/-- Words of `n + 1` letters. -/
def snocE (d n : ℕ) : (Fin n → Fin d) × Fin d ≃ (Fin (n + 1) → Fin d) :=
  (Equiv.prodComm _ _).trans (Fin.snocEquiv fun _ => Fin d)

theorem snocE_apply {n : ℕ} (a : Fin n → Fin d) (x : Fin d) : snocE d n (a, x) = Fin.snoc a x := rfl

theorem word_wt_snoc (q qi : R) {n : ℕ} (h : Fin d → R) (a : Fin n → Fin d) (x : Fin d) :
    (word q qi (n + 1)).wt h (Fin.snoc a x) = (word q qi n).wt h a * h x := by
  change ∏ k, h ((Fin.snoc a x : Fin (n + 1) → Fin d) k) = (∏ k, h (a k)) * h x
  rw [Fin.prod_univ_castSucc]
  simp only [Fin.snoc_castSucc, Fin.snoc_last]

/-- `V^{⊗n} ⊗ V ≅ V^{⊗(n+1)}`. -/
noncomputable def wordSnoc (q qi : R) (n : ℕ) :
    Summand (tens q qi (word (d := d) q qi n) letter) (word q qi (n + 1)) :=
  Summand.ofEquiv (snocE d n) (fun i j _ v ⟨a, x⟩ => (raiseEnd_snoc' q qi i j v a x).symm)
    (fun i j _ v ⟨a, x⟩ => (lowerEnd_snoc' q qi i j v a x).symm) fun h ⟨a, x⟩ => (word_wt_snoc q qi h a x).symm

/-- `V^{⊗(n+1)} ≅ V^{⊗n} ⊗ V`. -/
noncomputable def wordSnoc' (q qi : R) (n : ℕ) :
    Summand (word q qi (n + 1)) (tens q qi (word (d := d) q qi n) letter) :=
  Summand.ofEquivSymm (snocE d n) (fun i j _ v ⟨a, x⟩ => (raiseEnd_snoc' q qi i j v a x).symm)
    (fun i j _ v ⟨a, x⟩ => (lowerEnd_snoc' q qi i j v a x).symm) fun h ⟨a, x⟩ => (word_wt_snoc q qi h a x).symm

/-- The identity. -/
def Summand.refl (S : URep R d A) : Summand S S where
  inc := LinearMap.id
  prj := LinearMap.id
  prj_inc _ := rfl
  inc_hom := ⟨fun _ _ _ _ => rfl, fun _ _ _ _ => rfl, fun _ _ => rfl⟩
  prj_hom := ⟨fun _ _ _ _ => rfl, fun _ _ _ _ => rfl, fun _ _ => rfl⟩

theorem endOf_raiseOp_zero (q qi : R) (i j : Fin d) : endOf R d 0 (raiseOp q qi i j) = 0 := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [endOf_apply]
  simp [raiseOp, siteOp]

theorem endOf_lowerOp_zero (q qi : R) (i j : Fin d) : endOf R d 0 (lowerOp q qi i j) = 0 := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [endOf_apply]
  simp [lowerOp, siteOp]

/-- `V^{⊗a} ⊗ V^{⊗b}` is a summand of `V^{⊗(a+b)}` (they are isomorphic). -/
noncomputable def wordAppend (q qi : R) (a : ℕ) :
    ∀ b, Summand (tens q qi (word (d := d) q qi a) (word q qi b)) (word q qi (a + b))
  | 0 => Summand.ofEquiv (Equiv.prodUnique (Fin a → Fin d) (Fin 0 → Fin d))
      (fun i j _ v ⟨x, y⟩ => by
        change (∏ k : Fin 0, kap q qi i j (y k)) * raiseEnd q qi a i j v x +
          endOf R d 0 (raiseOp q qi i j) (fun _ => v x) y = raiseEnd q qi a i j v x
        rw [endOf_raiseOp_zero, Fin.prod_univ_zero, one_mul]
        exact add_zero _)
      (fun i j _ v ⟨x, y⟩ => by
        change (∏ k : Fin 0, kap q qi i j (y k)) * lowerEnd q qi a i j v x +
          endOf R d 0 (lowerOp q qi i j) (fun _ => v x) y = lowerEnd q qi a i j v x
        rw [endOf_lowerOp_zero, Fin.prod_univ_zero, one_mul]
        exact add_zero _)
      (fun h ⟨x, y⟩ => by 
        change (∏ k, h (x k)) * ∏ k : Fin 0, h (y k) = ∏ k, h (x k)
        rw [Fin.prod_univ_zero, mul_one])
  | b + 1 => (((Summand.refl _).tens q qi (wordSnoc' q qi b)).trans (Summand.assoc q qi _ _ _)).trans
      (((wordAppend q qi a b).tens q qi (Summand.refl _)).trans (wordSnoc q qi (a + b)))

end QOU.SchurWeyl.MixedTensor
