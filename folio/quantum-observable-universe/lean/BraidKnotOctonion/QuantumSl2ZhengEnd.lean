import BraidKnotOctonion.QuantumSl2BeltTensorEnd

/-!
# van der Veen's Lemma 1 (Zheng's formula), over a commutative ring

Stage G5c of the ring-first redo. The zero-framed full twist `T`, the belt `B`, the clasp `X`
and the mirror clasp `X̄` each act on the string through `w_j` by one scalar (`OnStr`), so the
quantum trace formula of `QuantumSl2DecompositionEnd` gives

`tr(K ⊗ K · T^a B^b (φX)^c (φ̄X̄)^d) = Σ_{n<N} [2n+1] t^{a n(n+1)} β_n^b (φ C(n))^c (φ̄ C̄(n))^d`

(`lemma1_ring`), with `C(n)` van der Veen's sum (`QuantumSl2ClaspValueEnd`), `C̄` the same at
`s⁻¹`, and `[2n+1] β_n = [N(2n+1)]` (`QuantumSl2BeltTensorEnd`). This is the ring form of
`zhengJ_eq_trace` (`QuantumSl2ZhengFormula`, over a field): the same statement multiplied by
`[N]`, with every quotient replaced by `Ring.inverse` of a unit or by a division-free identity.
The framing scalars `φ, φ̄` are free parameters; van der Veen's choice is `q^{±m(m+2)}` when
`c + d = 1` and `1` otherwise. Reading the trace as the coloured Jones polynomial of the closed
link is the Reshetikhin–Turaev functor applied to the tangle decomposition, not formalised here.

-- Ref: [vanderveen2008] van der Veen, AGT 8 (2008) 603–624, Lemma 1 and its proof
-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. XIV
-/

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2
open scoped TensorProduct

set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 200000

variable {R : Type*} [CommRing R]

section Zheng

variable {s si : R} (hsi : s * si = 1) (m : ℕ)

local notation "Ř" => rCheck s si hsi m

/-- `Z` acts on the string through `w_j` by the scalar `ζ j`. -/
def OnStr (Z : Module.End R (V R m ⊗[R] V R m)) (ζ : ℕ → R) : Prop :=
  ∀ j i, j ≤ m → Z (str (s ^ 2) (si ^ 2) m j i) = ζ j • str (s ^ 2) (si ^ 2) m j i

omit hsi in
theorem OnStr.mul {Y Z : Module.End R (V R m ⊗[R] V R m)} {η ζ : ℕ → R}
    (hY : OnStr (s := s) (si := si) m Y η) (hZ : OnStr (s := s) (si := si) m Z ζ) :
    OnStr (s := s) (si := si) m (Y * Z) (fun j => η j * ζ j) := fun j i hj => by
  rw [Module.End.mul_apply, hZ j i hj, LinearMap.map_smul, hY j i hj, smul_smul, mul_comm]

theorem OnStr.pow {Z : Module.End R (V R m ⊗[R] V R m)} {ζ : ℕ → R}
    (hZ : OnStr (s := s) (si := si) m Z ζ) (n : ℕ) :
    OnStr (s := s) (si := si) m (Z ^ n) (fun j => ζ j ^ n) := by
  induction n with
  | zero => intro j i _; simp only [pow_zero, Module.End.one_apply, one_smul]
  | succ n ih =>
    have h := ih.mul m hZ
    intro j i hj
    rw [pow_succ Z, h j i hj]
    simp only [pow_succ]

theorem OnStr.smul {Z : Module.End R (V R m ⊗[R] V R m)} {ζ : ℕ → R}
    (hZ : OnStr (s := s) (si := si) m Z ζ) (c : R) :
    OnStr (s := s) (si := si) m (c • Z) (fun j => c * ζ j) := fun j i hj => by
  rw [LinearMap.smul_apply, hZ j i hj, smul_smul]

/-- **The zero-framed full twist** `T = q^{m(m+2)} Ř²` on `V ⊗ V`. -/
noncomputable def twist0 : Module.End R (V R m ⊗[R] V R m) :=
  zpowOf s si hsi (2 * (m : ℤ) * (m + 2)) • (Ř * Ř)

theorem twEig_sq (j : ℕ) (hj : j ≤ m) :
    twEig hsi m j ^ 2 = zpowOf s si hsi (2 * (wt m j * wt m 0 + 2 * j * (j - 1) - 2 * j * m)) := by
  have hK : ∏ i ∈ Finset.range j, kapInv (s ^ 2) (si ^ 2) m (j - 1 - i)
      = zpowOf s si hsi (2 * j * (j - 1) - 2 * j * m) := by
    rw [← prod_kapInv_range hsi m j (by omega),
      ← Finset.prod_range_reflect (fun i => kapInv (s ^ 2) (si ^ 2) m i) j]
  rw [twEig, hK, mul_pow, mul_pow, ← pow_mul, mul_comm j 2, pow_mul, neg_one_sq, one_pow, one_mul,
    sq, sq, ← zpowOf_add, ← zpowOf_add, ← zpowOf_add]
  congr 1; ring

variable (hu : IsUnit (s ^ 2 - si ^ 2)) (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m)))
include hu hfact

