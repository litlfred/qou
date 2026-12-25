import HeckeTemperleyLieb.BraidGroup
import MathlibExt.QuasitriangularYangBaxter
import Mathlib.Algebra.Category.ModuleCat.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# A Yang–Baxter operator makes the braid group act on every tensor power

Let `V` be any module over a commutative ring `K` and `c` an invertible endomorphism of `V ⊗ V`
with the braid relation `(c ⊗ 1)(1 ⊗ c)(c ⊗ 1) = (1 ⊗ c)(c ⊗ 1)(1 ⊗ c)` on `(V ⊗ V) ⊗ V`.
Then `σ_i ↦ c` on the factors `i, i+1` is a homomorphism from the braid group on `n + 1` strands
to `GL(V^{⊗(n+1)})` [kassel1995, Ch. X.6]. Nothing is assumed on `V`: no basis, no finiteness.

* `TPow K V n`: the left-nested tensor power, `TPow 0 = K`, `TPow (n+1) = TPow n ⊗ V`.
* `ext1`, `last`: an endomorphism of `W` acting on `W ⊗ V`, and one of `V ⊗ V` acting on the last
  two factors of `(W ⊗ V) ⊗ V`.
* `strand_far`, `strand_braid`: the two Artin relations.
* `braidAction`: the homomorphism; `braidAction_σ` its value on generators.
* `quasitriangularBraidAction`: the case `c = P ∘ ρ(R)` of a quasitriangular `(Δ, R)` with `R` a
  unit and `ρ : A → End V` any representation.

-- Ref: [kassel1995] Kassel, "Quantum Groups", §VIII.3 and Ch. X.6
-/

namespace HeckeTemperleyLieb.YangBaxterBraidAction

open TensorProduct QOU.MathlibExt.Braid

universe u

variable {K : Type u} [CommRing K] {V : Type u} [AddCommGroup V] [Module K V]

section Step

variable (V) in
/-- `f ↦ f ⊗ 1`, acting on `W ⊗ V`. -/
noncomputable def ext1 (W : Type u) [AddCommGroup W] [Module K W] :
    Module.End K W →ₐ[K] Module.End K (W ⊗[K] V) :=
  Module.End.rTensorAlgHom K W V

/-- Conjugation of endomorphisms by a linear equivalence, as an algebra map. -/
noncomputable def conjHom {M N : Type*} [AddCommMonoid M] [Module K M] [AddCommMonoid N]
    [Module K N] (e : M ≃ₗ[K] N) : Module.End K M →ₐ[K] Module.End K N :=
  AlgHom.ofLinearMap e.conj.toLinearMap (LinearMap.ext e.apply_symm_apply)
    fun f _ => LinearMap.ext fun _ => congrArg (fun y => e (f y)) (e.symm_apply_apply _).symm

/-- `c ↦ 1 ⊗ c`, acting on the last two factors of `(W ⊗ V) ⊗ V`. -/
noncomputable def last (W : Type u) [AddCommGroup W] [Module K W] :
    Module.End K (V ⊗[K] V) →ₐ[K] Module.End K ((W ⊗[K] V) ⊗[K] V) :=
  (conjHom (TensorProduct.assoc K W V V).symm).comp
    (Module.End.lTensorAlgHom K (V ⊗[K] V) W)

variable (W : Type u) [AddCommGroup W] [Module K W]

lemma ext1_tmul (f : Module.End K W) (w : W) (x : V) : ext1 V W f (w ⊗ₜ x) = f w ⊗ₜ x := rfl

lemma last_tmul (c : Module.End K (V ⊗[K] V)) (w : W) (x y : V) :
    last W c ((w ⊗ₜ x) ⊗ₜ y) = (TensorProduct.assoc K W V V).symm (w ⊗ₜ c (x ⊗ₜ y)) := rfl

/-- Operators on `W` commute with operators on the last two factors of `(W ⊗ V) ⊗ V`. -/
lemma ext1_ext1_commute_last (f : Module.End K W) (c : Module.End K (V ⊗[K] V)) :
    Commute (ext1 V (W ⊗[K] V) (ext1 V W f)) (last W c) := by
  refine TensorProduct.ext_threefold fun w x y => ?_
  simp only [Module.End.mul_apply, last_tmul, ext1_tmul]
  induction c (x ⊗ₜ y) using TensorProduct.induction_on with
  | zero => simp only [tmul_zero, map_zero]
  | tmul a b => rfl
  | add a b ha hb => simp only [tmul_add, map_add, ha, hb]

