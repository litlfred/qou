import BraidKnotOctonion.MarkovTraceJucysMurphy
import BraidKnotOctonion.HeckeSplitQuantumIntegers
import BraidKnotOctonion.SchenstedPartitionShape
import HeckeTemperleyLieb.SchurElementQFactorialProduct

/-!
# The Gram determinant of the Markov trace of the Hecke algebra

Let `R` be a commutative ring, `q` a unit, `z ∈ R`, and `tr_z` the Markov trace of `H_{n+1}(R, q)`.
For a partition `λ` of `n + 1` let `f^λ` be the number of standard tableaux and `c(x)` the content of
a cell. `det_gram`:

  `det (tr_z(T_v T_w))_{v,w} = ε ∏_λ (∏_{x ∈ λ} (1 + z q^{c(x)} [c(x)]_q))^{(f^λ)²}`,

`ε` the sign of the permutation `w ↦ w⁻¹` of `S_{n+1}`. Hence (`traceForm_bijective_iff_forall`) the
form `(x, y) ↦ tr_z(x y)` is perfect exactly when `1 + z q^c [c]_q` is a unit for every `|c| ≤ n`.

**Proof.**

1. `tr_z(x) = τ(x P)` with `P = ∏_k (1 + z L̃_k)` (`MarkovTraceJucysMurphy`), and
   `τ(x T_{v⁻¹})` is the coefficient of `T_v` in `x`. So the Gram operator is multiplication by `P`
   followed by `w ↦ w⁻¹` (`gram_eq`).
2. Where `[1], …, [n+1]` are units the algebra is a product of endomorphism algebras on which `L̃_k`
   acts by `q^c [c]`, so `P` is the scalar `∏_{x ∈ λ} (1 + z q^{c(x)} [c(x)])` on the block of `λ`,
   which has rank `(f^λ)²` (`det_mulLeft_split`).
3. Both sides are compatible with ring maps, so the formula over `ℤ[t^{±1}][z]`, which embeds in such
   a ring, gives it over every `R`.

The Gram operator is stated as an endomorphism of the functions on `S_{n+1}`, and its determinant is
that of the array `tr_z(T_v T_w)`.

## Base ring (§7c)

`[CommRing R]` with `q · qi = 1`; `q` may be a root of unity, and `z` is any element.

-- Ref: [tolmachov-zhylinskyi2025] (traces represented by products over Jucys–Murphy elements);
--   [geckpfeiffer2000] §7.2 (Schur elements and Gram determinants of symmetric algebras).

LaTeX label: `prop:markov-trace-gram-determinant`
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MarkovTraceGram

open Finset QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset QOU.SchurWeyl.HeckeSpecialization
open QOU.SchurWeyl.HeckeSeparable QOU.SchurWeyl.HeckeSplit QOU.SchurWeyl.TableauCells
open QOU.SchurWeyl.MarkovTraceJucysMurphy QOU.SchurWeyl.OcneanuTraceAnyRing
open QOU.Mathlib (StandardYoungTableau partitionShape)
open Equiv
open QOU.Hecke.SchurElementQFactorialProduct (rowDiagram rowDiagram_card colDiagram colDiagram_card)

/-- An endomorphism that scales each vector of a basis has determinant the product of the scalars. -/
theorem det_of_smul_basis {R M ι : Type*} [CommRing R] [AddCommGroup M] [Module R M] [Fintype ι]
    [DecidableEq ι] (b : Module.Basis ι R M) (f : Module.End R M) (w : ι → R)
    (h : ∀ i, f (b i) = w i • b i) : LinearMap.det f = ∏ i, w i := by
  have h1 := b.det_comp f b
  rw [b.det_self, mul_one] at h1
  rw [← h1, show f ∘ b = fun i => w i • b i from funext h]
  change b.det.toMultilinearMap _ = _
  rw [MultilinearMap.map_smul_univ]
  change _ • b.det b = _
  rw [b.det_self, smul_eq_mul, mul_one]

section Split

variable {R : Type*} [CommRing R] (q qi z : R)

/-- `∏_{x ∈ λ} (1 + z q^{c(x)} [c(x)]_q)`, with `c(x)` the content of the cell `x`. -/
def blockFactor {n : ℕ} (lam : Nat.Partition (n + 1)) : R :=
  ∏ x ∈ (partitionShape lam).cells, (1 + z * num q qi (cellContent x))

