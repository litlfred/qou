import QOU.BraidsAndKnots.HAdicDrinfeld.ModuleDeformation
import QOU.BraidsAndKnots.HAdicDrinfeld.LieCasimir
import QOU.BraidsAndKnots.AssociatorLaws.StrandHecke

/-!
# The braids of the h-adic Drinfeld category are given by Jimbo's R-matrix

Bean `qou-kzjb`. Let `X` be an object of the h-adic Drinfeld category of a `CasimirData`, free of
rank `d` over the base ring `k`, on which the invariant tensor acts by `λ P + μ`, where `P` is the
flip of `X ⊗ X`. The braid group on `n + 1` strands acts on `X^{⊗(n+1)}` in two ways: through the
braiding and the associator of the Drinfeld category, and through Jimbo's R-matrix of `gl_d`
(`jimboAdj`) at `q = E(cλ)`.

* `coordEquiv`: coordinates of `X^{⊗n}` in a basis of `X`.
* `coord_cross`: in coordinates, the crossings of the undeformed category exchange two entries,
  which is Jimbo's matrix at `q = 1`.
* `jimboAdj_sub_mem`: Jimbo's matrix at `q ≡ 1` modulo `c` agrees with it at `q = 1` modulo `c`.
* `exists_conj_jimbo`: **the comparison**, for every `d`, every number of strands and every formal
  associator. The two actions are conjugate by one invertible `U ≡ 1` modulo `c`, after the braids of
  the Drinfeld category are rescaled by `E(−cμ)` for every crossing.

* `exists_conj_jimbo_braidGroup`: the same for every element of the braid group.
* `exists_conj_jimbo_gl`: the case of `gl(V)`, for every free module `V` of finite rank and every
  formal associator, where no rescaling is needed.

This is the Drinfeld–Kohno theorem for the vector representation, at the level of the Drinfeld
category. The isomorphism class does not depend on the associator.

Base ring (§7c): an arbitrary commutative `ℚ`-algebra `k`, with `c ^ N = 0`. Sorry-free.

-- Ref: [drinfeld1990] Leningrad Math. J. 1 (1990) 1419–1457, §2–3
-- Ref: [kohno1987] Ann. Inst. Fourier 37 (1987) 139–160
-- Ref: [jimbo1986] Lett. Math. Phys. 11 (1986) 247–252
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld

open CategoryTheory MonoidalCategory
open QOU.BraidsAndKnots.RationalAssociator
open QOU.KZ.AssociatorLaws (InfBraiding multiples deformedCross eval_sub_one_mem)
open QOU.HeckeTemperleyLieb.BraidedTensorPowerAction
open QOU.Hecke.CoxeterCasimir
open HeckeTemperleyLieb.HeckeBraidedMonoidalCategory
open scoped TensorProduct

universe u w

/-! ## 1. Jimbo's matrix near `q = 1` -/

section Jimbo

variable {R : Type u} [CommRing R] (d n : ℕ)

theorem jimboAdj_one_apply (i : Fin (n - 1)) (f : TensorSpace R d n) (v : Fin n → Fin d) :
    jimboAdj R 1 d n i f v = f (swapCoord ⟨i, by omega⟩ ⟨i + 1, by omega⟩ v) := by
  change jStep R 1 _ _ (f v) (f (swapCoord _ _ v)) = _
  unfold jStep heckeParam
  split_ifs with h1 h2
  · rw [Units.val_one, one_mul]
    congr 1
    funext k
    have h1 := Fin.ext h1
    unfold swapCoord
    rw [Equiv.swap_apply_def]
    split_ifs with h2 h3
    · rw [h2]; exact h1
    · rw [h3]; exact h1.symm
    · rfl
  · rfl
  · simp

