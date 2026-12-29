import Mathlib.Tactic
import QOU.BraidsAndKnots.QuantumSchurWeylSl2
import BraidKnotOctonion.SchurWeylLetterSwap

/-!
# Two-row partitions of `n`: the summands of `V^{⊗n}` for `U_q(sl₂)`

LaTeX label: `lem:feynman-eigenbasis-decomposition`.

What is proved, for every number of strands `n = m + 1` and over any commutative ring
(`decomposition_proved_part`):

* the module half of quantum Schur–Weyl duality, from
  `QOU.BraidsAndKnots.QuantumSchurWeylSl2`: `H_m(q)` acts on `V^{⊗n}` (`V = R²`) by an
  algebra map sending `σ_i` to `Ř` on slots `i, i+1`; this action commutes with `K`, `E`,
  `F` of `U_q(sl₂)` acting through the coproduct; each `σ_i` preserves every weight space
  `W_k`, whose basis has `C(n, k)` elements;
* the count of summands: a partition of `n` with at most two parts is a pair of row
  lengths `λ₁ ≥ λ₂ ≥ 0` with `λ₁ + λ₂ = n`, and there are exactly `⌊n/2⌋ + 1` of them,
  one for each `λ₂ = 0, …, ⌊n/2⌋`, with spin `2j = λ₁ − λ₂ = n − 2λ₂`.

The rest of the lemma is `feynman_eigenbasis_decomposition`: over a field of characteristic `0`,
for `q` not a root of unity, `V^{⊗n} ≅ ⊕_{λ ⊢ n, ℓ(λ) ≤ 2} V_λ ⊗ S_λ` for the same operators
`σ_i, E, F, K`, with `V_λ` simple of spin `(λ₁ − λ₂)/2`. It is quantum Schur–Weyl duality
(`BraidKnotOctonion.TensorTowerDecomposition`), carried over by the renaming `e₀ ↔ e₁` of
`BraidKnotOctonion.SchurWeylLetterSwap`.
-/

set_option autoImplicit false

namespace QOU.FeynmanEigenbasis

open Finset

/-- Partitions of `n` with at most two parts, as row-length pairs `(λ₁, λ₂)`,
`λ₁ ≥ λ₂ ≥ 0`, `λ₁ + λ₂ = n`. -/
def twoRowPartitions (n : ℕ) : Finset (ℕ × ℕ) :=
  ((range (n + 1)) ×ˢ (range (n + 1))).filter (fun p => p.1 + p.2 = n ∧ p.2 ≤ p.1)

theorem mem_twoRowPartitions {n : ℕ} {p : ℕ × ℕ} :
    p ∈ twoRowPartitions n ↔ p.1 + p.2 = n ∧ p.2 ≤ p.1 := by
  unfold twoRowPartitions
  simp only [mem_filter, mem_product, mem_range]
  constructor
  · exact fun h => h.2
  · rintro ⟨h1, h2⟩; exact ⟨⟨by omega, by omega⟩, h1, h2⟩

/-- **Number of summands**: `#{λ ⊢ n : ℓ(λ) ≤ 2} = ⌊n/2⌋ + 1`, for every `n`. -/
theorem card_twoRowPartitions (n : ℕ) : (twoRowPartitions n).card = n / 2 + 1 := by
  rw [← card_range (n / 2 + 1)]
  refine card_nbij' (fun p => p.2) (fun k => (n - k, k)) ?_ ?_ ?_ ?_
  · intro p hp
    have := mem_twoRowPartitions.1 hp
    simp only [coe_range, Set.mem_Iio]; omega
  · intro k hk
    simp only [coe_range, Set.mem_Iio] at hk
    simp only [mem_coe, mem_twoRowPartitions]; omega
  · intro p hp
    have := mem_twoRowPartitions.1 hp
    ext
    all_goals simp only
    all_goals omega
  · intro k _; rfl

/-- **Spins of the summands**: the summand indexed by `(λ₁, λ₂)` has
`2j = λ₁ − λ₂ = n − 2λ₂`, so the spins are `n/2, n/2 − 1, …` down to `(n mod 2)/2`. -/
theorem twice_spin {n : ℕ} {p : ℕ × ℕ} (hp : p ∈ twoRowPartitions n) :
    p.1 - p.2 = n - 2 * p.2 ∧ p.2 ≤ n / 2 := by
  have := mem_twoRowPartitions.1 hp; omega

