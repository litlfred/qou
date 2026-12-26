import MathlibExt.KashaevJones.KashaevInvariant
import Mathlib.RingTheory.Localization.FractionRing

/-!
# Murakami–Murakami, Section 4 and the Appendix: the cited statements

The results on Kashaev's `R`-matrix `R_K` and on the `R`-matrix `R_J` of the coloured Jones polynomial, in the form in
which H. Murakami and J. Murakami state them. `s = r²`, `q = s² = r⁴`, `P = W` is the inverse Fourier operator and
`D = diag(s^{(N-1) j})` up to a scalar.

* `murakami_lemma_4_5`, `murakami_lemma_4_7`: `(R_J, μ_J, s^{(N²-1)/2}, 1)` and `(R_K, μ_K, -s, 1)` are enhanced Yang–Baxter
  operators. The source prints `s^{N²-1}` for the first constant; `(N²-1)/2` is right, as `N = 2` shows.
* `murakami_proposition_4_2`: `R_K` is conjugate to `R_J`, up to a power of `s`.
* `murakami_lemma_4_8`: the representations of the braid group on `n` strands are conjugate up to the same power of `s`, to the
  writhe of the braid. The source leaves out this factor in Lemma 4.8; in its proof of Theorem 4.9 the two constants
  `-s` and `s^{(N²-1)/2}` account for it.
* `murakami_lemma_A_1`: the two sums of Gaussian binomials. They need only a root of `Φ_{4N}` in a commutative ring; `N` need
  not be invertible.
-/

namespace MathlibExt.KashaevJones

open Polynomial Finset QOU.MathlibExt.Braid QOU.MathlibExt.MarkovMoveInvariance

section Section4

variable {R : Type*} [CommRing R] {r : Rˣ} {N : ℕ} [NeZero N]

/-- **Lemma 4.5 of Murakami–Murakami**, for every unit `r` of every commutative ring, `s = r²`:
`(μ_J ⊗ μ_J) R_J = R_J (μ_J ⊗ μ_J)` and the trace of `R_J^{±1} (1 ⊗ μ_J)` over the second factor is `s^{±(N²-1)/2}`.

Cited result: arxiv-math-9905075v2#lemma:4.5 -/
theorem murakami_lemma_4_5 (B : (Op R (Fin N × Fin N))ˣ) (hB : B.1 = jonesOp r N) :
    ampL (jonesMu r N) * ampR (jonesMu r N) * B.1 = B.1 * (ampL (jonesMu r N) * ampR (jonesMu r N)) ∧
      pTr (B.1 * ampR (jonesMu r N)) = zp r ((N : ℤ) ^ 2 - 1) • 1 ∧
      pTr ((B⁻¹).1 * ampR (jonesMu r N)) = zp r (-((N : ℤ) ^ 2 - 1)) • 1 := by
  obtain rfl : (jonesEnh N r).br = B := Units.ext (by rw [jonesEnh_br, hB])
  have h1 := (jonesEnh N r).comm
  have h2 := (jonesEnh N r).pos
  have h3 := (jonesEnh N r).neg
  rw [jonesEnh_mu, jonesEnh_al, jonesEnh_be, mul_one] at h2 h3
  rw [jonesEnh_mu] at h1
  rw [← zpow_neg] at h3
  exact ⟨h1, h2, h3⟩

/-- `R_J` is an invertible operator, so `murakami_lemma_4_5` applies. -/
theorem exists_unit_jonesOp : ∃ B : (Op R (Fin N × Fin N))ˣ, B.1 = jonesOp r N := ⟨_, jonesEnh_br N r⟩

variable [Invertible (N : R)] (hr : (cyclotomic (4 * N) R).IsRoot (r : R))

include hr in
/-- `R_K` is an invertible operator, so `murakami_lemma_4_7` applies. -/
theorem exists_unit_kashaevOp : ∃ B : (Op R (Fin N × Fin N))ˣ, B.1 = kashaevOp r N := ⟨_, kashaevEnh_br hr⟩

include hr in
/-- **Lemma 4.7 of Murakami–Murakami**: `(μ_K ⊗ μ_K) R_K = R_K (μ_K ⊗ μ_K)`, and the trace of `R_K^{±1} (1 ⊗ μ_K)` over the
second factor is `(-s)^{±1}`.