/-- The zero-framed twist acts on the string through `w_j` by `t^{n(n+1)}`, `t = q²`,
`n = m − j`. -/
theorem twist0_onStr :
    OnStr (s := s) (si := si) m (twist0 hsi m)
      (fun j => zpowOf s si hsi (4 * ((m : ℤ) - j) * ((m : ℤ) - j + 1))) := fun j i hj => by
  rw [twist0, LinearMap.smul_apply, str, mono_dF_pow_hwV hsi m hu hfact j i hj, smul_smul,
    twEig_sq hsi m j hj, ← zpowOf_add]
  congr 2
  unfold wt; push_cast; ring

theorem beltT_onStr : OnStr (s := s) (si := si) m (beltT hsi m) (beltEig hsi m) :=
  fun j i hj => beltT_str hsi m hu hfact j i hj

theorem claspX_onStr : OnStr (s := s) (si := si) m (claspX hsi m) (claspEig hsi m) :=
  fun j i hj => claspX_str hsi m hu hfact j i hj

theorem claspXbar_onStr : OnStr (s := s) (si := si) m (claspXbar hsi m) (claspBarEig hsi m) :=
  fun j i hj => claspXbar_str hsi m hu hfact j i hj

theorem hint_2m : ∀ k, 1 ≤ k → k ≤ 2 * m → IsUnit (qintOf (s ^ 2) (si ^ 2) k) := fun k h1 h2 => by
  have h := isUnit_qfactOf_of_le h2 hfact
  rw [show k = (k - 1) + 1 by omega, qfactOf_succ] at h
  rw [show k = (k - 1) + 1 by omega]
  exact isUnit_of_mul_isUnit_right h

/-- **Zheng's trace for twists, belts and clasps**, over a commutative ring:
`tr(K ⊗ K · T^a B^b (φX)^c (φ̄X̄)^d) = Σ_j [2(m−j)+1] τ_j^a β_j^b (φζ_j)^c (φ̄ζ̄_j)^d`. -/
theorem trace_zheng (a b c d : ℕ) (φ φ' : R) :
    LinearMap.trace R _ (emb m m (irrepKp (s ^ 2) (si ^ 2) m ⊗ₜ irrepKp (s ^ 2) (si ^ 2) m)
      * (twist0 hsi m ^ a * beltT hsi m ^ b * (φ • claspX hsi m) ^ c
        * (φ' • claspXbar hsi m) ^ d))
      = ∑ j ∈ Finset.range (m + 1),
          zpowOf s si hsi (4 * ((m : ℤ) - j) * ((m : ℤ) - j + 1)) ^ a * beltEig hsi m j ^ b
            * (φ * claspEig hsi m j) ^ c * (φ' * claspBarEig hsi m j) ^ d
            * qintOf (s ^ 2) (si ^ 2) (2 * (m - j) + 1) := by
  have hqi : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hsi, one_pow]
  have h := ((((twist0_onStr hsi m hu hfact).pow m a).mul m ((beltT_onStr hsi m hu hfact).pow m b)).mul m
    (((claspX_onStr hsi m hu hfact).smul m φ).pow m c)).mul m
    (((claspXbar_onStr hsi m hu hfact).smul m φ').pow m d)
  exact trace_kK_of_string hqi hu m (hint_2m m hu hfact) _ _ fun j i hj _ => h j i hj

/-- **van der Veen's Lemma 1, algebraic form, over a commutative ring.** With `N = m + 1`,
`t = q² = s⁴` and `n = m − j`, the quantum trace of `T^a B^b (φX)^c (φ̄X̄)^d` on `V_N ⊗ V_N` is
`Σ_{n<N} [2n+1] t^{a n(n+1)} β_n^b (φ C(n))^c (φ̄ C̄(n))^d`, where `C(n)` is van der Veen's sum
`Σ_k vdvRing k (m−n−k) n`, `C̄(n)` is the same at `s⁻¹`, and `[2n+1] β_n = [N(2n+1)]`
(`beltEig_value`). This is `[N] J_N(W_{a,b,c,d})` of `QuantumSl2ZhengFormula`, with no field. -/
theorem lemma1_ring (hsi' : si * s = 1) (a b c d : ℕ) (φ φ' : R) :
    LinearMap.trace R _ (emb m m (irrepKp (s ^ 2) (si ^ 2) m ⊗ₜ irrepKp (s ^ 2) (si ^ 2) m)
      * (twist0 hsi m ^ a * beltT hsi m ^ b * (φ • claspX hsi m) ^ c
        * (φ' • claspXbar hsi m) ^ d))
      = ∑ n ∈ Finset.range (m + 1), qintOf (s ^ 2) (si ^ 2) (2 * n + 1)
          * zpowOf s si hsi (4 * (n : ℤ) * (n + 1)) ^ a * beltEig hsi m (m - n) ^ b
          * (φ * ∑ k ∈ Finset.range (m - n + 1), vdvRing hsi k (m - n - k) n) ^ c
          * (φ' * ∑ k ∈ Finset.range (m - n + 1), vdvRing hsi' (m - n - k) k n) ^ d := by
  rw [trace_zheng hsi m hu hfact, ← Finset.sum_range_reflect]
  refine Finset.sum_congr rfl fun n hn => ?_
  have hn' := Finset.mem_range.mp hn
  rw [show m + 1 - 1 - n = m - n by omega, claspEig_eq hsi m hu hfact (m - n) (by omega),
    claspBarEig_eq hsi m hu hfact hsi' (m - n) (by omega), show m - (m - n) = n by omega]
  have e : ((m : ℤ) - ((m - n : ℕ) : ℤ)) = n := by push_cast [Nat.cast_sub (by omega : n ≤ m)]; ring
  rw [e]
  ring

end Zheng

end QOU.Mass.QuantumSl2.Alg
