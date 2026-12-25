import MathlibExt.Tetrahedron.QuantumTetrahedronModel
import MathlibExt.Tetrahedron.KunibaOkadoTriad
import Mathlib.Algebra.RingQuot
import Mathlib.LinearAlgebra.LinearIndependent.Lemmas

/-!
# The closed form (2.20) of the 3D R, and the independence of the PBW monomials of type `A₂`

* `entry q a b c i j k` is the closed form of the matrix element `R^{abc}_{ijk}`, eq. (2.20) of
  Kuniba–Okado, written with Gaussian binomials so that it has no denominators; `bracket` is the
  comparison with the quotient of q-factorials which is printed there. `col_apply` proves that these
  are the matrix elements of the operator of `QuantumThreeDR`.
* `quantumTetrahedron` puts the tetrahedron equation into the form `KOQuantumTetrahedron`.
* `isTriple_iff_serre`: if `1 - q²` is a unit, a triple is the same thing as a pair `x, y` with the
  two q-Serre relations, so `Pos q` below is the positive part of quantum `sl₃`.
* `mon_injective`: the ordered monomials of `Pos q` are linearly independent, by the action on the
  vacuum of the model of `QuantumTetrahedronModel`.

## Base ring (§7c)

Every commutative ring with a unit `q`; `isTriple_iff_serre` needs `1 - q²` to be a unit.

-- Ref: [kuniba-okado2012] eq. (2.20), (2.40).
-/

set_option autoImplicit false

namespace MathlibExt.Tetrahedron.QuantumR

open Finset MathlibExt.HasseSchmidtAndQDividedPowerRMatrix

variable {K : Type*} [CommRing K] (q : Kˣ)

/-- One term of (2.20), `λ` and `μ` being the summation variables. -/
def term (c i j k l m : ℕ) : K :=
  (-1) ^ l * pw q (i * (c - j) + (k + 1) * l + m * (m - k))
    * qBinom (pw q 2) i m * qBinom (pw q 2) j l * desc q (c + m) m

/-- **The matrix element `R^{abc}_{ijk}` of the 3D R, eq. (2.20) of Kuniba–Okado.** -/
def entry (a b c i j k : ℕ) : K :=
  if i + j = a + b ∧ j + k = b + c then ∑ t ∈ antidiagonal b, term q c i j k t.1 t.2 else 0

/-- `(1 - q²)(1 - q⁴) ⋯ (1 - q^{2n})`. -/
def poch (n : ℕ) : K := desc q n n

theorem poch_succ (n : ℕ) : poch q (n + 1) = br q (n + 1) * poch q n := by
  rw [poch, desc_succ, Nat.add_sub_cancel, poch]

theorem poch_eq (n : ℕ) : poch q n = (1 - pw q 2) ^ n * qFact (pw q 2) n := by
  have hp : ∀ n : ℕ, pw q (2 * n) = pw q 2 ^ n := fun n => by
    induction n with
    | zero => simp [pw_zero]
    | succ n ih => rw [pow_succ, ← ih, pw_mul]; push_cast; ring_nf
  have hb : ∀ n : ℕ, br q n = (1 - pw q 2) * qInt (pw q 2) n := fun n => by
    induction n with
    | zero => simp [br_zero, qInt]
    | succ n ih =>
      rw [qInt_succ, mul_add, ← ih, br, br, hp, hp, pow_succ]
      ring
  induction n with
  | zero => simp [poch, desc, qFact]
  | succ n ih => rw [poch_succ, ih, hb, qFact_succ, pow_succ]; ring

theorem desc_mul_poch (c m : ℕ) : desc q (c + m) m * poch q c = poch q (c + m) := by
  induction m with
  | zero => simp [desc]
  | succ m ih =>
    rw [desc_succ, ← add_assoc, Nat.add_sub_cancel, mul_assoc, ih, poch_succ]