Cited result: arxiv-math-9905075v2#lemma:4.7 -/
theorem murakami_lemma_4_7 (B : (Op R (Fin N × Fin N))ˣ) (hB : B.1 = kashaevOp r N) :
    ampL (kashaevMu r N) * ampR (kashaevMu r N) * B.1 = B.1 * (ampL (kashaevMu r N) * ampR (kashaevMu r N)) ∧
      pTr (B.1 * ampR (kashaevMu r N)) = ((-(r ^ 2) : Rˣ) : R) • 1 ∧
      pTr ((B⁻¹).1 * ampR (kashaevMu r N)) = (((-(r ^ 2))⁻¹ : Rˣ) : R) • 1 := by
  obtain rfl : (kashaevEnh hr).br = B := Units.ext (by rw [kashaevEnh_br, hB])
  have h1 := (kashaevEnh hr).comm
  have h2 := (kashaevEnh hr).pos
  have h3 := (kashaevEnh hr).neg
  rw [kashaevEnh_mu, kashaevEnh_al, kashaevEnh_be, mul_one] at h2 h3
  rw [kashaevEnh_mu] at h1
  exact ⟨h1, h2, h3⟩

/-- **Proposition 4.2 of Murakami–Murakami**: `R_K = s^{-(N+1)(N-3)/2} (W ⊗ W)(1 ⊗ D) R_J (1 ⊗ D⁻¹)(W⁻¹ ⊗ W⁻¹)`.

Cited result: arxiv-math-9905075v2#proposition:4.2 -/
theorem murakami_proposition_4_2 : kashaevOp r N = zp r (-((N + 1) * (N - 3))) •
    (ampL (fourU hr).1 * ampR (fourU hr).1 * ampR (diagU r N).1 * jonesOp r N *
      ampR ((diagU r N)⁻¹).1 * (ampL ((fourU hr)⁻¹).1 * ampR ((fourU hr)⁻¹).1)) := by
  have h := kashaev_twist hr
  have hx : ∀ x : (Op R (Fin N))ˣ, (ampR x.1 * ampR (x⁻¹).1 : Op R (Fin N × Fin N)) = 1 := fun x => by
    rw [← map_mul, Units.mul_inv, map_one]
  have hl : (ampL (fourU hr).1 * ampL ((fourU hr)⁻¹).1 : Op R (Fin N × Fin N)) = 1 := by
    rw [← map_mul, Units.mul_inv, map_one]
  have hc : (ampL ((fourU hr)⁻¹).1 * ampR ((fourU hr)⁻¹).1 : Op R (Fin N × Fin N)) =
      ampR ((fourU hr)⁻¹).1 * ampL ((fourU hr)⁻¹).1 := ampL_comm_ampR _ _
  rw [Units.val_mul, map_mul] at h
  calc kashaevOp r N = kashaevOp r N * (ampL (fourU hr).1 * (ampR (fourU hr).1 * ampR (diagU r N).1)) *
        (ampR ((diagU r N)⁻¹).1 * (ampL ((fourU hr)⁻¹).1 * ampR ((fourU hr)⁻¹).1)) := by
        rw [hc]
        have e : ∀ a b b' c c' d d' : Op R (Fin N × Fin N), b * b' = 1 → c * c' = 1 → d * d' = 1 →
            a * (d * (b * c)) * (c' * (b' * d')) = a := fun a b b' c c' d d' h1 h2 h3 => by
          rw [show a * (d * (b * c)) * (c' * (b' * d')) = a * (d * (b * (c * c') * b') * d') by
            simp only [mul_assoc], h2, mul_one, h1, mul_one, h3, mul_one]
        exact (e _ _ _ _ _ _ _ (hx _) (hx _) hl).symm
    _ = _ := by rw [h, smul_mul_assoc]; simp only [mul_assoc]

/-- **Lemma 4.8 of Murakami–Murakami.** For the representations `b_{R_K}` and `b_{R_J}` of the braid group on `n + 1` strands,
`b_{R_K}(ξ) = s^{-w(ξ)(N+1)(N-3)/2} Z b_{R_J}(ξ) Z⁻¹` with `Z = W ⊗ W D ⊗ W D² ⊗ ⋯ ⊗ W Dⁿ`, for every braid `ξ` with
writhe `w(ξ)`. The source has no factor `s^{-w(ξ)(N+1)(N-3)/2}`; for `n + 1 = 2` and `ξ = σ₁` the formula has to be
Proposition 4.2.

