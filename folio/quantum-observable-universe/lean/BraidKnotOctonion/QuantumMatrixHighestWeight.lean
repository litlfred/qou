import BraidKnotOctonion.QuantumMatrixColumnAction
import BraidKnotOctonion.QuantumSl2YangBaxterRing

/-!
# Highest weight vectors in the tensor product of two quantum symmetric powers

`U_q(gl_{n+1})` acts on the polynomials `P` in `x₀, …, x_n`, and on `P ⊗ P` through the coproduct
(`colActE`). The polynomials of degree `μ` are the quantum symmetric power `S^μ`. The basis vector
`x₀^{μ₁-i+a} x₁^{i-a} ⊗ x₀^{μ₂-a} x₁^a` is `pairMon a`.

* `mem_pairWeight_iff`: the vectors of weight `(μ₁ + μ₂ - i, i, 0, …, 0)` in `S^{μ₁} ⊗ S^{μ₂}` are
  the combinations of `pairMon 0, …, pairMon i`;
* `highest_iff`: for `i ≤ min(μ₁, μ₂)` such a vector is killed by all `E_p` exactly when it is a
  multiple of
  `v_i = ∑_a (-1)^a [i choose a] q^{a (μ₂ - a + 1)} pairMon a`   (`highVec`).

*Proof.* `E_p` kills every `pairMon a` for `p ≥ 1`. The equation `E_0 (∑ c_a pairMon a) = 0` is the
recursion `c_{a+1} [a+1] = - c_a [i-a] q^{μ₂-2a}`. Its solution is the coefficient above, by
`[a+1] [i choose a+1] = [i-a] [i choose a]` (`qbinomOf_succ`).

The scalars are a commutative ring with a unit `q`. The quantum integers have to be units only for
the uniqueness.

-- Ref: [toledano-laredo2000] Toledano Laredo, arXiv math/0009181, Lemma 6.1.
-/

universe u

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2 Finset
open scoped TensorProduct

variable {R : Type u} [CommRing R] {q qi : R}

/-! ### Quantum binomial coefficients -/

/-- The quantum binomial coefficient that is invariant under `q ↦ q⁻¹`, by its Pascal rule. -/
def qbinomOf (q qi : R) : ℕ → ℕ → R
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => q ^ (k + 1) * qbinomOf q qi n (k + 1) + qi ^ (n - k) * qbinomOf q qi n k

theorem qbinomOf_zero (n : ℕ) : qbinomOf q qi n 0 = 1 := by cases n <;> rfl

theorem qbinomOf_eq_zero : ∀ {n k : ℕ}, n < k → qbinomOf q qi n k = 0
  | 0, _ + 1, _ => rfl
  | n + 1, k + 1, h => by
    rw [qbinomOf, qbinomOf_eq_zero (by omega : n < k + 1), qbinomOf_eq_zero (by omega : n < k),
      mul_zero, mul_zero, add_zero]

