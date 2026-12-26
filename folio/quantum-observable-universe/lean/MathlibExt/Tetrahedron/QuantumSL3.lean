import MathlibExt.Tetrahedron.QuantumRSymmetry
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.FinCases

/-!
# The quantised algebra of functions `A_q(SL₃)`

`AqSL3 q` is the algebra on generators `t_{ij}`, `1 ≤ i, j ≤ 3`, with the relations of
Kuniba–Okado, §2.1: the `R T T = T T R` relation (2.1) and the quantum determinant (2.2). The
indices are `0, 1, 2` here. `ofArray` is its universal property.

To give a representation one needs arrays which satisfy the relations. `RTT.arr` and `EpsInv.arr`
show that the product of two such arrays with commuting entries is again one, which is the
compatibility of the relations with the coproduct `Δ(t_{ij}) = Σ_k t_{ik} ⊗ t_{kj}`. For the
determinant the statement that passes to products is the invariance of the quantum Levi-Civita
symbol (`EpsInv`). `rtt_blk₁`, … treat the two arrays that come from the quotients
`A_q(SL₃) → A_q(SL₂)`.

## Base ring (§7c)

Every commutative ring with a unit `q`.

-- Ref: [kuniba-okado2012] §2.1.
-/

set_option autoImplicit false

namespace MathlibExt.Tetrahedron.QuantumR

open Finset

variable {K : Type*} [CommRing K] (q : Kˣ)

/-! ## The relations of `A_q(SL₃)` -/

/-- The structure constants `R_{ij,kl}` of the relation (2.1): the coefficient of
`E_{ik} ⊗ E_{jl}` in
`q Σ E_{ii}⊗E_{ii} + Σ_{i≠j} E_{ii}⊗E_{jj} + (q - q⁻¹) Σ_{i>j} E_{ij}⊗E_{ji}`. -/
def rMat (i j k l : Fin 3) : K :=
  (if i = k ∧ j = l then if i = j then (q : K) else 1 else 0)
    + if i = l ∧ j = k ∧ j < i then (q : K) - ((q⁻¹ : Kˣ) : K) else 0

/-- The quantum Levi-Civita symbol: `(-q)^{l(σ)}` at `(σ1, σ2, σ3)`, zero if an index repeats. -/
def eps (i j k : Fin 3) : K :=
  if i ≠ j ∧ j ≠ k ∧ i ≠ k then
    (if j < i then -(q : K) else 1) * (if k < j then -(q : K) else 1) *
      if k < i then -(q : K) else 1
  else 0

variable {A : Type*} [Ring A] [Algebra K A]

/-- The relations of `A_q(SL₃)` for a `3 × 3` array of elements: the relation `R T T = T T R` of
(2.1) and the quantum determinant (2.2). -/
structure IsQSL3 (t : Fin 3 → Fin 3 → A) : Prop where
  rtt : ∀ i j k l, ∑ m, ∑ p, rMat q i j m p • (t m k * t p l)
    = ∑ m, ∑ p, rMat q m p k l • (t j p * t i m)
  det : ∑ i, ∑ j, ∑ k, eps q i j k • (t 0 i * t 1 j * t 2 k) = 1

theorem sum_rMat_left {M : Type*} [AddCommGroup M] [Module K M] (f : Fin 3 → Fin 3 → M)
    (i j : Fin 3) : ∑ m, ∑ p, rMat q i j m p • f m p
      = (if i = j then (q : K) else 1) • f i j
        + (if j < i then (q : K) - ((q⁻¹ : Kˣ) : K) else 0) • f j i := by
  fin_cases i <;> fin_cases j <;> simp [rMat, Fin.sum_univ_three, add_comm]

theorem sum_rMat_right {M : Type*} [AddCommGroup M] [Module K M] (f : Fin 3 → Fin 3 → M)
    (k l : Fin 3) : ∑ m, ∑ p, rMat q m p k l • f m p
      = (if k = l then (q : K) else 1) • f k l
        + (if k < l then (q : K) - ((q⁻¹ : Kˣ) : K) else 0) • f l k := by
  fin_cases k <;> fin_cases l <;> simp [rMat, Fin.sum_univ_three]

