import BraidKnotOctonion.RowsComparison
import MathlibExt.GenericIntertwiner

/-!
# Change of rings for the polynomials in a matrix

Let `φ : A → B` be a homomorphism of commutative rings. In the basis of monomials it carries the operators `E_i`, `F_i` of `U_q(𝔰𝔩_{m+1})` on `rows A ν` to those on
`rows B ν`, and Lusztig's operators as well, if the quantum factorials that occur are units (`map_rowT`).

`coordE A ν` is the isomorphism of `End(rows A ν)` with the endomorphisms of `A^{monomials}`.

Base ring: any commutative ring.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MatrixFock

open GenericSolution QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg QuantumWeight QuantumWeight.QWt

variable {A B : Type*} [CommRing A] [CommRing B] {m n : ℕ}

/-- `φ` applied to the coefficients of a polynomial. -/
noncomputable def cmap (φ : A →+* B) : MFock A m n →+ MFock B m n := Finsupp.mapRange.addMonoidHom φ.toAddMonoidHom

theorem cmap_apply (φ : A →+* B) (f : MFock A m n) (M : Exps m n) : cmap φ f M = φ (f M) := rfl

theorem cmap_smul (φ : A →+* B) (c : A) (f : MFock A m n) : cmap φ (c • f) = φ c • cmap φ f :=
  Finsupp.ext fun M => map_mul φ c (f M)

theorem cmap_mon (φ : A →+* B) (M : Exps m n) : cmap φ (Finsupp.single M 1) = Finsupp.single M 1 :=
  (Finsupp.mapRange_single (hf := map_zero φ)).trans (congrArg (Finsupp.single M) (map_one φ))

/-- `φ` carries the operator `X` to the operator `Y`. -/
def Compat (φ : A →+* B) (X : Module.End A (MFock A m n)) (Y : Module.End B (MFock B m n)) : Prop := ∀ f, cmap φ (X f) = Y (cmap φ f)

theorem compat_of_mon {φ : A →+* B} {X : Module.End A (MFock A m n)} {Y : Module.End B (MFock B m n)}
    (h : ∀ M, cmap φ (X (Finsupp.single M 1)) = Y (Finsupp.single M 1)) : Compat φ X Y := fun f => by
  have h1 : ∀ (M : Exps m n) (a : A), (Finsupp.single M a : MFock A m n) = a • Finsupp.single M 1 := fun M a => by
    rw [Finsupp.smul_single, smul_eq_mul, mul_one]
  induction f using Finsupp.induction_linear with
  | zero => simp only [map_zero]
  | add f g hf hg => simp only [map_add, hf, hg]
  | single M a => rw [h1, map_smul, cmap_smul, cmap_smul, h, cmap_mon, map_smul]

