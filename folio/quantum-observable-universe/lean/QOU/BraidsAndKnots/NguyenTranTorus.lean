import QCalculus.QuantumTorusQDifference
import Mathlib.RingTheory.Ideal.Maps
import Mathlib.RingTheory.Ideal.Operations
import Mathlib.Algebra.Ring.Subring.Basic
import Mathlib.Tactic.LinearCombination

/-!
# Nguyen–Tran, Lemma 2.1, in the quantum torus itself

Nguyen–Tran, *The strong AJ conjecture for the figure 8 knot*, §2, Lemma 2.1, and the two lemmas of
Tran, *The strong AJ conjecture for cables of torus knots*, §2 (labels `AJ0` and `tM`; Nguyen–Tran
cite them as Lemmas 3.2 and 3.3) on which its proof rests. `NguyenTranLemma21.lean` proves the
deduction with Tran's two lemmas as hypotheses. Here all three are proved, for the objects of the
source.

## The objects

* `ℛ = k[t^{±1}]` (`Rt k`), with `k` any commutative ring; the source has `k = ℂ`.
* `𝒯` (`Torus k`) is the quantum torus `ℛ⟨M^{±1}, L^{±1}⟩ / (LM = t² ML)`, built as the skew Laurent
  ring `ℛ[M^{±1}][L^{±1}; σ]` with `σ(M) = t² M`.
* `𝔱` (`Tcl k`) is `k[M^{±1}][L^{±1}]`, and `eps : 𝒯 → 𝔱` sets `t = -1`.
* `inv : 𝒯 → 𝒯` and `invCl : 𝔱 → 𝔱` are the involutions `M^k L^l ↦ M^{-k} L^{-l}`.
* `𝒯` acts on functions `J : ℤ → ℛ` by `(M J)(n) = t^{2n} J(n)`, `(L J)(n) = J(n+1)` (`act`).
* `ℛ[M^{±1}]`, as a set of functions, is `n ↦ h(t, t^{2n})` for `h ∈ ℛ[M^{±1}]` (`evM`).
* `symCl` is `𝔱^σ`; `epsRec J` is the ideal `ε(𝒜^σ)` of `𝔱^σ`, where `𝒜^σ` is the set of
  `σ`-fixed `Q ∈ 𝒯` with `Q J = 0`; `aIdeal A` is `𝔭 = (A · 𝔱)^σ`.

## The argument

`mem_radical` is the step that replaces Tran's `AJ0`. If `Q ∈ 𝒜^σ` and `ε(Q)` divides `u^N` in `𝔱`
for a `σ`-fixed `u`, say `u^N = w ε(Q)`, then applying `σ` gives `u^N = σ(w) ε(Q)`, so
`u^{2N} = w σ(w) ε(Q)²`. The factor `w σ(w)` is `σ`-fixed, hence is `ε` of a `σ`-fixed element of
`𝒯`: replace each coefficient in `k` by the same constant in `k[t^{±1}]` (`lift`). So
`u^{2N} ∈ ε(𝒜^σ)`.

This does not use the symmetry `A(M⁻¹, L⁻¹) = ± M^a L^b A(M, L)` of the A-polynomial, nor that `𝔱`
is a domain; the source uses both. It also removes any condition on `m`: with `P J = h` and
`R = ∏ⱼ (L + L⁻¹ - t^{2kⱼ} - t^{-2kⱼ})` killing `h`, `ε(R) = (L + L⁻¹ - 2)^{s+1}`, the operator
`Q = P^s R^{m+1} P` works for every `m ≥ 0`. The source's `R^m P^{s+1}` has the factors in an
order for which `Q J = 0` does not follow; see `NguyenTranLemma21.lean`.

-- Ref: [nguyen-tran-2021] Lemma 2.1, §2, p. 3; [tran2014] Lemmas `AJ0`, `tM`, §2, pp. 4–5
-/

open LaurentPolynomial QuantumTorus SkewMonoidAlgebra

noncomputable section

namespace QOU.BraidsAndKnots.NguyenTranTorus

variable (k : Type*) [CommRing k]

/-- `ℛ = k[t^{±1}]`. -/
abbrev Rt := k[T;T⁻¹]

/-- `ℛ[M^{±1}]`, the coefficient ring of the torus. -/
abbrev Coef := (Rt k)[T;T⁻¹]

/-- `𝔱 = k[M^{±1}][L^{±1}]`. -/
abbrev Tcl := (k[T;T⁻¹])[T;T⁻¹]

variable {k}

/-- The variable of a Laurent polynomial ring, as a unit. -/
def tU (S : Type*) [CommRing S] : (S[T;T⁻¹])ˣ where
  val := T 1
  inv := T (-1)
  val_inv := by rw [← T_add]; simp
  inv_val := by rw [← T_add]; simp