theorem prod_content {n : ℕ} (s : Tab n) :
    ((List.range (n + 1)).map fun k => 1 + z * num q qi (s.content k)).prod
      = blockFactor q qi z s.1 := by
  have h0 : ∀ (m : ℕ) (f : ℕ → R), ((List.range m).map f).prod = ∏ k ∈ range m, f k := fun m f => rfl
  rw [h0]
  have h := SeminormalRep.sum_cellOf_range (M := Additive R) s.2 (partitionShape_card_succ s.1)
    fun x => Additive.ofMul (1 + z * num q qi (cellContent x))
  exact congrArg Additive.toMul h

variable {q qi}

/-- The Jucys–Murphy product acts on the block of `λ` by the scalar `blockFactor λ`. -/
theorem split_jmFactor {n : ℕ}
    {e : Hecke R q qi n ≃ₐ[R]
        ∀ lam : Nat.Partition (n + 1), Module.End R (StandardYoungTableau (partitionShape lam) → R)}
    (he : ∀ (s : Tab n), ∀ k ≤ n,
        e (jm q qi n k) s.1 (Pi.single s.2 1) = num q qi (s.content k) • Pi.single s.2 1)
    (lam : Nat.Partition (n + 1)) :
    e (jmFactor q qi z n) lam = blockFactor q qi z lam • 1 := by
  refine (Pi.basisFun R (StandardYoungTableau (partitionShape lam))).ext fun s => ?_
  rw [Pi.basisFun_apply, LinearMap.smul_apply, Module.End.one_apply, ← prod_content q qi z ⟨lam, s⟩]
  have key : ∀ l : List ℕ, (∀ k ∈ l, k ≤ n) →
      e ((l.map fun k => 1 + z • jm q qi n k).prod) lam (Pi.single s 1)
        = (l.map fun k => 1 + z * num q qi (Tab.content ⟨lam, s⟩ k)).prod • Pi.single s 1 := by
    intro l
    induction l with
    | nil => intro _; simp
    | cons k l ih =>
      intro h
      rw [List.map_cons, List.prod_cons, map_mul, Pi.mul_apply, Module.End.mul_apply,
        ih fun j hj => h j (List.mem_cons_of_mem _ hj), map_smul, map_add, map_one, map_smul,
        Pi.add_apply, Pi.one_apply, Pi.smul_apply, LinearMap.add_apply, Module.End.one_apply,
        LinearMap.smul_apply, he ⟨lam, s⟩ k (h k List.mem_cons_self), List.map_cons,
        List.prod_cons, mul_comm (1 + _), ← smul_smul, add_smul, one_smul, ← smul_smul]
  exact key _ fun k hk => Nat.lt_succ_iff.1 (List.mem_range.1 hk)

/-- The determinant of multiplication by the Jucys–Murphy product, in the split case. -/
theorem det_mulLeft_split {n : ℕ}
    {e : Hecke R q qi n ≃ₐ[R]
        ∀ lam : Nat.Partition (n + 1), Module.End R (StandardYoungTableau (partitionShape lam) → R)}
    (he : ∀ (s : Tab n), ∀ k ≤ n,
        e (jm q qi n k) s.1 (Pi.single s.2 1) = num q qi (s.content k) • Pi.single s.2 1) :
    LinearMap.det (LinearMap.mulLeft R (jmFactor q qi z n))
      = ∏ lam : Nat.Partition (n + 1),
          blockFactor q qi z lam ^ (Fintype.card (StandardYoungTableau (partitionShape lam)) ^ 2) := by
  rcases subsingleton_or_nontrivial R with hR | hR
  · exact Subsingleton.elim _ _
  let b := fun lam : Nat.Partition (n + 1) =>
    Module.finBasis R (Module.End R (StandardYoungTableau (partitionShape lam) → R))
  rw [det_of_smul_basis ((Pi.basis b).map e.symm.toLinearEquiv) _
    (fun i => blockFactor q qi z i.1) fun i => ?_, Fintype.prod_sigma]
  · refine prod_congr rfl fun lam _ => ?_
    change ∏ _ : Fin _, blockFactor q qi z lam = _
    rw [Fin.prod_const, Module.finrank_linearMap,
      Module.finrank_fintype_fun_eq_card, sq]
  · apply e.injective
    change e (jmFactor q qi z n * e.symm (Pi.basis b i)) = e (_ • e.symm (Pi.basis b i))
    rw [map_mul, map_smul, e.apply_symm_apply]
    funext lam
    rw [Pi.mul_apply, split_jmFactor z he, smul_mul_assoc, one_mul, Pi.smul_apply]
    obtain ⟨m, k⟩ := i
    rcases eq_or_ne lam m with rfl | hm
    · rfl
    · rw [Pi.basis_apply, Pi.single_eq_of_ne hm, smul_zero, smul_zero]

