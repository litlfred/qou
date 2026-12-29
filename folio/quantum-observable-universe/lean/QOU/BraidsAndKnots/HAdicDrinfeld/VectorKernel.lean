import QOU.BraidsAndKnots.HAdicDrinfeld.VectorLoop
import BraidKnotOctonion.BMWHalfOrder

/-!
# Drinfeld's and Jimbo's representations of the Birman–Murakami–Wenzl algebra

Bean `qou-kzjb`. Both sets of operators on `(k^N)^{⊗(n+2)}` are representations of the same algebra
(`drinfeldRep`, `jimboRep`), they agree modulo the scale `c` with the Brauer representation over `ℚ`,
and on the first factors they do not depend on the number of the other factors
(`up_vCross`, `up_vCap`).

Base ring (§7c): an arbitrary commutative `ℚ`-algebra `k`. Sorry-free.
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld

open QOU.BraidsAndKnots.RationalAssociator QOU.KohnoBCD QOU.KZ.AssociatorLaws
open QOU.KohnoBCD.RMatrixBraid QOU.KohnoBCD.PairExtension QOU.KohnoBCD.BMWTensor
open QOU.KohnoBCD.BMWNilpotent
open HeckeTemperleyLieb.YangBaxterBraidAction (TPow strand ext1 strand_succ)
open scoped TensorProduct

universe u

attribute [local instance 10] ratEnd

/-! ## 1. The words modulo the scale -/

section Near

variable {k : Type*} [CommRing k] [Algebra ℚ k] {c : k} {E Φ : FreeAlgebra ℚ (Fin 2)}
  (hE : FreeAlgebra.algebraMapInv E = 1) (hΦ : FreeAlgebra.algebraMapInv Φ = 1) (s : ℚ)

variable {A : Type*} [Ring A] [Algebra k A] [Algebra ℚ A] (S : Subalgebra k A)

include hE hΦ in
/-- The words are `≡` the undeformed operators modulo `c S`, for every subalgebra `S` that contains the
undeformed operators. -/
theorem words_near {n : ℕ} {b e : Fin n → A} (hb : ∀ i, b i ∈ S) (he : ∀ i, e i ∈ S) (i : Fin n) :
    crossingWord E Φ s (c • 1) n b e i - b i ∈ near c (Subalgebra.toSubmodule S) ∧
      deformedAt Φ s (c • 1) n e b e i - e i ∈ near c (Subalgebra.toSubmodule S) := by
  letI : Algebra ℚ S := Algebra.compHom S (algebraMap ℚ k)
  let φ : S →ₐ[ℚ] A := S.val.toRingHom.toRatAlgHom
  let b' : Fin n → S := fun i => ⟨b i, hb i⟩
  let e' : Fin n → S := fun i => ⟨e i, he i⟩
  have h1 : φ (c • 1) = c • 1 := by
    change S.val (c • 1) = _; rw [map_smul, map_one]
  constructor
  · obtain ⟨y, hy⟩ := crossingWord_sub_mem (c := c) hE hΦ s n b' e' i
    have h2 := congrArg φ hy
    rw [map_sub, map_crossingWord, h1] at h2
    exact ⟨y.1, y.2, h2.symm⟩
  · obtain ⟨y, hy⟩ := deformedAt_sub_mem (c := c) hΦ s n e' b' e' i
    have h2 := congrArg φ hy
    rw [map_sub, map_deformedAt, h1] at h2
    exact ⟨y.1, y.2, h2.symm⟩

end Near

/-! ## 2. More factors -/

section Up

variable {k : Type u} [CommRing k] [Algebra ℚ k] {N : ℕ} {t : VecType} {c : k}
  {E Φ : FreeAlgebra ℚ (Fin 2)}

