import BraidKnotOctonion.WhiteheadLemma1RootOfUnity
import BraidKnotOctonion.QuantumSl2WhiteheadEnd

/-!
# van der Veen's tangle formula for the Whitehead link, derived

`WhiteheadLemma1RootOfUnity.lean` states van der Veen's generic-`t` formula for the Whitehead
link `W_{0,1,1,0}` as the definition `vdvWhiteheadLinkJones`, and derives its value at the
Kashaev point. The formula itself was cited. Here it is connected to the representation
theory of `U_q(sl₂)` on the `Module.End` chain `QuantumSl2*End.lean`, which works over any
commutative ring:

    vdvWhiteheadLinkJones (σ²) N = (−1)^{N−1} · [N]⁻¹ tr(K⊗K · B · φX)      on `V_N ⊗ V_N`,

where `B` is the belt, `X` the clasp (the rotation of the monodromy `Ř²`), `φ = q^{N²−1}` the
framing factor and `K⊗K` the quantum-trace weight (`vdvWhiteheadLinkJones_eq_trace`). The
variable of `vdvWhiteheadLinkJones` is `s = t^{1/2} = q`, so `σ` is a square root of `q`, and
the ring chain is read at `s = σ`, `si = σ⁻¹`.

**How.** Over a commutative ring, `tr(K⊗K · B · X) = Σ_{n<N} [N(2n+1)] Σ_k vdvRing k (m−n−k) n`
(`trace_kk_beltT_claspX`, from van der Veen's Lemma 1 `lemma1_ring` and the belt value
`beltEig_value`). Over `ℂ`, each summand `vdvTerm` of van der Veen's printed clasp `C(n,t)` is the
ring term `vdvRing` (`vdvTerm_eq_vdvRing`), by the closed form of the products
`Π (1 − t^x) = Π −q^x (q − q⁻¹)[x]` (`qfactOf_mul_prod_one_sub`).

**The sign `(−1)^{N−1}`.** The cup and cap of `V_N` carry the factor `(−1)^{N−1}`, so the clasp
sum is `(−1)^{N−1}` times van der Veen's printed `C(n,t)`. This is a normalisation convention:
these cup and cap give `V_N` the quantum dimension `(−1)^{N−1}[N]` (Kauffman-bracket
normalisation), while the printed formula uses quantum dimension `[N]`, the normalisation of the
braid-closure quantum trace with `K` on each strand. The sign does not affect `|J_N|`, hence not
the volume conjecture.

**The Kashaev point.** At `s = e^{πi/N}`, `[N] = 0` and the identity above does not apply.
`whiteheadTraceSide_tendsto_kashaev`, in the transcendental companion
`QOU/Transcendental/BraidKnotOctonion/WhiteheadLemma1DerivedKashaev.lean`, shows that the trace
side tends to `whiteheadLinkKashaev N` as `σ` approaches any square root of `e^{πi/N}`.

**What is not formalised.** That the quantum trace of the composed tangle operators is the
coloured Jones polynomial of the closed link is the Reshetikhin–Turaev functor applied to van
der Veen's tangle decomposition of `W_{a,b,c,d}`; it is not proved here.

-- Ref: [vanderveen2008] van der Veen, AGT 8 (2008) 603–624, Lemma 1 and its proof
-/

namespace QOU.Mass.QuantumSl2.Alg

open scoped TensorProduct

section TraceVdv

variable {R : Type*} [CommRing R] {s si : R} (hsi : s * si = 1) (m : ℕ)
  (hu : IsUnit (s ^ 2 - si ^ 2)) (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m)))

include hu hfact in
/-- **The belt–clasp trace over a commutative ring.** On `V ⊗ V`, `N = m + 1`,
`tr(K⊗K · B · X) = Σ_{n<N} [N(2n+1)] Σ_k vdvRing k (m−n−k) n`. -/
theorem trace_kk_beltT_claspX :
    LinearMap.trace R _ (kk s si m * (beltT hsi m * claspX hsi m))
      = ∑ n ∈ Finset.range (m + 1), qintOf (s ^ 2) (si ^ 2) ((2 * n + 1) * (m + 1))
          * ∑ k ∈ Finset.range (m - n + 1), vdvRing hsi k (m - n - k) n := by
  have hsi' : si * s = 1 := by rw [mul_comm]; exact hsi
  have h := lemma1_ring hsi m hu hfact hsi' 0 1 1 0 1 1
  simp only [pow_zero, pow_one, one_smul, one_mul, mul_one] at h
  rw [h]
  refine Finset.sum_congr rfl fun n hn => ?_
  have hn' := Finset.mem_range.mp hn
  have hb := beltEig_value hsi m hu (m - n) (by omega)
  rw [show m - (m - n) = n by omega] at hb
  rw [hb]