end Split

section Gram

variable {R S : Type*} [CommRing R] [CommRing S] (q qi z : R)

/-- The form `(x, y) ↦ tr_z(x y)`. -/
noncomputable def traceForm (n : ℕ) : LinearMap.BilinForm R (Hecke R q qi n) :=
  (LinearMap.mul R (Hecke R q qi n)).compr₂ (tr q qi z n)

theorem traceForm_apply (n : ℕ) (x y : Hecke R q qi n) :
    traceForm q qi z n x y = tr q qi z n (x * y) := rfl

/-- The Gram operator `f ↦ (v ↦ Σ_w tr_z(T_v T_w) f(w))` of the form in the basis `{T_w}`. -/
noncomputable def gram (n : ℕ) : Module.End R (Perm (Fin (n + 1)) → R) :=
  LinearMap.pi fun v => ∑ w, tr q qi z n (stdElt n v * stdElt n w) • LinearMap.proj w

theorem gram_apply (n : ℕ) (f : Perm (Fin (n + 1)) → R) (v : Perm (Fin (n + 1))) :
    gram q qi z n f v = ∑ w, tr q qi z n (stdElt n v * stdElt n w) * f w := by
  simp [gram]

/-- Composition with a permutation has determinant its sign. -/
theorem det_funLeft_perm {ι : Type*} [Fintype ι] [DecidableEq ι] (s : Perm ι) :
    LinearMap.det (LinearMap.funLeft R R s) = (Perm.sign s : ℤ) := by
  have h1 := (Pi.basisFun R ι).det_comp (LinearMap.funLeft R R s) (Pi.basisFun R ι)
  rw [Module.Basis.det_self, mul_one] at h1
  have h2 : (LinearMap.funLeft R R s ∘ Pi.basisFun R ι : ι → ι → R) = Pi.basisFun R ι ∘ (s⁻¹ : Perm ι) := by
    funext i j
    simp only [Function.comp_apply, Pi.basisFun_apply, LinearMap.funLeft_apply, Pi.single_apply]
    exact if_congr (by rw [Perm.eq_inv_iff_eq]) rfl rfl
  rw [← h1, h2, AlternatingMap.map_perm, Module.Basis.det_self, Perm.sign_inv, Units.smul_def,
    zsmul_one]

variable {q qi}

/-- The Gram operator is multiplication by the Jucys–Murphy product followed by inversion. -/
theorem gram_eq (hqi : q * qi = 1) (n : ℕ) :
    gram q qi z n = LinearMap.funLeft R R (Equiv.inv (Perm (Fin (n + 1))))
      ∘ₗ ((stdBasisAny q qi n).equivFun : _ →ₗ[R] _)
        ∘ₗ LinearMap.mulLeft R (jmFactor q qi z n) ∘ₗ ((stdBasisAny q qi n).equivFun.symm : _ →ₗ[R] _) := by
  refine LinearMap.ext fun f => funext fun v => ?_
  set x := (stdBasisAny q qi n).equivFun.symm f with hx
  have h1 : gram q qi z n f v = tr q qi z n (x * stdElt n v) := by
    rw [gram_apply, hx, Module.Basis.equivFun_symm_apply, ← (cyc_sym q qi z n).1, mul_sum, map_sum]
    exact sum_congr rfl fun w _ => by
      rw [stdBasisAny_apply, mul_smul_comm, map_smul, smul_eq_mul, mul_comm]
  have h2 := symTrace_mul_stdElt_inv q qi n (jmFactor q qi z n * x) v⁻¹
  rw [inv_inv, hqi, one_pow, mul_one] at h2
  rw [h1, tr_eq_symTrace_mul_jmFactor z hqi, symTrace_mul_comm, ← mul_assoc, h2]
  rfl

