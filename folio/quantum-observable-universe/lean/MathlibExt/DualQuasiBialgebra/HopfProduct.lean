import MathlibExt.DualQuasiBialgebra.Balanced
import Mathlib.RingTheory.Bialgebra.TensorProduct

/-!
# The product of two bialgebras with crossing and time

`H` and `K` are bialgebras over a commutative ring `R`, each with a dual quasitriangular form, and `H ⊗ K` is their
tensor product. The two factors cross each other by the plain exchange.

* `Quasitriangular.prod`: the form `r(h ⊗ k, h' ⊗ k') = r(h, h') r(k, k')` is dual quasitriangular on `H ⊗ K`.
* `Balancing.prod`: if both factors have a balancing, `θ(h ⊗ k) = θ(h) θ(k)` is one for the product.
* `Comod.box` (file `ComoduleProduct`): a comodule `X` of `H` and a comodule `Y` of `K` give the comodule `X ⊠ Y` of `H ⊗ K`, with the module
  `X ⊗ Y`.
* `braidEquiv_box`, `Comod.twistHom_box`: the crossing and the twist of `X ⊠ Y` are the tensor products of those of the factors,
  up to the interchange of the two middle factors.

No hypothesis on `R`, `H`, `K` or the comodules is needed, so no semisimplicity and no field.

Reference: S. Majid, *Foundations of quantum group theory*, Cambridge University Press 1995 [majid1995].
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory
open Coalgebra (comul counit)

namespace DualQuasiBialgebra

/-! ### The interchange of the middle factors -/

section Interchange