end TraceVdv

end QOU.Mass.QuantumSl2.Alg

namespace QOU.Knot.FigureEightVolume

open QOU.Mass.QuantumSl2 (qintOf qfactOf qfactOf_succ qintOf_mul_sub zpowOf)
open QOU.Mass.QuantumSl2.Alg

/-- The quantum integer `[k] = (q^k − q^{−k})/(q − q⁻¹)` over `ℂ`. -/
noncomputable def qint (q : ℂ) (k : ℕ) : ℂ := (q ^ k - q⁻¹ ^ k) / (q - q⁻¹)

/-! ### The ring chain at `s = σ`, `si = σ⁻¹` -/

section Specialise

variable {σ : ℂ}

theorem sigma_mul_inv (hσ : σ ≠ 0) : σ * σ⁻¹ = 1 := mul_inv_cancel₀ hσ

theorem zpowOf_sigma (hσ : σ ≠ 0) (e : ℤ) : zpowOf σ σ⁻¹ (sigma_mul_inv hσ) e = σ ^ e := by
  simp only [zpowOf, Units.val_zpow_eq_zpow_val, Units.val_mkOfMulEqOne]

theorem qint_eq_qintOf {q : ℂ} (hq2 : q - q⁻¹ ≠ 0) (k : ℕ) : qint q k = qintOf q q⁻¹ k := by
  rw [qint, eq_comm, eq_div_iff hq2, qintOf_mul_sub]

theorem isUnit_sq_sub (hq2 : σ ^ 2 - (σ ^ 2)⁻¹ ≠ 0) : IsUnit (σ ^ 2 - σ⁻¹ ^ 2) := by
  rw [inv_pow]; exact hq2.isUnit

theorem qfactOf_ne_zero {N : ℕ} (hq2 : σ ^ 2 - (σ ^ 2)⁻¹ ≠ 0)
    (hint : ∀ i, 0 < i → i ≤ N → qint (σ ^ 2) i ≠ 0) {i : ℕ} (hi : i ≤ N) :
    qfactOf (σ ^ 2) (σ⁻¹ ^ 2) i ≠ 0 := by
  rw [qfactOf, inv_pow]
  refine Finset.prod_ne_zero_iff.mpr fun r hr => ?_
  rw [← qint_eq_qintOf hq2]
  exact hint _ (by omega) (by have := Finset.mem_range.mp hr; omega)

theorem isUnit_qfact {m : ℕ} (hq2 : σ ^ 2 - (σ ^ 2)⁻¹ ≠ 0)
    (hint : ∀ i, 0 < i → i ≤ 2 * m + 1 → qint (σ ^ 2) i ≠ 0) :
    IsUnit (qfactOf (σ ^ 2) (σ⁻¹ ^ 2) (2 * m)) :=
  (qfactOf_ne_zero hq2 hint (by omega)).isUnit

end Specialise

/-! ### van der Veen's clasp is the ring clasp sum -/

section Clasp

variable (σ : ℂ) (hσ : σ ≠ 0)

include hσ in
/-- `1 − t^x = −q^x (q − q⁻¹) [x]` with `q = σ²`, `t = q²`. -/
theorem one_sub_tpow (x : ℕ) :
    1 - ((σ ^ 2) ^ 2) ^ x = -((σ ^ 2) ^ x * (σ ^ 2 - (σ ^ 2)⁻¹) * qintOf (σ ^ 2) (σ ^ 2)⁻¹ x) := by
  have hq : σ ^ 2 ≠ 0 := pow_ne_zero 2 hσ
  have hX : (σ ^ 2) ^ x * (σ ^ 2)⁻¹ ^ x = 1 := by rw [← mul_pow, mul_inv_cancel₀ hq, one_pow]
  rw [mul_assoc, mul_comm (σ ^ 2 - (σ ^ 2)⁻¹), qintOf_mul_sub, mul_sub, hX]
  ring