theorem traceForm_eq (hqi : q * qi = 1) (n : ℕ) (x y : Hecke R q qi n) :
    traceForm q qi z n x y = symTrace q qi n (jmFactor q qi z n * x * y) := by
  rw [traceForm_apply, tr_eq_symTrace_mul_jmFactor z hqi, symTrace_mul_comm, mul_assoc]

/-- The Gram determinant is that of multiplication by the Jucys–Murphy product, up to the sign of
inversion. -/
theorem det_gram_eq (hqi : q * qi = 1) (n : ℕ) :
    LinearMap.det (gram q qi z n) = (Perm.sign (Equiv.inv (Perm (Fin (n + 1)))) : ℤ)
      * LinearMap.det (LinearMap.mulLeft R (jmFactor q qi z n)) := by
  rw [gram_eq z hqi, LinearMap.det_comp, det_funLeft_perm, LinearMap.det_conj]

/-! ### Change of ring -/

theorem heckeMap_jmFactor (φ : R →+* S) (n : ℕ) :
    heckeMap φ q qi n (jmFactor q qi z n) = jmFactor (φ q) (φ qi) (φ z) n := by
  rw [jmFactor, jmFactor, map_list_prod, List.map_map]
  congr 2
  funext k
  rw [Function.comp_apply, map_add, map_one, heckeMap_smul, heckeMap_jm]