/-- Every spin `2j ∈ {n, n − 2, …}` with `2j ≥ 0` occurs, exactly once. -/
theorem spin_surjective {n k : ℕ} (hk : k ≤ n / 2) :
    ∃! p, p ∈ twoRowPartitions n ∧ p.2 = k := by
  refine ⟨(n - k, k), ⟨mem_twoRowPartitions.2 (by omega), rfl⟩, ?_⟩
  rintro ⟨a, b⟩ ⟨hp, rfl⟩
  have := mem_twoRowPartitions.1 hp
  simp only at this ⊢
  ext
  all_goals simp only
  all_goals omega

example : (twoRowPartitions 5).card = 3 := by decide +kernel

open QOU.QuantumSchurWeylSl2 in
/-- **What the lemma's proof establishes formally**, for `n = m + 1` strands over any
commutative ring `R` with scalars `q, qi` (`qi` standing for `q⁻¹`), with `σ_i = Ř` on
slots `i, i+1` of `V^{⊗n}`: (1) the defining relations of `H_m(q)` — quadratic, braid and
far commutation; (2) every word in the `σ_i` commutes with `K`, `E`, `F` acting through
the coproduct; (3) every `σ_i` preserves every weight space `W_k`; (4) `W_k` has a basis
of `C(n, k)` words; (5) there are `⌊n/2⌋ + 1` two-row partitions of `n`. -/
theorem decomposition_proved_part {R : Type*} [CommRing R] (q qi : R) (m : ℕ) :
    (∀ (i : Fin m) (f : (Fin (m + 1) → Fin 2) → R),
      σop q qi i (σop q qi i f) = (q - qi) • σop q qi i f + (q * qi) • f) ∧
    (∀ (i : Fin m) (hi : (i : ℕ) + 1 < m) (f : (Fin (m + 1) → Fin 2) → R),
      σop q qi i (σop q qi ⟨(i : ℕ) + 1, hi⟩ (σop q qi i f))
        = σop q qi ⟨(i : ℕ) + 1, hi⟩ (σop q qi i (σop q qi ⟨(i : ℕ) + 1, hi⟩ f))) ∧
    (∀ (i j : Fin m), (j : ℕ) + 2 ≤ (i : ℕ) → ∀ f : (Fin (m + 1) → Fin 2) → R,
      σop q qi i (σop q qi j f) = σop q qi j (σop q qi i f)) ∧
    (∀ (l : List (Fin m)) (f : (Fin (m + 1) → Fin 2) → R),
      σword q qi l (Kop q qi f) = Kop q qi (σword q qi l f) ∧
      σword q qi l (Eop q qi f) = Eop q qi (σword q qi l f) ∧
      σword q qi l (Fop q qi f) = Fop q qi (σword q qi l f)) ∧
    (∀ (i : Fin m) (k : ℕ) (f : (Fin (m + 1) → Fin 2) → R),
      InWeight k f → InWeight k (σop q qi i f)) ∧
    (∀ k, (univ.filter (fun w : Fin (m + 1) → Fin 2 => weight w = k)).card
      = (m + 1).choose k) ∧
    (twoRowPartitions (m + 1)).card = (m + 1) / 2 + 1 :=
  ⟨σop_quadratic q qi, σop_braid q qi, fun i j h f => σop_comm q qi i j h f,
    σword_comm_Uq q qi,
    fun i _ _ hf => slotOp_preserves_weight q qi (Fin.castSucc_lt_succ (i := i)).ne hf,
    card_weightWords (m + 1), card_twoRowPartitions (m + 1)⟩

section SchurWeyl

open QOU.QuantumSchurWeylSl2 QOU.SchurWeyl QOU.SchurWeyl.QuantumGL QOU.SchurWeyl.LetterSwap
open QOU.Mathlib

variable {K : Type*} [Field K] [CharZero K] (q : K) (hq : q ≠ 0)
  (hq2 : GenericParameter.NotRootOfUnity q) (m : ℕ)

/-- The multiplicity space `V_λ` in `V^{⊗(m+1)}`, in coefficients of words. -/
noncomputable def spinSpace (lam : Nat.Partition (m + 1)) :
    Submodule K ((Fin (m + 1) → Fin 2) → K) :=
  (mult 2 q hq hq2 m lam).comap (swapLetters K (m + 1)).toLinearMap

/-- `V_λ` in coefficients of words and `M_λ` of the Schur–Weyl files. -/
noncomputable def spinSpaceEquiv (lam : Nat.Partition (m + 1)) :
    spinSpace q hq hq2 m lam ≃ₗ[K] mult 2 q hq hq2 m lam :=
  (swapLetters K (m + 1)).ofSubmodule' _