/-- **Jimbo's matrix at `q ≡ 1` modulo `c`** is the exchange of two entries modulo `c`. -/
theorem jimboAdj_sub_mem {c : R} {q : Rˣ} (hq : (q : R) - 1 ∈ multiples R c)
    (hq' : ((q⁻¹ : Rˣ) : R) - 1 ∈ multiples R c) (i : Fin (n - 1)) :
    jimboAdj R q d n i - jimboAdj R 1 d n i ∈ multiples (Module.End R (TensorSpace R d n)) c := by
  obtain ⟨r, hr⟩ := hq
  obtain ⟨r', hr'⟩ := hq'
  rw [smul_eq_mul] at hr hr'
  let g : (Fin n → Fin d) → R := fun v =>
    if (v ⟨i, by omega⟩).val = (v ⟨i + 1, by omega⟩).val then r
    else if (v ⟨i, by omega⟩).val < (v ⟨i + 1, by omega⟩).val then 0 else r - r'
  refine ⟨LinearMap.pi fun v => g v • LinearMap.proj v, ?_⟩
  refine LinearMap.ext fun f => funext fun v => ?_
  change jStep R q _ _ (f v) (f (swapCoord _ _ v)) - jStep R 1 _ _ (f v) (f (swapCoord _ _ v)) =
    c * (g v * f v)
  simp only [g, jStep, heckeParam, inv_one, Units.val_one]
  split_ifs
  · linear_combination f v * hr
  · ring
  · linear_combination f v * hr - f v * hr'

theorem isBraidFamily_jimboAdj (q : Rˣ) :
    IsBraidFamily (A := Module.End R (TensorSpace R d (n + 1))) (CoxeterMatrix.Aₙ n)
      fun i => jimboAdj R q d (n + 1) i := by
  refine isBraidFamily_typeA (fun i j h => (jimboAdj_commute R q d (n + 1) j i h).symm)
    fun i j h => ?_
  obtain ⟨j, hj⟩ := j
  obtain rfl : (i : ℕ) + 1 = j := h
  exact jimboAdj_braid R q d (n + 1) i hj

end Jimbo

namespace Rep

variable {k : Type u} {A : Type w} [CommRing k] [Ring A] [Algebra k A] [Algebra ℚ k] [Algebra ℚ A]
  [IsScalarTower ℚ k A] {D : CasimirData k A} {U : CounitData D}

/-! ## 2. Coordinates on the strand powers -/

variable {X : Plain D U} {d : ℕ} (b : Module.Basis (Fin d) k X.V)

/-- The underlying module of `X^{⊗n}`. -/
abbrev strandV (X : Plain D U) (n : ℕ) : Type u := Rep.V (strandPow (C := Plain D U) X n)

/-- The basis of `X^{⊗n}` given by a basis of `X`. -/
noncomputable def strandBasis :
    ∀ n : ℕ, Module.Basis (Fin n → Fin d) k (strandV X n)
  | 0 => (Module.Basis.singleton (Fin 0 → Fin d) k)
  | n + 1 => (b.tensorProduct (strandBasis n)).reindex (Fin.consEquiv fun _ => Fin d)

/-- The coordinates of `X^{⊗n}`. -/
noncomputable def coordEquiv (n : ℕ) : (strandV X n) ≃ₗ[k] TensorSpace k d n :=
  (strandBasis b n).equivFun

theorem coordEquiv_tmul (n : ℕ) (x : X.V) (y : strandV X n) (v : Fin (n + 1) → Fin d) :
    coordEquiv b (n + 1) (x ⊗ₜ[k] y) v = b.repr x (v 0) * coordEquiv b n y (Fin.tail v) := by
  change ((b.tensorProduct (strandBasis b n)).reindex _).repr (x ⊗ₜ[k] y) v = _
  rw [Module.Basis.repr_reindex_apply]
  exact (Module.Basis.tensorProduct_repr_tmul_apply b (strandBasis b n) x y _ _).trans
    (mul_comm _ _)

/-- **In coordinates the undeformed crossings exchange two entries.** -/
theorem coord_cross : ∀ (n : ℕ) (i : Fin n) (x : strandV X (n + 1)),
    coordEquiv b (n + 1) ((cross X n i).hom.f x) =
      jimboAdj k 1 d (n + 1) i (coordEquiv b (n + 1) x)
  | 0, i, _ => i.elim0
  | n + 1, i, x => by
    funext v
    rw [jimboAdj_one_apply]
    rcases Fin.eq_zero_or_eq_succ i with rfl | ⟨i, rfl⟩
    · induction x using TensorProduct.induction_on with
      | zero => simp
      | add x y hx hy => simp only [map_add, Pi.add_apply, hx, hy]
      | tmul x w =>
        change X.V ⊗[k] strandV X n at w
        induction w using TensorProduct.induction_on with
        | zero => simp
        | add y z hy hz => simp only [TensorProduct.tmul_add, map_add, Pi.add_apply, hy, hz]
        | tmul y z =>
          have e : (cross (C := Plain D U) X (n + 1) 0).hom.f (x ⊗ₜ[k] (y ⊗ₜ[k] z)) =
              y ⊗ₜ[k] (x ⊗ₜ[k] z) := by
            have h1 : (α_ X X (strandPow (C := Plain D U) X n)).inv.f (x ⊗ₜ[k] (y ⊗ₜ[k] z)) =
                (x ⊗ₜ[k] y) ⊗ₜ[k] z := by
              have h2 := LinearMap.congr_fun (congrArg Hom.f
                (α_ X X (strandPow (C := Plain D U) X n)).hom_inv_id) ((x ⊗ₜ[k] y) ⊗ₜ[k] z)
              have h3 := LinearMap.congr_fun (Plain.associator_f U X X
                (strandPow (C := Plain D U) X n)) ((x ⊗ₜ[k] y) ⊗ₜ[k] z)
              exact (congrArg _ h3).symm.trans h2
            have h4 : (β_ X X).hom.f (x ⊗ₜ[k] y) = y ⊗ₜ[k] x :=
              LinearMap.congr_fun (Plain.braiding_f U X X) (x ⊗ₜ[k] y)
            have h5 := LinearMap.congr_fun (Plain.associator_f U X X
                (strandPow (C := Plain D U) X n)) ((y ⊗ₜ[k] x) ⊗ₜ[k] z)
            change (α_ X X (strandPow (C := Plain D U) X n)).hom.f
              (((β_ X X).hom ▷ strandPow (C := Plain D U) X n).f
                ((α_ X X (strandPow (C := Plain D U) X n)).inv.f (x ⊗ₜ[k] (y ⊗ₜ[k] z)))) = _
            rw [h1]
            change (α_ X X (strandPow (C := Plain D U) X n)).hom.f
              ((β_ X X).hom.f (x ⊗ₜ[k] y) ⊗ₜ[k] z) = _
            rw [h4]
            exact h5
          rw [e, coordEquiv_tmul, coordEquiv_tmul, coordEquiv_tmul, coordEquiv_tmul]
          have t0 : swapCoord (⟨((0 : Fin (n + 1)) : ℕ), by omega⟩ : Fin (n + 1 + 1))
              ⟨((0 : Fin (n + 1)) : ℕ) + 1, by omega⟩ v 0 = v 1 :=
            congrArg v (Equiv.swap_apply_left _ _)
          have t1 : swapCoord (⟨((0 : Fin (n + 1)) : ℕ), by omega⟩ : Fin (n + 1 + 1))
              ⟨((0 : Fin (n + 1)) : ℕ) + 1, by omega⟩ v 1 = v 0 :=
            congrArg v (Equiv.swap_apply_right _ _)
          have t2 : Fin.tail (Fin.tail (swapCoord (⟨((0 : Fin (n + 1)) : ℕ), by omega⟩ :
              Fin (n + 1 + 1)) ⟨((0 : Fin (n + 1)) : ℕ) + 1, by omega⟩ v)) =
              Fin.tail (Fin.tail v) := by
            funext j
            exact congrArg v (Equiv.swap_apply_of_ne_of_ne
              (by simp [Fin.ext_iff]) (by simp [Fin.ext_iff]))
          rw [t2, t0]
          change _ * (b.repr x (v 1) * _) = _ * (b.repr y (swapCoord _ _ v 1) * _)
          rw [t1]
          ring
    · induction x using TensorProduct.induction_on with
      | zero => simp
      | add x y hx hy => simp only [map_add, Pi.add_apply, hx, hy]
      | tmul x w =>
        have e : (cross (C := Plain D U) X (n + 1) i.succ).hom.f (x ⊗ₜ[k] w) =
            x ⊗ₜ[k] (cross (C := Plain D U) X n i).hom.f w := rfl
        rw [e, coordEquiv_tmul, coordEquiv_tmul, coord_cross n i w, jimboAdj_one_apply]
        have t0 : swapCoord (⟨(i.succ : ℕ), by omega⟩ : Fin (n + 1 + 1)) ⟨(i.succ : ℕ) + 1, by omega⟩
            v 0 = v 0 :=
          congrArg v (Equiv.swap_apply_of_ne_of_ne (by simp [Fin.ext_iff]) (by simp [Fin.ext_iff]))
        have t1 : Fin.tail (swapCoord (⟨(i.succ : ℕ), by omega⟩ : Fin (n + 1 + 1))
            ⟨(i.succ : ℕ) + 1, by omega⟩ v) =
            swapCoord ⟨(i : ℕ), by omega⟩ ⟨(i : ℕ) + 1, by omega⟩ (Fin.tail v) := by
          funext j
          refine congrArg v ?_
          exact (Fin.succ_injective _).swap_apply (⟨(i : ℕ), by omega⟩ : Fin (n + 1))
            ⟨(i : ℕ) + 1, by omega⟩ j
        rw [t0, t1]

/-- The action of the endomorphisms of `X^{⊗n}` in coordinates. -/
noncomputable def coordEnd (n : ℕ) :
    End (strandPow (C := Plain D U) X n) →ₐ[k] Module.End k (TensorSpace k d n) :=
  ((coordEquiv b n).algConj k).toAlgHom.comp
    { toFun := fun φ => (Hom.f φ : strandV X n →ₗ[k] strandV X n)
      map_one' := rfl
      map_mul' := fun _ _ => rfl
      map_zero' := rfl
      map_add' := fun _ _ => rfl
      commutes' := fun _ => rfl }

theorem coordEnd_apply (n : ℕ) (φ : End (strandPow (C := Plain D U) X n)) (f : TensorSpace k d n) :
    coordEnd b n φ f = coordEquiv b n (Hom.f φ ((coordEquiv b n).symm f)) := rfl

theorem coordEnd_cross (n : ℕ) (i : Fin n) :
    coordEnd b (n + 1) (cross (C := Plain D U) X n i).hom = jimboAdj k 1 d (n + 1) i := by
  refine LinearMap.ext fun f => ?_
  rw [coordEnd_apply]
  exact (coord_cross b n i _).trans (by rw [LinearEquiv.apply_symm_apply])

/-! ## 3. The comparison -/

variable (P : BraidData D) {X : Plain D P.U} {d : ℕ} (b : Module.Basis (Fin d) k X.V)

/-- `q = E(cλ)`, with inverse `E(−cλ)`. -/
noncomputable def qUnit (l : k) : kˣ where
  val := eval (P.c * l) 0 P.E
  inv := eval (-(P.c * l)) 0 P.E
  val_inv := by
    have hS := QOU.KZ.AssociatorLaws.multiples_wordsVanish P.hc
    have hx : P.c * l ∈ (multiples k P.c).toAddSubgroup := ⟨l, rfl⟩
    rw [← QOU.KZ.AssociatorLaws.formal_add P.assoc hS hx (neg_mem hx) (Commute.all _ _),
      add_neg_cancel, QOU.KZ.AssociatorLaws.eval_zero_zero, P.hE, map_one]
  inv_val := by
    have hS := QOU.KZ.AssociatorLaws.multiples_wordsVanish P.hc
    have hx : P.c * l ∈ (multiples k P.c).toAddSubgroup := ⟨l, rfl⟩
    rw [← QOU.KZ.AssociatorLaws.formal_add P.assoc hS (neg_mem hx) hx (Commute.all _ _),
      neg_add_cancel, QOU.KZ.AssociatorLaws.eval_zero_zero, P.hE, map_one]

/-- **The braids of the h-adic Drinfeld category are Jimbo's**, on every number of strands. The
invariant tensor acts on `X ⊗ X` by `λ P + μ`, and `X` is free of rank `d`. The crossing of the
strands `i`, `i + 1` of `X^{⊗(n+1)}`, formed with the braiding and the associator of the Drinfeld
category and rescaled by `E(−cμ)`, is conjugate to Jimbo's `Ř_i` at `q = E(cλ)`, by one invertible
map `U ≡ 1` modulo `c` for all `i`. -/
theorem exists_conj_jimbo {l m : k}
    (ht : pairAction X X D.t = l • (TensorProduct.comm k X.V X.V).toLinearMap + m • 1) (n : ℕ) :
    ∃ U : (Module.End k (TensorSpace k d (n + 1)))ˣ,
      (U : Module.End k (TensorSpace k d (n + 1))) - 1 ∈ multiples _ P.c ∧ ∀ i : Fin n,
        (eval (-(P.c * m)) 0 P.E • coordEnd b (n + 1) (deformedCross (deformation P) X n i).hom) * U =
          U * jimboAdj k (qUnit P l) d (n + 1) i := by
  refine QOU.KZ.AssociatorLaws.exists_conj_drinfeld P.hE P.assoc (infBraiding P.U) P.hc (X := X)
    (l := l) (m := m) ?_ (coordEnd b (n + 1)) (isBraidFamily_jimboAdj d n (qUnit P l))
    (fun i => jimboAdj_quadratic k (qUnit P l) d (n + 1) i) fun i => ?_
  · refine hom_ext (ht.trans ?_)
    change _ = l • (β_ X X).hom.f + m • LinearMap.id
    rw [Plain.braiding_f]; rfl
  · rw [coordEnd_cross]
    exact jimboAdj_sub_mem d (n + 1) (eval_sub_one_mem P.hE ⟨l, rfl⟩)
      (eval_sub_one_mem P.hE ⟨-l, by rw [smul_eq_mul, mul_neg]⟩) i

/-! ## 4. The whole braid group -/

section BraidGroup

open QOU.MathlibExt.Braid

/-- Two maps out of the braid group whose values on the generators are conjugate by `u`. -/
theorem braidGroup_conj {G : Type*} [Group G] {n : ℕ} {f g : BraidGroup n →* G} {u : G}
    (h : ∀ i, f (σ i) * u = u * g (σ i)) (x : BraidGroup n) : f x * u = u * g x := by
  have e : f = (MulAut.conj u).toMonoidHom.comp g := PresentedGroup.ext fun i => by
    change f (σ i) = u * g (σ i) * u⁻¹
    rw [← h, mul_inv_cancel_right]
  rw [e]
  change u * g x * u⁻¹ * u = _
  rw [inv_mul_cancel_right]

/-- The homomorphism of the braid group into a commutative group that sends every generator to
`s`. -/
def crossingPower {G : Type*} [CommGroup G] (s : G) (n : ℕ) : BraidGroup n →* G :=
  PresentedGroup.toGroup (f := fun _ => s) (by
    rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
    · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]; group
    · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]; group)