/-- The bracket printed in (2.20): the coefficient is
`(q²)_i (q²)_j (q²)_{c+μ} / ((q²)_μ (q²)_λ (q²)_{i-μ} (q²)_{j-λ} (q²)_c)`. -/
theorem bracket {c i j l m : ℕ} (hm : m ≤ i) (hl : l ≤ j) :
    qBinom (pw q 2) i m * qBinom (pw q 2) j l * desc q (c + m) m
        * (poch q m * poch q l * poch q (i - m) * poch q (j - l) * poch q c)
      = poch q i * poch q j * poch q (c + m) := by
  have h1 : ∀ {n k : ℕ}, k ≤ n →
      qBinom (pw q 2) n k * (poch q k * poch q (n - k)) = poch q n := fun {n k} h => by
    rw [poch_eq, poch_eq, poch_eq, ← qBinom_mul_qFact_mul_qFact (pw q 2) h,
      ← Nat.add_sub_cancel' h, pow_add, Nat.add_sub_cancel_left]
    ring
  rw [← h1 hm, ← h1 hl, ← desc_mul_poch]
  ring

theorem coef_eq_term {i j k l m : ℕ} (hl : l ≤ j) (hm : m ≤ i) (hk : m ≤ k + (j - l)) :
    coef q i j k (j - l) (i - m) = term q (k + (j - l) - m) i j k l m := by
  obtain ⟨u, rfl⟩ : ∃ u, j = l + u := ⟨j - l, by omega⟩
  obtain ⟨v, rfl⟩ : ∃ v, i = m + v := ⟨i - m, by omega⟩
  simp only [Nat.add_sub_cancel_left] at hk ⊢
  have e1 : l + u - u = l := by omega
  have e2 : m + v - v = m := by omega
  have b1 : qBinom (pw q 2) (m + v) v = qBinom (pw q 2) (m + v) m := by
    rw [← qBinom_symm (pw q 2) (Nat.le_add_right m v), Nat.add_sub_cancel_left]
  have b2 : qBinom (pw q 2) (l + u) u = qBinom (pw q 2) (l + u) l := by
    rw [← qBinom_symm (pw q 2) (Nat.le_add_right l u), Nat.add_sub_cancel_left]
  rw [coef, term, e1, e2, b1, b2, Nat.sub_add_cancel hk]
  congr 4
  congr 1
  push_cast [Nat.cast_sub hk]
  ring

/-- **The matrix elements of the 3D R are given by (2.20).** -/
theorem col_apply (a b c i j k : ℕ) : col q i j k (a, b, c) = entry q a b c i j k := by
  have h0 : col q i j k (a, b, c)
      = ∑ l ∈ range (j + 1), ∑ m ∈ range (i + 1),
          if (i + j = a + b ∧ j + k = b + c) ∧ l + m = b then term q c i j k l m else 0 := by
    rw [col, ← sum_range_reflect]
    simp only [Finsupp.finset_sum_apply]
    refine sum_congr rfl fun l hl => ?_
    rw [← sum_range_reflect]
    refine sum_congr rfl fun m hm => ?_
    have hl' : l ≤ j := by have := mem_range.1 hl; omega
    have hm' : m ≤ i := by have := mem_range.1 hm; omega
    rw [show j + 1 - 1 - l = j - l by omega, show i + 1 - 1 - m = i - m by omega,
      show j - (j - l) = l by omega, show i - (i - m) = m by omega, Finsupp.smul_apply, ket,
      smul_eq_mul, Finsupp.single_apply]
    by_cases hk : m ≤ k + (j - l)
    · by_cases hc : (i + j = a + b ∧ j + k = b + c) ∧ l + m = b
      · have hc' : k + (j - l) - m = c := by omega
        rw [if_pos hc, if_pos (by simp only [Prod.mk.injEq]; omega), mul_one, coef_eq_term q hl' hm' hk,
          hc']
      · rw [if_neg hc, if_neg (by simp only [Prod.mk.injEq]; omega), mul_zero]
    · have hd : coef q i j k (j - l) (i - m) = 0 := by
        rw [coef, show i - (i - m) = m by omega,
          desc, prod_eq_zero (mem_range.2 (by omega : k + (j - l) < m)) (by
            rw [Nat.sub_self, br_zero]), mul_zero]
      rw [hd, zero_mul, if_neg (by omega)]
  rw [h0, entry]
  split_ifs with hc
  · simp only [hc, and_self, true_and]
    rw [← sum_product', ← sum_filter]
    refine sum_subset_zero_on_sdiff (fun t ht => ?_) (fun t ht => ?_) fun _ _ => rfl
    · exact mem_antidiagonal.2 (mem_filter.1 ht).2
    · obtain ⟨h1, h2⟩ := mem_sdiff.1 ht
      have h1' := mem_antidiagonal.1 h1
      rw [mem_filter, mem_product, mem_range, mem_range] at h2
      rcases (by omega : j < t.1 ∨ i < t.2) with h | h
      · rw [term, qBinom_of_lt _ h, mul_zero, zero_mul]
      · rw [term, qBinom_of_lt _ h, mul_zero, zero_mul, zero_mul]
  · simp [hc]

/-- **The tetrahedron equation (2.40) of Kuniba and Okado for the quantum 3D R.**

Cited result: arxiv-1208.1586v4#equation:2.40 -/
theorem quantumTetrahedron :
    KunibaOkado.KOQuantumTetrahedron fun p r s => ⇑(slotR (K := K) q p r s) :=
  tetrahedron q

/-- The operator in the slots `p, r, s` has the matrix elements (2.20). -/
theorem slotR_single (p r s : Fin 6) (n : Fin 6 → ℕ) :
    slotR q p r s (Finsupp.single n 1)
      = lift (fun a b c => Finsupp.single (upd n p r s a b c) 1) (col q (n p) (n r) (n s)) := by
  rw [slotR, Finsupp.linearCombination_single, one_smul]

/-! ## The change of PBW basis -/

section Algebra

variable {A : Type*} [Ring A] [Algebra K A]

/-- If `1 - q²` is a unit, triples are pairs with the two q-Serre relations. -/
theorem isTriple_iff_serre {u : K} (hu : br q 1 * u = 1) (x y : A) :
    IsTriple q x (u • (y * x - pw q 1 • (x * y))) y ↔
      y * x * x + x * x * y = (pw q 1 + pw q (-1)) • (x * y * x) ∧
      y * y * x + x * y * y = (pw q 1 + pw q (-1)) • (y * x * y) := by
  have k : pw q 1 * pw q (-1) = 1 := pw_mul_cancel q 1
  have hu' : ∀ w w' : A, u • w = u • w' ↔ w = w' := fun w w' => by
    refine ⟨fun h => ?_, fun h => by rw [h]⟩
    have h' := congrArg (fun t => br q 1 • t) h
    simpa only [smul_smul, hu, one_smul] using h'
  have hq : ∀ w w' : A, pw q 1 • w = pw q 1 • w' ↔ w = w' := fun w w' => by
    refine ⟨fun h => ?_, fun h => by rw [h]⟩
    have h' := congrArg (fun t => pw q (-1) • t) h
    simpa only [smul_smul, mul_comm (pw q (-1)), k, one_smul] using h'
  have e1 : x * (u • (y * x - pw q 1 • (x * y))) = pw q 1 • (u • (y * x - pw q 1 • (x * y)) * x) ↔
      y * x * x + x * x * y = (pw q 1 + pw q (-1)) • (x * y * x) := by
    rw [mul_smul_comm, smul_mul_assoc, smul_comm (pw q 1) u, hu', ← hq (y * x * x + _)]
    simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, smul_sub, smul_add, smul_smul,
      mul_add, k, ← mul_assoc]
    constructor <;> intro h
    · linear_combination (norm := module) (-1 : K) • h
    · linear_combination (norm := module) (-1 : K) • h
  have e2 : u • (y * x - pw q 1 • (x * y)) * y = pw q 1 • (y * (u • (y * x - pw q 1 • (x * y)))) ↔
      y * y * x + x * y * y = (pw q 1 + pw q (-1)) • (y * x * y) := by
    rw [mul_smul_comm, smul_mul_assoc, smul_comm (pw q 1) u, hu', ← hq (y * y * x + _)]
    simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, smul_sub, smul_add, smul_smul,
      mul_add, k, ← mul_assoc]
    constructor <;> intro h
    · linear_combination (norm := module) (-1 : K) • h
    · linear_combination (norm := module) (-1 : K) • h
  rw [← e1, ← e2]
  exact ⟨fun h => ⟨h.xz, h.zy⟩, fun h => ⟨h.1, h.2, by rw [smul_smul, hu, one_smul]; abel⟩⟩

/-- The relations of a triple on three free generators `0, 1, 2` for `x, z, y`. -/
inductive Rel : FreeAlgebra K (Fin 3) → FreeAlgebra K (Fin 3) → Prop
  | xz : Rel (.ι K 0 * .ι K 1) (pw q 1 • (.ι K 1 * .ι K 0))
  | zy : Rel (.ι K 1 * .ι K 2) (pw q 1 • (.ι K 2 * .ι K 1))
  | yx : Rel (.ι K 2 * .ι K 0) (pw q 1 • (.ι K 0 * .ι K 2) + br q 1 • .ι K 1)

/-- The algebra of the universal triple; for `1 - q²` a unit, the positive part of quantum `sl₃`. -/
abbrev Pos : Type _ := RingQuot (Rel q)

/-- The generator `0, 1, 2`, that is `x, z, y`. -/
noncomputable def gen (i : Fin 3) : Pos q := RingQuot.mkAlgHom K (Rel q) (.ι K i)

theorem isTriple_gen : IsTriple q (gen q 0) (gen q 1) (gen q 2) where
  xz := by simpa only [gen, map_mul, map_smul] using RingQuot.mkAlgHom_rel K (Rel.xz (q := q))
  zy := by simpa only [gen, map_mul, map_smul] using RingQuot.mkAlgHom_rel K (Rel.zy (q := q))
  yx := by
    simpa only [gen, map_mul, map_smul, map_add] using RingQuot.mkAlgHom_rel K (Rel.yx (q := q))

/-- The homomorphism to an algebra with a triple. -/
noncomputable def toAlg {x z y : A} (h : IsTriple q x z y) : Pos q →ₐ[K] A :=
  RingQuot.liftAlgHom K ⟨FreeAlgebra.lift K ![x, z, y], fun u v r => by
    cases r
    · simpa using h.xz
    · simpa using h.zy
    · simpa using h.yx⟩

theorem toAlg_gen {x z y : A} (h : IsTriple q x z y) (i : Fin 3) :
    toAlg q h (gen q i) = ![x, z, y] i := by
  rw [toAlg, gen, RingQuot.liftAlgHom_mkAlgHom_apply, FreeAlgebra.lift_ι_apply]

/-- **The ordered monomials of the positive part are linearly independent.** -/
theorem mon_injective :
    Function.Injective (lift (mon q (gen q 0) (gen q 1) (gen q 2)) : F3 K →ₗ[K] Pos q) := by
  have hj : Function.Injective (fun n : ℕ × ℕ × ℕ => (n.1, n.2.1, 0, n.2.2, 0, 0)) :=
    fun n m h => by
      simp only [Prod.mk.injEq] at h
      exact Prod.ext h.1 (Prod.ext h.2.1 h.2.2.2.1)
  have hc : ∀ v : F3 K, toAlg q (Model.axb q) (lift (mon q (gen q 0) (gen q 1) (gen q 2)) v)
      (Model.vec K 0 0 0 0 0 0)
        = Finsupp.lmapDomain K K (fun n : ℕ × ℕ × ℕ => (n.1, n.2.1, 0, n.2.2, 0, 0)) v := by
    intro v
    suffices hs : ((LinearMap.applyₗ (Model.vec K 0 0 0 0 0 0)).comp
        (toAlg q (Model.axb q)).toLinearMap).comp (lift (mon q (gen q 0) (gen q 1) (gen q 2)))
        = Finsupp.lmapDomain K K (fun n : ℕ × ℕ × ℕ => (n.1, n.2.1, 0, n.2.2, 0, 0)) from
      LinearMap.congr_fun hs v
    refine ext_ket fun i j k => ?_
    have h1 := Model.first_vac (K := K) q ![i, j, k, 0, 0, 0]
    have h2 : (Finsupp.lmapDomain K K
        (fun n : ℕ × ℕ × ℕ => (n.1, n.2.1, 0, n.2.2, 0, 0))) (ket K i j k)
          = Model.vec K i j 0 k 0 0 := by
      rw [Finsupp.lmapDomain_apply, ket, Finsupp.mapDomain_single]
      rfl
    rw [h2, LinearMap.comp_apply, LinearMap.comp_apply, lift_ket, AlgHom.toLinearMap_apply,
      LinearMap.applyₗ_apply_apply, mon, map_smul, map_mul, map_mul, map_pow, map_pow, map_pow,
      toAlg_gen, toAlg_gen, toAlg_gen]
    have h3 : wordVal q [(0, Model.a q), (1, Model.x q), (3, Model.e q), (2, Model.b q),
        (4, Model.d q), (5, Model.c q)] ![i, j, k, 0, 0, 0]
        = pw q (tri i + tri j + tri k) • (Model.a q ^ i * Model.x q ^ j * Model.b q ^ k) := by
      simp [wordVal, npow, tri_zero, pw_zero, smul_smul, pw_mul, mul_assoc]
      congr 1
      ring_nf
    rw [h3] at h1
    exact h1
  intro v w h
  refine Finsupp.mapDomain_injective hj ?_
  have h' := congrArg (fun t => toAlg q (Model.axb q) t (Model.vec K 0 0 0 0 0 0)) h
  simp only [hc] at h'
  exact h'

end Algebra

end MathlibExt.Tetrahedron.QuantumR