theorem ext1_words {V : Type u} [AddCommGroup V] [Module k V] (Q : Module.End k (V ⊗[k] V)) (s : ℚ)
    (n : ℕ) (i : Fin (n + 1)) :
    crossOp Q s c E Φ (n + 1) i.succ = ext1 V (TPow k V (n + 2)) (crossOp Q s c E Φ n i) ∧
      capOp Q s c Φ (n + 1) i.succ = ext1 V (TPow k V (n + 2)) (capOp Q s c Φ n i) := by
  let φ : Module.End k (TPow k V (n + 2)) →ₐ[ℚ] Module.End k (TPow k V (n + 3)) :=
    (ext1 V (TPow k V (n + 2))).toRingHom.toRatAlgHom
  have h1 : φ (c • 1) = c • 1 := by
    exact (map_smul (ext1 V (TPow k V (n + 2))) c 1).trans
      (congrArg (c • ·) (map_one (ext1 V (TPow k V (n + 2)))))
  have hs (P : Module.End k (V ⊗[k] V)) : (fun j => φ (rstrand P n j)) =
      fun j : Fin (n + 1) => rstrand P (n + 1) j.succ := funext fun j => by
    change ext1 V (TPow k V (n + 2)) (strand P n (n - j)) = strand P (n + 1) (n + 1 - (j + 1))
    rw [Nat.add_sub_add_right, strand_succ P (Nat.sub_le n j)]
  constructor
  · refine Eq.trans ?_ (map_crossingWord φ E Φ s (c • 1) (n + 1) _ _ i).symm
    rw [h1, hs, hs]; rfl
  · refine Eq.trans ?_ (map_deformedAt φ Φ s (c • 1) (n + 1) _ _ _ i).symm
    rw [h1, hs, hs]; rfl

theorem up_words {p i : ℕ} (hi : i ≤ p) : ∀ j,
    up k N p j (vCross t N c E Φ p (flipIdx p i)) = vCross t N c E Φ (p + j) (flipIdx (p + j) i) ∧
      up k N p j (vCap t N c Φ p (flipIdx p i)) = vCap t N c Φ (p + j) (flipIdx (p + j) i)
  | 0 => ⟨rfl, rfl⟩
  | j + 1 => by
    have h : flipIdx (p + j + 1) i = (flipIdx (p + j) i).succ := Fin.ext (by
      change p + j + 1 - i = p + j - i + 1; omega)
    obtain ⟨h1, h2⟩ := up_words hi j
    change ext1 (Fin N → k) (TPow k (Fin N → k) (p + j + 2)) (up k N p j _) =
        vCross t N c E Φ (p + j + 1) (flipIdx (p + j + 1) i) ∧
      ext1 (Fin N → k) (TPow k (Fin N → k) (p + j + 2)) (up k N p j _) =
        vCap t N c Φ (p + j + 1) (flipIdx (p + j + 1) i)
    rw [h1, h2, h]
    exact ⟨(ext1_words _ _ _ _).1.symm, (ext1_words (E := E) _ _ _ _).2.symm⟩

end Up

/-! ## 3. The two representations -/

section Reps