@[simp] theorem crossingPower_σ {G : Type*} [CommGroup G] (s : G) (n : ℕ) (i : Fin n) :
    crossingPower s n (σ i) = s := PresentedGroup.toGroup.of _

/-- Jimbo's `Ř_i` as an invertible map. -/
def jimboUnit (R : Type u) [CommRing R] (q : Rˣ) (d n : ℕ) (i : Fin (n - 1)) :
    (Module.End R (TensorSpace R d n))ˣ where
  val := jimboAdj R q d n i
  inv := jimboAdj R q d n i - heckeParam R q • 1
  val_inv := by
    rw [mul_sub, jimboAdj_quadratic, mul_smul_comm, mul_one, add_sub_cancel_left]
  inv_val := by
    rw [sub_mul, jimboAdj_quadratic, smul_mul_assoc, one_mul, add_sub_cancel_left]

/-- **The braid group action of Jimbo's R-matrix** on `(R^d)^{⊗(n+1)}`. -/
def jimboBraid (R : Type u) [CommRing R] (q : Rˣ) (d n : ℕ) :
    BraidGroup n →* (Module.End R (TensorSpace R d (n + 1)))ˣ :=
  PresentedGroup.toGroup (f := fun i : Fin n => jimboUnit R q d (n + 1) i) (by
    rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
    · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      rw [mul_inv_eq_one, mul_inv_eq_iff_eq_mul]
      exact Units.ext (jimboAdj_commute R q d (n + 1) j i hij).symm
    · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      rw [mul_inv_eq_one]
      exact Units.ext (jimboAdj_braid R q d (n + 1) i h))