variable (R C D C' D' : Type*) [CommRing R] [AddCommGroup C] [Module R C] [Coalgebra R C]
  [AddCommGroup D] [Module R D] [Coalgebra R D] [AddCommGroup C'] [Module R C'] [Coalgebra R C']
  [AddCommGroup D'] [Module R D'] [Coalgebra R D']

/-- `(a ⊗ b) ⊗ (c ⊗ d) ↦ (a ⊗ c) ⊗ (b ⊗ d)`, as a coalgebra map. -/
noncomputable def interchange : (C ⊗[R] D) ⊗[R] (C' ⊗[R] D') →ₗc[R] (C ⊗[R] C') ⊗[R] (D ⊗[R] D') :=
  { (TensorProduct.tensorTensorTensorComm R C D C' D').toLinearMap with
    counit_comp := by
      ext a b c d
      change counit (R := R) ((a ⊗ₜ[R] c) ⊗ₜ[R] (b ⊗ₜ[R] d)) = counit (R := R) ((a ⊗ₜ[R] b) ⊗ₜ[R] (c ⊗ₜ[R] d))
      simp only [TensorProduct.counit_tmul, smul_eq_mul]
      ring
    map_comp_comul := by
      ext a b c d
      change TensorProduct.map (TensorProduct.tensorTensorTensorComm R C D C' D').toLinearMap
          (TensorProduct.tensorTensorTensorComm R C D C' D').toLinearMap (comul ((a ⊗ₜ[R] b) ⊗ₜ[R] (c ⊗ₜ[R] d))) =
        comul ((a ⊗ₜ[R] c) ⊗ₜ[R] (b ⊗ₜ[R] d))
      simp only [TensorProduct.comul_tmul]
      generalize comul (R := R) a = a
      generalize comul (R := R) b = b
      generalize comul (R := R) c = c
      generalize comul (R := R) d = d
      induction a with
      | add x y hx hy => simp only [map_add, TensorProduct.add_tmul, hx, hy]
      | tmul a a' =>
        induction b with
        | add x y hx hy => simp only [map_add, TensorProduct.add_tmul, TensorProduct.tmul_add, hx, hy]
        | tmul b b' =>
          induction c with
          | add x y hx hy => simp only [map_add, TensorProduct.add_tmul, TensorProduct.tmul_add, hx, hy]
          | tmul c c' =>
            induction d with
            | add x y hx hy => simp only [map_add, TensorProduct.tmul_add, hx, hy]
            | tmul d d' => rfl }

variable {R C D C' D'}

@[simp] theorem interchange_tmul (a : C) (b : D) (c : C') (d : D') :
    interchange R C D C' D' ((a ⊗ₜ b) ⊗ₜ (c ⊗ₜ d)) = (a ⊗ₜ c) ⊗ₜ (b ⊗ₜ d) := rfl

theorem interchange_interchange (t : (C ⊗[R] D) ⊗[R] (C' ⊗[R] D')) :
    interchange R C C' D D' (interchange R C D C' D' t) = t :=
  (TensorProduct.tensorTensorTensorComm R C D C' D').symm_apply_apply t

end Interchange

/-! ### Functionals on a product -/

section Box

variable {R C D : Type*} [CommRing R] [AddCommGroup C] [Module R C] [Coalgebra R C]
  [AddCommGroup D] [Module R D] [Coalgebra R D]

/-- The functional `c ⊗ d ↦ u(c) v(d)`. -/
noncomputable def boxF (u : Functional R C) (v : Functional R D) : Functional R (C ⊗[R] D) :=
  pull (dropR R C D) u * pull (dropL R C D) v

@[simp] theorem boxF_tmul (u : Functional R C) (v : Functional R D) (c : C) (d : D) :
    boxF u v (c ⊗ₜ d) = u c * v d := by
  have h : (1 : Functional R C) (actL u c) = u c := by rw [← mul_eq_actL, _root_.mul_one]
  rw [boxF, mul_eq_actL, actL_dropR, TensorProduct.map_tmul, LinearMap.id_apply, dropL_apply_tmul, h]

theorem drop_commute (u : Functional R C) (v : Functional R D) :
    Commute (pull (dropR R C D) u) (pull (dropL R C D) v) := by
  refine Convolution.ext (LinearMap.congr_fun (TensorProduct.ext' fun c d => ?_))
  change boxF u v (c ⊗ₜ d) = (pull (dropL R C D) v * pull (dropR R C D) u) (c ⊗ₜ d)
  have h : (1 : Functional R D) (actL v d) = v d := by rw [← mul_eq_actL, _root_.mul_one]
  rw [boxF_tmul, mul_eq_actL, actL_dropL, TensorProduct.map_tmul, LinearMap.id_apply, dropR_apply_tmul, h]

/-- The product of two invertible functionals. -/
noncomputable def boxU (u : (Functional R C)ˣ) (v : (Functional R D)ˣ) : (Functional R (C ⊗[R] D))ˣ :=
  pullUnits (dropR R C D) u * pullUnits (dropL R C D) v

@[simp] theorem boxU_val (u : (Functional R C)ˣ) (v : (Functional R D)ˣ) : (boxU u v).1 = boxF u.1 v.1 := rfl

theorem actL_boxF (u : Functional R C) (v : Functional R D) : actL (boxF u v) = TensorProduct.map (actL u) (actL v) :=
  actL_tmul u v _ (boxF_tmul u v)

theorem actR_boxF (u : Functional R C) (v : Functional R D) : actR (boxF u v) = TensorProduct.map (actR u) (actR v) :=
  actR_tmul u v _ (boxF_tmul u v)

end Box

/-! ### The form on the product -/

section Form

variable {R C D : Type*} [CommRing R] [AddCommGroup C] [Module R C] [Coalgebra R C]
  [AddCommGroup D] [Module R D] [Coalgebra R D]

theorem tmap_dropR_dropR : tmap (dropR R C D) (dropR R C D) = (dropR R (C ⊗[R] C) (D ⊗[R] D)).comp (interchange R C D C D) := by
  refine CoalgHom.linearMapOfClass_injective ?_
  ext a b c d
  change (counit (R := R) b • a) ⊗ₜ[R] (counit (R := R) d • c) = counit (R := R) (b ⊗ₜ[R] d) • (a ⊗ₜ[R] c)
  rw [TensorProduct.smul_tmul_smul, TensorProduct.counit_tmul, smul_eq_mul, mul_comm]

theorem tmap_dropL_dropL : tmap (dropL R C D) (dropL R C D) = (dropL R (C ⊗[R] C) (D ⊗[R] D)).comp (interchange R C D C D) := by
  refine CoalgHom.linearMapOfClass_injective ?_
  ext a b c d
  change (counit (R := R) a • b) ⊗ₜ[R] (counit (R := R) c • d) = counit (R := R) (a ⊗ₜ[R] c) • (b ⊗ₜ[R] d)
  rw [TensorProduct.smul_tmul_smul, TensorProduct.counit_tmul, smul_eq_mul, mul_comm]

/-- `(a ⊗ a') ⊗ (b ⊗ b') ⊗ (c ⊗ c') ↦ (a ⊗ b ⊗ c) ⊗ (a' ⊗ b' ⊗ c')`. -/
noncomputable def interchange₃ (R C D : Type*) [CommRing R] [AddCommGroup C] [Module R C] [Coalgebra R C]
    [AddCommGroup D] [Module R D] [Coalgebra R D] :
    (C ⊗[R] D) ⊗[R] ((C ⊗[R] D) ⊗[R] (C ⊗[R] D)) →ₗc[R] (C ⊗[R] (C ⊗[R] C)) ⊗[R] (D ⊗[R] (D ⊗[R] D)) :=
  (interchange R C D (C ⊗[R] C) (D ⊗[R] D)).comp (tmap (CoalgHom.id R _) (interchange R C D C D))

theorem cube_dropR : cube (dropR R C D) = (dropR R (C ⊗[R] (C ⊗[R] C)) (D ⊗[R] (D ⊗[R] D))).comp (interchange₃ R C D) := by
  refine CoalgHom.linearMapOfClass_injective ?_
  ext a a' b b' c c'
  change (counit (R := R) a' • a) ⊗ₜ[R] ((counit (R := R) b' • b) ⊗ₜ[R] (counit (R := R) c' • c)) =
    counit (R := R) (a' ⊗ₜ[R] (b' ⊗ₜ[R] c')) • (a ⊗ₜ[R] (b ⊗ₜ[R] c))
  rw [TensorProduct.smul_tmul_smul, TensorProduct.smul_tmul_smul, TensorProduct.counit_tmul, TensorProduct.counit_tmul,
    smul_eq_mul, smul_eq_mul]
  congr 1; ring

theorem cube_dropL : cube (dropL R C D) = (dropL R (C ⊗[R] (C ⊗[R] C)) (D ⊗[R] (D ⊗[R] D))).comp (interchange₃ R C D) := by
  refine CoalgHom.linearMapOfClass_injective ?_
  ext a a' b b' c c'
  change (counit (R := R) a • a') ⊗ₜ[R] ((counit (R := R) b • b') ⊗ₜ[R] (counit (R := R) c • c')) =
    counit (R := R) (a ⊗ₜ[R] (b ⊗ₜ[R] c)) • (a' ⊗ₜ[R] (b' ⊗ₜ[R] c'))
  rw [TensorProduct.smul_tmul_smul, TensorProduct.smul_tmul_smul, TensorProduct.counit_tmul, TensorProduct.counit_tmul,
    smul_eq_mul, smul_eq_mul]
  congr 1; ring

theorem two_commute (u : Functional R (C ⊗[R] C)) (v : Functional R (D ⊗[R] D)) :
    Commute (pull (tmap (dropR R C D) (dropR R C D)) u) (pull (tmap (dropL R C D) (dropL R C D)) v) := by
  rw [tmap_dropR_dropR, tmap_dropL_dropL]
  exact (drop_commute u v).map (pull (interchange R C D C D))

theorem three_commute (u : (Functional R (C ⊗[R] (C ⊗[R] C)))ˣ) (v : (Functional R (D ⊗[R] (D ⊗[R] D)))ˣ) :
    Commute (pullUnits (cube (dropR R C D)) u) (pullUnits (cube (dropL R C D)) v) := by
  rw [cube_dropR, cube_dropL]
  exact (show Commute _ _ from pullUnits_drop_commute u v).map (pullUnits (interchange₃ R C D))

/-- The form of the product: `r(h ⊗ k, h' ⊗ k') = r(h, h') s(k, k')`. -/
noncomputable def prodForm (r : (Functional R (C ⊗[R] C))ˣ) (s : (Functional R (D ⊗[R] D))ˣ) :
    (Functional R ((C ⊗[R] D) ⊗[R] (C ⊗[R] D)))ˣ := pullUnits (interchange R C D C D) (boxU r s)

theorem prodForm_tmul (r : (Functional R (C ⊗[R] C))ˣ) (s : (Functional R (D ⊗[R] D))ˣ) (c c' : C) (d d' : D) :
    (prodForm r s).1 ((c ⊗ₜ d) ⊗ₜ (c' ⊗ₜ d')) = r.1 (c ⊗ₜ c') * s.1 (d ⊗ₜ d') :=
  boxF_tmul r.1 s.1 (c ⊗ₜ c') (d ⊗ₜ d')

theorem prodForm_eq (r : (Functional R (C ⊗[R] C))ˣ) (s : (Functional R (D ⊗[R] D))ˣ) :
    prodForm r s = pullUnits (tmap (dropR R C D) (dropR R C D)) r * pullUnits (tmap (dropL R C D) (dropL R C D)) s := by
  rw [tmap_dropR_dropR, tmap_dropL_dropL]
  exact map_mul (pullUnits (interchange R C D C D)) _ _

theorem actL_prodForm (r : (Functional R (C ⊗[R] C))ˣ) (s : (Functional R (D ⊗[R] D))ˣ)
    (t : (C ⊗[R] D) ⊗[R] (C ⊗[R] D)) : actL (prodForm r s).1 t =
      interchange R C C D D (TensorProduct.map (actL r.1) (actL s.1) (interchange R C D C D t)) := by
  rw [← actL_boxF, ← interchange_interchange (actL (prodForm r s).1 t)]
  exact congrArg _ (map_actL (interchange R C D C D) (boxF r.1 s.1) t)

theorem actR_prodForm (r : (Functional R (C ⊗[R] C))ˣ) (s : (Functional R (D ⊗[R] D))ˣ)
    (t : (C ⊗[R] D) ⊗[R] (C ⊗[R] D)) : actR (prodForm r s).1 t =
      interchange R C C D D (TensorProduct.map (actR r.1) (actR s.1) (interchange R C D C D t)) := by
  rw [← actR_boxF, ← interchange_interchange (actR (prodForm r s).1 t)]
  exact congrArg _ (map_actR (interchange R C D C D) (boxF r.1 s.1) t)

theorem swap_interchange (x : (C ⊗[R] C) ⊗[R] (D ⊗[R] D)) : swap R _ _ (interchange R C C D D x) =
    interchange R C C D D (TensorProduct.map (swap R C C).toLinearMap (swap R D D).toLinearMap x) :=
  LinearMap.congr_fun (f := (swap R _ _).toLinearMap ∘ₗ (interchange R C C D D).toLinearMap)
    (g := (interchange R C C D D).toLinearMap ∘ₗ TensorProduct.map (swap R C C).toLinearMap (swap R D D).toLinearMap)
    (by ext; rfl) x

/-- Two forms with the first hexagon have a product with the first hexagon, if their two pullbacks commute. -/
theorem HexagonLeft.mul {m : C ⊗[R] C →ₗc[R] C} {u v : (Functional R (C ⊗[R] C))ˣ} (hu : HexagonLeft m 1 u)
    (hv : HexagonLeft m 1 v) (hc : Commute (pullUnits (dropL R C (C ⊗[R] C)) u) (pullUnits (pairAC R C) v)) :
    HexagonLeft m 1 (u * v) := by
  simp only [HexagonLeft, map_one, _root_.one_mul, inv_one, _root_.mul_one] at hu hv ⊢
  rw [map_mul, map_mul, map_mul, hu, hv, hc.mul_mul_mul_comm]

/-- Two forms with the second hexagon have a product with the second hexagon, if their two pullbacks commute. -/
theorem HexagonRight.mul {m : C ⊗[R] C →ₗc[R] C} {u v : (Functional R (C ⊗[R] C))ˣ} (hu : HexagonRight m 1 u)
    (hv : HexagonRight m 1 v) (hc : Commute (pullUnits (init₃ R C C) u) (pullUnits (pairAC R C) v)) :
    HexagonRight m 1 (u * v) := by
  simp only [HexagonRight, map_one, _root_.one_mul, inv_one, _root_.mul_one] at hu hv ⊢
  rw [map_mul, map_mul, map_mul, hu, hv, hc.mul_mul_mul_comm]

theorem dropL_pairAC_commute (r : (Functional R (C ⊗[R] C))ˣ) (s : (Functional R (D ⊗[R] D))ˣ) :
    Commute (pullUnits (dropL R (C ⊗[R] D) ((C ⊗[R] D) ⊗[R] (C ⊗[R] D))) (pullUnits (tmap (dropR R C D) (dropR R C D)) r))
      (pullUnits (pairAC R (C ⊗[R] D)) (pullUnits (tmap (dropL R C D) (dropL R C D)) s)) := by
  rw [← pullUnits_comp, ← pullUnits_comp, tmap_dropL, tmap_pairAC, pullUnits_comp, pullUnits_comp]
  exact three_commute _ _

theorem init₃_pairAC_commute (r : (Functional R (C ⊗[R] C))ˣ) (s : (Functional R (D ⊗[R] D))ˣ) :
    Commute (pullUnits (init₃ R (C ⊗[R] D) (C ⊗[R] D)) (pullUnits (tmap (dropR R C D) (dropR R C D)) r))
      (pullUnits (pairAC R (C ⊗[R] D)) (pullUnits (tmap (dropL R C D) (dropL R C D)) s)) := by
  rw [← pullUnits_comp, ← pullUnits_comp, tmap_init₃, tmap_pairAC, pullUnits_comp, pullUnits_comp]
  exact three_commute _ _

end Form

/-! ### The turn of a product -/

/-- Two multiplicative maps with commuting images: the product of two four-fold products. -/
theorem map_mul_shuffle {A B M : Type*} [Monoid A] [Monoid B] [Monoid M] (p : A → M) (q : B → M)
    (hp : ∀ x y, p (x * y) = p x * p y) (hq : ∀ x y, q (x * y) = q x * q y) (h : ∀ x y, Commute (p x) (q y))
    (a b c d : A) (a' b' c' d' : B) : p (a * b * (c * d)) * q (a' * b' * (c' * d')) =
      p a * q a' * (p b * q b') * (p c * q c' * (p d * q d')) := by
  rw [(h b a').symm.mul_mul_mul_comm, (h d c').symm.mul_mul_mul_comm, ← hp, ← hp, ← hq, ← hq,
    (h _ _).symm.mul_mul_mul_comm, ← hp, ← hq]

section Turn

variable {R C D : Type*} [CommRing R] [AddCommGroup C] [Module R C] [Coalgebra R C]
  [AddCommGroup D] [Module R D] [Coalgebra R D]

/-- The turn rule of a product: if `θ` and `ω` satisfy it for the products `a` and `b`, then `θ ⊗ ω` satisfies it for
each product `m` on `C ⊗ D` that is `a` on `C` and `b` on `D`. -/
theorem boxF_turn {a : C ⊗[R] C →ₗc[R] C} {b : D ⊗[R] D →ₗc[R] D} {m : (C ⊗[R] D) ⊗[R] (C ⊗[R] D) →ₗc[R] C ⊗[R] D}
    (ha : (dropR R C D).comp m = a.comp (tmap (dropR R C D) (dropR R C D)))
    (hb : (dropL R C D).comp m = b.comp (tmap (dropL R C D) (dropL R C D)))
    {θ : Functional R C} {ω : Functional R D} {r : (Functional R (C ⊗[R] C))ˣ} {s : (Functional R (D ⊗[R] D))ˣ}
    (hθ : pull a θ = pull (dropR R C C) θ * pull (dropL R C C) θ * (pull (swap R C C) r.1 * r.1))
    (hω : pull b ω = pull (dropR R D D) ω * pull (dropL R D D) ω * (pull (swap R D D) s.1 * s.1)) :
    pull m (boxF θ ω) = pull (dropR R (C ⊗[R] D) (C ⊗[R] D)) (boxF θ ω) * pull (dropL R (C ⊗[R] D) (C ⊗[R] D)) (boxF θ ω) *
      (pull (swap R (C ⊗[R] D) (C ⊗[R] D)) (prodForm r s).1 * (prodForm r s).1) := by
  have hr : (prodForm r s).1 = pull (tmap (dropR R C D) (dropR R C D)) r.1 * pull (tmap (dropL R C D) (dropL R C D)) s.1 :=
    congrArg Units.val (prodForm_eq r s)
  have hsw : pull (swap R (C ⊗[R] D) (C ⊗[R] D)) (prodForm r s).1 = pull (tmap (dropR R C D) (dropR R C D))
      (pull (swap R C C) r.1) * pull (tmap (dropL R C D) (dropL R C D)) (pull (swap R D D) s.1) := by
    rw [hr, map_mul, ← pull_comp, ← pull_comp, ← pull_comp, ← pull_comp]
    exact congrArg₂ (fun f g => pull f r.1 * pull g s.1) (hom_ext₂ fun _ _ => rfl) (hom_ext₂ fun _ _ => rfl)
  have hR : pull (dropR R (C ⊗[R] D) (C ⊗[R] D)) (boxF θ ω) = pull (tmap (dropR R C D) (dropR R C D))
      (pull (dropR R C C) θ) * pull (tmap (dropL R C D) (dropL R C D)) (pull (dropR R D D) ω) := by
    exact (map_mul _ _ _).trans (congrArg₂ (· * ·) (congrArg (fun f => pull f θ) (dropR_tmap (dropR R C D) (dropR R C D)).symm) (congrArg (fun f => pull f ω) (dropR_tmap (dropL R C D) (dropL R C D)).symm))
  have hL : pull (dropL R (C ⊗[R] D) (C ⊗[R] D)) (boxF θ ω) = pull (tmap (dropR R C D) (dropR R C D))
      (pull (dropL R C C) θ) * pull (tmap (dropL R C D) (dropL R C D)) (pull (dropL R D D) ω) := by
    exact (map_mul _ _ _).trans (congrArg₂ (· * ·) (congrArg (fun f => pull f θ) (dropL_tmap (dropR R C D) (dropR R C D)).symm) (congrArg (fun f => pull f ω) (dropL_tmap (dropL R C D) (dropL R C D)).symm))
  have hm : pull m (boxF θ ω) = pull (tmap (dropR R C D) (dropR R C D)) (pull a θ) *
      pull (tmap (dropL R C D) (dropL R C D)) (pull b ω) := by
    exact (map_mul _ _ _).trans (congrArg₂ (· * ·) (congrArg (fun f => pull f θ) (ha)) (congrArg (fun f => pull f ω) (hb)))
  rw [hm, hR, hL, hsw, hr, hθ, hω]
  exact map_mul_shuffle (pull (tmap (dropR R C D) (dropR R C D))) (pull (tmap (dropL R C D) (dropL R C D)))
    (map_mul _) (map_mul _) (fun u v => two_commute u v) _ _ _ _ _ _ _ _

end Turn

section Product

variable {R H K : Type*} [CommRing R] [Ring H] [Bialgebra R H] [Ring K] [Bialgebra R K]

theorem dropR_mul (x y : H ⊗[R] K) : dropR R H K (x * y) = dropR R H K x * dropR R H K y := by
  induction x with
  | add a b ha hb => simp only [add_mul, map_add, ha, hb]
  | tmul h k =>
    induction y with
    | add a b ha hb => simp only [mul_add, map_add, ha, hb]
    | tmul h' k' =>
      rw [Algebra.TensorProduct.tmul_mul_tmul, dropR_tmul, dropR_tmul, dropR_tmul, Bialgebra.counit_mul, smul_mul_smul_comm]

theorem dropL_mul (x y : H ⊗[R] K) : dropL R H K (x * y) = dropL R H K x * dropL R H K y := by
  induction x with
  | add a b ha hb => simp only [add_mul, map_add, ha, hb]
  | tmul h k =>
    induction y with
    | add a b ha hb => simp only [mul_add, map_add, ha, hb]
    | tmul h' k' =>
      rw [Algebra.TensorProduct.tmul_mul_tmul, dropL_tmul, dropL_tmul, dropL_tmul, Bialgebra.counit_mul, smul_mul_smul_comm]

theorem mul_interchange (x : (H ⊗[R] H) ⊗[R] (K ⊗[R] K)) : mulHom R (H ⊗[R] K) (interchange R H H K K x) =
    TensorProduct.map (mulHom R H).toLinearMap (mulHom R K).toLinearMap x :=
  LinearMap.congr_fun (f := (mulHom R (H ⊗[R] K)).toLinearMap ∘ₗ (interchange R H H K K).toLinearMap)
    (g := TensorProduct.map (mulHom R H).toLinearMap (mulHom R K).toLinearMap) (by
      ext a b c d
      exact Algebra.TensorProduct.tmul_mul_tmul a b c d) x

/-- **The product of two bialgebras with crossing has a crossing**, `r(h ⊗ k, h' ⊗ k') = r(h, h') r(k, k')`. -/
noncomputable def Quasitriangular.prod (T : Quasitriangular (DualQuasiBialgebra.ofBialgebra R H))
    (U : Quasitriangular (DualQuasiBialgebra.ofBialgebra R K)) :
    Quasitriangular (DualQuasiBialgebra.ofBialgebra R (H ⊗[R] K)) where
  r := prodForm T.r U.r
  hexagon_left := by
    have h1 := HexagonLeft.pullback (dropR R H K) (m := mulHom R (H ⊗[R] K)) T.hexagon_left dropR_mul
    have h2 := HexagonLeft.pullback (dropL R H K) (m := mulHom R (H ⊗[R] K)) U.hexagon_left dropL_mul
    rw [show (DualQuasiBialgebra.ofBialgebra R H).φ = 1 from rfl, map_one] at h1
    rw [show (DualQuasiBialgebra.ofBialgebra R K).φ = 1 from rfl, map_one] at h2
    rw [prodForm_eq]
    exact h1.mul h2 (dropL_pairAC_commute _ _)
  hexagon_right := by
    have h1 := HexagonRight.pullback (dropR R H K) (m := mulHom R (H ⊗[R] K)) T.hexagon_right dropR_mul
    have h2 := HexagonRight.pullback (dropL R H K) (m := mulHom R (H ⊗[R] K)) U.hexagon_right dropL_mul
    rw [show (DualQuasiBialgebra.ofBialgebra R H).φ = 1 from rfl, map_one] at h1
    rw [show (DualQuasiBialgebra.ofBialgebra R K).φ = 1 from rfl, map_one] at h2
    rw [prodForm_eq]
    exact h1.mul h2 (init₃_pairAC_commute _ _)
  quasi_comm t := by
    change mulHom R (H ⊗[R] K) (swap R _ _ (actR (prodForm T.r U.r).1 t)) =
      mulHom R (H ⊗[R] K) (actL (prodForm T.r U.r).1 t)
    rw [actL_prodForm, actR_prodForm, swap_interchange, mul_interchange, mul_interchange]
    generalize interchange R H K H K t = x
    refine LinearMap.congr_fun (f := TensorProduct.map (mulHom R H).toLinearMap (mulHom R K).toLinearMap ∘ₗ
        TensorProduct.map (swap R H H).toLinearMap (swap R K K).toLinearMap ∘ₗ TensorProduct.map (actR T.r.1) (actR U.r.1))
      (g := TensorProduct.map (mulHom R H).toLinearMap (mulHom R K).toLinearMap ∘ₗ
        TensorProduct.map (actL T.r.1) (actL U.r.1)) (TensorProduct.ext' fun x y => ?_) x
    exact congrArg₂ (· ⊗ₜ[R] ·) (T.quasi_comm x) (U.quasi_comm y)

/-- **The product of two balancings**, `θ(h ⊗ k) = θ(h) θ(k)`. -/
noncomputable def Balancing.prod {T : Quasitriangular (DualQuasiBialgebra.ofBialgebra R H)}
    {U : Quasitriangular (DualQuasiBialgebra.ofBialgebra R K)} (Θ : Balancing T) (Ω : Balancing U) :
    Balancing (T.prod U) where
  θ := boxU Θ.θ Ω.θ
  central a := by
    rw [boxU_val, actL_boxF, actR_boxF, LinearMap.ext Θ.central, LinearMap.ext Ω.central]
  one := by
    change boxF Θ.θ.1 Ω.θ.1 ((1 : H) ⊗ₜ[R] (1 : K)) = 1
    rw [boxF_tmul, show Θ.θ.1 (1 : H) = 1 from Θ.one, show Ω.θ.1 (1 : K) = 1 from Ω.one, _root_.mul_one]
  mul := boxF_turn (m := mulHom R (H ⊗[R] K)) (hom_ext₂ dropR_mul) (hom_ext₂ dropL_mul) Θ.mul Ω.mul

end Product

end DualQuasiBialgebra
