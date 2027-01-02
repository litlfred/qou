import BraidKnotOctonion.CableClosureTrace
import BraidKnotOctonion.WeightModuleChebyshev

/-!
# The bracket of the Borromean rings with Chebyshev colours is a quantum trace on irreducible modules

* `isWtHom_cab`: the words of length `n` are the module `V_1^{⊗n}`.
* `bor_chebyshev_eq_borTr`: the bracket of the Borromean rings whose components are coloured by `S_a`, `S_b`, `S_c` is
  `(-1)^{a+b+c}` times the quantum trace of `(σ₁σ₂⁻¹)³` with `V_a`, `V_b`, `V_c` on its strands.

**Why.** The quantum trace is additive in each strand, and `V_1^{⊗n}` splits like the power `Xⁿ` splits into Chebyshev polynomials.

-- Ref: [habiro2000] §2; [kirbymelvin1991]
-/

set_option autoImplicit false

namespace QOU.Mass.QuantumSl2.Alg

open Quasitriangular Polynomial
open QOU.HeckeTemperleyLieb.TLRect QOU.HeckeTemperleyLieb.TLRectFibre WtMod
open scoped TensorProduct

universe u

variable {K : Type u} [CommRing K] (A : Kˣ)

/-- The words of length `n` as a weight module. -/
noncomputable def cabW (n : ℕ) : WtMod A.mul_inv := ⟨Wd K n, cab A n⟩

theorem Iso.of_equiv {R : Type u} [CommRing R] {s si : R} {hsi : s * si = 1} {M N : Type u} [AddCommGroup M] [AddCommGroup N] [Module R M]
    [Module R N] [Module.Free R M] [Module.Free R N] [Module.Finite R M] [Module.Finite R N] {ρ : WtRep hsi (Module.End R M)}
    {σ : WtRep hsi (Module.End R N)} (e : M ≃ₗ[R] N) (h : IsWtHom ρ σ e.toLinearMap) : Iso ⟨M, ρ⟩ ⟨N, σ⟩ := ⟨e, h⟩

theorem Iso.trans' {R : Type u} [CommRing R] {s si : R} {hsi : s * si = 1} {X Y Z : WtMod hsi} (h : Iso X Y) (h' : Iso Y Z) : Iso X Z :=
  let ⟨e, he⟩ := h
  let ⟨e', he'⟩ := h'
  ⟨e.trans e', IsWtHom.comp he' he⟩

/-- Appending one letter. -/
noncomputable def snoc (n : ℕ) : Wd K n ⊗[K] V K 1 ≃ₗ[K] Wd K (n + 1) :=
  LinearEquiv.trans (M₂ := Wd K n ⊗[K] Wd K 1) (TensorProduct.congr (LinearEquiv.refl K (Wd K n)) (lett (K := K))) (app n 1)

/-- Appending one letter is tensoring with `V_1`. -/
theorem iso_cabW_ten (hs : UnitGeneric (A : K)) (n : ℕ) : Iso (cabW A n).ten (cabW A (n + 1)) := by
  have h0 : IsWtHom (irrepWt A.mul_inv 1) (cab1 A) (lett (K := K)).toLinearMap := by
    have h := isWtHom_conj (lett (K := K)) (irrepWt A.mul_inv 1)
    unfold cab1
    exact h
  have h1 : IsWtHom ((cab A n).ot (irrepWt A.mul_inv 1)) ((cab A n).ot (cab1 A)) (TensorProduct.map LinearMap.id (lett (K := K)).toLinearMap) :=
    IsWtHom.tmap hs (IsWtHom.id (cab A n)) h0
  have h2 : IsWtHom ((cab A n).ot (cab1 A)) (cab A (n + 1)) (app n 1).toLinearMap := by
    have h := isWtHom_conj (app (K := K) n 1) ((cab A n).ot (cab1 A))
    exact h
  have h : IsWtHom ((cab A n).ot (irrepWt A.mul_inv 1)) (cab A (n + 1)) (snoc (K := K) n).toLinearMap := IsWtHom.comp h2 h1
  exact Iso.of_equiv (snoc n) h

