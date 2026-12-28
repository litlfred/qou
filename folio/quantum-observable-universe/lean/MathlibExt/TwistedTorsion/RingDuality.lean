import MathlibExt.TwistedTorsion.BaseChange
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.LinearAlgebra.BilinearForm.TensorProduct
import Mathlib.LinearAlgebra.Charpoly.BaseChange
import Mathlib.RingTheory.Localization.FractionRing

/-!
# Duality for closed braids over a commutative ring

Let `A` be a free module of finite rank `d` over a commutative ring, with a perfect bilinear form. Let `X` and `X'` be
dual tuples of automorphisms, both fixed by the braid word `w`. Then

  `(-1) ^ d · det (1 - B')₀₀ · det (1 - X₀) · det B = (-1) ^ (n d) · det (X₀ ⋯ Xₙ) · det (1 - B)₀₀ · det (1 - X'₀)`,

where `B` and `B'` are the twisted Burau maps of `X` and `X'` (`dualityIdentity`). There is no condition on the numbers
`det (1 - Xᵢ)`: they may be zero divisors.

The proof puts a parameter in. The tuple `T⁻¹ X` is also fixed by `w`, and in the total ring of fractions of `R[T]` the
numbers `det (1 - T⁻¹ Xᵢ)` and `det (1 - T ^ (-(n + 1)) X₀ ⋯ Xₙ)` are units, because the characteristic polynomials are
monic. So `reducedDet_dual` applies there. The identity has its terms in the Laurent polynomials, which embed in the
ring of fractions, and `T = 1` gives the result.
-/

set_option autoImplicit false

namespace TwistedTorsion

open ClosedBraid
open scoped TensorProduct

variable {R A : Type*} [CommRing R] [AddCommGroup A] [Module R A] {n : ℕ}