@[simp] theorem jimboBraid_σ (R : Type u) [CommRing R] (q : Rˣ) (d n : ℕ) (i : Fin n) :
    jimboBraid R q d n (σ i) = jimboUnit R q d (n + 1) i := PresentedGroup.toGroup.of _

set_option smartUnfolding false in
/-- The braid group action of the Drinfeld category on `X^{⊗(n+1)}`, in coordinates. -/
noncomputable def drinfeldBraid (n : ℕ) :
    BraidGroup n →* (Module.End k (TensorSpace k d (n + 1)))ˣ :=
  (Units.map (coordEnd b (n + 1) : _ →* _)).comp
    ((show Aut (strandPow (C := QOU.KZ.AssociatorLaws.Deformed (deformation P)) X (n + 1)) →*
        (End (strandPow (C := Plain D P.U) X (n + 1)))ˣ from
      Aut.unitsEndEquivAut _ |>.symm.toMonoidHom).comp
      (braidAut (C := QOU.KZ.AssociatorLaws.Deformed (deformation P)) X n))

set_option smartUnfolding false in
theorem drinfeldBraid_σ (n : ℕ) (i : Fin n) : ((drinfeldBraid P b n (σ i) : _ˣ) :
    Module.End k (TensorSpace k d (n + 1))) =
      coordEnd b (n + 1) (deformedCross (deformation P) X n i).hom := by
  have h := braidAut_σ (C := QOU.KZ.AssociatorLaws.Deformed (deformation P)) X i
  exact congrArg (fun a : Aut (strandPow (C := QOU.KZ.AssociatorLaws.Deformed (deformation P)) X
    (n + 1)) => coordEnd b (n + 1) a.hom) h