variable {k : Type u} [CommRing k] [Algebra ℚ k] {N : ℕ} (t : VecType) (c : k)
  (E Φ : FreeAlgebra ℚ (Fin 2)) (s : kˣ) (a' : k)

/-- The algebra on which the representations are compared: words in the `t_i`, `e_i`. -/
abbrev Gen (p : ℕ) : Type := Fin (p + 1) ⊕ Fin (p + 1)

/-- The Brauer representation over `ℚ`. -/
noncomputable def brauerRep (t : VecType) (N p : ℕ) :
    FreeAlgebra ℚ (Gen p) →ₐ[ℚ] Module.End ℚ (TPow ℚ (Fin N → ℚ) (p + 2)) :=
  FreeAlgebra.lift ℚ (Sum.elim (fun i => flipS ℚ N p i) fun i => cupS ℚ t N p i)

/-- Drinfeld's representation. -/
noncomputable def drinfeldRep (N p : ℕ) :
    FreeAlgebra k (Gen p) →ₐ[k] Module.End k (TPow k (Fin N → k) (p + 2)) :=
  FreeAlgebra.lift k (Sum.elim (fun i => vCross t N c E Φ p (flipIdx p i))
    fun i => a' • vCap t N c Φ p (flipIdx p i))

/-- Jimbo's crossing. -/
noncomputable abbrev jCross (N p i : ℕ) : Module.End k (TPow k (Fin N → k) (p + 2)) :=
  strand (rMat (s ^ 2 : kˣ).1 ((s ^ 2)⁻¹ : kˣ).1 (t.weight (N := N) s)) p i

/-- Jimbo's cup and cap. -/
noncomputable abbrev jCap (N p i : ℕ) : Module.End k (TPow k (Fin N → k) (p + 2)) :=
  strand (BMWTensor.capCup (cupT (t.weight (N := N) s)) (capT (t.weight s))) p i

/-- Jimbo's representation. -/
noncomputable def jimboRep (N p : ℕ) :
    FreeAlgebra k (Gen p) →ₐ[k] Module.End k (TPow k (Fin N → k) (p + 2)) :=
  FreeAlgebra.lift k (Sum.elim (fun i => jCross t s N p i) fun i => jCap t s N p i)

/-- What is known about Drinfeld's braids for `so(N)` or `sp(N)`: they are a representation with
Jimbo's parameters, for `s ≡ 1`, and `a' ≡ 1`. -/
structure VectorData (N : ℕ) : Prop where
  hE : FreeAlgebra.algebraMapInv E = 1
  hΦ : FreeAlgebra.algebraMapInv Φ = 1
  nil : IsNilpotent c
  near_s : ∃ y, (s : k) - 1 = c * y
  near_a : ∃ y, a' - 1 = c * y
  rel : ∀ n, IsBMWRep (n + 1) ((s ^ 2 : kˣ).1 - ((s ^ 2)⁻¹ : kˣ).1) (t.twist N s : kˣ).1
    ((t.twist N s)⁻¹ : kˣ).1 (capT (t.weight (N := N) s) (cupT (t.weight s)))
    (vCross t N c E Φ n) fun i => a' • vCap t N c Φ n i

end Reps

section Data

variable {k : Type u} [CommRing k] [Algebra ℚ k] {N : ℕ} {t : VecType} (ht : t.Valid N) (hN : N ≠ 0)
  {c : k} {E Φ : FreeAlgebra ℚ (Fin 2)}

include ht hN in
/-- The scalar `a` is `≡ 1`. -/
theorem isMiddle_near (hΦ : FreeAlgebra.algebraMapInv Φ = 1) {a : k} (ha : IsMiddle t N c Φ a) :
    ∃ y, a - 1 = c * y := by
  let π : k →ₐ[ℚ] k ⧸ Ideal.span {c} := (Ideal.Quotient.mk (Ideal.span {c})).toRatAlgHom
  have h0 : π c = 0 := Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.mem_span_singleton_self c)
  have h1 := isMiddle_map π N t ha
  rw [h0] at h1
  have h2 : IsMiddle t N (0 : k ⧸ Ideal.span {c}) Φ 1 := by
    change _ * eval ((0 : k ⧸ Ideal.span {c}) • 1 * _) ((0 : k ⧸ Ideal.span {c}) • 1 * _) Φ * _ = _
    rw [zero_smul, zero_mul, zero_mul, KZ.AssociatorLaws.eval_zero_zero, hΦ, map_one, mul_one, one_smul]
  have h3 : π a = π 1 := (isMiddle_unique ht hN h1 h2).trans (map_one π).symm
  exact Ideal.mem_span_singleton.mp (Ideal.Quotient.eq.mp h3)

/-- **Drinfeld's braids have the properties of `VectorData`.** -/
theorem exists_vectorData (ht : t.Valid N) (hN : N ≠ 0) {M m : ℕ}
    (hE : FreeAlgebra.algebraMapInv E = 1) (hΦ : AssocU4 M E Φ)
    (hl : (eval (Polynomial.X : Polynomial ℚ) 0 E).coeff 1 ≠ 0) (hm : c ^ m = 0) (hmM : m < M)
    (hc : c ^ M = 0) : ∃ a', VectorData t c E Φ (halfUnit hE hΦ hc) a' N := by
  obtain ⟨a, a', δ, ha, h1, h⟩ := exists_vector_words hE hΦ hc t ht hN
  obtain rfl := loop_eq ht hN hE hΦ hl hm hmM hc ha h1 (h 1)
  refine ⟨a', hE, hΦ.const, ⟨M, hc⟩, halfUnit_near hE hΦ hc, ?_, h⟩
  obtain ⟨y, hy⟩ := isMiddle_near ht hN hΦ.const h1
  exact ⟨-(a' * y), by linear_combination ha - a' * hy⟩

end Data

end QOU.BraidsAndKnots.HAdicDrinfeld