theorem tU_zpow (S : Type*) [CommRing S] (n : ℤ) :
    ((tU S ^ n : (S[T;T⁻¹])ˣ) : S[T;T⁻¹]) = T n := by
  induction n using Int.induction_on with
  | zero => simp
  | succ n ih => rw [zpow_add_one, Units.val_mul, ih, T_add]; rfl
  | pred n ih => rw [zpow_sub_one, Units.val_mul, ih, sub_eq_add_neg, T_add]; rfl

/-- The action of `L^y` on `ℛ[M^{±1}]`: `M ↦ t^{2y} M`. -/
instance coefAction : MulSemiringAction Ldeg (Coef k) where
  smul y f := scaleAlgHom ((tU k ^ 2) ^ Multiplicative.toAdd y) f
  one_smul f := by
    show scaleAlgHom _ f = f
    ext1 n
    rw [scaleAlgHom_apply, toAdd_one, zpow_zero, one_zpow, Units.val_one, one_mul]
  mul_smul a b f := by
    show scaleAlgHom _ f = scaleAlgHom _ (scaleAlgHom _ f)
    ext1 n
    rw [scaleAlgHom_apply, scaleAlgHom_apply, scaleAlgHom_apply, toAdd_mul, zpow_add, mul_zpow,
      Units.val_mul, mul_assoc]
  smul_zero _ := map_zero _
  smul_add _ := map_add _
  smul_one _ := map_one _
  smul_mul _ := map_mul _

theorem smul_def' (y : Ldeg) (f : Coef k) :
    y • f = scaleAlgHom ((tU k ^ 2) ^ Multiplicative.toAdd y) f := rfl

theorem tU_sq_zpow (y n : ℤ) : ((((tU k ^ 2) ^ y) ^ n : (Rt k)ˣ) : Rt k) = T (2 * y * n) := by
  rw [← zpow_natCast (tU k) 2, ← zpow_mul, ← zpow_mul, tU_zpow, Nat.cast_ofNat,
    mul_assoc]