Cited result: arxiv-math-9905075v2#lemma:4.8 -/
theorem murakami_lemma_4_8 (J K : (Op R (Fin N × Fin N))ˣ) (hJ : J.1 = jonesOp r N) (hK : K.1 = kashaevOp r N) :
    ∃ (yJ : (ampL J.1 * last2 J.1 * ampL J.1 : Op R ((Fin N × Fin N) × Fin N)) = last2 J.1 * ampL J.1 * last2 J.1)
      (yK : (ampL K.1 * last2 K.1 * ampL K.1 : Op R ((Fin N × Fin N) × Fin N)) = last2 K.1 * ampL K.1 * last2 K.1),
      ∀ (n : ℕ) (b : BraidGroup n), (braidRep K yK n b).1 = zp r (-((N + 1) * (N - 3)) * writhe n b) •
        ((twist (fourU hr) (diagU r N) (n + 1)).1 * (braidRep J yJ n b).1 *
          ((twist (fourU hr) (diagU r N) (n + 1))⁻¹).1) := by
  obtain rfl : (jonesEnh N r).br = J := Units.ext (by rw [jonesEnh_br, hJ])
  obtain rfl : (kashaevEnh hr).br = K := Units.ext (by rw [kashaevEnh_br, hK])
  refine ⟨(jonesEnh N r).yb, (kashaevEnh hr).yb, fun n b => ?_⟩
  have h := rep_twist (S := jonesEnh N r) (S' := kashaevEnh hr) (P := fourU hr) (D := diagU r N)
    (c := r ^ (-(((N : ℤ) + 1) * (N - 3)))) (by rw [jonesEnh_br]; exact jonesOp_comm_wt r N _)
    (by rw [kashaevEnh_br, jonesEnh_br]; exact kashaev_twist hr) n b
  rw [← zpow_mul] at h
  exact h

end Section4

section A1

variable {R : Type*} [CommRing R] {r : Rˣ} {N : ℕ} [NeZero N]

theorem sBinom_zero_of_ge [Invertible (N : R)] (hr : (cyclotomic (4 * N) R).IsRoot (r : R)) {a i : ℕ} (ha : a < N)
    (hi : i < N) (h : N ≤ i + a) : sBinom r (i + a) a = 0 := by
  have h1 := sBinom_fact r (by omega : a ≤ i + a)
  have h2 : sFact r (i + a) = 0 := by
    rw [sFact]
    refine prod_eq_zero (mem_range.2 (by omega : N - 1 < i + a)) ?_
    have h3 : (((N - 1 : ℕ) : ℤ) + 1) = N := by have := NeZero.pos N; omega
    have h4 := zp_half hr (-2 * N)
    rw [show (-2 * N + 2 * N : ℤ) = 0 by ring, zp_zero] at h4
    rw [h3, half hr]
    linear_combination -h4
  rw [Nat.add_sub_cancel, h2, mul_assoc] at h1
  exact ((fact_unit hr ha).mul (fact_unit hr hi)).mul_left_eq_zero.1 h1

/-- `S(α, β)` if `N` is invertible. -/
theorem sum_S_of_invertible [Invertible (N : R)] (hr : (cyclotomic (4 * N) R).IsRoot (r : R)) {a : ℕ} (ha : a < N)
    (b : ℤ) : ∑ i ∈ range N, zp r (2 * b * i) * sBinom r (i + a) a =
      ∏ j ∈ range (N - 1 - a), (1 - zp r (2 * (b - a - 2 * (j + 1)))) := by
  have h1 := sBinom_sum r 1 (N - 1 - a) b
  have h2 : ∑ i ∈ range N, zp r (2 * b * i) * sBinom r (i + a) a =
      ∑ i ∈ range (N - 1 - a + 1), zp r (2 * b * i) * sBinom r (i + a) a := by
    symm
    refine sum_subset (fun i hi => mem_range.2 (by have := mem_range.1 hi; omega)) fun i hi hi' => ?_
    rw [sBinom_zero_of_ge hr ha (mem_range.1 hi) (by have := mt mem_range.2 hi'; omega), mul_zero]
  rw [h2]
  refine Eq.trans (sum_congr rfl fun i hi => ?_) (h1.trans ?_)
  · rw [sBinom_refl hr (by have := mem_range.1 hi; omega), one_pow]; ring
  · rw [← prod_range_reflect]
    refine prod_congr rfl fun j hj => ?_
    have hj' := mem_range.1 hj
    have h3 := zp_half hr (2 * (b - a - 2 * (j + 1)))
    rw [one_mul, show 2 * (b + 2 * ((N - 1 - a - 1 - j : ℕ) : ℤ) - ((N - 1 - a : ℕ) : ℤ) + 1) =
      2 * (b - a - 2 * (j + 1)) + 2 * N by omega, h3]
    ring

/-- The generic case: `ℤ[X]/Φ_{4N}` in its field of fractions. -/
theorem sum_S {r : Rˣ} (hr : (cyclotomic (4 * N) R).IsRoot (r : R)) {a : ℕ} (ha : a < N) (b : ℤ) :
    ∑ i ∈ range N, zp r (2 * b * i) * sBinom r (i + a) a =
      ∏ j ∈ range (N - 1 - a), (1 - zp r (2 * (b - a - 2 * (j + 1)))) := by
  let D := Cyc (4 * N)
  let ζ : Dˣ := (root_primitive (4 * N)).isUnit (NeZero.ne _) |>.unit
  have hζ : (ζ : D) = AdjoinRoot.root (cyclotomic (4 * N) ℤ) := rfl
  let K := FractionRing D
  let ι : D →+* K := algebraMap D K
  have hι : Function.Injective ι := IsFractionRing.injective D K
  haveI : CharZero K := charZero_of_injective_ringHom hι
  haveI : Invertible (N : K) := invertibleOfNonzero (Nat.cast_ne_zero.2 (NeZero.ne N))
  have h0 : (cyclotomic (4 * N) D).IsRoot (ζ : D) := by
    haveI : NeZero ((4 * N : ℕ) : D) := ⟨Nat.cast_ne_zero.2 (NeZero.ne _)⟩
    exact isRoot_cyclotomic_iff.2 (root_primitive (4 * N))
  have h1 : (cyclotomic (4 * N) K).IsRoot ((Units.map ι.toMonoidHom ζ : Kˣ) : K) := by
    have := h0.map (f := ι)
    rwa [map_cyclotomic] at this
  have hD : ∑ i ∈ range N, zp ζ (2 * b * i) * sBinom ζ (i + a) a =
      ∏ j ∈ range (N - 1 - a), (1 - zp ζ (2 * (b - a - 2 * (j + 1)))) := by
    refine hι ?_
    have h2 := sum_S_of_invertible h1 ha b
    simpa only [map_sum, map_prod, map_mul, map_sub, map_one, map_zp, map_sBinom] using h2
  have hφ : Units.map (cycTo hr).toMonoidHom ζ = r := Units.ext (cycTo_root hr)
  have h3 := congrArg (cycTo hr) hD
  simpa only [map_sum, map_prod, map_mul, map_sub, map_one, map_zp, map_sBinom, hφ] using h3

/-- **Lemma A.1 of Murakami–Murakami.** Let `r` be a unit of a commutative ring with `Φ_{4N}(r) = 0` and `s = r²`, so that
`s^N = -1`. For `0 ≤ α < N` and every integer `β`,

`S(α, β) = ∑_{i=0}^{N-1} s^{βi} [α+i choose i] = ∏_{j=1}^{N-α-1} (1 - s^{β-α-2j})`,
`T(α, β) = ∑_{i=0}^{α} (-1)^i s^{βi} [α choose i] = ∏_{j=1}^{α} (1 - s^{β+α+1-2j})`.

Cited result: arxiv-math-9905075v2#lemma:A.1 -/
theorem murakami_lemma_A_1 (hr : (cyclotomic (4 * N) R).IsRoot (r : R)) {a : ℕ} (ha : a < N) (b : ℤ) :
    (∑ i ∈ range N, zp r (2 * b * i) * sBinom r (a + i) i =
      ∏ j ∈ range (N - a - 1), (1 - zp r (2 * (b - a - 2 * (j + 1))))) ∧
    ∑ i ∈ range (a + 1), (-1) ^ i * zp r (2 * b * i) * sBinom r a i =
      ∏ j ∈ range a, (1 - zp r (2 * (b + a + 1 - 2 * (j + 1)))) := by
  constructor
  · rw [show N - a - 1 = N - 1 - a by omega, ← sum_S hr ha b]
    refine sum_congr rfl fun i _ => ?_
    rw [add_comm i a, sBinom, sBinom, QuantumWeight.qBinom_symm _ (a + i) a i rfl]
  · refine Eq.trans (sum_congr rfl fun i _ => by ring) ((sBinom_sum r (-1) a b).trans ?_)
    rw [← prod_range_reflect]
    refine prod_congr rfl fun j hj => ?_
    have hj' := mem_range.1 hj
    rw [show 2 * (b + 2 * ((a - 1 - j : ℕ) : ℤ) - a + 1) = 2 * (b + a + 1 - 2 * (j + 1)) by omega]
    ring

end A1

end MathlibExt.KashaevJones