/-- The invariance of the quantum Levi-Civita symbol. It contains the determinant relation and is
stable under the coproduct. -/
def EpsInv (t : Fin 3 → Fin 3 → A) : Prop :=
  ∀ a b c, ∑ i, ∑ j, ∑ k, eps q i j k • (t a i * t b j * t c k) = algebraMap K A (eps q a b c)

/-- `R T T = T T R`. -/
def RTT (t : Fin 3 → Fin 3 → A) : Prop :=
  ∀ i j k l, ∑ m, ∑ p, rMat q i j m p • (t m k * t p l)
    = ∑ m, ∑ p, rMat q m p k l • (t j p * t i m)

/-- The product of two arrays, as in the coproduct `Δ(t_{ij}) = Σ_k t_{ik} ⊗ t_{kj}`. -/
def arr (s t : Fin 3 → Fin 3 → A) (i j : Fin 3) : A := ∑ k, s i k * t k j

variable {q}

theorem RTT.arr {s t : Fin 3 → Fin 3 → A} (hs : RTT q s) (ht : RTT q t)
    (h : ∀ i j k l, Commute (s i j) (t k l)) : RTT q (arr s t) := by
  intro i j k l
  have e : ∀ m p k l, QuantumR.arr s t m k * QuantumR.arr s t p l
      = ∑ a, ∑ b, (s m a * s p b) * (t a k * t b l) := fun m p k l => by
    rw [QuantumR.arr, QuantumR.arr, sum_mul_sum]
    refine sum_congr rfl fun a _ => sum_congr rfl fun b _ => ?_
    exact (h _ _ _ _).symm.mul_mul_mul_comm _ _
  calc ∑ m, ∑ p, rMat q i j m p • (QuantumR.arr s t m k * QuantumR.arr s t p l)
      = ∑ a, ∑ b, (∑ m, ∑ p, rMat q i j m p • (s m a * s p b)) * (t a k * t b l) := by
        simp only [e, Fin.sum_univ_three, add_mul, smul_add, smul_mul_assoc]
        abel
    _ = ∑ a, ∑ b, (∑ m, ∑ p, rMat q m p a b • (s j p * s i m)) * (t a k * t b l) := by
        simp only [hs i j _ _]
    _ = ∑ m, ∑ p, (s j p * s i m) * ∑ a, ∑ b, rMat q m p a b • (t a k * t b l) := by
        simp only [Fin.sum_univ_three, add_mul, mul_add, smul_mul_assoc, mul_smul_comm]
        abel
    _ = ∑ m, ∑ p, (s j p * s i m) * ∑ a, ∑ b, rMat q a b k l • (t p b * t m a) := by
        simp only [ht _ _ k l]
    _ = _ := by
        simp only [e, Fin.sum_univ_three, mul_add, smul_add, mul_smul_comm]
        abel

theorem sum_three {M : Type*} [AddCommMonoid M] (f : Fin 3 → Fin 3 → Fin 3 → M) :
    ∑ i, ∑ j, ∑ k, f i j k = ∑ u : Fin 3 × Fin 3 × Fin 3, f u.1 u.2.1 u.2.2 := by
  simp only [Fintype.sum_prod_type]

theorem EpsInv.arr {s t : Fin 3 → Fin 3 → A} (hs : EpsInv q s) (ht : EpsInv q t)
    (h : ∀ i j k l, Commute (s i j) (t k l)) : EpsInv q (arr s t) := by
  intro a b c
  have e : ∀ i j k, QuantumR.arr s t a i * QuantumR.arr s t b j * QuantumR.arr s t c k
      = ∑ x, ∑ y, ∑ z, (s a x * s b y * s c z) * (t x i * t y j * t z k) := fun i j k => by
    rw [QuantumR.arr, QuantumR.arr, QuantumR.arr, sum_mul_sum, sum_mul]
    refine sum_congr rfl fun x _ => ?_
    rw [sum_mul]
    refine sum_congr rfl fun y _ => ?_
    rw [mul_sum]
    refine sum_congr rfl fun z _ => ?_
    rw [(h b y x i).symm.mul_mul_mul_comm,
      ((h c z x i).symm.mul_left (h c z y j).symm).mul_mul_mul_comm]
  simp only [e]
  calc _ = ∑ x, ∑ y, ∑ z, (s a x * s b y * s c z)
        * ∑ i, ∑ j, ∑ k, eps q i j k • (t x i * t y j * t z k) := by
        simp only [sum_three, mul_sum, smul_sum, mul_smul_comm]
        exact sum_comm
    _ = _ := by
        rw [← hs a b c]
        refine sum_congr rfl fun x _ => sum_congr rfl fun y _ => sum_congr rfl fun z _ => ?_
        rw [ht x y z, ← Algebra.commutes, ← Algebra.smul_def]