theorem smul_C_mul_T (y : Ldeg) (a : Rt k) (n : ℤ) :
    y • (C a * T n : Coef k) = C (a * T (2 * Multiplicative.toAdd y * n)) * T n := by
  rw [smul_def', scaleAlgHom_C_mul_T, tU_sq_zpow]

variable (k) in
/-- The quantum torus `𝒯`. -/
abbrev Torus := QuantumTorus (Coef k)

/-- `𝒯` satisfies `L M = t² M L`. -/
theorem L_mul_M : (Lgen * emb (T 1 : Coef k) : Torus k)
    = emb (C (T 2) : Coef k) * (emb (T 1 : Coef k) * Lgen) := by
  refine qWeyl_eigen_commutation (T 1 : Coef k) (C (T 2)) ?_
  have := smul_C_mul_T (Multiplicative.ofAdd (1 : ℤ)) (1 : Rt k) 1
  rw [toAdd_ofAdd, mul_one, mul_one, RingHom.map_one, one_mul, one_mul] at this
  rw [sigma_def, this]

/-- `L^l` as a homomorphism from the degree group. -/
def Lpow : Ldeg →* Torus k where
  toFun y := single y 1
  map_one' := one_def.symm
  map_mul' a b := by rw [single_mul_single, smul_one, mul_one]

theorem single_eq (y : Ldeg) (f : Coef k) : (single y f : Torus k) = emb f * Lpow y := by
  show single y f = single 1 f * single y 1
  rw [single_mul_single, one_mul, one_smul, mul_one]

theorem Lpow_mul_emb (y : Ldeg) (f : Coef k) :
    (Lpow y * emb f : Torus k) = emb (y • f) * Lpow y := by
  show single y 1 * single 1 f = single 1 (y • f) * single y 1
  rw [single_mul_single, single_mul_single, mul_one, one_mul, one_mul, one_smul, mul_one]

/-! ### Evaluation at `t = -1` -/

/-- `k[t^{±1}] → k`, `t ↦ -1`. -/
def evt : Rt k →+* k := eval₂ (RingHom.id k) (-1)

/-- `ℛ[M^{±1}] → k[M^{±1}]`, `t ↦ -1`. -/
def epsM : Coef k →+* k[T;T⁻¹] := eval₂ (C.comp evt) (tU k)

theorem evt_T_two_mul (n : ℤ) : evt (T (2 * n) : Rt k) = 1 := by
  have h : (-1 : kˣ) ^ (2 : ℤ) = 1 := by
    rw [show (2 : ℤ) = ((2 : ℕ) : ℤ) from rfl, zpow_natCast, neg_one_sq]
  rw [evt, eval₂_T, zpow_mul, h, one_zpow, Units.val_one]

theorem epsM_C_mul_T (a : Rt k) (n : ℤ) : epsM (C a * T n) = C (evt a) * T n := by
  rw [epsM, eval₂_C_mul_T, tU_zpow]; rfl

theorem epsM_smul (y : Ldeg) (f : Coef k) : epsM (y • f) = epsM f := by
  induction f using LaurentPolynomial.induction_on' with
  | add p q hp hq => rw [smul_add, map_add, map_add, hp, hq]
  | C_mul_T n a =>
    rw [smul_C_mul_T, epsM_C_mul_T, epsM_C_mul_T, map_mul, mul_assoc 2, evt_T_two_mul, mul_one]

/-- `y ↦ L^y` in `𝔱`. -/
def LpowCl : Ldeg →* Tcl k where
  toFun y := T (Multiplicative.toAdd y)
  map_one' := T_zero
  map_mul' _ _ := T_add _ _

/-- **`ε : 𝒯 → 𝔱`, `t ↦ -1`.** -/
def eps : Torus k →+* Tcl k :=
  liftNCRingHom (C.comp epsM) LpowCl fun {x y} => by
    show C (epsM (y • x)) * _ = _ * C (epsM x)
    rw [epsM_smul, mul_comm]

theorem eps_single (y : Ldeg) (f : Coef k) :
    eps (single y f) = C (epsM f) * T (Multiplicative.toAdd y) :=
  liftNC_single _ _ _ _

/-! ### The involutions -/

/-- `T ↦ T⁻¹` as a ring homomorphism. -/
def invM (S : Type*) [CommRing S] : S[T;T⁻¹] →+* S[T;T⁻¹] := eval₂ C (tU S)⁻¹

theorem invM_C_mul_T {S : Type*} [CommRing S] (a : S) (n : ℤ) :
    invM S (C a * T n) = C a * T (-n) := by
  rw [invM, eval₂_C_mul_T, inv_zpow', tU_zpow]

theorem invM_invM {S : Type*} [CommRing S] (f : S[T;T⁻¹]) : invM S (invM S f) = f := by
  induction f using LaurentPolynomial.induction_on' with
  | add p q hp hq => rw [map_add, map_add, hp, hq]
  | C_mul_T n a => rw [invM_C_mul_T, invM_C_mul_T, neg_neg]

theorem invert_smul (y : Ldeg) (f : Coef k) : invM _ (y • f) = y⁻¹ • invM _ f := by
  induction f using LaurentPolynomial.induction_on' with
  | add p q hp hq => rw [smul_add, map_add, map_add, hp, hq, smul_add]
  | C_mul_T n a =>
    rw [smul_C_mul_T, invM_C_mul_T, invM_C_mul_T, smul_C_mul_T, toAdd_inv, mul_neg, mul_neg,
      neg_mul, neg_neg]

/-- `L^y ↦ L^{-y}`. -/
def LpowInv : Ldeg →* Torus k where
  toFun y := Lpow y⁻¹
  map_one' := by rw [inv_one, map_one]
  map_mul' a b := by rw [mul_inv, map_mul]

theorem inv_comm (f : Coef k) (y : Ldeg) :
    ((emb : Coef k →+* Torus k).comp (invM (Rt k))) (y • f) * LpowInv y
      = LpowInv y * ((emb : Coef k →+* Torus k).comp (invM (Rt k))) f := by
  have h := Lpow_mul_emb y⁻¹ (invM (Rt k) f)
  rw [← invert_smul] at h
  exact h.symm

/-- **The involution `M^k L^l ↦ M^{-k} L^{-l}` of `𝒯`.** -/
def inv : Torus k →+* Torus k :=
  liftNCRingHom ((emb : Coef k →+* Torus k).comp (invM (Rt k))) LpowInv
    fun {f y} => inv_comm f y

theorem inv_single (y : Ldeg) (f : Coef k) :
    inv (single y f) = (single y⁻¹ (invM _ f) : Torus k) := by
  rw [single_eq y⁻¹]
  exact liftNC_single _ _ _ _

/-- The involution `M^k L^l ↦ M^{-k} L^{-l}` of `𝔱`. -/
def invCl : Tcl k →+* Tcl k :=
  eval₂ (C.comp (invM k)) (tU _)⁻¹

theorem invCl_C_mul_T (a : k[T;T⁻¹]) (n : ℤ) : invCl (C a * T n) = C (invM _ a) * T (-n) := by
  rw [invCl, eval₂_C_mul_T, inv_zpow', tU_zpow]; rfl

theorem invCl_invCl (x : Tcl k) : invCl (invCl x) = x := by
  induction x using LaurentPolynomial.induction_on' with
  | add p q hp hq => rw [map_add, map_add, hp, hq]
  | C_mul_T n a => rw [invCl_C_mul_T, invCl_C_mul_T, neg_neg, invM_invM]

/-! ### A section of `ε` that commutes with the involutions -/

/-- `k[M^{±1}] → ℛ[M^{±1}]`: each coefficient becomes a constant in `t`. -/
def liftM : k[T;T⁻¹] →+* Coef k := eval₂ (C.comp C) (tU _)

theorem liftM_C_mul_T (a : k) (n : ℤ) : liftM (C a * T n) = (C (C a) * T n : Coef k) := by
  rw [liftM, eval₂_C_mul_T, tU_zpow]; rfl

theorem epsM_liftM (f : k[T;T⁻¹]) : epsM (liftM f) = f := by
  induction f using LaurentPolynomial.induction_on' with
  | add p q hp hq => rw [map_add, map_add, hp, hq]
  | C_mul_T n a => rw [liftM_C_mul_T, epsM_C_mul_T, evt, eval₂_C]; rfl

theorem liftM_invert (f : k[T;T⁻¹]) : liftM (invM _ f) = invM _ (liftM f) := by
  induction f using LaurentPolynomial.induction_on' with
  | add p q hp hq => simp only [map_add, hp, hq]
  | C_mul_T n a =>
    rw [liftM_C_mul_T, invM_C_mul_T, invM_C_mul_T, liftM_C_mul_T]

/-- `𝔱 → 𝒯`, additive: `∑ c M^k L^l ↦ ∑ c M^k L^l`. -/
def lift : Tcl k →+ Torus k :=
  (Finsupp.liftAddHom fun l =>
    (AddMonoidHom.mk' (fun f : Coef k => (single (Multiplicative.ofAdd l) f : Torus k))
      (single_add _)).comp liftM.toAddMonoidHom).comp
    (AddMonoidAlgebra.coeffAddEquiv (R := k[T;T⁻¹]) (M := ℤ)).toAddMonoidHom

theorem lift_C_mul_T (a : k[T;T⁻¹]) (n : ℤ) :
    lift (C a * T n) = (single (Multiplicative.ofAdd n) (liftM a) : Torus k) := by
  rw [← single_eq_C_mul_T, lift]
  exact Finsupp.liftAddHom_apply_single _ _ _

theorem eps_lift (x : Tcl k) : eps (lift x) = x := by
  induction x using LaurentPolynomial.induction_on' with
  | add p q hp hq => rw [map_add, map_add, hp, hq]
  | C_mul_T n a => rw [lift_C_mul_T, eps_single, epsM_liftM]; rfl

theorem lift_invCl (x : Tcl k) : lift (invCl x) = inv (lift x) := by
  induction x using LaurentPolynomial.induction_on' with
  | add p q hp hq => rw [map_add, map_add, hp, hq, map_add, map_add]
  | C_mul_T n a => rw [invCl_C_mul_T, lift_C_mul_T, lift_C_mul_T, inv_single, liftM_invert]; rfl

theorem eps_inv (x : Torus k) : eps (inv x) = invCl (eps x) := by
  induction x using SkewMonoidAlgebra.induction_on with
  | zero => simp only [map_zero]
  | add p q hp hq => simp only [map_add, hp, hq]
  | single y f =>
    rw [inv_single, eps_single, eps_single, invCl_C_mul_T, toAdd_inv]
    congr 2
    induction f using LaurentPolynomial.induction_on' with
    | add p q hp hq => simp only [map_add, hp, hq]
    | C_mul_T n a =>
      rw [epsM_C_mul_T, invM_C_mul_T, invM_C_mul_T, epsM_C_mul_T]

/-! ### The action on functions `ℤ → ℛ` -/

/-- `h ↦ h(t, t^{2n})`: evaluation of `ℛ[M^{±1}]` at `M = t^{2n}`. -/
def evM (n : ℤ) : Coef k →+* Rt k := eval₂ (RingHom.id _) (tU k ^ (2 * n))

theorem evM_C_mul_T (n : ℤ) (a : Rt k) (j : ℤ) : evM n (C a * T j) = a * T (2 * n * j) := by
  rw [evM, eval₂_C_mul_T, ← zpow_mul, tU_zpow]; rfl

theorem evM_smul (n : ℤ) (y : Ldeg) (f : Coef k) :
    evM n (y • f) = evM (n + Multiplicative.toAdd y) f := by
  induction f using LaurentPolynomial.induction_on' with
  | add p q hp hq => rw [smul_add, map_add, map_add, hp, hq]
  | C_mul_T j a =>
    rw [smul_C_mul_T, evM_C_mul_T, evM_C_mul_T, mul_assoc, ← T_add]
    congr 2; ring

theorem end_ext {f g : AddMonoid.End (ℤ → Rt k)} (h : ∀ J n, f J n = g J n) : f = g :=
  AddMonoidHom.ext fun J => funext (h J)

/-- Multiplication by the function `n ↦ h(t, t^{2n})`. -/
def mulOp : Coef k →+* AddMonoid.End (ℤ → Rt k) where
  toFun f := AddMonoidHom.mk' (fun J n => evM n f * J n) fun a b => by
    funext n; exact mul_add _ _ _
  map_one' := by refine end_ext fun J n => ?_; show evM n 1 * J n = J n; rw [map_one, one_mul]
  map_zero' := by refine end_ext fun J n => ?_; show evM n 0 * J n = 0; rw [map_zero, zero_mul]
  map_add' a b := by
    refine end_ext fun J n => ?_
    show evM n (a + b) * J n = evM n a * J n + evM n b * J n
    rw [map_add, add_mul]
  map_mul' a b := by
    refine end_ext fun J n => ?_
    show evM n (a * b) * J n = evM n a * (evM n b * J n)
    rw [map_mul, mul_assoc]

/-- The shift `J ↦ J(· + y)`. -/
def shiftOp : Ldeg →* AddMonoid.End (ℤ → Rt k) where
  toFun y := AddMonoidHom.mk' (fun J n => J (n + Multiplicative.toAdd y)) fun _ _ => rfl
  map_one' := by refine end_ext fun J n => ?_; show J (n + 0) = J n; rw [add_zero]
  map_mul' a b := by
    refine end_ext fun J n => ?_
    show J (n + (Multiplicative.toAdd a + Multiplicative.toAdd b))
      = J (n + Multiplicative.toAdd a + Multiplicative.toAdd b)
    rw [add_assoc]

/-- **The action of `𝒯` on functions**: `(M J)(n) = t^{2n} J(n)`, `(L J)(n) = J(n+1)`. -/
def act : Torus k →+* AddMonoid.End (ℤ → Rt k) :=
  liftNCRingHom mulOp shiftOp fun {x y} => by
    refine end_ext fun J n => ?_
    show evM n (y • x) * J (n + Multiplicative.toAdd y)
      = evM (n + Multiplicative.toAdd y) x * J (n + Multiplicative.toAdd y)
    rw [evM_smul]

theorem act_single (y : Ldeg) (f : Coef k) (J : ℤ → Rt k) (n : ℤ) :
    act (single y f) J n = evM n f * J (n + Multiplicative.toAdd y) := by
  have h : act (single y f) = mulOp f * shiftOp y := liftNC_single _ _ _ _
  rw [h]; rfl

theorem act_L (J : ℤ → Rt k) (n : ℤ) : act Lgen J n = J (n + 1) := by
  rw [Lgen, act_single, map_one, one_mul]; rfl

theorem act_M (J : ℤ → Rt k) (n : ℤ) : act (emb (T 1)) J n = T (2 * n) * J n := by
  have := evM_C_mul_T n (1 : Rt k) 1
  rw [map_one, one_mul, one_mul, mul_one] at this
  rw [emb_apply, act_single, this, toAdd_one, add_zero]

theorem act_mul (P Q : Torus k) (J : ℤ → Rt k) : act (P * Q) J = act P (act Q J) := by
  rw [map_mul]; rfl

/-! ### Tran's Lemma `tM` (cited by Nguyen–Tran as Lemma 3.3) -/

/-- `L + L⁻¹ - t^{2j} - t^{-2j}`. -/
def D (j : ℤ) : Torus k := Lgen + Linv - emb (C (T (2 * j) + T (-(2 * j))) : Coef k)

theorem commute_emb_C (a : Rt k) (x : Torus k) : Commute (emb (C a : Coef k) : Torus k) x := by
  induction x using SkewMonoidAlgebra.induction_on with
  | zero => exact Commute.zero_right _
  | add p q hp hq => exact hp.add_right hq
  | single y f =>
    have h : y • (C a : Coef k) = C a := by
      have := smul_C_mul_T y a 0
      rwa [mul_zero, T_zero, T_zero, mul_one, mul_one, mul_one] at this
    show single 1 (C a) * single y f = single y f * single 1 (C a)
    rw [single_mul_single, single_mul_single, one_smul, h, one_mul, mul_one, mul_comm]

theorem commute_sub_sub {S : Type*} [Ring S] {x a b : S} (ha : ∀ y, Commute a y)
    (hb : ∀ y, Commute b y) : Commute (x - a) (x - b) :=
  ((Commute.refl x).sub_right (hb x).symm).sub_left (ha _)

theorem D_commute (i j : ℤ) : Commute (D i : Torus k) (D j) :=
  commute_sub_sub (S := Torus k) (commute_emb_C _) (commute_emb_C _)

theorem D_single (j : ℤ) : (D j : Torus k) = single (Multiplicative.ofAdd 1) 1
    + single (Multiplicative.ofAdd (-1)) 1 - single 1 (C (T (2 * j) + T (-(2 * j)))) := rfl

theorem inv_D (j : ℤ) : inv (D j : Torus k) = D j := by
  have hc (a : Rt k) : invM _ (C a) = C a := by
    have := invM_C_mul_T a 0
    rwa [neg_zero, T_zero, mul_one] at this
  rw [D_single, map_sub, map_add, inv_single, inv_single, inv_single, RingHom.map_one,
    hc, inv_one, ← ofAdd_neg, ← ofAdd_neg, neg_neg,
    add_comm (single (Multiplicative.ofAdd (-1 : ℤ)) (1 : Coef k))]

theorem eps_D (j : ℤ) : eps (D j : Torus k) = T 1 + T (-1) - 2 := by
  have h : epsM (C (T (2 * j) + T (-(2 * j))) : Coef k) = 2 := by
    have := epsM_C_mul_T (T (2 * j) + T (-(2 * j)) : Rt k) 0
    rw [T_zero, T_zero, mul_one, mul_one] at this
    rw [this, map_add, evt_T_two_mul, neg_mul_eq_mul_neg, evt_T_two_mul, one_add_one_eq_two,
      map_ofNat]
  rw [D_single, map_sub, map_add, eps_single, eps_single, eps_single, h, map_one, map_one, one_mul,
    one_mul, toAdd_ofAdd, toAdd_ofAdd, toAdd_one, T_zero, mul_one, map_ofNat]

/-- `L + L⁻¹ - t^{2j} - t^{-2j}` kills `n ↦ λ t^{2jn}`. -/
theorem act_D (a : Rt k) (j : ℤ) : act (D j) (fun n => evM n (C a * T j)) = 0 := by
  funext n
  have h (x : Torus k) (y z : Torus k) (J : ℤ → Rt k) :
      act (x + y - z) J n = act x J n + act y J n - act z J n := by
    rw [map_sub, map_add]; rfl
  have hc : evM n (C (T (2 * j) + T (-(2 * j))) : Coef k) = T (2 * j) + T (-(2 * j)) := by
    rw [evM, eval₂_C]; rfl
  rw [D_single, h, act_single, act_single, act_single, map_one, one_mul, one_mul, hc]
  simp only [evM_C_mul_T, toAdd_ofAdd, toAdd_one, add_zero, Pi.zero_apply]
  rw [show 2 * (n + 1) * j = 2 * j + 2 * n * j by ring,
    show 2 * (n + -1) * j = -(2 * j) + 2 * n * j by ring, T_add, T_add]
  ring

/-- The product of `L + L⁻¹ - t^{2j} - t^{-2j}` over a list of `j`. -/
def DL (l : List ℤ) : Torus k := (l.map D).prod

theorem DL_append (l l' : List ℤ) : (DL (l ++ l') : Torus k) = DL l * DL l' := by
  rw [DL, List.map_append, List.prod_append]; rfl

theorem DL_commute (l l' : List ℤ) : Commute (DL l : Torus k) (DL l') := by
  refine Commute.list_prod_left _ _ fun x hx => Commute.list_prod_right _ _ fun y hy => ?_
  obtain ⟨i, -, rfl⟩ := List.mem_map.1 hx
  obtain ⟨j, -, rfl⟩ := List.mem_map.1 hy
  exact D_commute i j

theorem inv_DL (l : List ℤ) : inv (DL l : Torus k) = DL l := by
  induction l with
  | nil => exact map_one _
  | cons j l ih =>
    rw [show (DL (j :: l) : Torus k) = D j * DL l from List.prod_cons, map_mul, inv_D, ih]

theorem eps_DL (l : List ℤ) : eps (DL l : Torus k) = (T 1 + T (-1) - 2) ^ l.length := by
  induction l with
  | nil => exact map_one _
  | cons j l ih =>
    rw [show (DL (j :: l) : Torus k) = D j * DL l from List.prod_cons, map_mul, eps_D, ih,
      List.length_cons, pow_succ']

theorem act_DL_append_left {l l' : List ℤ} {J : ℤ → Rt k} (h : act (DL l) J = 0) :
    act (DL (l ++ l')) J = 0 := by
  rw [DL_append, (DL_commute l l').eq, act_mul, h, map_zero]

theorem act_DL_append_right {l l' : List ℤ} {J : ℤ → Rt k} (h : act (DL l') J = 0) :
    act (DL (l ++ l')) J = 0 := by
  rw [DL_append, act_mul, h, map_zero]

theorem exists_DL (h : Coef k) : ∃ l : List ℤ, l ≠ [] ∧ act (DL l) (fun n => evM n h) = 0 := by
  induction h using LaurentPolynomial.induction_on' with
  | add p q hp hq =>
    obtain ⟨l, hl, h1⟩ := hp
    obtain ⟨l', -, h2⟩ := hq
    refine ⟨l ++ l', by simp [hl], ?_⟩
    have : (fun n => evM n (p + q)) = (fun n => evM n p) + fun n => evM n q := by
      funext n; exact map_add _ _ _
    rw [this, map_add, act_DL_append_left h1, act_DL_append_right h2, add_zero]
  | C_mul_T n a =>
    refine ⟨[n], by simp, ?_⟩
    rw [show (DL [n] : Torus k) = D n from List.prod_singleton]
    exact act_D a n

/-- **Tran, Lemma `tM`.** For `h₁, …, h_r ∈ ℛ[t^{±2n}]` there is `P ∈ ℛ[L^{±1}]` with `σ(P) = P`,
`ε(P) = (L + L⁻¹ - 2)^m` for some `m ≥ 1`, and `P hᵢ = 0` for all `i`. The `P` found is a product
of factors `L + L⁻¹ - t^{2j} - t^{-2j}`, so it lies in `ℛ[L^{±1}]`.
Cited result: arxiv-1404.0331v1#lemma:2.3 -/
theorem tran_lemma_tM (hs : List (Coef k)) :
    ∃ l : List ℤ, inv (DL l : Torus k) = DL l ∧
      (∃ m : ℕ, 1 ≤ m ∧ eps (DL l : Torus k) = (T 1 + T (-1) - 2) ^ m) ∧
      ∀ h ∈ hs, act (DL l) (fun n => evM n h) = 0 := by
  suffices H : ∃ l : List ℤ, l ≠ [] ∧ ∀ h ∈ hs, act (DL l) (fun n => evM n h) = 0 by
    obtain ⟨l, hl, h⟩ := H
    exact ⟨l, inv_DL l, ⟨l.length, List.length_pos_iff.2 hl, eps_DL l⟩, h⟩
  induction hs with
  | nil => exact ⟨[0], by simp, by simp⟩
  | cons h hs ih =>
    obtain ⟨l, hl, h1⟩ := exists_DL h
    obtain ⟨l', -, h2⟩ := ih
    refine ⟨l ++ l', by simp [hl], fun g hg => ?_⟩
    rcases List.mem_cons.1 hg with rfl | hg
    · exact act_DL_append_left h1
    · exact act_DL_append_right (h2 g hg)

/-! ### The ideals `𝔭` and `ε(𝒜^σ)` of `𝔱^σ` -/

variable (k) in
/-- `𝔱^σ`, the fixed ring of the involution. -/
def symCl : Subring (Tcl k) := RingHom.eqLocus invCl (RingHom.id _)

theorem mem_symCl {x : Tcl k} : x ∈ symCl k ↔ invCl x = x := Iff.rfl

/-- `𝔭 = (A · 𝔱)^σ`, the A-ideal, as an ideal of `𝔱^σ`. -/
def aIdeal (A : Tcl k) : Ideal (symCl k) := (Ideal.span {A}).comap (symCl k).subtype

/-- `ε(𝒜^σ)`, where `𝒜^σ` is the set of `σ`-fixed `Q` with `Q J = 0`. It is an ideal of `𝔱^σ`
because every `σ`-fixed element of `𝔱` is `ε` of a `σ`-fixed element of `𝒯`. -/
def epsRec (J : ℤ → Rt k) : Ideal (symCl k) where
  carrier := {x | ∃ Q : Torus k, act Q J = 0 ∧ inv Q = Q ∧ eps Q = x}
  zero_mem' := ⟨0, by rw [map_zero]; rfl, map_zero _, map_zero _⟩
  add_mem' := by
    rintro x y ⟨P, h1, h2, h3⟩ ⟨Q, h4, h5, h6⟩
    refine ⟨P + Q, ?_, by rw [map_add, h2, h5], by rw [map_add, h3, h6]; rfl⟩
    rw [map_add]; show act P J + act Q J = 0; rw [h1, h4, add_zero]
  smul_mem' := by
    rintro c x ⟨Q, h1, h2, h3⟩
    refine ⟨lift c * Q, by rw [act_mul, h1, map_zero], ?_, by rw [map_mul, eps_lift, h3]; rfl⟩
    rw [map_mul, h2, ← lift_invCl, mem_symCl.1 c.2]

/-- If `Q ∈ 𝒜^σ` and `ε(Q)` divides `u^N` in `𝔱`, with `u ∈ 𝔱^σ`, then `u^{2N} ∈ ε(𝒜^σ)`. -/
theorem mem_radical {J : ℤ → Rt k} {Q : Torus k} (hJ : act Q J = 0) (hQ : inv Q = Q)
    (u : symCl k) (N : ℕ) (hd : eps Q ∣ (u : Tcl k) ^ N) : u ∈ (epsRec J).radical := by
  obtain ⟨w, hw⟩ := hd
  have he : invCl (eps Q) = eps Q := by rw [← eps_inv, hQ]
  have hw' : (u : Tcl k) ^ N = eps Q * invCl w := by
    have := congrArg invCl hw
    rwa [map_pow, mem_symCl.1 u.2, map_mul, he] at this
  have hs : invCl (w * invCl w) = w * invCl w := by rw [map_mul, invCl_invCl, mul_comm]
  refine ⟨2 * N, lift (w * invCl w) * Q * Q, by rw [act_mul, hJ, map_zero], ?_, ?_⟩
  · rw [map_mul, map_mul, hQ, ← lift_invCl, hs]
  · rw [map_mul, map_mul, eps_lift, two_mul, pow_add]
    show _ = (u : Tcl k) ^ N * (u : Tcl k) ^ N
    nth_rw 1 [hw]
    rw [hw']; ring

/-- `M^a` in `𝔱`. -/
def Mcl (a : ℤ) : Tcl k := C (T a)

theorem monomial_dvd_one (a b : ℤ) : (Mcl a * T b : Tcl k) ∣ 1 := by
  refine ⟨Mcl (-a) * T (-b), ?_⟩
  rw [mul_mul_mul_comm, Mcl, Mcl, ← map_mul, ← T_add, ← T_add, add_neg_cancel, add_neg_cancel,
    T_zero, T_zero, map_one, one_mul]

/-- **Tran, Lemma `AJ0`** (cited by Nguyen–Tran as Lemma 3.2). If some `P ∈ 𝒜^σ` has
`ε(P) = M^a L^b A^{2m}`, then `𝔭 ⊂ √ε(𝒜^σ)`. No property of `A` is needed.
Cited result: arxiv-1404.0331v1#lemma:2.2 -/
theorem tran_lemma_AJ0 (J : ℤ → Rt k) (A : Tcl k) (P : Torus k) (hJ : act P J = 0)
    (hP : inv P = P) (a b : ℤ) (m : ℕ) (he : eps P = Mcl a * T b * A ^ (2 * m)) :
    aIdeal A ≤ (epsRec J).radical := by
  intro u hu
  refine mem_radical hJ hP u (2 * m) ?_
  obtain ⟨v, hv⟩ := Ideal.mem_span_singleton.1 (Ideal.mem_comap.1 hu)
  change (u : Tcl k) = A * v at hv
  rw [he, hv, mul_pow, ← one_mul (A ^ (2 * m) * v ^ (2 * m))]
  exact mul_dvd_mul (monomial_dvd_one a b) (dvd_mul_right _ _)

/-- **Nguyen–Tran (2021), Lemma 2.1.** Let `J : ℤ → ℛ` and let `A = (L - 1) A'`. Suppose `P ∈ 𝒯`
satisfies `P J ∈ ℛ[M^{±1}]`, `σ(P) = P` and `ε(P) = M^a L^b (A')^{2m}`. Then `𝔭 ⊂ √ε(𝒜^σ)`,
where `𝔭 = (A · 𝔱)^σ`. In the source `J` is the coloured Jones function of a knot and `A` its
A-polynomial; neither fact is used.
Cited result: arxiv-2006.02042v1#lemma:2.1 -/
theorem nguyen_tran_lemma_2_1 (J : ℤ → Rt k) (A' : Tcl k) (P : Torus k)
    (hPJ : ∃ h : Coef k, act P J = fun n => evM n h) (hP : inv P = P) (a b : ℤ) (m : ℕ)
    (he : eps P = Mcl a * T b * A' ^ (2 * m)) :
    aIdeal ((T 1 - 1) * A') ≤ (epsRec J).radical := by
  obtain ⟨h, hh⟩ := hPJ
  obtain ⟨l, hl, h0⟩ := exists_DL h
  obtain ⟨s, hs⟩ : ∃ s, l.length = s + 1 :=
    Nat.exists_eq_succ_of_ne_zero (by simpa using hl)
  intro u hu
  refine mem_radical (Q := P ^ s * DL l ^ (m + 1) * P) ?_ ?_ u (2 * ((s + 1) * (m + 1))) ?_
  · rw [act_mul, hh, pow_succ, ← mul_assoc, act_mul, h0, map_zero]
  · rw [map_mul, map_mul, map_pow, map_pow, hP, inv_DL]
  · obtain ⟨v, hv⟩ := Ideal.mem_span_singleton.1 (Ideal.mem_comap.1 hu)
    change (u : Tcl k) = (T 1 - 1) * A' * v at hv
    have hL : (T 1 + T (-1) - 2 : Tcl k) = T (-1) * (T 1 - 1) ^ 2 := by
      have h1 : (T (-1) * T 1 : Tcl k) = 1 := by rw [← T_add]; simp
      linear_combination (2 - (T 1 : Tcl k)) * h1
    have hunit : (Mcl a * T b : Tcl k) ^ (s + 1) * T (-1) ^ ((s + 1) * (m + 1)) ∣ 1 := by
      have h1 : (T (-1) : Tcl k) ∣ 1 := by
        have := monomial_dvd_one (k := k) 0 (-1)
        rwa [Mcl, T_zero, map_one, one_mul] at this
      have := mul_dvd_mul (pow_dvd_pow_of_dvd (monomial_dvd_one (k := k) a b) (s + 1))
        (pow_dvd_pow_of_dvd h1 ((s + 1) * (m + 1)))
      rwa [one_pow, one_pow, one_mul] at this
    have key : eps (P ^ s * DL l ^ (m + 1) * P) =
        ((Mcl a * T b) ^ (s + 1) * T (-1) ^ ((s + 1) * (m + 1))) *
          ((T 1 - 1) ^ (2 * ((s + 1) * (m + 1))) * A' ^ (2 * ((s + 1) * m))) := by
      rw [map_mul, map_mul, map_pow, map_pow, eps_DL, he, hs, hL]
      generalize (Mcl a * T b : Tcl k) = c
      generalize (T 1 - 1 : Tcl k) = x
      generalize (T (-1) : Tcl k) = y
      ring
    rw [key, hv, mul_pow ((T 1 - 1) * A') v, mul_pow (T 1 - 1 : Tcl k) A',
      ← one_mul (_ * _ * v ^ _)]
    refine mul_dvd_mul hunit (dvd_mul_of_dvd_left (mul_dvd_mul_left _ (pow_dvd_pow _ ?_)) _)
    exact Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ (Nat.le_succ m))

end QOU.BraidsAndKnots.NguyenTranTorus