theorem map_det_gram (hqi : q * qi = 1) (φ : R →+* S) (n : ℕ) :
    φ (LinearMap.det (gram q qi z n)) = LinearMap.det (gram (φ q) (φ qi) (φ z) n) := by
  have hq : φ q * φ qi = 1 := by rw [← map_mul, hqi, map_one]
  rw [← LinearMap.det_toMatrix', ← LinearMap.det_toMatrix', RingHom.map_det]
  congr 1
  ext v w
  have h : φ (gram q qi z n (Pi.single w 1) v)
      = gram (φ q) (φ qi) (φ z) n (Pi.single w 1) v := by
    simp only [gram_apply, map_sum, map_mul]
    refine sum_congr rfl fun u _ => ?_
    rw [← heckeMap_stdElt φ q qi n v, ← heckeMap_stdElt φ q qi n u, ← map_mul (heckeMap φ q qi n),
      tr_eq_symTrace_mul_jmFactor z hqi, tr_eq_symTrace_mul_jmFactor (φ z) hq, ← heckeMap_jmFactor,
      ← map_mul (heckeMap φ q qi n), symTrace_heckeMap]
    congr 1
    rcases eq_or_ne u w with rfl | hu
    · rw [Pi.single_eq_same, Pi.single_eq_same, map_one]
    · rw [Pi.single_eq_of_ne hu, Pi.single_eq_of_ne hu, map_zero]
  rw [RingHom.mapMatrix_apply]
  change φ (LinearMap.toMatrix' (gram q qi z n) v w) = _
  rw [LinearMap.toMatrix'_apply, LinearMap.toMatrix'_apply]
  convert h using 4 <;> rw [Pi.single_apply]

theorem map_blockFactor (φ : R →+* S) {n : ℕ} (lam : Nat.Partition (n + 1)) :
    φ (blockFactor q qi z lam) = blockFactor (φ q) (φ qi) (φ z) lam := by
  simp only [blockFactor, map_prod, map_add, map_one, map_mul, map_num]

end Gram

/-! ## The determinant -/

/-- The formula for the Gram determinant. -/
def Formula {R : Type*} [CommRing R] (q qi z : R) (n : ℕ) : Prop :=
  LinearMap.det (gram q qi z n) = (Perm.sign (Equiv.inv (Perm (Fin (n + 1)))) : ℤ)
    * ∏ lam : Nat.Partition (n + 1), blockFactor q qi z lam
        ^ (Fintype.card (StandardYoungTableau (partitionShape lam)) ^ 2)

section Transfer

variable {R S : Type*} [CommRing R] [CommRing S] {q qi z : R}

theorem map_formula_rhs (φ : R →+* S) (n : ℕ) :
    φ ((Perm.sign (Equiv.inv (Perm (Fin (n + 1)))) : ℤ)
      * ∏ lam : Nat.Partition (n + 1), blockFactor q qi z lam
          ^ (Fintype.card (StandardYoungTableau (partitionShape lam)) ^ 2))
      = (Perm.sign (Equiv.inv (Perm (Fin (n + 1)))) : ℤ)
        * ∏ lam : Nat.Partition (n + 1), blockFactor (φ q) (φ qi) (φ z) lam
          ^ (Fintype.card (StandardYoungTableau (partitionShape lam)) ^ 2) := by
  rw [map_mul, map_intCast, map_prod]
  simp only [map_pow, map_blockFactor]

theorem Formula.map (hqi : q * qi = 1) (φ : R →+* S) {n : ℕ} (h : Formula q qi z n) :
    Formula (φ q) (φ qi) (φ z) n := by
  rw [Formula, ← map_det_gram z hqi φ, ← map_formula_rhs, h]

theorem Formula.of_map (hqi : q * qi = 1) (φ : R →+* S) (hφ : Function.Injective φ) {n : ℕ}
    (h : Formula (φ q) (φ qi) (φ z) n) : Formula q qi z n :=
  hφ (by rw [map_det_gram z hqi φ, map_formula_rhs]; exact h)

/-- The formula when the quantum integers are units: there the algebra is split. -/
theorem formula_of_isUnit (z : R) (hqi : q * qi = 1) (n : ℕ)
    (hN : ∀ m, 1 ≤ m → m ≤ n + 1 → IsUnit (∑ i ∈ range m, q ^ (2 * i))) : Formula q qi z n := by
  obtain ⟨e, he⟩ := exists_split_quantum_integers q qi hqi n hN
  rw [Formula, det_gram_eq _ hqi, det_mulLeft_split _ he]

end Transfer

/-- The formula over `A[z]`, when `A` embeds in a ring where the quantum integers are units. -/
theorem formula_polynomial {A B : Type*} [CommRing A] [CommRing B] (ι : A →+* B)
    (hι : Function.Injective ι) {q qi : A} (hqi : q * qi = 1) (n : ℕ)
    (hN : ∀ m, 1 ≤ m → m ≤ n + 1 → IsUnit (∑ i ∈ range m, ι q ^ (2 * i))) :
    Formula (Polynomial.C q) (Polynomial.C qi) Polynomial.X n := by
  have h : (Polynomial.C q : Polynomial A) * Polynomial.C qi = 1 := by
    rw [← Polynomial.C_mul, hqi, Polynomial.C_1]
  refine Formula.of_map h (Polynomial.mapRingHom ι) (Polynomial.map_injective ι hι)
    (formula_of_isUnit _ (by rw [← map_mul, h, map_one]) n fun m h1 h2 => ?_)
  have h3 := (hN m h1 h2).map (Polynomial.C : B →+* Polynomial B)
  rw [map_sum] at h3
  simpa only [map_pow, Polynomial.coe_mapRingHom, Polynomial.map_C] using h3

/-- The generic case: over `ℤ[t^{±1}][z]`. -/
theorem formula_generic (n : ℕ) :
    Formula (Polynomial.C (LaurentPolynomial.T 1) : Polynomial (LaurentPolynomial ℤ))
      (Polynomial.C (LaurentPolynomial.T (-1))) Polynomial.X n :=
  formula_polynomial (algebraMap (LaurentPolynomial ℤ) (Univ n))
    (IsLocalization.injective _ (powers_le n)) T_mul_T_neg n (isUnit_tUnit n)

/-- **The Gram determinant of the Markov trace.** Over any commutative ring, with `q` a unit and any
`z`, the determinant of `(tr_z(T_v T_w))` is, up to the sign of the permutation `w ↦ w⁻¹`, the
product over the partitions `λ` of `n + 1` of `(∏_{x ∈ λ} (1 + z q^{c(x)} [c(x)]_q))^{(f^λ)²}`. -/
theorem det_gram {R : Type*} [CommRing R] (q qi z : R) (hqi : q * qi = 1) (n : ℕ) :
    LinearMap.det (gram q qi z n) = (Perm.sign (Equiv.inv (Perm (Fin (n + 1)))) : ℤ)
      * ∏ lam : Nat.Partition (n + 1), blockFactor q qi z lam
          ^ (Fintype.card (StandardYoungTableau (partitionShape lam)) ^ 2) := by
  let u : Rˣ := ⟨q, qi, hqi, (mul_comm qi q).trans hqi⟩
  let φ : Polynomial (LaurentPolynomial ℤ) →+* R := Polynomial.eval₂RingHom (evalAt u) z
  have h1 : φ (Polynomial.C (LaurentPolynomial.T 1)) = q := by simp [φ, evalAt, u]
  have h2 : φ (Polynomial.C (LaurentPolynomial.T (-1))) = qi := by simp [φ, evalAt, u]
  have h3 : φ Polynomial.X = z := by simp [φ]
  have h := (formula_generic n).map
    (by rw [← Polynomial.C_mul, T_mul_T_neg, Polynomial.C_1]) φ
  rwa [h1, h2, h3] at h

/-! ## When the form is perfect -/

section Perfect

variable {R : Type*} [CommRing R] {q qi : R} (z : R)

/-- The symmetrising form is perfect. -/
theorem symForm_bijective (hqi : q * qi = 1) (n : ℕ) :
    Function.Bijective ((LinearMap.mul R (Hecke R q qi n)).compr₂ (symTrace q qi n)) := by
  constructor
  · refine (injective_iff_map_eq_zero _).2 fun x hx => ?_
    exact eq_zero_of_symTrace_mul_eq_zero q qi (hqi ▸ isUnit_one) n x
      fun y => LinearMap.congr_fun hx y
  · intro g
    refine ⟨∑ w, g (stdElt n w⁻¹) • stdElt n w, (stdBasisAny q qi n).ext fun v => ?_⟩
    change symTrace q qi n ((∑ w, g (stdElt n w⁻¹) • stdElt n w) * stdBasisAny q qi n v) = _
    rw [stdBasisAny_apply, sum_mul, map_sum, sum_eq_single v⁻¹]
    · rw [smul_mul_assoc, map_smul, symTrace_stdElt_mul_stdElt, if_pos (inv_inv v).symm, hqi, one_pow,
        smul_eq_mul, mul_one, inv_inv]
    · intro w _ hw
      rw [smul_mul_assoc, map_smul, symTrace_stdElt_mul_stdElt, if_neg, smul_zero]
      rintro rfl
      exact hw (inv_inv w).symm
    · exact fun h => absurd (mem_univ _) h

/-- The form of the Markov trace is perfect exactly when its Gram determinant is a unit. -/
theorem traceForm_bijective_iff (hqi : q * qi = 1) (n : ℕ) :
    Function.Bijective (traceForm q qi z n) ↔ IsUnit (LinearMap.det (gram q qi z n)) := by
  have h : (traceForm q qi z n : Hecke R q qi n → Module.Dual R (Hecke R q qi n))
      = (LinearMap.mul R (Hecke R q qi n)).compr₂ (symTrace q qi n)
        ∘ LinearMap.mulLeft R (jmFactor q qi z n) :=
    funext fun x => LinearMap.ext fun y => traceForm_eq z hqi n x y
  have hs : IsUnit ((Perm.sign (Equiv.inv (Perm (Fin (n + 1)))) : ℤ) : R) :=
    (Perm.sign _).isUnit.map (Int.castRingHom R)
  haveI := Module.Free.of_basis (stdBasisAny q qi n)
  haveI := Module.Finite.of_basis (stdBasisAny q qi n)
  rw [h, (symForm_bijective hqi n).of_comp_iff', det_gram_eq z hqi, IsUnit.mul_iff, and_iff_right hs,
    ← LinearMap.isUnit_iff_isUnit_det, Module.End.isUnit_iff]

/-- Every integer `c` with `|c| ≤ n` is the content of a cell of a diagram with `n + 1` cells. -/
theorem exists_content {n : ℕ} {c : ℤ} (hc : c.natAbs ≤ n) :
    ∃ lam : Nat.Partition (n + 1), ∃ x ∈ (partitionShape lam).cells, cellContent x = c := by
  rcases le_total 0 c with h | h
  · obtain ⟨lam, hl⟩ := QOU.Mathlib.exists_partitionShape_eq (n := n + 1) (rowDiagram (n + 1))
      (rowDiagram_card _)
    refine ⟨lam, (0, c.natAbs), hl ▸ ?_, ?_⟩
    · simp only [rowDiagram, mem_product, mem_singleton, mem_range, true_and]; omega
    · simp only [cellContent]; omega
  · obtain ⟨lam, hl⟩ := QOU.Mathlib.exists_partitionShape_eq (n := n + 1) (colDiagram (n + 1))
      (colDiagram_card _)
    refine ⟨lam, (c.natAbs, 0), hl ▸ ?_, ?_⟩
    · simp only [colDiagram, mem_product, mem_singleton, mem_range, and_true]; omega
    · simp only [cellContent]; omega

/-- **When the form is perfect.** -/
theorem traceForm_bijective_iff_forall (hqi : q * qi = 1) (n : ℕ) :
    Function.Bijective (traceForm q qi z n)
      ↔ ∀ c : ℤ, c.natAbs ≤ n → IsUnit (1 + z * num q qi c) := by
  have hs : IsUnit ((Perm.sign (Equiv.inv (Perm (Fin (n + 1)))) : ℤ) : R) :=
    (Perm.sign _).isUnit.map (Int.castRingHom R)
  rw [traceForm_bijective_iff z hqi, det_gram q qi z hqi, IsUnit.mul_iff, and_iff_right hs, IsUnit.prod_iff]
  constructor
  · intro h c hc
    obtain ⟨lam, x, hx, rfl⟩ := exists_content hc
    have h1 := h lam (mem_univ _)
    rw [isUnit_pow_iff (pow_ne_zero 2 Fintype.card_ne_zero), blockFactor, IsUnit.prod_iff] at h1
    exact h1 x hx
  · intro h lam _
    refine IsUnit.pow _ (IsUnit.prod_iff.2 fun x hx => h _ ?_)
    have h0 : ((0, 0) : ℕ × ℕ) ∈ (partitionShape lam).cells :=
      (YoungDiagram.mem_cells _).2 ((partitionShape lam).up_left_mem (Nat.zero_le _) (Nat.zero_le _)
        ((YoungDiagram.mem_cells _).1 (by simpa using hx)))
    have h1 := content_sub_le (partitionShape_card_succ lam) h0 hx
    have h2 := content_sub_le (partitionShape_card_succ lam) hx h0
    simp only [cellContent] at h1 h2 ⊢
    omega

/-- **`prop:markov-trace-gram-determinant`.** Let `q` be a unit of the commutative ring `R` and
`z ∈ R`. The tower `H_{n+1}(R, q)` has exactly one Markov trace `T` with parameter `z`, and:
1. `T(x) = τ(x · ∏_k (1 + z L̃_k))`, with `τ` the coefficient of `T_1`.
2. The determinant of `(T(T_v T_w))` is `ε ∏_λ (∏_{x ∈ λ} (1 + z q^{c(x)} [c(x)]_q))^{(f^λ)²}`.
3. The form `(x, y) ↦ T(x y)` is perfect exactly when `1 + z q^c [c]_q` is a unit for `|c| ≤ n`. -/
theorem markov_trace_gram (hqi : q * qi = 1) : ∃ T : MarkovTraceFamily R q qi z,
    (∀ (S : MarkovTraceFamily R q qi z) n x, S.tr n x = T.tr n x) ∧ ∀ n : ℕ,
    (∀ x, T.tr n x = symTrace q qi n
      (x * ((List.range (n + 1)).map fun k => 1 + z • jm q qi n k).prod)) ∧
    LinearMap.det (LinearMap.pi fun v => ∑ w, T.tr n (stdElt n v * stdElt n w) • LinearMap.proj w :
        Module.End R (Perm (Fin (n + 1)) → R))
      = (Perm.sign (Equiv.inv (Perm (Fin (n + 1)))) : ℤ)
        * ∏ lam : Nat.Partition (n + 1),
            (∏ x ∈ (partitionShape lam).cells, (1 + z * num q qi (cellContent x)))
              ^ (Fintype.card (StandardYoungTableau (partitionShape lam)) ^ 2) ∧
    (Function.Bijective ((LinearMap.mul R (Hecke R q qi n)).compr₂ (T.tr n))
      ↔ ∀ c : ℤ, c.natAbs ≤ n → IsUnit (1 + z * num q qi c)) := by
  refine ⟨ocneanuTraceFamily q qi z, eq_ocneanuTrace q qi z, fun n => ?_⟩
  exact ⟨tr_eq_symTrace_mul_jmFactor z hqi n, det_gram q qi z hqi n,
    traceForm_bijective_iff_forall z hqi n⟩

end Perfect

end QOU.SchurWeyl.MarkovTraceGram