/-- `[n+1] = q^{k+1} [n-k] + q^{-(n-k)} [k+1]`. -/
theorem qintOf_split_succ {n k : ℕ} (h : k ≤ n) :
    qintOf q qi (n + 1) =
      q ^ (k + 1) * qintOf q qi (n - k) + qi ^ (n - k) * qintOf q qi (k + 1) := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' h
  rw [Nat.add_sub_cancel]
  clear h
  induction k with
  | zero => rw [qintOf_succ', qintOf_one]; ring
  | succ k ih =>
    rw [qintOf_succ' q qi (m + (k + 1)), ← Nat.add_assoc, ih, qintOf_succ' q qi (k + 1)]
    ring

/-- `[k+1] [n choose k+1] = [n-k] [n choose k]`. -/
theorem qbinomOf_succ : ∀ {n k : ℕ}, k ≤ n →
    qintOf q qi (k + 1) * qbinomOf q qi n (k + 1) = qintOf q qi (n - k) * qbinomOf q qi n k
  | 0, k, h => by
    obtain rfl : k = 0 := by omega
    simp [qbinomOf]
  | n + 1, k, h => by
    have hB : qintOf q qi (n + 1 - k) * qbinomOf q qi (n + 1) k =
        qintOf q qi (n + 1) * qbinomOf q qi n k := by
      cases k with
      | zero => rw [qbinomOf_zero, qbinomOf_zero, Nat.sub_zero]
      | succ j =>
        have ih := qbinomOf_succ (show j ≤ n by omega)
        rw [qbinomOf, show n + 1 - (j + 1) = n - j by omega,
          qintOf_split_succ (show j ≤ n by omega)]
        linear_combination (-qi ^ (n - j)) * ih
    rcases Nat.lt_or_ge n k with h1 | h1
    · obtain rfl : k = n + 1 := by omega
      rw [qbinomOf_eq_zero (Nat.lt_succ_self _), Nat.sub_self, qintOf_zero, mul_zero, zero_mul]
    · rw [hB, qbinomOf, qintOf_split_succ h1]
      linear_combination q ^ (k + 1) * qbinomOf_succ h1

/-! ### The weight space -/

variable {n : ℕ}

/-- The exponent `x₀^x x₁^y`. -/
def twoExp (n x y : ℕ) : Fin (n + 1) → ℕ := fun l =>
  if (l : ℕ) = 0 then x else if (l : ℕ) = 1 then y else 0

/-- The basis vector `x₀^{μ₁-i+a} x₁^{i-a} ⊗ x₀^{μ₂-a} x₁^a`. -/
noncomputable def pairMon (R : Type u) [CommRing R] (n μ₁ μ₂ i a : ℕ) : Fock R n ⊗[R] Fock R n :=
  rowMon R (twoExp n (μ₁ - i + a) (i - a)) (twoExp n (μ₂ - a) a)

/-- The vectors of weight `(μ₁ + μ₂ - i, i, 0, …, 0)` in `S^{μ₁} ⊗ S^{μ₂}`: the combinations of the
monomials `x^b ⊗ x^c` with `|b| = μ₁`, `|c| = μ₂` and `b + c = (μ₁ + μ₂ - i, i, 0, …, 0)`. -/
noncomputable def pairWeight (R : Type u) [CommRing R] (n μ₁ μ₂ i : ℕ) :
    Submodule R (Fock R n ⊗[R] Fock R n) :=
  Submodule.span R {w | ∃ b c : Fin (n + 1) → ℕ, ∑ l, b l = μ₁ ∧ ∑ l, c l = μ₂ ∧
    (∀ l, b l + c l = twoExp n (μ₁ + μ₂ - i) i l) ∧ w = rowMon R b c}

theorem sum_twoExp (hn : 1 ≤ n) (x y : ℕ) : ∑ l, twoExp n x y l = x + y := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
  rw [Fin.sum_univ_succ, Fin.sum_univ_succ]
  simp [twoExp]

theorem mem_pairWeight_iff (hn : 1 ≤ n) {μ₁ μ₂ i : ℕ} (h1 : i ≤ μ₁) (h2 : i ≤ μ₂)
    (w : Fock R n ⊗[R] Fock R n) :
    w ∈ pairWeight R n μ₁ μ₂ i ↔
      ∃ c : ℕ → R, w = ∑ a ∈ range (i + 1), c a • pairMon R n μ₁ μ₂ i a := by
  constructor
  · intro hw
    induction hw using Submodule.span_induction with
    | mem w hw =>
      obtain ⟨b, c, hb, hc, hbc, rfl⟩ := hw
      have l0 : (0 : ℕ) < n + 1 := by omega
      have l1 : (1 : ℕ) < n + 1 := by omega
      have e0 : b ⟨0, l0⟩ + c ⟨0, l0⟩ = μ₁ + μ₂ - i := by simpa [twoExp] using hbc ⟨0, l0⟩
      have e1 : b ⟨1, l1⟩ + c ⟨1, l1⟩ = i := by simpa [twoExp] using hbc ⟨1, l1⟩
      have e2 : ∀ l : Fin (n + 1), (l : ℕ) ≠ 0 → (l : ℕ) ≠ 1 → b l = 0 ∧ c l = 0 := by
        intro l h0 h1
        have := hbc l
        rw [twoExp, if_neg h0, if_neg h1] at this
        omega
      have ec : c = twoExp n (c ⟨0, l0⟩) (c ⟨1, l1⟩) := funext fun l => by
        unfold twoExp; split_ifs with h0 h1
        · exact congrArg c (Fin.ext h0)
        · exact congrArg c (Fin.ext h1)
        · exact (e2 l h0 h1).2
      have eb : b = twoExp n (b ⟨0, l0⟩) (b ⟨1, l1⟩) := funext fun l => by
        unfold twoExp; split_ifs with h0 h1
        · exact congrArg b (Fin.ext h0)
        · exact congrArg b (Fin.ext h1)
        · exact (e2 l h0 h1).1
      have sb : b ⟨0, l0⟩ + b ⟨1, l1⟩ = μ₁ := by rw [← hb, ← sum_twoExp hn, ← eb]
      have sc : c ⟨0, l0⟩ + c ⟨1, l1⟩ = μ₂ := by rw [← hc, ← sum_twoExp hn, ← ec]
      refine ⟨fun a => if a = c ⟨1, l1⟩ then 1 else 0, ?_⟩
      simp only [ite_smul, one_smul, zero_smul]
      rw [sum_ite_eq' , if_pos (mem_range.2 (by omega)), pairMon, ← show b ⟨0, l0⟩ =
        μ₁ - i + c ⟨1, l1⟩ by omega, ← show b ⟨1, l1⟩ = i - c ⟨1, l1⟩ by omega,
        ← show c ⟨0, l0⟩ = μ₂ - c ⟨1, l1⟩ by omega, ← eb, ← ec]
    | zero => exact ⟨0, by simp⟩
    | add x y _ _ hx hy =>
      obtain ⟨c, rfl⟩ := hx; obtain ⟨d, rfl⟩ := hy
      exact ⟨c + d, by simp only [Pi.add_apply, add_smul, sum_add_distrib]⟩
    | smul r x _ hx =>
      obtain ⟨c, rfl⟩ := hx
      exact ⟨fun a => r * c a, by simp only [smul_sum, mul_smul]⟩
  · rintro ⟨c, rfl⟩
    refine Submodule.sum_mem _ fun a ha => Submodule.smul_mem _ _ (Submodule.subset_span ?_)
    have ha := mem_range.1 ha
    refine ⟨_, _, ?_, ?_, fun l => ?_, rfl⟩
    · rw [sum_twoExp hn]; omega
    · rw [sum_twoExp hn]; omega
    · unfold twoExp; split_ifs <;> omega

/-! ### The equation -/

theorem ev_twoExp (x y p : ℕ) (hp : p < n + 1) :
    ev p (twoExp n x y) = if p = 0 then x else if p = 1 then y else 0 := ev_eq _ hp

theorem up_dn_twoExp (x y : ℕ) : up 0 (dn (0 + 1) (twoExp n x y)) = twoExp n (x + 1) (y - 1) :=
  funext fun l => by simp only [up, dn, twoExp]; split_ifs <;> omega

/-- `E_p` kills the vectors with exponents only at `0` and `1`, for `p ≥ 1`. -/
theorem colActE_pairMon_of_pos {μ₁ μ₂ i a p : ℕ} (hp : 1 ≤ p) (hpn : p + 1 < n + 1) :
    colActE q qi n p (pairMon R n μ₁ μ₂ i a) = 0 := by
  have h : ∀ x y, ev (p + 1) (twoExp n x y) = 0 := fun x y => by
    rw [ev_twoExp _ _ _ hpn, if_neg (by omega), if_neg (by omega)]
  rw [pairMon, colActE_rowMon, h, h, qintOf_zero, zero_mul, zero_smul, zero_smul, add_zero]

/-- The target monomials of `E_0`. -/
noncomputable def pairMon' (R : Type u) [CommRing R] (n μ₁ μ₂ i a : ℕ) : Fock R n ⊗[R] Fock R n :=
  rowMon R (twoExp n (μ₁ - i + a + 1) (i - a - 1)) (twoExp n (μ₂ - a) a)

theorem colActE_pairMon (hn : 1 ≤ n) {μ₁ μ₂ i a : ℕ} (h2 : i ≤ μ₂) (ha : a ≤ i) :
    colActE q qi n 0 (pairMon R n μ₁ μ₂ i a) =
      (qintOf q qi (i - a) * (q ^ (μ₂ - a) * qi ^ a)) • pairMon' R n μ₁ μ₂ i a +
        qintOf q qi a • pairMon' R n μ₁ μ₂ i (a - 1) := by
  have e0 : ∀ x y, ev 0 (twoExp n x y) = x := fun x y => ev_twoExp x y 0 (by omega)
  have e1 : ∀ x y, ev (0 + 1) (twoExp n x y) = y := fun x y => ev_twoExp x y 1 (by omega)
  rw [pairMon, colActE_rowMon, e0, e1, e1, up_dn_twoExp, up_dn_twoExp, pairMon', pairMon']
  rcases Nat.eq_zero_or_pos a with rfl | h
  · rw [qintOf_zero, zero_smul, zero_smul]
  · rw [show μ₁ - i + (a - 1) + 1 = μ₁ - i + a by omega, show i - (a - 1) - 1 = i - a by omega,
      show μ₂ - (a - 1) = μ₂ - a + 1 by omega]

/-- `E_0` on a vector of the weight space. -/
theorem colActE_sum (hn : 1 ≤ n) {μ₁ μ₂ i : ℕ} (h2 : i ≤ μ₂) (c : ℕ → R) :
    colActE q qi n 0 (∑ a ∈ range (i + 1), c a • pairMon R n μ₁ μ₂ i a) =
      ∑ a ∈ range i, (c a * (qintOf q qi (i - a) * (q ^ (μ₂ - a) * qi ^ a)) +
        c (a + 1) * qintOf q qi (a + 1)) • pairMon' R n μ₁ μ₂ i a := by
  rw [map_sum, sum_congr rfl fun a ha => by
    rw [map_smul, colActE_pairMon hn h2 (Nat.lt_succ_iff.1 (mem_range.1 ha)), smul_add, smul_smul,
      smul_smul], sum_add_distrib, sum_range_succ, Nat.sub_self, qintOf_zero, zero_mul, mul_zero,
    zero_smul, add_zero, sum_range_succ' (fun a => (c a * qintOf q qi a) • _), qintOf_zero,
    mul_zero, zero_smul, add_zero, ← sum_add_distrib]
  exact sum_congr rfl fun a _ => (add_smul _ _ _).symm

/-- The coefficient of `pairMon a` in the highest weight vector. -/
def highCoeff (q qi : R) (μ₂ i a : ℕ) : R := (-1) ^ a * qbinomOf q qi i a * q ^ (a * (μ₂ - a + 1))

/-- **The highest weight vector** `v_i = ∑_a (-1)^a [i choose a] q^{a (μ₂ - a + 1)}
x₀^{μ₁-i+a} x₁^{i-a} ⊗ x₀^{μ₂-a} x₁^a`. -/
noncomputable def highVec (q qi : R) (n μ₁ μ₂ i : ℕ) : Fock R n ⊗[R] Fock R n :=
  ∑ a ∈ range (i + 1), highCoeff q qi μ₂ i a • pairMon R n μ₁ μ₂ i a

theorem highCoeff_succ (hq : q * qi = 1) {μ₂ i a : ℕ} (h2 : i ≤ μ₂) (ha : a < i) :
    highCoeff q qi μ₂ i a * (qintOf q qi (i - a) * (q ^ (μ₂ - a) * qi ^ a)) +
      highCoeff q qi μ₂ i (a + 1) * qintOf q qi (a + 1) = 0 := by
  obtain ⟨m, hm⟩ : ∃ m, μ₂ - a = m + 1 := ⟨μ₂ - a - 1, by omega⟩
  have hp : q ^ a * qi ^ a = 1 := by rw [← mul_pow, hq, one_pow]
  have e : q ^ (a * (m + 1 + 1)) * (q ^ (m + 1) * qi ^ a) = q ^ ((a + 1) * (m + 1)) := by
    rw [show a * (m + 1 + 1) = a * (m + 1) + a by ring, pow_add,
      show (a + 1) * (m + 1) = a * (m + 1) + (m + 1) by ring, pow_add]
    linear_combination q ^ (a * (m + 1)) * q ^ (m + 1) * hp
  rw [highCoeff, highCoeff, hm, show μ₂ - (a + 1) + 1 = m + 1 by omega, ← e, pow_succ]
  linear_combination (-(-1) ^ a * (q ^ (a * (m + 1 + 1)) * (q ^ (m + 1) * qi ^ a))) *
    qbinomOf_succ (q := q) (qi := qi) ha.le

/-- **Toledano Laredo, Lemma 6.1**, the highest weight vectors. Let `i ≤ min(μ₁, μ₂)`. A vector of
weight `(μ₁ + μ₂ - i, i, 0, …, 0)` in the tensor product `S^{μ₁} ⊗ S^{μ₂}` of quantum symmetric
powers is killed by every `E_p` if and only if it is a multiple of `highVec`. That vector has this
weight and is not zero.

The direct sum decomposition of the lemma is `pair_decomposition` in
`BraidKnotOctonion/QuantumPairDecomposition.lean`. -/
theorem highest_iff (hq : q * qi = 1) (hu : ∀ r, IsUnit (qintOf q qi (r + 1))) (hn : 1 ≤ n)
    {μ₁ μ₂ i : ℕ} (h1 : i ≤ μ₁) (h2 : i ≤ μ₂) :
    (highVec q qi n μ₁ μ₂ i ∈ pairWeight R n μ₁ μ₂ i ∧
      (Nontrivial R → highVec q qi n μ₁ μ₂ i ≠ 0)) ∧
    ∀ w ∈ pairWeight R n μ₁ μ₂ i,
      (∀ p, p + 1 < n + 1 → colActE q qi n p w = 0) ↔ ∃ c : R, w = c • highVec q qi n μ₁ μ₂ i := by
  -- the monomials are independent
  have ind : ∀ (f : ℕ → (Fin (n + 1) → ℕ) × (Fin (n + 1) → ℕ)) (N : ℕ),
      (∀ a < N, ∀ b < N, f a = f b → a = b) → ∀ c : ℕ → R,
      ∑ a ∈ range N, c a • rowMon R (f a).1 (f a).2 = 0 → ∀ a < N, c a = 0 := by
    intro f N hf c hc a ha
    have h := congrArg (fun w => (rowBasis R n).repr w (f a)) hc
    simp only [map_sum, map_smul, map_zero, Finsupp.coe_zero, Pi.zero_apply] at h
    rw [Finsupp.finset_sum_apply, sum_eq_single a] at h
    · rwa [← rowBasis_apply, Module.Basis.repr_self, Finsupp.smul_single, Finsupp.single_eq_same,
        smul_eq_mul, mul_one] at h
    · intro b hb hba
      rw [← rowBasis_apply, Module.Basis.repr_self, Finsupp.smul_single,
        Finsupp.single_eq_of_ne fun e => hba (hf a ha b (mem_range.1 hb) e).symm]
    · exact fun h => absurd (mem_range.2 ha) h
  have second : ∀ x y x' y', twoExp n x y = twoExp n x' y' → y = y' := fun x y x' y' h => by
    simpa [twoExp] using congrFun h ⟨1, by omega⟩
  refine ⟨⟨(mem_pairWeight_iff hn h1 h2 _).2 ⟨_, rfl⟩, fun _ h0 => ?_⟩, fun w hw => ?_⟩
  · have := ind (fun a => (twoExp n (μ₁ - i + a) (i - a), twoExp n (μ₂ - a) a)) (i + 1)
      (fun a _ b _ h => second _ _ _ _ (Prod.ext_iff.1 h).2) _ h0 0 (Nat.succ_pos i)
    rw [highCoeff, pow_zero, qbinomOf_zero, zero_mul, pow_zero, one_mul, one_mul] at this
    exact one_ne_zero this
  · obtain ⟨c, rfl⟩ := (mem_pairWeight_iff hn h1 h2 w).1 hw
    constructor
    · intro h
      have h0 := h 0 (by omega)
      rw [colActE_sum hn h2] at h0
      have hrec := ind (fun a => (twoExp n (μ₁ - i + a + 1) (i - a - 1), twoExp n (μ₂ - a) a)) i
        (fun a _ b _ h => second _ _ _ _ (Prod.ext_iff.1 h).2) _ h0
      have key : ∀ a, a ≤ i → c a = c 0 * highCoeff q qi μ₂ i a := by
        intro a
        induction a with
        | zero => intro _; rw [highCoeff, pow_zero, qbinomOf_zero, zero_mul, pow_zero]; ring
        | succ a ih =>
          intro ha
          refine (hu a).mul_right_cancel ?_
          linear_combination hrec a ha - c 0 * highCoeff_succ hq h2 ha -
            (qintOf q qi (i - a) * (q ^ (μ₂ - a) * qi ^ a)) * ih (by omega)
      refine ⟨c 0, ?_⟩
      rw [highVec, smul_sum]
      exact sum_congr rfl fun a ha => by
        rw [smul_smul, key a (Nat.lt_succ_iff.1 (mem_range.1 ha))]
    · rintro ⟨r, h⟩ p hp
      rw [h, map_smul, highVec]
      rcases Nat.eq_zero_or_pos p with rfl | hp0
      · rw [colActE_sum hn h2, sum_eq_zero fun a ha => by
          rw [highCoeff_succ hq h2 (mem_range.1 ha), zero_smul], smul_zero]
      · rw [map_sum, sum_eq_zero fun a _ => by
          rw [map_smul, colActE_pairMon_of_pos hp0 hp, smul_zero], smul_zero]

end QOU.Mass.QuantumSl2.Alg