theorem Compat.mul {φ : A →+* B} {X X' : Module.End A (MFock A m n)} {Y Y' : Module.End B (MFock B m n)} (h : Compat φ X Y) (h' : Compat φ X' Y') :
    Compat φ (X * X') (Y * Y') := fun f => (h _).trans (congrArg Y (h' f))

theorem Compat.sum {ι : Type*} {S : Finset ι} {φ : A →+* B} {X : ι → Module.End A (MFock A m n)} {Y : ι → Module.End B (MFock B m n)}
    (h : ∀ i ∈ S, Compat φ (X i) (Y i)) : Compat φ (∑ i ∈ S, X i) (∑ i ∈ S, Y i) := fun f => by
  rw [LinearMap.sum_apply, LinearMap.sum_apply, map_sum]; exact Finset.sum_congr rfl fun i hi => h i hi f

theorem compat_col1 (φ : A →+* B) (c : Fin (m + 1)) (f : (Fin (n + 1) → ℕ) → Fin (n + 1) → ℕ) {g : (Fin (n + 1) → ℕ) → A} {g' : (Fin (n + 1) → ℕ) → B}
    (h : ∀ a, φ (g a) = g' a) : Compat φ (col1 (m := m) c (monOp f g)) (col1 c (monOp f g')) := compat_of_mon fun M => by
  rw [col1_monOp, col1_monOp, cmap_smul, cmap_mon, h]

theorem map_qintOf (φ : A →+* B) (q qi : A) (r : ℕ) : φ (qintOf q qi r) = qintOf (φ q) (φ qi) r := by
  rw [qintOf, qintOf, map_sum]; exact Finset.sum_congr rfl fun i _ => by rw [map_mul, map_pow, map_pow]

theorem map_qfactOf (φ : A →+* B) (q qi : A) (r : ℕ) : φ (qfactOf q qi r) = qfactOf (φ q) (φ qi) r := by
  rw [qfactOf, qfactOf, map_prod]; exact Finset.prod_congr rfl fun i _ => map_qintOf _ _ _ _

theorem compat_qE (φ : A →+* B) (s si : A) (i : Fin m) : Compat φ (qE (n := n) s si i) (qE (φ s) (φ si) i) := by
  rw [qE_eq, qE_eq]
  refine Compat.sum fun p _ => (compat_col1 φ _ _ fun a => ?_).mul (compat_col1 φ _ _ fun a => ?_)
  · simp only [map_pow]
  · simp only [map_mul, map_pow, map_qintOf]

theorem compat_qF (φ : A →+* B) (s si : A) (i : Fin m) : Compat φ (qF (n := n) s si i) (qF (φ s) (φ si) i) := by
  rw [qF_eq, qF_eq]
  refine Compat.sum fun p _ => (compat_col1 φ _ _ fun a => ?_).mul (compat_col1 φ _ _ fun a => ?_)
  · simp only [map_mul, map_pow, map_qintOf]
  · simp only [map_pow]

theorem compat_wtP (φ : A →+* B) (μ : Fin m → ℤ) : Compat φ (wtP A m n μ) (wtP B m n μ) := compat_of_mon fun M => by
  rw [wtP_mon, wtP_mon]; split_ifs
  · exact cmap_mon φ M
  · exact map_zero _

theorem compat_mE (φ : A →+* B) (a b : Fin (m + 1)) : Compat φ (mE A m n a b) (mE B m n a b) := compat_of_mon fun M => by
  rw [mE_mon, mE_mon, map_sum]; exact Finset.sum_congr rfl fun p _ => by rw [cmap_smul, cmap_mon, map_natCast]

/-! ### Coordinates -/

/-- The coefficients of the monomials in `rows ν`. -/
noncomputable def rowsCoord (A : Type*) [CommRing A] (m : ℕ) (ν : Fin (n + 1) → ℕ) : rows A m ν ≃ₗ[A] (rowSet m ν → A) :=
  (Finsupp.supportedEquivFinsupp (rowSet m ν)).trans (Finsupp.linearEquivFunOnFinite A A _)

theorem rowsCoord_apply (ν : Fin (n + 1) → ℕ) (f : rows A m ν) (M : rowSet m ν) : rowsCoord A m ν f M = f.1 M := rfl

/-- Endomorphisms of `rows ν` in coordinates. -/
noncomputable def coordE (A : Type*) [CommRing A] (m : ℕ) (ν : Fin (n + 1) → ℕ) : Module.End A (rows A m ν) ≃ₐ[A] Module.End A (rowSet m ν → A) :=
  (rowsCoord A m ν).conjAlgEquiv A

theorem coordE_apply (ν : Fin (n + 1) → ℕ) (T : Module.End A (rows A m ν)) (v : rows A m ν) :
    coordE A m ν T (rowsCoord A m ν v) = rowsCoord A m ν (T v) := by
  change rowsCoord A m ν (T ((rowsCoord A m ν).symm (rowsCoord A m ν v))) = _
  rw [LinearEquiv.symm_apply_apply]

noncomputable instance (ν : Fin (n + 1) → ℕ) : DecidableEq (rowSet m ν) := inferInstance

theorem rowsCoord_mon (ν : Fin (n + 1) → ℕ) (M : rowSet m ν) : rowsCoord A m ν ⟨Finsupp.single M.1 1, mon_mem_rows M.2⟩ = Pi.single M 1 :=
  funext fun N => by
    rw [rowsCoord_apply, Pi.single_apply]
    change (Finsupp.single M.1 (1 : A) : MFock A m n) N.1 = _
    rw [Finsupp.single_apply]
    simp only [Subtype.ext_iff, eq_comm]

theorem ent_coordE (ν : Fin (n + 1) → ℕ) (T : Module.End A (rows A m ν)) (M N : rowSet m ν) :
    ent (coordE A m ν T) M N = (T ⟨Finsupp.single N.1 1, mon_mem_rows N.2⟩).1 M := by
  rw [ent, ← rowsCoord_mon, coordE_apply, rowsCoord_apply]

/-- `φ` in coordinates. -/
noncomputable def rowsMap (φ : A →+* B) (ν : Fin (n + 1) → ℕ) : Module.End A (rows A m ν) →+* Module.End B (rows B m ν) :=
  ((coordE B m ν).symm : Module.End B (rowSet m ν → B) →+* Module.End B (rows B m ν)).comp
    ((mapEnd φ).comp (coordE A m ν : Module.End A (rows A m ν) →+* Module.End A (rowSet m ν → A)))

theorem coordE_rowsMap (φ : A →+* B) (ν : Fin (n + 1) → ℕ) (T : Module.End A (rows A m ν)) :
    coordE B m ν (rowsMap φ ν T) = mapEnd φ (coordE A m ν T) := AlgEquiv.apply_symm_apply _ _

theorem rowsMap_smul (φ : A →+* B) (ν : Fin (n + 1) → ℕ) (c : A) (T : Module.End A (rows A m ν)) :
    rowsMap φ ν (c • T) = φ c • rowsMap φ ν T := (coordE B m ν).injective (by
  rw [coordE_rowsMap, map_smul, mapEnd_smul, map_smul, coordE_rowsMap])

theorem rowsMap_restrict {φ : A →+* B} {X : Module.End A (MFock A m n)} {Y : Module.End B (MFock B m n)} (h : Compat φ X Y) {ν : Fin (n + 1) → ℕ}
    (hX : ∀ f ∈ rows A m ν, X f ∈ rows A m ν) (hY : ∀ f ∈ rows B m ν, Y f ∈ rows B m ν) : rowsMap φ ν (X.restrict hX) = Y.restrict hY :=
  (coordE B m ν).injective (ext_ent fun M N => by
    rw [coordE_rowsMap, ent_mapEnd, ent_coordE, ent_coordE]
    have h1 := congrArg (fun f => f M.1) (h (Finsupp.single N.1 1))
    simp only [cmap_mon] at h1
    exact h1)

/-! ### Lusztig's operators -/

theorem map_ringInverse (φ : A →+* B) {u : A} (hu : IsUnit u) : φ (Ring.inverse u) = Ring.inverse (φ u) := by
  obtain ⟨u, rfl⟩ := hu
  rw [Ring.inverse_unit, show φ (u : A) = (Units.map (φ : A →* B) u : Bˣ) from rfl, Ring.inverse_unit]; rfl

theorem map_wop {𝓔 𝓔' : Type*} [Ring 𝓔] [Algebra A 𝓔] [Ring 𝓔'] [Algebra B 𝓔'] (φ : A →+* B) (f : 𝓔 →+* 𝓔') (hf : ∀ (c : A) x, f (c • x) = φ c • f x)
    {q qi : A} {N : ℕ} {k : ℤ} (hu : ∀ r ≤ 2 * N + k.toNat, IsUnit (qfactOf q qi r)) (E F : 𝓔) : f (wop q qi E F N k) = wop (φ q) (φ qi) (f E) (f F) N k := by
  have hd : ∀ x, ∀ r ≤ 2 * N + k.toNat, f (divPow q qi x r) = divPow (φ q) (φ qi) (f x) r := fun x r hr => by
    rw [divPow, divPow, hf, map_ringInverse φ (hu r hr), map_qfactOf, map_pow]
  rw [wop, wop, map_sum]
  refine Finset.sum_congr rfl fun i hi => ?_
  rw [map_sum]
  refine Finset.sum_congr rfl fun j hj => ?_
  rw [Finset.mem_range] at hi hj
  split_ifs
  · rw [hf]
    simp only [map_mul, map_pow, map_neg]
    rw [hd _ i (by omega), hd _ j (by omega), hd _ _ (by omega)]
  · exact map_zero f

/-- Lusztig's operators on `rows ν`, defined over any ring by the formula. -/
noncomputable def rowT (s si : A) (N : ℕ) (ν : Fin (n + 1) → ℕ) (j : Fin m) : Module.End A (rows A m ν) :=
  ∑ μ ∈ rowWts m ν, wop (A := Module.End A (rows A m ν)) (s ^ 2) (si ^ 2) ((qE s si j).restrict (move_stable (qE_mon j) ν)) ((qF s si j).restrict (move_stable (qF_mon j) ν)) N (μ j) *
    (wtP A m n μ).restrict (wtP_stable μ ν)

theorem map_rowT (φ : A →+* B) {s si : A} {N K : ℕ} {ν : Fin (n + 1) → ℕ} {j : Fin m} (hu : ∀ r ≤ K, IsUnit (qfactOf (s ^ 2) (si ^ 2) r))
    (hK : ∀ μ ∈ rowWts m ν, 2 * N + (μ j).toNat ≤ K) : rowsMap φ ν (rowT s si N ν j) = rowT (φ s) (φ si) N ν j := by
  rw [rowT, rowT, map_sum]
  refine Finset.sum_congr rfl fun μ hμ => ?_
  refine (map_mul (rowsMap φ ν) _ _).trans (congrArg₂ _ ((map_wop (𝓔 := Module.End A (rows A m ν)) (𝓔' := Module.End B (rows B m ν)) φ (rowsMap φ ν) (rowsMap_smul φ ν) (fun r hr => hu r (hr.trans (hK μ hμ))) _ _).trans ?_)
    (rowsMap_restrict (compat_wtP φ μ) _ _))
  rw [map_pow, map_pow]
  exact congrArg₂ (fun E F : Module.End B (rows B m ν) => wop (φ s ^ 2) (φ si ^ 2) E F N (μ j)) (rowsMap_restrict (compat_qE φ s si j) _ _) (rowsMap_restrict (compat_qF φ s si j) _ _)

theorem lusztigT_rowsQuantum {s si : A} (hsi : s * si = 1) (hu' : IsUnit (s ^ 2 - si ^ 2)) (hu : ∀ r, IsUnit (qintOf (s ^ 2) (si ^ 2) (r + 1)))
    (q : Aˣ) (hq : (q : A) = s ^ 2) (hqi : ((q⁻¹ : Aˣ) : A) = si ^ 2) (hU : ∀ r : ℤ, r ≠ 0 → IsUnit (qIntZ (A := A) q r)) (ν : Fin (n + 1) → ℕ) (N : ℕ)
    (j : Fin m) : (rowsQuantum hsi hu' hu q hq hqi hU ν).lusztigT N j = rowT s si N ν j := by
  rw [lusztigT, rowT, pow_one, hq, hqi]; rfl

end QOU.SchurWeyl.MatrixFock