/-- `c` on the first two factors of `(V ⊗ V) ⊗ V`. -/
noncomputable abbrev leg12 : Module.End K (V ⊗[K] V) →ₐ[K] Module.End K ((V ⊗[K] V) ⊗[K] V) :=
  ext1 V (V ⊗[K] V)

/-- `c` on the last two factors of `(V ⊗ V) ⊗ V`. -/
noncomputable abbrev leg23 : Module.End K (V ⊗[K] V) →ₐ[K] Module.End K ((V ⊗[K] V) ⊗[K] V) :=
  last V

/-- `(((w ⊗ x) ⊗ y) ⊗ z) ↦ w ⊗ ((x ⊗ y) ⊗ z)`. -/
noncomputable def reassoc :
    ((W ⊗[K] V) ⊗[K] V) ⊗[K] V ≃ₗ[K] W ⊗[K] ((V ⊗[K] V) ⊗[K] V) :=
  (TensorProduct.congr (TensorProduct.assoc K W V V) (LinearEquiv.refl K V)).trans
    (TensorProduct.assoc K W (V ⊗[K] V) V)

/-- `End ((V ⊗ V) ⊗ V)` acting on the last three factors. -/
noncomputable def last3 :
    Module.End K ((V ⊗[K] V) ⊗[K] V) →ₐ[K] Module.End K (((W ⊗[K] V) ⊗[K] V) ⊗[K] V) :=
  (conjHom (reassoc (K := K) (V := V) W).symm).comp
    (Module.End.lTensorAlgHom K ((V ⊗[K] V) ⊗[K] V) W)

lemma last3_tmul (g : Module.End K ((V ⊗[K] V) ⊗[K] V)) (w : W) (x y z : V) :
    last3 W g (((w ⊗ₜ x) ⊗ₜ y) ⊗ₜ z) = (reassoc W).symm (w ⊗ₜ g ((x ⊗ₜ y) ⊗ₜ z)) := rfl

lemma ext4 {f g : Module.End K (((W ⊗[K] V) ⊗[K] V) ⊗[K] V)}
    (h : ∀ w x y z, f (((w ⊗ₜ x) ⊗ₜ y) ⊗ₜ z) = g (((w ⊗ₜ x) ⊗ₜ y) ⊗ₜ z)) : f = g :=
  TensorProduct.ext_fourfold h

lemma last3_leg12 (c : Module.End K (V ⊗[K] V)) :
    last3 W (leg12 c) = ext1 V _ (last W c) := by
  refine ext4 W fun w x y z => ?_
  rw [last3_tmul, ext1_tmul]
  change _ = last W c ((w ⊗ₜ x) ⊗ₜ y) ⊗ₜ z
  rw [last_tmul]
  induction c (x ⊗ₜ y) using TensorProduct.induction_on with
  | zero => simp only [zero_tmul, tmul_zero, map_zero]
  | tmul a b => rfl
  | add a b ha hb => simp only [tmul_add, add_tmul, map_add, ha, hb]

lemma last3_leg23 (c : Module.End K (V ⊗[K] V)) :
    last3 W (leg23 c) = last (W ⊗[K] V) c := by
  refine ext4 W fun w x y z => ?_
  rw [last3_tmul, last_tmul, last_tmul]
  induction c (y ⊗ₜ z) using TensorProduct.induction_on with
  | zero => simp only [tmul_zero, map_zero]
  | tmul a b => rfl
  | add a b ha hb => simp only [tmul_add, map_add, ha, hb]

/-- The braid relation on the last three factors of `((W ⊗ V) ⊗ V) ⊗ V`. -/
lemma last_braid {c : Module.End K (V ⊗[K] V)}
    (hc : leg12 c * leg23 c * leg12 c = leg23 c * leg12 c * leg23 c) :
    ext1 V _ (last W c) * last (W ⊗[K] V) c * ext1 V _ (last W c) =
      last (W ⊗[K] V) c * ext1 V _ (last W c) * last (W ⊗[K] V) c := by
  have h := congrArg (last3 W) hc
  simpa only [map_mul, last3_leg12, last3_leg23] using h