/-- **The duality identity** for the tuples `X` and `X'`. -/
def DualityIdentity (w : Word n) (X X' : Fin (n + 1) → (Module.End R A)ˣ) : Prop :=
  (-1) ^ Module.finrank R A * (reducedDet w X' * LinearMap.det (1 - (X 0 : Module.End R A)) *
      LinearMap.det (twistedBurau w X)) =
    (-1) ^ (n * Module.finrank R A) * (LinearMap.det ((total X : (Module.End R A)ˣ) : Module.End R A) *
      reducedDet w X * LinearMap.det (1 - (X' 0 : Module.End R A)))

theorem total_dual {B : A →ₗ[R] A →ₗ[R] R} : ∀ {m : ℕ} {Y Y' : Fin m → (Module.End R A)ˣ}, IsDualTuple B Y Y' →
    ∀ a b, B (total Y' • a) (total Y • b) = B a b
  | 0, _, _, _, a, b => by simp [total]
  | m + 1, Y, Y', h, a, b => by
    rw [total_succ, total_succ, mul_smul, mul_smul, h 0, total_dual fun i => h i.succ]

/-- The identity when the numbers `det (1 - Xᵢ)` are units. -/
theorem dualityIdentity_of_isUnit [Module.Free R A] [Module.Finite R A] {B : A →ₗ[R] A →ₗ[R] R}
    (hB : Function.Surjective B.flip) {w : Word n} {X X' : Fin (n + 1) → (Module.End R A)ˣ} (h : IsDualTuple B X X')
    (hw : acts w X = X) (hw' : acts w X' = X') (hu : ∀ k, IsUnit (LinearMap.det (1 - (X k : Module.End R A))))
    (ht : IsUnit (LinearMap.det (1 - ((total X : (Module.End R A)ˣ) : Module.End R A)))) : DualityIdentity w X X' := by
  have h1 := reducedDet_dual hB h hw hw' hu
  have h2 := det_one_sub_dual hB (total_dual h)
  refine ht.mul_right_cancel ?_
  linear_combination LinearMap.det ((total X : (Module.End R A)ˣ) : Module.End R A) * h1 -
    reducedDet w X' * LinearMap.det (1 - (X 0 : Module.End R A)) * LinearMap.det (twistedBurau w X) * h2

section Along

variable {S A' : Type*} [CommRing S] [AddCommGroup A'] [Module S A'] {f : R →+* S} {j : A →ₛₗ[f] A'}

theorem Along.total : ∀ {m : ℕ} {X : Fin m → (Module.End R A)ˣ} {X' : Fin m → (Module.End S A')ˣ},
    (∀ k, Along j (X k) (X' k)) → Along j (total X) (total X')
  | 0, _, _, _ => fun a => by simp [ClosedBraid.total]
  | m + 1, X, X', h => fun a => by
    rw [total_succ, total_succ, mul_smul, mul_smul, h 0, Along.total fun k => h k.succ]

variable {κ : Type*} [Fintype κ] [DecidableEq κ] (b : Module.Basis κ R A) (b' : Module.Basis κ S A')
  {X X' : Fin (n + 1) → (Module.End R A)ˣ} {Y Y' : Fin (n + 1) → (Module.End S A')ˣ}

theorem dualityIdentity_along [Nontrivial S] (hj : ∀ i, j (b i) = b' i) (h : ∀ k, Along j (X k) (Y k))
    (h' : ∀ k, Along j (X' k) (Y' k)) (w : Word n) (H : DualityIdentity w X X') : DualityIdentity w Y Y' := by
  have : Nontrivial R := f.domain_nontrivial
  have hr : Module.finrank S A' = Module.finrank R A := by
    rw [Module.finrank_eq_nat_card_basis b, Module.finrank_eq_nat_card_basis b']
  have H1 := congrArg f H
  rw [DualityIdentity, reducedDet_along b b' hj h', reducedDet_along b b' hj h, det_twistedBurau_along b b' hj h,
    det_one_sub_along b b' hj (h 0), det_one_sub_along b b' hj (h' 0), hr,
    det_along b b' hj fun a => (Along.total h a).symm]
  simpa only [map_mul, map_pow, map_neg, map_one] using H1

theorem dualityIdentity_of_along (hf : Function.Injective f) (hj : ∀ i, j (b i) = b' i)
    (h : ∀ k, Along j (X k) (Y k)) (h' : ∀ k, Along j (X' k) (Y' k)) (w : Word n) (H : DualityIdentity w Y Y') :
    DualityIdentity w X X' := by
  rcases subsingleton_or_nontrivial R with hR | hR
  · exact Subsingleton.elim (α := R) _ _
  have : Nontrivial S := hf.nontrivial
  have hr : Module.finrank S A' = Module.finrank R A := by
    rw [Module.finrank_eq_nat_card_basis b, Module.finrank_eq_nat_card_basis b']
  rw [DualityIdentity, reducedDet_along b b' hj h', reducedDet_along b b' hj h, det_twistedBurau_along b b' hj h,
    det_one_sub_along b b' hj (h 0), det_one_sub_along b b' hj (h' 0), hr,
    det_along b b' hj fun a => (Along.total h a).symm] at H
  refine hf ?_
  simpa only [map_mul, map_pow, map_neg, map_one] using H

end Along

section Scale

variable (S : Type*) [CommRing S] [Algebra R S]

/-- `(c, X) ↦ c X` on `S ⊗ A`. -/
noncomputable def scaleHom : Sˣ × (Module.End R A)ˣ →* (Module.End S (S ⊗[R] A))ˣ where
  toFun p := Units.map (algebraMap S (Module.End S (S ⊗[R] A))).toMonoidHom p.1 *
    Units.map (Module.End.baseChangeHom R S A).toRingHom.toMonoidHom p.2
  map_one' := by simp
  map_mul' p q := by
    rw [Prod.fst_mul, Prod.snd_mul, map_mul, map_mul]
    have : Commute (Units.map (algebraMap S (Module.End S (S ⊗[R] A))).toMonoidHom q.1)
        (Units.map (Module.End.baseChangeHom R S A).toRingHom.toMonoidHom p.2) :=
      Units.ext (Algebra.commutes q.1.1 _)
    exact this.mul_mul_mul_comm _ _

theorem scaleHom_val (p : Sˣ × (Module.End R A)ˣ) : ((scaleHom S p : (Module.End S (S ⊗[R] A))ˣ) :
    Module.End S (S ⊗[R] A)) = (p.1 : S) • (p.2 : Module.End R A).baseChange S := by
  refine LinearMap.ext fun v => ?_
  rfl

theorem scaleHom_tmul (p : Sˣ × (Module.End R A)ˣ) (s : S) (a : A) :
    scaleHom S p • (s ⊗ₜ[R] a) = ((p.1 : S) * s) ⊗ₜ (p.2 • a) := by
  have h : scaleHom S p • (s ⊗ₜ[R] a) = ((p.1 : S) • (p.2 : Module.End R A).baseChange S) (s ⊗ₜ a) :=
    LinearMap.congr_fun (scaleHom_val S p) _
  rw [h]; simp [TensorProduct.smul_tmul']; rfl

variable {S}

/-- The map `S ⊗ A → S' ⊗ A`. -/
noncomputable def tmap {S' : Type*} [CommRing S'] [Algebra R S'] (g : S →ₐ[R] S') :
    S ⊗[R] A →ₛₗ[(g : S →+* S')] S' ⊗[R] A where
  toFun := TensorProduct.map g.toLinearMap LinearMap.id
  map_add' := map_add _
  map_smul' s v := by
    induction v with
    | zero => simp
    | tmul s' a => simp [TensorProduct.smul_tmul']
    | add x y hx hy => rw [smul_add, map_add, hx, hy, map_add, smul_add]

theorem tmap_along {S' : Type*} [CommRing S'] [Algebra R S'] (g : S →ₐ[R] S') (c : Sˣ) (X : (Module.End R A)ˣ) :
    Along (tmap (A := A) g) (scaleHom S (c, X)) (scaleHom S' (Units.map (g : S →* S') c, X)) := fun v => by
  induction v with
  | zero => simp
  | tmul s a =>
    rw [scaleHom_tmul]
    show TensorProduct.map g.toLinearMap LinearMap.id _ =
      _ • TensorProduct.map g.toLinearMap LinearMap.id _
    rw [TensorProduct.map_tmul, TensorProduct.map_tmul, scaleHom_tmul]
    simp
  | add x y hx hy => rw [smul_add, map_add, hx, hy, map_add, smul_add]

theorem tmap_basis {κ : Type*} (b : Module.Basis κ R A) {S' : Type*} [CommRing S'] [Algebra R S'] (g : S →ₐ[R] S')
    (i : κ) : tmap (A := A) g (b.baseChange S i) = b.baseChange S' i := by
  show TensorProduct.map g.toLinearMap LinearMap.id _ = _
  simp

theorem acts_const {G : Type*} [CommGroup G] (w : Word n) (c : G) : acts w (fun _ => c) = fun _ => c :=
  funext (colour_acts (MonoidHom.id G) w (fun _ => c) (fun _ => c)
    fun k => by rw [map_final (fun _ : Unit => c) w fun _ => ()]; rfl)

theorem acts_scaleHom {w : Word n} {X : Fin (n + 1) → (Module.End R A)ˣ} (hX : acts w X = X) (c : Sˣ) :
    acts w (fun k => scaleHom S (c, X k)) = fun k => scaleHom S (c, X k) := by
  have h3 : acts w (fun k => (c, X k)) = fun k => (c, X k) := funext fun k => Prod.ext
    ((congrFun (map_acts (MonoidHom.fst Sˣ (Module.End R A)ˣ) w fun k => (c, X k)) k).symm.trans
      (congrFun (acts_const w c) k))
    ((congrFun (map_acts (MonoidHom.snd Sˣ (Module.End R A)ˣ) w fun k => (c, X k)) k).symm.trans (congrFun hX k))
  have h4 := map_acts (scaleHom S) w fun k => (c, X k)
  rw [h3] at h4
  exact h4

theorem total_scaleHom {m : ℕ} (X : Fin m → (Module.End R A)ˣ) (c : Sˣ) :
    total (fun k => scaleHom S (c, X k)) = scaleHom S (c ^ m, total X) := by
  rw [map_total (scaleHom S) fun k => (c, X k)]
  congr 1
  refine Prod.ext ?_ ?_
  · refine (map_total (MonoidHom.fst Sˣ (Module.End R A)ˣ) fun k => (c, X k)).symm.trans ?_
    show total (fun _ => c) = c ^ m
    simp [total]
  · exact (map_total (MonoidHom.snd Sˣ (Module.End R A)ˣ) fun k => (c, X k)).symm

/-- The form on `S ⊗ A`. -/
noncomputable def formUp (S : Type*) [CommRing S] [Algebra R S] (B : A →ₗ[R] A →ₗ[R] R) :
    (S ⊗[R] A) →ₗ[S] (S ⊗[R] A) →ₗ[S] S := LinearMap.BilinForm.baseChange S B

theorem formUp_tmul (B : A →ₗ[R] A →ₗ[R] R) (s s' : S) (a a' : A) :
    formUp S B (s ⊗ₜ a) (s' ⊗ₜ a') = s' * s * algebraMap R S (B a a') := by
  rw [formUp, LinearMap.BilinForm.baseChange_tmul, Algebra.smul_def]
  ring

theorem formUp_dual {B : A →ₗ[R] A →ₗ[R] R} {X X' : Fin n → (Module.End R A)ˣ} (h : IsDualTuple B X X') (c : Sˣ) :
    IsDualTuple (formUp S B) (fun k => scaleHom S (c⁻¹, X k)) fun k => scaleHom S (c, X' k) := by
  intro k v v'
  induction v with
  | zero => simp
  | add x y hx hy => rw [smul_add, map_add, LinearMap.add_apply, hx, hy, map_add, LinearMap.add_apply]
  | tmul s a =>
    induction v' with
    | zero => simp
    | add x y hx hy => rw [smul_add, map_add, hx, hy, map_add]
    | tmul s' a' =>
      rw [scaleHom_tmul, scaleHom_tmul, formUp_tmul, formUp_tmul, h k]
      linear_combination (s * s' * algebraMap R S (B a a')) * c.inv_mul

theorem formUp_flip_surjective {κ : Type*} [Fintype κ] [DecidableEq κ] (b : Module.Basis κ R A) {B : A →ₗ[R] A →ₗ[R] R}
    (hB : Function.Surjective B.flip) : Function.Surjective (formUp S B).flip := fun l => by
  have h : ∀ i, ∃ d, ∀ k, B (b k) d = if k = i then 1 else 0 := fun i => by
    obtain ⟨d, hd⟩ := hB (b.coord i)
    refine ⟨d, fun k => (LinearMap.congr_fun hd (b k)).trans ?_⟩
    rw [Module.Basis.coord_apply, Module.Basis.repr_self, Finsupp.single_apply]
  choose d hd using h
  refine ⟨∑ i, l (1 ⊗ₜ b i) • (1 ⊗ₜ d i), (b.baseChange S).ext fun k => ?_⟩
  rw [Module.Basis.baseChange_apply, LinearMap.flip_apply, map_sum]
  simp only [map_smul, formUp_tmul, hd]
  simp

variable {κ : Type*} [Fintype κ] [DecidableEq κ] (b : Module.Basis κ R A) {S' : Type*} [CommRing S'] [Algebra R S']
  (g : S →ₐ[R] S') {c : Sˣ} {c' : S'ˣ} (hc : Units.map (g : S →* S') c = c') {X X' : Fin (n + 1) → (Module.End R A)ˣ}
  (w : Word n)

include hc in
private theorem along_const (X : Fin (n + 1) → (Module.End R A)ˣ) (k : Fin (n + 1)) :
    Along (tmap (A := A) g) (scaleHom S (c, X k)) (scaleHom S' (c', X k)) := hc ▸ tmap_along g c (X k)

include hc in
private theorem along_const_inv (X : Fin (n + 1) → (Module.End R A)ˣ) (k : Fin (n + 1)) :
    Along (tmap (A := A) g) (scaleHom S (c⁻¹, X k)) (scaleHom S' (c'⁻¹, X k)) := by
  have := tmap_along g c⁻¹ (X k)
  rwa [map_inv, hc] at this

include b hc in
private theorem identity_up [Nontrivial S']
    (H : DualityIdentity w (fun k => scaleHom S (c⁻¹, X k)) fun k => scaleHom S (c, X' k)) :
    DualityIdentity w (fun k => scaleHom S' (c'⁻¹, X k)) fun k => scaleHom S' (c', X' k) :=
  dualityIdentity_along (b.baseChange S) (b.baseChange S') (tmap_basis b g) (along_const_inv g hc X)
    (along_const g hc X') w H

include b hc in
private theorem identity_down (hg : Function.Injective g)
    (H : DualityIdentity w (fun k => scaleHom S' (c'⁻¹, X k)) fun k => scaleHom S' (c', X' k)) :
    DualityIdentity w (fun k => scaleHom S (c⁻¹, X k)) fun k => scaleHom S (c, X' k) :=
  dualityIdentity_of_along (b.baseChange S) (b.baseChange S') hg (tmap_basis b g) (along_const_inv g hc X)
    (along_const g hc X') w H

include b in
private theorem identity_one
    (H : DualityIdentity w (fun k => scaleHom R ((1 : Rˣ)⁻¹, X k)) fun k => scaleHom R ((1 : Rˣ), X' k)) :
    DualityIdentity w X X' := by
  refine dualityIdentity_of_along (f := RingHom.id R) (j := TensorProduct.mk R R A 1) b (b.baseChange R)
    Function.injective_id (fun i => (Module.Basis.baseChange_apply R b i).symm) (fun k a => ?_) (fun k a => ?_) w H <;>
  · show _ = _ • ((1 : R) ⊗ₜ[R] a)
    rw [scaleHom_tmul]; simp

end Scale

section Parameter

open Polynomial LaurentPolynomial

variable [Nontrivial R]

/-- The total ring of fractions of `R[T]`. -/
private abbrev Frac (R : Type*) [CommRing R] := FractionRing R[X]

/-- The parameter as a unit. -/
private noncomputable def par (R : Type*) [CommRing R] [Nontrivial R] : (Frac R)ˣ :=
  (IsLocalization.map_units (Frac R) (⟨X, monic_X.mem_nonZeroDivisors⟩ : nonZeroDivisors R[X])).unit

private theorem par_val : ((par R : (Frac R)ˣ) : Frac R) = algebraMap R[X] (Frac R) X := rfl

private theorem isUnit_det [Module.Free R A] [Module.Finite R A] {m : ℕ} (hm : 0 < m) (Y : (Module.End R A)ˣ) :
    IsUnit (LinearMap.det (1 - ((scaleHom (Frac R) (((par R)⁻¹) ^ m, Y) : (Module.End (Frac R) (Frac R ⊗[R] A))ˣ) :
      Module.End (Frac R) (Frac R ⊗[R] A)))) := by
  set c : (Frac R)ˣ := par R ^ m with hc
  set F := (Y : Module.End R A).baseChange (Frac R) with hF
  have h1 : 1 - ((scaleHom (Frac R) (((par R)⁻¹) ^ m, Y) : (Module.End (Frac R) (Frac R ⊗[R] A))ˣ) :
      Module.End (Frac R) (Frac R ⊗[R] A)) =
      ((c⁻¹ : (Frac R)ˣ) : Frac R) • (algebraMap (Frac R) (Module.End (Frac R) (Frac R ⊗[R] A)) c - F) := by
    refine LinearMap.ext fun v => ?_
    rw [scaleHom_val, inv_pow]
    show v - ((c⁻¹ : (Frac R)ˣ) : Frac R) • F v = ((c⁻¹ : (Frac R)ˣ) : Frac R) • ((c : Frac R) • v - F v)
    rw [smul_sub, smul_smul, Units.inv_mul, one_smul]
  have h2 : F.charpoly.eval (c : Frac R) =
      algebraMap R[X] (Frac R) (Polynomial.expand R m (Y : Module.End R A).charpoly) := by
    rw [hF, LinearMap.charpoly_baseChange, eval_map_algebraMap, hc, Units.val_pow_eq_pow_val, par_val, ← map_pow,
      aeval_algebraMap_apply]
    rfl
  rw [h1, LinearMap.det_smul, ← LinearMap.eval_charpoly, h2]
  exact ((c⁻¹).isUnit.pow _).mul (IsLocalization.map_units (Frac R)
    (⟨_, ((LinearMap.charpoly_monic _).expand hm).mem_nonZeroDivisors⟩ : nonZeroDivisors R[X]))

/-- The embedding of the Laurent polynomials. -/
private noncomputable def emb (R : Type*) [CommRing R] [Nontrivial R] : R[T;T⁻¹] →ₐ[R] Frac R where
  toRingHom := LaurentPolynomial.eval₂ (algebraMap R (Frac R)) (par R)
  commutes' r := by
    show LaurentPolynomial.eval₂ _ _ (LaurentPolynomial.C r) = _
    simp

private theorem emb_toLaurent (p : R[X]) : emb R (toLaurent p) = algebraMap R[X] (Frac R) p := by
  show LaurentPolynomial.eval₂ _ _ _ = _
  rw [LaurentPolynomial.eval₂_toLaurent, par_val, ← aeval_def, aeval_algebraMap_apply, aeval_X_left_apply]

private theorem emb_injective : Function.Injective (emb R) := by
  refine (injective_iff_map_eq_zero _).2 fun p hp => ?_
  obtain ⟨m, q, hq⟩ := p.exists_T_pow
  have h1 := emb_toLaurent q
  rw [hq, map_mul, hp, zero_mul] at h1
  have h2 : q = 0 := IsLocalization.injective (Frac R) le_rfl (h1.symm.trans (map_zero _).symm)
  rw [h2, map_zero] at hq
  have h3 := congrArg (· * T (-m : ℤ)) hq
  beta_reduce at h3
  rw [zero_mul, mul_assoc, ← T_add, add_neg_cancel, T_zero, mul_one] at h3
  exact h3.symm

/-- The value at `T = 1`. -/
private noncomputable def one (R : Type*) [CommRing R] : R[T;T⁻¹] →ₐ[R] R where
  toRingHom := LaurentPolynomial.eval₂ (RingHom.id R) 1
  commutes' r := by
    show LaurentPolynomial.eval₂ _ _ (LaurentPolynomial.C r) = _
    simp

/-- The variable as a unit of the Laurent polynomials. -/
private noncomputable def var (R : Type*) [CommRing R] : R[T;T⁻¹]ˣ where
  val := T 1
  inv := T (-1)
  val_inv := by rw [← T_add]; simp
  inv_val := by rw [← T_add]; simp

private theorem emb_var : Units.map (emb R : R[T;T⁻¹] →* Frac R) (var R) = par R := Units.ext <| by
  show emb R (T 1) = _
  rw [par_val, ← emb_toLaurent, toLaurent_X]

omit [Nontrivial R] in
private theorem one_var : Units.map (one R : R[T;T⁻¹] →* R) (var R) = 1 := Units.ext <| by
  show LaurentPolynomial.eval₂ (RingHom.id R) 1 (T 1) = 1
  simp

end Parameter

/-- **Duality for closed braids over a commutative ring.** The form `B` is perfect, the tuples `X` and `X'` are dual, and
the word `w` fixes both. -/
theorem dualityIdentity [Module.Free R A] [Module.Finite R A] {B : A →ₗ[R] A →ₗ[R] R}
    (hB : Function.Surjective B.flip) {w : Word n} {X X' : Fin (n + 1) → (Module.End R A)ˣ} (h : IsDualTuple B X X')
    (hw : acts w X = X) (hw' : acts w X' = X') : DualityIdentity w X X' := by
  rcases subsingleton_or_nontrivial R with hR | hR
  · exact Subsingleton.elim (α := R) _ _
  let b := Module.finBasis R A
  have hK : DualityIdentity w (fun k => scaleHom (Frac R) ((par R)⁻¹, X k)) fun k => scaleHom (Frac R) (par R, X' k) :=
    dualityIdentity_of_isUnit (formUp_flip_surjective b hB) (formUp_dual h (par R)) (acts_scaleHom hw _)
      (acts_scaleHom hw' _) (fun k => by simpa using isUnit_det one_pos (X k)) (by
        rw [total_scaleHom]; exact isUnit_det n.succ_pos _)
  exact identity_one b w (identity_up b (one R) one_var w (identity_down b (emb R) emb_var w emb_injective hK))

end TwistedTorsion