/-- The relations of `A_q(SL₂)` for the entries of `(a b; c d)`. -/
structure IsQSL2 (q : Kˣ) (a b c d : A) : Prop where
  ab : a * b = (q : K) • (b * a)
  ac : a * c = (q : K) • (c * a)
  bd : b * d = (q : K) • (d * b)
  cd : c * d = (q : K) • (d * c)
  cb : c * b = b * c
  ad : a * d = 1 + (q : K) • (b * c)
  da : d * a = 1 + ((q⁻¹ : Kˣ) : K) • (b * c)

/-- The array with `(a b; c d)` in the rows and columns `1, 2`. -/
def blk₁ (a b c d : A) : Fin 3 → Fin 3 → A := ![![a, b, 0], ![c, d, 0], ![0, 0, 1]]

/-- The array with `(a b; c d)` in the rows and columns `2, 3`. -/
def blk₂ (a b c d : A) : Fin 3 → Fin 3 → A := ![![1, 0, 0], ![0, a, b], ![0, c, d]]

theorem rtt_blk₁ {a b c d : A} (h : IsQSL2 q a b c d) : RTT q (blk₁ a b c d) := by
  intro i j k l
  rw [sum_rMat_left q (fun m p => blk₁ a b c d m k * blk₁ a b c d p l),
    sum_rMat_right q (fun m p => blk₁ a b c d j p * blk₁ a b c d i m)]
  fin_cases i <;> fin_cases j <;> fin_cases k <;> fin_cases l <;>
    simp [blk₁, h.ab, h.ac, h.bd, h.cd, h.cb, h.ad, h.da, smul_smul, sub_smul, sub_mul]

theorem rtt_blk₂ {a b c d : A} (h : IsQSL2 q a b c d) : RTT q (blk₂ a b c d) := by
  intro i j k l
  rw [sum_rMat_left q (fun m p => blk₂ a b c d m k * blk₂ a b c d p l),
    sum_rMat_right q (fun m p => blk₂ a b c d j p * blk₂ a b c d i m)]
  fin_cases i <;> fin_cases j <;> fin_cases k <;> fin_cases l <;>
    simp [blk₂, h.ab, h.ac, h.bd, h.cd, h.cb, h.ad, h.da, smul_smul, sub_smul, sub_mul]

set_option maxHeartbeats 800000 in
-- 27 cases with a sum of 27 terms each
theorem epsInv_blk₁ {a b c d : A} (h : IsQSL2 q a b c d) : EpsInv q (blk₁ a b c d) := by
  intro x y z
  fin_cases x <;> fin_cases y <;> fin_cases z <;>
    simp [blk₁, eps, Fin.sum_univ_three, Algebra.algebraMap_eq_smul_one, mul_assoc, h.ab, h.cd,
      h.cb, h.ad, h.da, smul_smul]

set_option maxHeartbeats 800000 in
-- 27 cases with a sum of 27 terms each
theorem epsInv_blk₂ {a b c d : A} (h : IsQSL2 q a b c d) : EpsInv q (blk₂ a b c d) := by
  intro x y z
  fin_cases x <;> fin_cases y <;> fin_cases z <;>
    simp [blk₂, eps, Fin.sum_univ_three, Algebra.algebraMap_eq_smul_one, mul_assoc, h.ab, h.cd,
      h.cb, h.ad, h.da, smul_smul]