include hσ in
/-- `[c]! · Π_{i<n} (1 − t^{c+i+1}) = (−1)ⁿ (q − q⁻¹)ⁿ σ^{2nc + n(n+1)} [c+n]!`. -/
theorem qfactOf_mul_prod_one_sub (c n : ℕ) :
    qfactOf (σ ^ 2) (σ ^ 2)⁻¹ c * ∏ i ∈ Finset.range n, (1 - ((σ ^ 2) ^ 2) ^ (c + i + 1))
      = (-1) ^ n * (σ ^ 2 - (σ ^ 2)⁻¹) ^ n * σ ^ (2 * (n * c) + n * (n + 1))
        * qfactOf (σ ^ 2) (σ ^ 2)⁻¹ (c + n) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.prod_range_succ, ← mul_assoc, ih, one_sub_tpow σ hσ,
      show c + (n + 1) = (c + n) + 1 by omega, qfactOf_succ]
    ring


/-- `(−1)^{N−1}` times van der Veen's `k`-th summand of `C(n, t)` (2008, Lemma 1), with
`N = m + 1`, `m = k + a + n`, `t = q² = σ⁴`, and `t^{N(N−1)/2}` written `σ^{2N(N−1)}`. -/
noncomputable def vdvTerm (k a n : ℕ) : ℂ :=
  (-1) ^ (k + a + n) * σ ^ (2 * ((k + a + n + 1) * (k + a + n)))
    / σ ^ (4 * ((k + a + n + 1) * (n + k)))
    * ∏ i ∈ Finset.Icc 1 n, (1 - ((σ ^ 2) ^ 2) ^ (k + a + n + 1 - i - k))
        * (1 - ((σ ^ 2) ^ 2) ^ (i + k)) / (1 - ((σ ^ 2) ^ 2) ^ i)