/-- Part 2 of the lemma, for the operators `σop, Eop, Fop, Kop` on coefficients of words. -/
-- Ref: [jimbo1986] M. Jimbo, Lett. Math. Phys. 11 (1986) 247–252
theorem schur_weyl_words :
    -- `V^{⊗n} ≅ ⊕_λ V_λ ⊗ S_λ`, `σ_i` acting on `S_λ` by its seminormal matrix
    (∃ Φ : (Π lam : Nat.Partition (m + 1), StandardYoungTableau (partitionShape lam) →
          spinSpace q hq hq2 m lam) ≃ₗ[K] ((Fin (m + 1) → Fin 2) → K),
        ∀ (i : Fin m) g, σop q q⁻¹ i (Φ g) = Φ (fun lam k =>
          ∑ l, SeminormalRep.seminormalRep q hq hq2 m (partitionShape_card_succ lam)
            (Hecke.σ K q q⁻¹ m i) k l • g lam l)) ∧
    -- only the partitions with at most two rows occur
    (∀ lam, spinSpace q hq hq2 m lam = ⊥ ↔ 2 < (partitionShape lam).colLen 0) ∧
    -- the nonzero `V_λ` are simple and pairwise non-isomorphic over `U_q(sl₂)`
    (∀ lam (x y : spinSpace q hq hq2 m lam), x ≠ 0 →
      ∃ u ∈ Algebra.adjoin K (wordGens q q⁻¹ (m + 1)), u x = y ∧
        ∀ mu, mu ≠ lam → ∀ z ∈ spinSpace q hq hq2 m mu, u z = 0) ∧
    -- `V_λ` has a highest-weight vector of spin `(λ₁ − λ₂)/2`
    ∀ lam : Nat.Partition (m + 1), (partitionShape lam).colLen 0 ≤ 2 →
      ∃ v ∈ spinSpace q hq hq2 m lam, v ≠ 0 ∧ Eop q q⁻¹ v = 0 ∧
        Kop q q⁻¹ v = q ^ ((partitionShape lam).rowLen 0 - (partitionShape lam).rowLen 1) • v := by
  have hqi : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  set Θ := swapLetters K (m + 1)
  obtain ⟨-, h0, h1⟩ := quantum_schur_weyl_duality_sl2 q hq hq2 m
  refine ⟨?_, fun lam => ?_, fun lam x y hx => ?_, fun lam h => ?_⟩
  · let E := LinearEquiv.piCongrRight fun lam : Nat.Partition (m + 1) =>
      LinearEquiv.piCongrRight fun _ : StandardYoungTableau (partitionShape lam) =>
        spinSpaceEquiv q hq hq2 m lam
    refine ⟨(E.trans (isotypicDecomp 2 q hq hq2 m)).trans Θ.symm, fun i g => Θ.injective ?_⟩
    rw [← braidEnd_swapLetters q q⁻¹ hqi, ← QuantumGLRing.rhoGL_σ q q⁻¹ hqi]
    simp only [LinearEquiv.trans_apply]
    rw [LinearEquiv.apply_symm_apply, LinearEquiv.apply_symm_apply]
    refine (rho_isotypicDecomp 2 q hq hq2 m _ _).trans (congrArg _ (funext fun lam =>
      funext fun k => ?_))
    simp only [E, LinearEquiv.piCongrRight_apply, map_sum, map_smul]
  · rw [← h0 lam, spinSpace, Submodule.eq_bot_iff, Submodule.eq_bot_iff]
    exact ⟨fun h v hv => by simpa using h (Θ.symm v) (by simpa [Θ] using hv),
      fun h v hv => by simpa using h (Θ v) hv⟩
  · obtain ⟨u, hu, hxy, hz⟩ := h1 lam (spinSpaceEquiv q hq hq2 m lam x)
      (spinSpaceEquiv q hq hq2 m lam y) (by simpa using hx)
    rw [← map_adjoin_wordGens q q⁻¹ hqi] at hu
    obtain ⟨T, hT, rfl⟩ := hu
    refine ⟨T, hT, Θ.injective ?_, fun mu hmu z hzm => Θ.injective ?_⟩
    · exact (conjSwap_apply T x).symm.trans hxy
    · rw [map_zero]; exact (conjSwap_apply T z).symm.trans (hz mu hmu _ hzm)
  · obtain ⟨v, hv, hv0, hE, hK⟩ := mult_spin q hq hq2 m lam h
    refine ⟨Θ.symm v, by simpa [spinSpace, Θ] using hv, by simpa using hv0, Θ.injective ?_,
      Θ.injective ?_⟩
    · rw [map_zero, ← raiseEnd_swapLetters, LinearEquiv.apply_symm_apply, hE]
    · rw [← cartanEnd_swapLetters, map_smul, LinearEquiv.apply_symm_apply, hK]