end Step

/-- The braid relation `(c ⊗ 1)(1 ⊗ c)(c ⊗ 1) = (1 ⊗ c)(c ⊗ 1)(1 ⊗ c)` on `(V ⊗ V) ⊗ V`. -/
def IsBraiding (c : Module.End K (V ⊗[K] V)) : Prop :=
  leg12 c * leg23 c * leg12 c = leg23 c * leg12 c * leg23 c

/-! ### Tensor powers and strand operators -/

variable (K V) in
/-- `V^{⊗n}`, left-nested: `TPow 0 = K`, `TPow (n+1) = TPow n ⊗ V`. -/
noncomputable def TPow : ℕ → ModuleCat.{u} K
  | 0 => ModuleCat.of K K
  | n + 1 => ModuleCat.of K (TPow n ⊗[K] V)

/-- `c` acting on the factors `i, i+1` of `V^{⊗(n+2)}`, `0 ≤ i ≤ n`, counted from the left. -/
noncomputable def strand (c : Module.End K (V ⊗[K] V)) :
    (n : ℕ) → ℕ → Module.End K (TPow K V (n + 2))
  | 0, _ => last (TPow K V 0) c
  | n + 1, i => if i = n + 1 then last (TPow K V (n + 1)) c else ext1 V (TPow K V (n + 2)) (strand c n i)

lemma strand_top (c : Module.End K (V ⊗[K] V)) (n : ℕ) :
    strand c n n = last (TPow K V n) c := by
  cases n with
  | zero => rfl
  | succ n => rw [strand, if_pos rfl]

lemma strand_succ (c : Module.End K (V ⊗[K] V)) {n i : ℕ} (h : i ≤ n) :
    strand c (n + 1) i = ext1 V (TPow K V (n + 2)) (strand c n i) := by
  rw [strand, if_neg (by omega)]

/-- Far strands commute. -/
theorem strand_far (c d : Module.End K (V ⊗[K] V)) {n i j : ℕ} (hij : i + 2 ≤ j) (hj : j ≤ n) :
    Commute (strand c n i) (strand d n j) := by
  induction n with
  | zero => omega
  | succ n ih =>
    rcases Nat.lt_or_ge n j with h | h
    · obtain rfl : j = n + 1 := by omega
      obtain ⟨n, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
      rw [strand_top, strand_succ c (by omega), strand_succ c (by omega)]
      exact ext1_ext1_commute_last (TPow K V (n + 2)) (strand c n i) d
    · rw [strand_succ c (by omega), strand_succ d h]
      exact (ih h).map (ext1 V (TPow K V (n + 2)))

/-- Adjacent strands satisfy the braid relation. -/
theorem strand_braid {c : Module.End K (V ⊗[K] V)}
    (hc : IsBraiding c) {n i : ℕ} (hi : i + 1 ≤ n) :
    strand c n i * strand c n (i + 1) * strand c n i =
      strand c n (i + 1) * strand c n i * strand c n (i + 1) := by
  induction n with
  | zero => omega
  | succ n ih =>
    rcases Nat.lt_or_ge n (i + 1) with h | h
    · obtain rfl : i = n := by omega
      rw [strand_top, strand_succ c le_rfl, strand_top]
      exact last_braid (TPow K V i) hc
    · rw [strand_succ c (by omega), strand_succ c h]
      have e := congrArg (ext1 V (TPow K V (n + 2))) (ih h)
      rw [map_mul, map_mul, map_mul, map_mul] at e
      exact e

lemma strand_mul (c d : Module.End K (V ⊗[K] V)) (n i : ℕ) :
    strand (c * d) n i = strand c n i * strand d n i := by
  induction n with
  | zero => exact map_mul (last (TPow K V 0)) c d
  | succ n ih =>
    rw [strand, strand, strand]
    split_ifs
    · exact map_mul (last (TPow K V (n + 1))) c d
    · rw [ih, map_mul]