include hσ in
theorem vdvTerm_closed (hq2 : σ ^ 2 - (σ ^ 2)⁻¹ ≠ 0) (k a n : ℕ)
    (hf : ∀ i, i ≤ k + a + n → qfactOf (σ ^ 2) (σ ^ 2)⁻¹ i ≠ 0) :
    vdvTerm σ k a n
      = (-1) ^ (k + a) * (σ ^ 2 - (σ ^ 2)⁻¹) ^ n * qfactOf (σ ^ 2) (σ ^ 2)⁻¹ (n + k)
          * qfactOf (σ ^ 2) (σ ^ 2)⁻¹ (a + n) * σ ^ (2 * (a * (a + n + 1)))
        / (qfactOf (σ ^ 2) (σ ^ 2)⁻¹ n * qfactOf (σ ^ 2) (σ ^ 2)⁻¹ k
          * qfactOf (σ ^ 2) (σ ^ 2)⁻¹ a * σ ^ (2 * (k * (k + n + 1)) + n * (n + 1))) := by
  have hfn := hf n (by omega)
  have hfk := hf k (by omega)
  have hfa := hf a (by omega)
  have hf0 : qfactOf (σ ^ 2) (σ ^ 2)⁻¹ 0 = 1 := by simp [qfactOf]
  unfold vdvTerm
  rw [← Finset.Ico_add_one_right_eq_Icc, Finset.prod_Ico_eq_prod_range, Nat.add_sub_cancel,
    Finset.prod_div_distrib, Finset.prod_mul_distrib]
  have hA : ∏ i ∈ Finset.range n, (1 - ((σ ^ 2) ^ 2) ^ (k + a + n + 1 - (1 + i) - k))
      = ∏ i ∈ Finset.range n, (1 - ((σ ^ 2) ^ 2) ^ (a + i + 1)) := by
    rw [← Finset.prod_range_reflect]
    exact Finset.prod_congr rfl (fun i hi => by
      have := Finset.mem_range.mp hi; congr 2; omega)
  have hB : ∏ i ∈ Finset.range n, (1 - ((σ ^ 2) ^ 2) ^ (1 + i + k))
      = ∏ i ∈ Finset.range n, (1 - ((σ ^ 2) ^ 2) ^ (k + i + 1)) :=
    Finset.prod_congr rfl (fun i _ => by congr 2; omega)
  have hC : ∏ i ∈ Finset.range n, (1 - ((σ ^ 2) ^ 2) ^ (1 + i))
      = ∏ i ∈ Finset.range n, (1 - ((σ ^ 2) ^ 2) ^ (0 + i + 1)) :=
    Finset.prod_congr rfl (fun i _ => by congr 2; omega)
  have pA := qfactOf_mul_prod_one_sub σ hσ a n
  have pB := qfactOf_mul_prod_one_sub σ hσ k n
  have pC := qfactOf_mul_prod_one_sub σ hσ 0 n
  rw [hf0, one_mul, zero_add, mul_zero] at pC
  rw [mul_comm (qfactOf (σ ^ 2) (σ ^ 2)⁻¹ a)] at pA
  rw [mul_comm (qfactOf (σ ^ 2) (σ ^ 2)⁻¹ k)] at pB
  rw [hA, hB, hC, eq_div_of_mul_eq hfa pA, eq_div_of_mul_eq hfk pB, pC,
    show ((-1 : ℂ)) ^ (k + a + n) = (-1) ^ k * (-1) ^ a * (-1) ^ n by rw [pow_add, pow_add],
    show ((-1 : ℂ)) ^ (k + a) = (-1) ^ k * (-1) ^ a from pow_add _ _ _,
    show k + n = n + k from add_comm _ _]
  generalize σ ^ 2 - (σ ^ 2)⁻¹ = X at hq2
  generalize qfactOf (σ ^ 2) (σ ^ 2)⁻¹ (n + k) = A
  generalize qfactOf (σ ^ 2) (σ ^ 2)⁻¹ (a + n) = B
  generalize hD : qfactOf (σ ^ 2) (σ ^ 2)⁻¹ n = D at hfn
  generalize qfactOf (σ ^ 2) (σ ^ 2)⁻¹ k = E at hfk
  generalize qfactOf (σ ^ 2) (σ ^ 2)⁻¹ a = F at hfa
  have hX : X ≠ 0 := hq2
  have fS2 : σ ^ (4 * ((k + a + n + 1) * (n + k))) * (σ ^ (4 * ((k + a + n + 1) * (n + k))))⁻¹ = 1 :=
    mul_inv_cancel₀ (pow_ne_zero _ hσ)
  have fS5 : σ ^ (2 * 0 + n * (n + 1)) * (σ ^ (2 * 0 + n * (n + 1)))⁻¹ = 1 :=
    mul_inv_cancel₀ (pow_ne_zero _ hσ)
  have fS7 : σ ^ (2 * (k * (n + k + 1)) + n * (n + 1))
      * (σ ^ (2 * (k * (n + k + 1)) + n * (n + 1)))⁻¹ = 1 := mul_inv_cancel₀ (pow_ne_zero _ hσ)
  have fY : X ^ n * (X ^ n)⁻¹ = 1 := mul_inv_cancel₀ (pow_ne_zero _ hX)
  have hexp : σ ^ (2 * ((k + a + n + 1) * (k + a + n))) * σ ^ (2 * (n * a) + n * (n + 1))
      * σ ^ (2 * (n * k) + n * (n + 1)) * σ ^ (2 * (k * (n + k + 1)) + n * (n + 1))
      = σ ^ (4 * ((k + a + n + 1) * (n + k))) * σ ^ (2 * 0 + n * (n + 1))
        * σ ^ (2 * (a * (a + n + 1))) := by
    simp only [← pow_add]; congr 1; ring
  simp only [div_eq_mul_inv, mul_inv]
  generalize (σ ^ (4 * ((k + a + n + 1) * (n + k))))⁻¹ = iS2 at fS2 ⊢
  generalize (σ ^ (2 * 0 + n * (n + 1)))⁻¹ = iS5 at fS5 ⊢
  generalize (σ ^ (2 * (k * (n + k + 1)) + n * (n + 1)))⁻¹ = iS7 at fS7 ⊢
  generalize (X ^ n)⁻¹ = iY at fY ⊢
  generalize σ ^ (4 * ((k + a + n + 1) * (n + k))) = S2 at fS2 hexp ⊢
  generalize σ ^ (2 * 0 + n * (n + 1)) = S5 at fS5 hexp ⊢
  generalize σ ^ (2 * (k * (n + k + 1)) + n * (n + 1)) = S7 at fS7 hexp ⊢
  generalize σ ^ (2 * ((k + a + n + 1) * (k + a + n))) = S1 at hexp ⊢
  generalize σ ^ (2 * (n * a) + n * (n + 1)) = S3 at hexp ⊢
  generalize σ ^ (2 * (n * k) + n * (n + 1)) = S4 at hexp ⊢
  generalize σ ^ (2 * (a * (a + n + 1))) = S6 at hexp ⊢
  generalize X ^ n = Y at fY ⊢
  generalize D⁻¹ = iD
  generalize E⁻¹ = iE
  generalize F⁻¹ = iF
  rcases Nat.even_or_odd k with hk | hk <;> rcases Nat.even_or_odd a with ha | ha <;>
    rcases Nat.even_or_odd n with hn | hn <;>
    rw [hk.neg_one_pow, ha.neg_one_pow, hn.neg_one_pow] <;>
    first
      | linear_combination (-A*B*S6*Y*iD*iE*iF*iS7) * fS2 + (-A*B*S2*S6*Y*iD*iE*iF*iS2*iS7) * fS5 + (A*B*S1*S3*S4*Y^2*iD*iE*iF*iS2*iS5*iY) * fS7 + (-A*B*S2*S5*S6*Y*iD*iE*iF*iS2*iS5*iS7) * fY + (-A*B*Y^2*iD*iE*iF*iS2*iS5*iS7*iY) * hexp
      | linear_combination (A*B*S6*Y*iD*iE*iF*iS7) * fS2 + (A*B*S2*S6*Y*iD*iE*iF*iS2*iS7) * fS5 + (-A*B*S1*S3*S4*Y^2*iD*iE*iF*iS2*iS5*iY) * fS7 + (A*B*S2*S5*S6*Y*iD*iE*iF*iS2*iS5*iS7) * fY + (A*B*Y^2*iD*iE*iF*iS2*iS5*iS7*iY) * hexp