theorem IsQSL3.of_epsInv {t : Fin 3 → Fin 3 → A} (h : RTT q t) (h' : EpsInv q t) : IsQSL3 q t :=
  ⟨h, by rw [h' 0 1 2]; simp [eps]⟩

theorem commute_blk₁ {a b c d x : A} (ha : Commute a x) (hb : Commute b x) (hc : Commute c x)
    (hd : Commute d x) (i j : Fin 3) : Commute (blk₁ a b c d i j) x := by
  fin_cases i <;> fin_cases j <;> simp [blk₁, *]

theorem commute_blk₂ {a b c d x : A} (ha : Commute a x) (hb : Commute b x) (hc : Commute c x)
    (hd : Commute d x) (i j : Fin 3) : Commute (blk₂ a b c d i j) x := by
  fin_cases i <;> fin_cases j <;> simp [blk₂, *]

/-! ## The algebra `A_q(SL₃)` -/

variable (q) in
/-- The defining relations (2.1) and (2.2), in the free algebra on `t_{ij}`. -/
inductive QRel : FreeAlgebra K (Fin 3 × Fin 3) → FreeAlgebra K (Fin 3 × Fin 3) → Prop
  | rtt (i j k l : Fin 3) : QRel
      (∑ m, ∑ p, rMat q i j m p • (FreeAlgebra.ι K (m, k) * FreeAlgebra.ι K (p, l)))
      (∑ m, ∑ p, rMat q m p k l • (FreeAlgebra.ι K (j, p) * FreeAlgebra.ι K (i, m)))
  | det : QRel (∑ i, ∑ j, ∑ k, eps q i j k •
      (FreeAlgebra.ι K (0, i) * FreeAlgebra.ι K (1, j) * FreeAlgebra.ι K (2, k))) 1

variable (q) in
/-- **The quantised algebra of functions `A_q(SL₃)`.** -/
abbrev AqSL3 : Type _ := RingQuot (QRel q)

variable (q) in
/-- The generator `t_{ij}`. -/
noncomputable def tGen (i j : Fin 3) : AqSL3 q := RingQuot.mkAlgHom K (QRel q) (.ι K (i, j))

/-- The generators satisfy the relations. -/
theorem isQSL3_tGen : IsQSL3 q (tGen q) where
  rtt i j k l := by simpa [tGen] using RingQuot.mkAlgHom_rel K (QRel.rtt (q := q) i j k l)
  det := by simpa [tGen] using RingQuot.mkAlgHom_rel K (QRel.det (q := q))

/-- The homomorphism with prescribed values on the generators. -/
noncomputable def ofArray {t : Fin 3 → Fin 3 → A} (h : IsQSL3 q t) : AqSL3 q →ₐ[K] A :=
  RingQuot.liftAlgHom K ⟨FreeAlgebra.lift K fun p => t p.1 p.2, fun _ _ r => by
    cases r with
    | rtt i j k l => simpa using h.rtt i j k l
    | det => simpa using h.det⟩

@[simp] theorem ofArray_tGen {t : Fin 3 → Fin 3 → A} (h : IsQSL3 q t) (i j : Fin 3) :
    ofArray h (tGen q i j) = t i j := by simp [ofArray, tGen]

/-- `A_q(SL₃)` is generated by the `t_{ij}`. -/
theorem aq_induction {P : AqSL3 q → Prop} (hs : ∀ r : K, P (algebraMap K _ r))
    (ht : ∀ i j, P (tGen q i j)) (hm : ∀ a b, P a → P b → P (a * b))
    (ha : ∀ a b, P a → P b → P (a + b)) (f : AqSL3 q) : P f := by
  obtain ⟨f, rfl⟩ := RingQuot.mkAlgHom_surjective K (QRel q) f
  induction f using FreeAlgebra.induction with
  | grade0 r => simpa using hs r
  | grade1 x => exact ht x.1 x.2
  | mul a b h1 h2 => rw [map_mul]; exact hm _ _ h1 h2
  | add a b h1 h2 => rw [map_add]; exact ha _ _ h1 h2

end MathlibExt.Tetrahedron.QuantumR