lemma strand_one (n i : ℕ) : strand (1 : Module.End K (V ⊗[K] V)) n i = 1 := by
  induction n with
  | zero => exact map_one (last (TPow K V 0))
  | succ n ih =>
    rw [strand]
    split_ifs
    · exact map_one (last (TPow K V (n + 1)))
    · rw [ih, map_one]

/-- The strand operator of an invertible `c`, as a unit. -/
noncomputable def strandUnit (c : (Module.End K (V ⊗[K] V))ˣ) (n i : ℕ) :
    (Module.End K (TPow K V (n + 2)))ˣ where
  val := strand (c : Module.End K (V ⊗[K] V)) n i
  inv := strand ((c⁻¹ : (Module.End K (V ⊗[K] V))ˣ) : Module.End K (V ⊗[K] V)) n i
  val_inv := by rw [← strand_mul, c.mul_inv, strand_one]
  inv_val := by rw [← strand_mul, c.inv_mul, strand_one]

/-- **The braid group action** `B_{n+2} → GL(V^{⊗(n+2)})`, `σ_i ↦ c` on the factors `i, i+1`, of
an invertible operator `c` with the braid relation [kassel1995, Ch. X.6]. (`BraidGroup (n+1)` is
the braid group on `n + 2` strands; on fewer strands the group is trivial.) -/
noncomputable def braidAction (c : (Module.End K (V ⊗[K] V))ˣ)
    (hc : IsBraiding (c : Module.End K (V ⊗[K] V))) (n : ℕ) :
    BraidGroup (n + 1) →* (Module.End K (TPow K V (n + 2)))ˣ :=
  PresentedGroup.toGroup (f := fun i : Fin (n + 1) => strandUnit c n i) (by
    rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
    · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      rw [mul_inv_eq_one, mul_inv_eq_iff_eq_mul]
      exact Units.ext (strand_far (c : Module.End K (V ⊗[K] V)) c hij (by omega)).eq
    · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      rw [mul_inv_eq_one]
      exact Units.ext (strand_braid hc (by omega)))

theorem braidAction_σ (c : (Module.End K (V ⊗[K] V))ˣ)
    (hc : IsBraiding (c : Module.End K (V ⊗[K] V))) (n : ℕ) (i : Fin (n + 1)) :
    ((braidAction c hc n (σ i) : (Module.End K (TPow K V (n + 2)))ˣ) :
      Module.End K (TPow K V (n + 2))) = strand (c : Module.End K (V ⊗[K] V)) n i := by
  have h : braidAction c hc n (σ i) = strandUnit c n i := PresentedGroup.toGroup.of _
  rw [h]; rfl

/-! ### From a solution of the Yang–Baxter equation -/

section YangBaxter

open Quasitriangular

variable {A : Type*} [Ring A] [Algebra K A]

/-- `Ř = P ∘ ρ(R)` on `V ⊗ V`. -/
noncomputable def rCheckOf (ρ : A →ₐ[K] Module.End K V) (R : A ⊗[K] A) :
    Module.End K (V ⊗[K] V) :=
  (TensorProduct.comm K V V).toLinearMap * endTensor V V (Algebra.TensorProduct.map ρ ρ R)

lemma leg12_rCheckOf (ρ : A →ₐ[K] Module.End K V) (R : A ⊗[K] A) :
    leg12 (rCheckOf ρ R) = flip12 K V * act3 ρ (r12 R) := by
  have h : leg12 (endTensor V V (Algebra.TensorProduct.map ρ ρ R)) = act3 ρ (r12 R) := by
    induction R using TensorProduct.induction_on with
    | zero => simp only [r12, map_zero, zero_tmul]
    | tmul a b =>
      refine TensorProduct.ext_threefold fun x y z => ?_
      rw [r12, act3_tmul, map_one]; rfl
    | add x y hx hy => simp only [r12, map_add, add_tmul] at hx hy ⊢; rw [hx, hy]
  rw [rCheckOf, map_mul, h]; rfl