include hσ in
/-- **van der Veen's term is the ring clasp term** `vdvRing` at `s = σ`, `si = σ⁻¹`. -/
theorem vdvTerm_eq_vdvRing (hq2 : σ ^ 2 - (σ ^ 2)⁻¹ ≠ 0) (k a n : ℕ)
    (hf : ∀ i, i ≤ k + a + n → qfactOf (σ ^ 2) (σ ^ 2)⁻¹ i ≠ 0) :
    vdvTerm σ k a n = vdvRing (sigma_mul_inv hσ) k a n := by
  rw [vdvTerm_closed σ hσ hq2 k a n hf, vdvRing, zpowOf_sigma hσ, inv_pow,
    Ring.inverse_eq_inv',
    show (2 * (a : ℤ) * (a + n + 1) - 2 * k * (k + n + 1) - n * (n + 1))
      = ((2 * (a * (a + n + 1)) : ℕ) : ℤ) - ((2 * (k * (k + n + 1)) + n * (n + 1) : ℕ) : ℤ) by
        push_cast; ring,
    zpow_sub₀ hσ, zpow_natCast, zpow_natCast]
  generalize σ ^ (2 * (a * (a + n + 1))) = P
  generalize σ ^ (2 * (k * (k + n + 1)) + n * (n + 1)) = Q
  generalize qfactOf (σ ^ 2) (σ ^ 2)⁻¹ n = D
  generalize qfactOf (σ ^ 2) (σ ^ 2)⁻¹ k = E
  generalize qfactOf (σ ^ 2) (σ ^ 2)⁻¹ a = F
  ring