/-- **The Drinfeld–Kohno comparison for the braid group.** One invertible map `U ≡ 1` modulo `c`
carries the braid group action of the Drinfeld category on `X^{⊗(n+1)}`, rescaled by
`E(−cμ)` for every positive crossing, to that of Jimbo's R-matrix at `q = E(cλ)`. -/
theorem exists_conj_jimbo_braidGroup {l m : k}
    (ht : pairAction X X D.t = l • (TensorProduct.comm k X.V X.V).toLinearMap + m • 1) (n : ℕ) :
    ∃ U : (Module.End k (TensorSpace k d (n + 1)))ˣ,
      (U : Module.End k (TensorSpace k d (n + 1))) - 1 ∈ multiples _ P.c ∧ ∀ x : BraidGroup n,
        (crossingPower (qUnit P (-m)) n x • drinfeldBraid P b n x) * U =
          U * jimboBraid k (qUnit P l) d n x := by
  obtain ⟨U, hU, h⟩ := exists_conj_jimbo P b ht n
  refine ⟨U, hU, ?_⟩
  let f : BraidGroup n →* (Module.End k (TensorSpace k d (n + 1)))ˣ :=
    MonoidHom.mk' (fun x => crossingPower (qUnit P (-m)) n x • drinfeldBraid P b n x)
      fun x y => Units.ext (by
        change ((crossingPower (qUnit P (-m)) n (x * y) : kˣ) : k) •
            ((drinfeldBraid P b n (x * y) : _ˣ) : Module.End k (TensorSpace k d (n + 1))) =
          (((crossingPower (qUnit P (-m)) n x : kˣ) : k) •
            ((drinfeldBraid P b n x : _ˣ) : Module.End k (TensorSpace k d (n + 1)))) *
          (((crossingPower (qUnit P (-m)) n y : kˣ) : k) •
            ((drinfeldBraid P b n y : _ˣ) : Module.End k (TensorSpace k d (n + 1))))
        rw [map_mul, map_mul, Units.val_mul, Units.val_mul, smul_mul_smul_comm])
  refine braidGroup_conj (f := f) fun i => Units.ext ?_
  have hi := h i
  change (((crossingPower (qUnit P (-m)) n (σ i) : kˣ) : k) •
      ((drinfeldBraid P b n (σ i)).val : Module.End k (TensorSpace k d (n + 1)))) * U.val =
    U.val * (jimboBraid k (qUnit P l) d n (σ i)).val
  rw [crossingPower_σ, jimboBraid_σ, drinfeldBraid_σ]
  change (eval (P.c * -m) 0 P.E • _) * _ = _
  rw [mul_neg]
  exact hi