lemma leg23_rCheckOf (ρ : A →ₐ[K] Module.End K V) (R : A ⊗[K] A) :
    leg23 (rCheckOf ρ R) = flip23 K V * act3 ρ (r23 R) := by
  have h : leg23 (endTensor V V (Algebra.TensorProduct.map ρ ρ R)) = act3 ρ (r23 R) := by
    induction R using TensorProduct.induction_on with
    | zero => simp only [r23, map_zero]
    | tmul a b =>
      refine TensorProduct.ext_threefold fun x y z => ?_
      change _ = act3 ρ ((1 ⊗ₜ a) ⊗ₜ b) _
      rw [act3_tmul, map_one]; rfl
    | add x y hx hy => simp only [r23, map_add] at hx hy ⊢; rw [hx, hy]
  rw [rCheckOf, map_mul, h]; rfl

/-- **Yang–Baxter gives the braid relation** for `Ř = P ∘ ρ(R)`. -/
theorem rCheckOf_braid (ρ : A →ₐ[K] Module.End K V) {R : A ⊗[K] A}
    (hYB : r12 R * r13 R * r23 R = r23 R * r13 R * r12 R) :
    IsBraiding (rCheckOf ρ R) := by
  rw [IsBraiding, leg12_rCheckOf, leg23_rCheckOf]
  refine braid_of_yang_baxter _ _ _ (act3 ρ (r13 R)) _ flip12_sq flip23_sq flip_braid
    (flip12_r13 ρ R) (flip12_r23 ρ R) (flip23_r12 ρ R) (flip23_r13 ρ R) ?_
  rw [← map_mul, ← map_mul, hYB, map_mul, map_mul]

lemma isUnit_comm : IsUnit ((TensorProduct.comm K V V).toLinearMap : Module.End K (V ⊗[K] V)) :=
  ⟨⟨_, (TensorProduct.comm K V V).toLinearMap, TensorProduct.ext' fun _ _ => rfl,
    TensorProduct.ext' fun _ _ => rfl⟩, rfl⟩

lemma isUnit_rCheckOf (ρ : A →ₐ[K] Module.End K V) {R : A ⊗[K] A} (hR : IsUnit R) :
    IsUnit (rCheckOf ρ R) :=
  isUnit_comm.mul ((hR.map (Algebra.TensorProduct.map ρ ρ).toRingHom).map (endTensor V V).toRingHom)

/-- **The braid group action of an invertible solution of the Yang–Baxter equation** on every
tensor power of every representation `ρ : A → End V`. -/
noncomputable def yangBaxterBraidAction (ρ : A →ₐ[K] Module.End K V) {R : A ⊗[K] A}
    (hR : IsUnit R) (hYB : r12 R * r13 R * r23 R = r23 R * r13 R * r12 R) (n : ℕ) :
    BraidGroup (n + 1) →* (Module.End K (TPow K V (n + 2)))ˣ :=
  braidAction (isUnit_rCheckOf ρ hR).unit (rCheckOf_braid ρ hYB) n

theorem yangBaxterBraidAction_σ (ρ : A →ₐ[K] Module.End K V) {R : A ⊗[K] A}
    (hR : IsUnit R) (hYB : r12 R * r13 R * r23 R = r23 R * r13 R * r12 R) (n : ℕ)
    (i : Fin (n + 1)) :
    ((yangBaxterBraidAction ρ hR hYB n (σ i) : (Module.End K (TPow K V (n + 2)))ˣ) :
      Module.End K (TPow K V (n + 2))) = strand (rCheckOf ρ R) n i :=
  braidAction_σ _ _ n i

/-- **The braid group action of a quasitriangular `(Δ, R)`**, `R` a unit, on `V^{⊗(n+2)}` for every
representation `ρ : A → End V` and every `n` [kassel1995, §VIII.3, Ch. X.6]. -/
noncomputable def quasitriangularBraidAction {Δ : A →ₐ[K] A ⊗[K] A} {R : A ⊗[K] A}
    (h : IsQuasitriangular Δ R) (hR : IsUnit R) (ρ : A →ₐ[K] Module.End K V) (n : ℕ) :
    BraidGroup (n + 1) →* (Module.End K (TPow K V (n + 2)))ˣ :=
  yangBaxterBraidAction ρ hR (yang_baxter h) n

end YangBaxter

end HeckeTemperleyLieb.YangBaxterBraidAction