/-- **The eigenbasis decomposition** (`lem:feynman-eigenbasis-decomposition`), `n = m + 1`, over a
field of characteristic `0` with `q` not a root of unity. Parts 1 and 3 are
`decomposition_proved_part`, which holds over any commutative ring; part 2 is `schur_weyl_words`. -/
-- Ref: [jimbo1986] M. Jimbo, Lett. Math. Phys. 11 (1986) 247–252
theorem feynman_eigenbasis_decomposition :
    -- parts 1 and 3
    ((∀ (i : Fin m) (f : (Fin (m + 1) → Fin 2) → K),
      σop q q⁻¹ i (σop q q⁻¹ i f) = (q - q⁻¹) • σop q q⁻¹ i f + (q * q⁻¹) • f) ∧
    (∀ (i : Fin m) (hi : (i : ℕ) + 1 < m) (f : (Fin (m + 1) → Fin 2) → K),
      σop q q⁻¹ i (σop q q⁻¹ ⟨(i : ℕ) + 1, hi⟩ (σop q q⁻¹ i f))
        = σop q q⁻¹ ⟨(i : ℕ) + 1, hi⟩ (σop q q⁻¹ i (σop q q⁻¹ ⟨(i : ℕ) + 1, hi⟩ f))) ∧
    (∀ (i j : Fin m), (j : ℕ) + 2 ≤ (i : ℕ) → ∀ f : (Fin (m + 1) → Fin 2) → K,
      σop q q⁻¹ i (σop q q⁻¹ j f) = σop q q⁻¹ j (σop q q⁻¹ i f)) ∧
    (∀ (l : List (Fin m)) (f : (Fin (m + 1) → Fin 2) → K),
      σword q q⁻¹ l (Kop q q⁻¹ f) = Kop q q⁻¹ (σword q q⁻¹ l f) ∧
      σword q q⁻¹ l (Eop q q⁻¹ f) = Eop q q⁻¹ (σword q q⁻¹ l f) ∧
      σword q q⁻¹ l (Fop q q⁻¹ f) = Fop q q⁻¹ (σword q q⁻¹ l f)) ∧
    (∀ (i : Fin m) (k : ℕ) (f : (Fin (m + 1) → Fin 2) → K),
      InWeight k f → InWeight k (σop q q⁻¹ i f)) ∧
    (∀ k, (univ.filter (fun w : Fin (m + 1) → Fin 2 => weight w = k)).card
      = (m + 1).choose k) ∧
    (twoRowPartitions (m + 1)).card = (m + 1) / 2 + 1) ∧
    -- `V^{⊗n} ≅ ⊕_λ V_λ ⊗ S_λ`, `σ_i` acting on `S_λ` by its seminormal matrix
    (∃ Φ : (Π lam : Nat.Partition (m + 1), StandardYoungTableau (partitionShape lam) →
          spinSpace q hq hq2 m lam) ≃ₗ[K] ((Fin (m + 1) → Fin 2) → K),
        ∀ (i : Fin m) g, σop q q⁻¹ i (Φ g) = Φ (fun lam k =>
          ∑ l, SeminormalRep.seminormalRep q hq hq2 m (partitionShape_card_succ lam)
            (Hecke.σ K q q⁻¹ m i) k l • g lam l)) ∧
    -- only the partitions with at most two rows occur
    (∀ lam, spinSpace q hq hq2 m lam = ⊥ ↔ 2 < (partitionShape lam).colLen 0) ∧
    -- the nonzero `V_λ` are simple and pairwise non-isomorphic over `U_q(sl₂)`
    (∀ lam (x y : spinSpace q hq hq2 m lam), x ≠ 0 →
      ∃ u ∈ Algebra.adjoin K (wordGens q q⁻¹ (m + 1)), u x = y ∧
        ∀ mu, mu ≠ lam → ∀ z ∈ spinSpace q hq hq2 m mu, u z = 0) ∧
    -- `V_λ` has a highest-weight vector of spin `(λ₁ − λ₂)/2`
    ∀ lam : Nat.Partition (m + 1), (partitionShape lam).colLen 0 ≤ 2 →
      ∃ v ∈ spinSpace q hq hq2 m lam, v ≠ 0 ∧ Eop q q⁻¹ v = 0 ∧
        Kop q q⁻¹ v = q ^ ((partitionShape lam).rowLen 0 - (partitionShape lam).rowLen 1) • v :=
  ⟨decomposition_proved_part q q⁻¹ m, schur_weyl_words q hq hq2 m⟩

end SchurWeyl

end QOU.FeynmanEigenbasis