/-- **The words of length `n` are `V_1^{⊗n}`.** -/
theorem iso_cabW (hs : UnitGeneric (A : K)) (n : ℕ) : Iso (WtMod.ten^[n] (irr A.mul_inv 0)) (cabW A n) := by
  induction n with
  | zero =>
    rw [Function.iterate_zero_apply]
    have h := isWtHom_conj (LinearEquiv.funCongrLeft K K (Equiv.ofUnique (Fin 0 → Fin 2) (Fin 1))) (irrepWt A.mul_inv 0)
    exact Iso.of_equiv _ h
  | succ n ih =>
    rw [Function.iterate_succ_apply']
    exact Iso.trans' (ih.ten hs) (iso_cabW_ten A hs n)

/-- The quantum trace of the Borromean braid on three weight modules. -/
noncomputable def bT (X Y Z : WtMod A.mul_inv) : K := borTr X.rep Y.rep Z.rep

theorem bT_cyc (hs : UnitGeneric (A : K)) (X Y Z : WtMod A.mul_inv) : bT A X Y Z = bT A Y Z X := borTr_cyc hs

theorem addFun_bT (Y Z : WtMod A.mul_inv) : AddFun A.mul_inv fun X => bT A X Y Z where
  iso := fun ⟨_, he⟩ => borTr_iso he
  sum := fun ⟨_, _, _, _, hi, hj, h1, h2, h3⟩ => borTr_split hi hj h1 h2 h3

theorem addFun_congr {R : Type u} [CommRing R] {s si : R} {hsi : s * si = 1} {F G : WtMod hsi → R} (hF : AddFun hsi F) (h : ∀ X, G X = F X) :
    AddFun hsi G := by
  rw [show G = F from funext h]; exact hF

theorem powVal_eq_sum {F : WtMod A.mul_inv → K} (hs : UnitGeneric (A : K)) (hF : AddFun A.mul_inv F) (p : K[X]) :
    powVal F p = p.sum fun n w => w * ((-1) ^ n * F (cabW A n)) := by
  rw [powVal, Polynomial.lsum_apply]
  refine Finset.sum_congr rfl fun n _ => ?_
  change _ * ((-1) ^ n * F (WtMod.ten^[n] (irr A.mul_inv 0))) = _ * ((-1) ^ n * F (cabW A n))
  rw [hF.iso (iso_cabW A hs n)]

/-- **Chebyshev colours are irreducible modules.** -/
theorem bor_chebyshev_eq_borTr (hs : UnitGeneric (A : K)) (a b c : ℕ) :
    bor A (δ := δS A) rfl (Chebyshev.S K a) (Chebyshev.S K b) (Chebyshev.S K c) =
      (-1) ^ (a + b + c) * borTr (irrepWt A.mul_inv a) (irrepWt A.mul_inv b) (irrepWt A.mul_inv c) := by
  have h3 : ∀ X Y, AddFun A.mul_inv fun Z => bT A X Y Z := fun X Y =>
    addFun_congr (addFun_bT A X Y) fun Z => (bT_cyc A hs X Y Z).trans (bT_cyc A hs Y Z X)
  have h2 : ∀ X Z, AddFun A.mul_inv fun Y => bT A X Y Z := fun X Z =>
    addFun_congr (addFun_bT A Z X) fun Y => bT_cyc A hs X Y Z
  have e3 : ∀ X Y, (Chebyshev.S K c).sum (fun n w => w * ((-1) ^ n * bT A X Y (cabW A n))) = (-1) ^ c * bT A X Y (irr A.mul_inv c) :=
    fun X Y => (powVal_eq_sum A hs (h3 X Y) _).symm.trans ((h3 X Y).chebyshev hs c)
  have e2 : ∀ X Z, (Chebyshev.S K b).sum (fun n w => w * ((-1) ^ n * bT A X (cabW A n) Z)) = (-1) ^ b * bT A X (irr A.mul_inv b) Z :=
    fun X Z => (powVal_eq_sum A hs (h2 X Z) _).symm.trans ((h2 X Z).chebyshev hs b)
  have e1 : ∀ Y Z, (Chebyshev.S K a).sum (fun n w => w * ((-1) ^ n * bT A (cabW A n) Y Z)) = (-1) ^ a * bT A (irr A.mul_inv a) Y Z :=
    fun Y Z => (powVal_eq_sum A hs (addFun_bT A Y Z) _).symm.trans ((addFun_bT A Y Z).chebyshev hs a)
  have hc : ∀ l m n, closure (l + m + n) (borBraid A (δ := δS A) rfl l m n) = (-1) ^ (l + m + n) * bT A (cabW A l) (cabW A m) (cabW A n) :=
    fun l m n => closure_borBraid_eq A hs l m n
  have s3 : ∀ (l m : ℕ) (x y : K), (Chebyshev.S K c).sum (fun n w => x * y * w * closure (l + m + n) (borBraid A (δ := δS A) rfl l m n)) =
      (-1) ^ c * (x * (-1) ^ l) * (y * ((-1) ^ m * bT A (cabW A l) (cabW A m) (irr A.mul_inv c))) := fun l m x y => by
    have : ∀ n w, x * y * w * closure (l + m + n) (borBraid A (δ := δS A) rfl l m n) =
        (x * y * (-1) ^ l * (-1) ^ m) * (w * ((-1) ^ n * bT A (cabW A l) (cabW A m) (cabW A n))) := fun n w => by
      rw [hc, pow_add, pow_add]; ring
    simp only [this]
    rw [Polynomial.sum_def, ← Finset.mul_sum, ← Polynomial.sum_def (Chebyshev.S K c) fun n w => w * ((-1) ^ n * bT A (cabW A l) (cabW A m) (cabW A n)), e3]
    ring
  have s2 : ∀ (l : ℕ) (x : K), ((Chebyshev.S K b).sum fun m y => (Chebyshev.S K c).sum (fun n w => x * y * w * closure (l + m + n) (borBraid A (δ := δS A) rfl l m n))) =
      (-1) ^ c * (-1) ^ b * (x * ((-1) ^ l * bT A (cabW A l) (irr A.mul_inv b) (irr A.mul_inv c))) := fun l x => by
    simp only [s3]
    rw [Polynomial.sum_def, ← Finset.mul_sum, ← Polynomial.sum_def (Chebyshev.S K b) fun m y => y * ((-1) ^ m * bT A (cabW A l) (cabW A m) (irr A.mul_inv c)), e2]
    ring
  unfold bor
  simp only [s2]
  rw [Polynomial.sum_def, ← Finset.mul_sum, ← Polynomial.sum_def (Chebyshev.S K a) fun l x => x * ((-1) ^ l * bT A (cabW A l) (irr A.mul_inv b) (irr A.mul_inv c)), e1,
    pow_add, pow_add]
  change _ = _ * bT A (irr A.mul_inv a) (irr A.mul_inv b) (irr A.mul_inv c)
  ring

end QOU.Mass.QuantumSl2.Alg
