import BraidKnotOctonion.WhiteheadChainJones
import BraidKnotOctonion.WhiteheadLemma1Derived
import BraidKnotOctonion.TwistKnotStrings

/-!
# The tangle formula of a Whitehead chain is a quantum trace

`WhiteheadChainJones` states van der Veen's formula for `W_{a,b,c,d}`. Here it is derived from the
operators of the tangle on `V_N ⊗ V_N`: the full twist `T`, the belt `B`, the clasp `X` and its
mirror image `X̄`.

* `trace_chain`, over every commutative ring and for every integer number of twists: the quantum
  trace of `T^a B^b (φX)^c (φ'X̄)^d` is `Σ_{n<N} [2n+1] t^{a n(n+1)} β_n^b (φ C(n))^c (φ' C̄(n))^d`.
  `lemma1_ring` is the case `a ≥ 0`.
* `chainJones_eq_trace`: over `ℂ`, `chainJones` is this trace divided by `[N]`, up to the sign
  `(−1)^{(N−1)(c+d)}` that comes from the normalisation of the cup and the cap.

That the trace of the composed tangle is the coloured Jones polynomial of the closed link is the
Reshetikhin–Turaev functor for the tangle decomposition of `W_{a,b,c,d}`. It is not proved here.

-- Ref: [vanderveen2008] van der Veen, AGT 8 (2008) 603–624, Lemma 1 and its proof
-/

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.TwistKnot
open scoped TensorProduct

section Ring

set_option synthInstance.maxHeartbeats 200000

variable {R : Type*} [CommRing R] {s si : R} (hsi : s * si = 1) (m : ℕ)

/-- `a` zero-framed full twists, for an integer `a`. -/
noncomputable def twistZ : ℤ → Module.End R (V R m ⊗[R] V R m)
  | Int.ofNat a => twist0 hsi m ^ a
  | Int.negSucc a => twist0Inv hsi m ^ (a + 1)

variable (hu : IsUnit (s ^ 2 - si ^ 2)) (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m)))
include hu hfact

theorem twistZ_onStr (a : ℤ) :
    OnStr (s := s) (si := si) m (twistZ hsi m a)
      (fun j => zpowOf s si hsi (4 * ((m : ℤ) - j) * ((m : ℤ) - j + 1) * a)) := by
  cases a with
  | ofNat a =>
    intro j i hj
    have := (twist0_onStr hsi m hu hfact).pow m a j i hj
    beta_reduce at this
    rw [zpowOf_pow] at this
    exact this
  | negSucc a =>
    intro j i hj
    have := (twist0Inv_onStr hsi m hu hfact).pow m (a + 1) j i hj
    beta_reduce at this
    rw [zpowOf_pow] at this
    refine this.trans ?_
    congr 2
    rw [Int.negSucc_eq]; push_cast; ring