end BraidGroup

/-! ## 5. The general linear Lie algebra -/

section GeneralLinear

variable {k V : Type u} [CommRing k] [Algebra ℚ k] [AddCommGroup V] [Module k V] [Module.Free k V]
  [Module.Finite k V] [Algebra ℚ (UniversalEnvelopingAlgebra k (Module.End k V))]
  [IsScalarTower ℚ k (UniversalEnvelopingAlgebra k (Module.End k V))] {d : ℕ}

/-- **Drinfeld–Kohno for the vector representation of `gl(V)`.** For every free module `V` of rank
`d`, every formal associator and every number of strands, the braid group action of the Drinfeld
category of `gl(V)` on `V^{⊗(n+1)}` is conjugate to that of Jimbo's R-matrix at `q = E(c)`. -/
theorem exists_conj_jimbo_gl (P : BraidData (glData k V)) (b : Module.Basis (Fin d) k V) (n : ℕ) :
    ∃ U : (Module.End k (TensorSpace k d (n + 1)))ˣ,
      (U : Module.End k (TensorSpace k d (n + 1))) - 1 ∈ multiples _ P.c ∧
        ∀ x : QOU.MathlibExt.Braid.BraidGroup n,
          drinfeldBraid P (X := vectorRep k V) b n x * U = U * jimboBraid k (qUnit P 1) d n x := by
  obtain ⟨U, hU, h⟩ := exists_conj_jimbo_braidGroup P (X := vectorRep k V) b (l := 1) (m := 0)
    (by rw [one_smul, zero_smul, add_zero]; exact vectorRep_flip k V) n
  refine ⟨U, hU, fun x => ?_⟩
  have h1 : crossingPower (qUnit P (-0)) n x = 1 := by
    have e : qUnit P (-0) = 1 := Units.ext (by
      change eval (P.c * -0) 0 P.E = 1
      rw [neg_zero, mul_zero, QOU.KZ.AssociatorLaws.eval_zero_zero, P.hE, map_one])
    have : crossingPower (qUnit P (-0)) n = 1 := PresentedGroup.ext fun i =>
      (crossingPower_σ _ n i).trans e
    rw [this]; rfl
  have := h x
  rwa [h1, one_smul] at this

end GeneralLinear

end Rep

end QOU.BraidsAndKnots.HAdicDrinfeld