include hσ in
/-- **van der Veen's clasp as a sum of `vdvTerm`.** -/
theorem vdvClasp_eq_sum_vdvTerm (m n : ℕ) (hn : n ≤ m) :
    vdvClasp (σ ^ 2) (m + 1) n
      = (-1) ^ m * ((σ ^ 2) ^ ((m : ℤ) * (m + 2))
          * ∑ k ∈ Finset.range (m - n + 1), vdvTerm σ k (m - n - k) n) := by
  have hs : σ ^ 2 ≠ 0 := pow_ne_zero 2 hσ
  unfold vdvClasp
  rw [show m + 1 - n = m - n + 1 by omega,
    show ((((m + 1 : ℕ) : ℤ)) ^ 2 - 1) + ((m + 1 : ℕ) : ℤ) * (((m + 1 : ℕ) : ℤ) - 1)
      = (m : ℤ) * (m + 2) + (((m + 1) * m : ℕ) : ℤ) by push_cast; ring,
    zpow_add₀ hs, Finset.mul_sum, Finset.mul_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun k hk => ?_
  have hk' := Finset.mem_range.mp hk
  unfold vdvTerm
  rw [show k + (m - n - k) + n = m by omega, ← Finset.Ico_add_one_right_eq_Icc,
    Finset.prod_Ico_eq_prod_range, Nat.add_sub_cancel]
  have hprod : ∀ j ∈ Finset.range n,
      (1 - (σ ^ 2) ^ (2 * (((m + 1 : ℕ) : ℤ) - ((j : ℤ) + 1) - k)))
          * (1 - (σ ^ 2) ^ (2 * ((j : ℤ) + 1 + k))) / (1 - (σ ^ 2) ^ (2 * ((j : ℤ) + 1)))
        = (1 - ((σ ^ 2) ^ 2) ^ (m + 1 - (1 + j) - k)) * (1 - ((σ ^ 2) ^ 2) ^ (1 + j + k))
          / (1 - ((σ ^ 2) ^ 2) ^ (1 + j)) := by
    intro j hj
    have hj' := Finset.mem_range.mp hj
    rw [show (2 * (((m + 1 : ℕ) : ℤ) - ((j : ℤ) + 1) - k)) = ((2 * (m + 1 - (1 + j) - k) : ℕ) : ℤ)
        by push_cast [show 1 + j + k ≤ m + 1 by omega]; omega,
      show (2 * ((j : ℤ) + 1 + k)) = ((2 * (1 + j + k) : ℕ) : ℤ) by push_cast; ring,
      show (2 * ((j : ℤ) + 1)) = ((2 * (1 + j) : ℕ) : ℤ) by push_cast; ring,
      zpow_natCast, zpow_natCast, zpow_natCast, pow_mul, pow_mul, pow_mul]
  rw [Finset.prod_congr rfl hprod,
    show (-(2 * ((m + 1 : ℕ) : ℤ) * ((n : ℤ) + k))) = -(((2 * ((m + 1) * (n + k))) : ℕ) : ℤ)
      by push_cast; ring,
    zpow_neg, zpow_natCast, zpow_natCast, ← pow_mul, ← pow_mul, ← pow_mul]
  have hpm : ((-1 : ℂ)) ^ m * (-1) ^ m = 1 := by rw [← mul_pow]; norm_num
  simp only [← pow_mul]
  generalize ∏ x ∈ Finset.range n, (1 - σ ^ (2 * 2 * (m + 1 - (1 + x) - k)))
      * (1 - σ ^ (2 * 2 * (1 + x + k))) / (1 - σ ^ (2 * 2 * (1 + x))) = P
  rw [show 2 * (2 * ((m + 1) * (n + k))) = 4 * ((m + 1) * (n + k)) by ring, div_eq_mul_inv]
  linear_combination (-((σ ^ 2) ^ ((m : ℤ) * ((m : ℤ) + 2)) * σ ^ (2 * ((m + 1) * m))
    * (σ ^ (4 * ((m + 1) * (n + k))))⁻¹ * P)) * hpm

end Clasp

/-! ### The Whitehead formula -/

section Whitehead

variable (σ : ℂ) (hσ : σ ≠ 0) (m : ℕ) (hq2 : σ ^ 2 - (σ ^ 2)⁻¹ ≠ 0)
  (hint : ∀ i, 0 < i → i ≤ 2 * m + 1 → qint (σ ^ 2) i ≠ 0)

theorem vdvQnum_natCast (s : ℂ) (k : ℕ) : vdvQnum s k = qint s k := by
  unfold vdvQnum qint
  rw [zpow_neg, zpow_natCast, inv_pow]

/-- The fused belt factor is `[N(2n+1)]/[N]`. -/
theorem vdvBeltFused_eq (s : ℂ) (hs : s ≠ 0) (N n : ℕ) (hN : qint s N ≠ 0) :
    vdvBeltFused s N n = qint s (N * (2 * n + 1)) / qint s N := by
  have h := vdvBeltFused_spec s hs N n
  rw [show ((N : ℤ) * (2 * n + 1)) = ((N * (2 * n + 1) : ℕ) : ℤ) by push_cast; ring,
    vdvQnum_natCast, vdvQnum_natCast] at h
  rw [eq_div_iff hN, mul_comm, h]

include hσ hq2 hint in
/-- **van der Veen's formula in the ring clasp sums.** With `N = m + 1`, `q = σ²`,
`vdvWhiteheadLinkJones q N = (−1)^{N−1} q^{m(m+2)} [N]⁻¹ Σ_{n<N} [N(2n+1)] Σ_k vdvRing k (m−n−k) n`
at `s = σ`, `si = σ⁻¹`. -/
theorem vdvWhiteheadLinkJones_eq_vdvRing :
    vdvWhiteheadLinkJones (σ ^ 2) (m + 1)
      = (-1) ^ m * (σ ^ 2) ^ ((m : ℤ) * (m + 2)) * (qint (σ ^ 2) (m + 1))⁻¹
        * ∑ n ∈ Finset.range (m + 1), qintOf (σ ^ 2) (σ⁻¹ ^ 2) ((2 * n + 1) * (m + 1))
          * ∑ k ∈ Finset.range (m - n + 1), vdvRing (sigma_mul_inv hσ) k (m - n - k) n := by
  have hs : σ ^ 2 ≠ 0 := pow_ne_zero 2 hσ
  have hN : qint (σ ^ 2) (m + 1) ≠ 0 := hint _ (by omega) (by omega)
  have hf : ∀ i, i ≤ 2 * m + 1 → qfactOf (σ ^ 2) (σ ^ 2)⁻¹ i ≠ 0 := fun i hi => by
    have := qfactOf_ne_zero hq2 hint hi; rwa [inv_pow] at this
  unfold vdvWhiteheadLinkJones
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun n hn => ?_
  have hn' := Finset.mem_range.mp hn
  rw [vdvBeltFused_eq (σ ^ 2) hs (m + 1) n hN, vdvClasp_eq_sum_vdvTerm σ hσ m n (by omega),
    qint_eq_qintOf hq2, inv_pow, mul_comm (m + 1)]
  have hT : ∀ k ∈ Finset.range (m - n + 1),
      vdvTerm σ k (m - n - k) n = vdvRing (sigma_mul_inv hσ) k (m - n - k) n := fun k hk => by
    have := Finset.mem_range.mp hk
    exact vdvTerm_eq_vdvRing σ hσ hq2 k (m - n - k) n fun i hi => hf i (by omega)
  rw [Finset.sum_congr rfl hT]
  ring

include hq2 hint in
/-- **van der Veen's Whitehead-link formula is a quantum trace** on `V_N ⊗ V_N`
(`N = m + 1`, `q = σ²`), with `B` the belt and `X` the clasp of the End chain:
`vdvWhiteheadLinkJones q N = (−1)^{N−1} [N]⁻¹ tr(K⊗K · B · q^{m(m+2)} X)`. -/
theorem vdvWhiteheadLinkJones_eq_trace :
    vdvWhiteheadLinkJones (σ ^ 2) (m + 1)
      = (-1) ^ m * (qint (σ ^ 2) (m + 1))⁻¹ * LinearMap.trace ℂ _ (kk σ σ⁻¹ m
          * (beltT (sigma_mul_inv hσ) m
            * ((σ ^ 2) ^ ((m : ℤ) * (m + 2)) • claspX (sigma_mul_inv hσ) m))) := by
  rw [vdvWhiteheadLinkJones_eq_vdvRing σ hσ m hq2 hint, mul_smul_comm, mul_smul_comm,
    LinearMap.map_smul, smul_eq_mul,
    trace_kk_beltT_claspX (sigma_mul_inv hσ) m (isUnit_sq_sub hq2) (isUnit_qfact hq2 hint)]
  ring

end Whitehead

end QOU.Knot.FigureEightVolume