/-- **van der Veen's Lemma 1, algebraic form, for every integer number of twists**, over a
commutative ring. -/
theorem trace_chain (hsi' : si * s = 1) (a : ℤ) (b c d : ℕ) (φ φ' : R) :
    LinearMap.trace R _ (emb m m (irrepKp (s ^ 2) (si ^ 2) m ⊗ₜ irrepKp (s ^ 2) (si ^ 2) m)
      * (twistZ hsi m a * beltT hsi m ^ b * (φ • claspX hsi m) ^ c
        * (φ' • claspXbar hsi m) ^ d))
      = ∑ n ∈ Finset.range (m + 1), qintOf (s ^ 2) (si ^ 2) (2 * n + 1)
          * zpowOf s si hsi (4 * (n : ℤ) * (n + 1) * a) * beltEig hsi m (m - n) ^ b
          * (φ * ∑ k ∈ Finset.range (m - n + 1), vdvRing hsi k (m - n - k) n) ^ c
          * (φ' * ∑ k ∈ Finset.range (m - n + 1), vdvRing hsi' (m - n - k) k n) ^ d := by
  have hqi : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hsi, one_pow]
  have h := (((twistZ_onStr hsi m hu hfact a).mul m ((beltT_onStr hsi m hu hfact).pow m b)).mul m
    (((claspX_onStr hsi m hu hfact).smul m φ).pow m c)).mul m
    (((claspXbar_onStr hsi m hu hfact).smul m φ').pow m d)
  rw [trace_kK_of_string hqi hu m (hint_2m m hu hfact) _ _ fun j i hj _ => h j i hj,
    ← Finset.sum_range_reflect]
  refine Finset.sum_congr rfl fun n hn => ?_
  have hn := Finset.mem_range.mp hn
  rw [show m + 1 - 1 - n = m - n by omega, claspEig_eq hsi m hu hfact (m - n) (by omega),
    claspBarEig_eq hsi m hu hfact hsi' (m - n) (by omega), show m - (m - n) = n by omega]
  have e : ((m : ℤ) - ((m - n : ℕ) : ℤ)) = n := by push_cast [Nat.cast_sub (by omega : n ≤ m)]; ring
  rw [e]
  ring

end Ring

end QOU.Mass.QuantumSl2.Alg

namespace QOU.Knot.WhiteheadChain

open QOU.Knot.FigureEightVolume QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg
open scoped TensorProduct

theorem qint_inv (q : ℂ) (k : ℕ) : qint q⁻¹ k = qint q k := by
  unfold qint
  rw [inv_inv, ← neg_sub (q ^ k), ← neg_sub q, neg_div_neg_eq]

/-- The clasp is the ring clasp sum, up to the sign `(−1)^{N−1}`. -/
theorem claspCore_eq_vdvRing {s si : ℂ} (h : s * si = 1) (m : ℕ) (hq2 : s ^ 2 - (s ^ 2)⁻¹ ≠ 0)
    (hint : ∀ i, 0 < i → i ≤ 2 * m + 1 → qint (s ^ 2) i ≠ 0) {n : ℕ} (hn : n ≤ m) :
    claspCore (s ^ 2) (m + 1) n
      = (-1) ^ m * ∑ k ∈ Finset.range (m - n + 1), vdvRing h k (m - n - k) n := by
  obtain rfl : si = s⁻¹ := eq_inv_of_mul_eq_one_right h
  have hs : s ≠ 0 := left_ne_zero_of_mul_eq_one h
  have hs2 : s ^ 2 ≠ 0 := pow_ne_zero 2 hs
  have h1 := vdvClasp_eq_sum_vdvTerm s hs m n hn
  rw [vdvClasp_eq hs2, show (((m + 1 : ℕ) : ℤ)) ^ 2 - 1 = (m : ℤ) * (m + 2) by push_cast; ring] at h1
  have h2 := zpow_ne_zero ((m : ℤ) * (m + 2)) hs2
  refine mul_left_cancel₀ h2 (h1.trans ?_)
  have hf : ∀ i, i ≤ 2 * m + 1 → qfactOf (s ^ 2) (s ^ 2)⁻¹ i ≠ 0 := fun i hi => by
    have := qfactOf_ne_zero hq2 hint hi; rwa [inv_pow] at this
  rw [Finset.sum_congr rfl fun k hk => vdvTerm_eq_vdvRing s hs hq2 k (m - n - k) n fun i hi =>
    hf i (by have := Finset.mem_range.mp hk; omega)]
  ring

theorem belt_eq_beltEig {σ : ℂ} (hσ : σ ≠ 0) (m n : ℕ) (hn : n ≤ m) :
    belt (σ ^ 2) (m + 1) n = beltEig (sigma_mul_inv hσ) m (m - n) := by
  unfold belt beltEig
  rw [Finset.sum_range]
  refine Finset.sum_congr rfl fun p _ => ?_
  rw [zpowOf_sigma hσ, ← zpow_natCast σ 2, ← zpow_mul, ← zpow_mul]
  congr 1
  unfold wt
  push_cast [Nat.cast_sub hn]
  ring

/-- **van der Veen's formula for the Whitehead chain `W_{a,b,c,d}` is a quantum trace** on
`V_N ⊗ V_N` (`N = m + 1`, `q = σ²`), for every `a ∈ ℤ`, `b ≥ 1` and `c, d ≥ 0`. -/
theorem chainJones_eq_trace {σ : ℂ} (hσ : σ ≠ 0) (m : ℕ) (hq2 : σ ^ 2 - (σ ^ 2)⁻¹ ≠ 0)
    (hint : ∀ i, 0 < i → i ≤ 2 * m + 1 → qint (σ ^ 2) i ≠ 0) (a : ℤ) {b : ℕ} (hb : 1 ≤ b)
    (c d : ℕ) :
    chainJones (σ ^ 2) (m + 1) a b c d
      = (-1) ^ (m * (c + d)) * (qint (σ ^ 2) (m + 1))⁻¹
        * LinearMap.trace ℂ _ (kk σ σ⁻¹ m
          * (twistZ (sigma_mul_inv hσ) m a * beltT (sigma_mul_inv hσ) m ^ b
            * (framing (σ ^ 2) (m + 1) (c + d) • claspX (sigma_mul_inv hσ) m) ^ c
            * (framing (σ ^ 2)⁻¹ (m + 1) (c + d) • claspXbar (sigma_mul_inv hσ) m) ^ d)) := by
  have hs : σ ^ 2 ≠ 0 := pow_ne_zero 2 hσ
  have hsi' : σ⁻¹ * σ = 1 := inv_mul_cancel₀ hσ
  have hN : qint (σ ^ 2) (m + 1) ≠ 0 := hint _ (by omega) (by omega)
  have hq2' : σ⁻¹ ^ 2 - (σ⁻¹ ^ 2)⁻¹ ≠ 0 := by
    rw [inv_pow, inv_inv, ← neg_sub]; exact neg_ne_zero.mpr hq2
  have hint' : ∀ i, 0 < i → i ≤ 2 * m + 1 → qint (σ⁻¹ ^ 2) i ≠ 0 := fun i h1 h2 => by
    rw [inv_pow, qint_inv]; exact hint i h1 h2
  have h := trace_chain (sigma_mul_inv hσ) m (isUnit_sq_sub hq2) (isUnit_qfact hq2 hint) hsi' a b c d
    (framing (σ ^ 2) (m + 1) (c + d)) (framing (σ ^ 2)⁻¹ (m + 1) (c + d))
  change LinearMap.trace ℂ _ (kk σ σ⁻¹ m * _) = _ at h
  rw [h]
  have hJ := qnum_mul_chainJones hs (m + 1) a hb c d
  rw [vdvQnum_natCast] at hJ
  rw [mul_assoc, ← mul_right_inj' hN, hJ, mul_left_comm, mul_inv_cancel_left₀ hN, Finset.mul_sum]
  refine Finset.sum_congr rfl fun n hn => ?_
  have hn' : n ≤ m := by have := Finset.mem_range.mp hn; omega
  have hm : ∑ k ∈ Finset.range (m - n + 1), vdvRing hsi' (m - n - k) k n
      = ∑ k ∈ Finset.range (m - n + 1), vdvRing hsi' k (m - n - k) n := by
    rw [← Finset.sum_range_reflect]
    refine Finset.sum_congr rfl fun k hk => ?_
    have := Finset.mem_range.mp hk
    rw [show m - n + 1 - 1 - k = m - n - k by omega, show m - n - (m - n - k) = k by omega]
  have hc2 : claspCore (σ ^ 2)⁻¹ (m + 1) n
      = (-1) ^ m * ∑ k ∈ Finset.range (m - n + 1), vdvRing hsi' k (m - n - k) n := by
    rw [← inv_pow]; exact claspCore_eq_vdvRing hsi' m hq2' hint' hn'
  have ht : twist (σ ^ 2) n ^ a = zpowOf σ σ⁻¹ (sigma_mul_inv hσ) (4 * (n : ℤ) * (n + 1) * a) := by
    unfold twist
    rw [zpowOf_sigma hσ, ← zpow_mul, ← zpow_natCast σ 2, ← zpow_mul]
    congr 1; push_cast; ring
  rw [vdvQnum_natCast, qint_eq_qintOf hq2, ← inv_pow, ht, belt_eq_beltEig hσ m n hn',
    claspCore_eq_vdvRing (sigma_mul_inv hσ) m hq2 hint hn', hm]
  rw [inv_pow, hc2, pow_mul, pow_add]
  ring

end QOU.Knot.WhiteheadChain
