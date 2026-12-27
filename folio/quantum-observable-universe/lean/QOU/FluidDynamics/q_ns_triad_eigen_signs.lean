import QOU.FluidDynamics.q_ns_triad_raising_coupling
import QOU.FluidDynamics.q_ns_haar_field_invariance_full

/-!
# QOU.FluidDynamics.q_ns_triad_eigen_signs — signs of the Cartan-block triad couplings
# in the little q-Jacobi eigenbasis

Bean `qou-q3dc` (progress on `qou-pa7n`, Part A of `conj:regularity-breakdown`, which stays
open). Question from the Part A thread: on ζ-monomials the pair coupling
`Π(a, b) = X₊a · X₋b` only raises degree with positive coefficients
(`q_ns_block_pair_cascade`). Does that "positive, forward-only" structure survive in the
eigenbasis `p_n` of `L = X₊X₋` (the little q-Jacobi polynomials)?

**Answer: no, and the exact replacement is a spectral sign rule.**

Write `P_n = p_n(ζ)`, `λ_n = lam n`, and use the symmetric coupling

  `Γ(a, b) = X₋a · X₊b + q² · X₊a · X₋b`.

## Results (over a field `K`, `q : Kˣ`)

* `tw_fieldMinus_ev`: the twist scales `X₋ K[ζ]` by `q²`.
* `lap_mul_ev` (**twisted carré du champ**): for `a, b ∈ K[ζ]`,
  `L(ab) = (La) b + Γ(a, b) + a (Lb)`. At `q = 1` this is `Δ(fg) = fΔg + gΔf + 2∇f·∇g`.
* `haarState_gamma_jacobi` (**exact triad law**): with `[n+1]_{q²} ≠ 0` for all `n`,
  `h(P_k · Γ(P_m, P_n)) = (λ_k − λ_m − λ_n) · h(P_k P_m P_n)`.
* `haarState_gamma_jacobi_eq_zero_of_lt`, `…_of_gt` (**triangle rule**): with `q²` not a root of
  unity, the coupling vanishes unless `|m − n| ≤ k ≤ m + n`. This is the Clebsch–Gordan range.
  The receiving mode can sit **below** both sending modes: the coupling is not forward-only.
* `haarState_pair_jacobi_self`, `haarState_pair_jacobi_self_ne_zero` (**backscatter of `Π`**):
  `h(Π(P_n, P_n)) = −q⁻² λ_n h(P_n²)`, and this is nonzero for every `n ≥ 1`. Since `P_0` is
  constant, `Π(P_n, P_n)` has a nonzero component on the lowest mode `P_0`. So `Π` itself is
  not forward-only in the eigenbasis either.
* `gamma_coupling_pos_iff`, `gamma_coupling_neg_iff` (ordered field, **sign rule**): when the
  triple product `G = h(P_k P_m P_n)` is positive, the pair `(m, n)` feeds mode `k` with a
  positive coefficient exactly when `λ_m + λ_n < λ_k`, and with a negative one exactly when
  `λ_k < λ_m + λ_n`.

## Reading for Part A

With positive amplitudes and `G > 0`, energy flows *into* mode `k` from the pair `(m, n)` only
when `λ_k` exceeds `λ_m + λ_n`. So the transfer is one-way in the spectral sense: up the
Casimir spectrum, never into modes below the eigenvalue sum. It is not one-way in the mode
index, because the triangle `|m − n| ≤ k ≤ m + n` includes low `k`, which receive negative
coefficients (losses). The ζ-monomial "forward-only" statement of `q_ns_block_pair_cascade`
was a degree filtration fact; the monomials are not `h`-orthogonal, so it says nothing about
mode energies.

Summing the law over the three roles of a triad gives `−(λ_k + λ_m + λ_n) G`. So `Γ` (and `Π`)
are not energy-conserving triad couplings: they are the dissipative budget, not advection. A
Desnyansky–Novikov / Obukhov-type conservative shell model (forward *and* backward links) is
the right comparison class, not the positive forward-only dyadic models.

## Checked numerically, not proved here

* `G = h(P_k P_m P_n) > 0` on the whole triangle (exact rational arithmetic, `q = 2, 11/10,
  1/2, 3/2, 5`, modes up to 5). This is the positivity of the little q-Legendre
  linearisation coefficients (for `SU_q(2)`, the squares of q-Clebsch–Gordan coefficients).
* `λ_{m+n} > λ_m + λ_n` for `q > 0` (symbolic for small `m, n`; e.g.
  `λ_2 − 2λ_1 = (q² + 1)(q⁴ − q² + 1)/q²`). So the top of the triangle always gains.
* For `Π` alone the threshold `λ_k = λ_m + λ_n` is only approximate when `q` is near 1
  (mismatches at `q = 11/10, 3/2`); `X₋a · X₊b` is the `q⁻²`-dilate of `Π(a, b)`, so `Π`
  and `Γ` differ. The exact law is for `Γ`.

No limit is taken and no empirical value enters any proof. Everything is algebraic, so the
file stays outside `QOU/Transcendental/`.

-- Ref: [woronowicz1987-twisted-su2] (the relations of `S_μU(2)`)
-- Ref: [leitner2026] (`conj:regularity-breakdown`)
-/

namespace QOU.FluidDynamics.TriadEigenSigns

open Polynomial
open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2

variable {K : Type*} [Field K] (q : Kˣ)

/-- The pair coupling `Π(a, b) = X₊a · X₋b`. -/
noncomputable def pairC (a b : OqSU2 K q) : OqSU2 K q := fieldPlus q a * fieldMinus q b

/-- The symmetric coupling `Γ(a, b) = X₋a · X₊b + q² · X₊a · X₋b`. -/
noncomputable def gammaC (a b : OqSU2 K q) : OqSU2 K q :=
  fieldMinus q a * fieldPlus q b + ((q : K) * q) • (fieldPlus q a * fieldMinus q b)

/-- The twist scales `X₋ K[ζ]` by `q²`. -/
theorem tw_fieldMinus_ev (Q : K[X]) :
    torusScaleAlgHom q q⁻¹ q⁻¹⁻¹ (fieldMinus q (ev q Q)) = ((q : K) * q) • fieldMinus q (ev q Q) := by
  rw [HaarFieldInvarianceFull.torus_fieldMinus, BlockLadder.tw_ev]
  simp only [inv_inv]

/-- **Twisted carré du champ.** `L(ab) = (La) b + Γ(a, b) + a (Lb)` on `K[ζ]`. -/
theorem lap_mul_ev (P Q : K[X]) :
    lap q (ev q P * ev q Q) =
      lap q (ev q P) * ev q Q + gammaC q (ev q P) (ev q Q) + ev q P * lap q (ev q Q) := by
  have hb := BlockLadder.tw_ev q Q
  have hm := tw_fieldMinus_ev q Q
  rw [lap_apply, lap_apply, lap_apply, field_leibniz q 0 0 1 (ev q P) (ev q Q), hb, map_add,
    field_leibniz q 0 1 0, field_leibniz q 0 1 0, hb, hm, gammaC, mul_smul_comm]
  abel

/-- `Γ` in terms of `L` alone. -/
theorem gammaC_ev (P Q : K[X]) :
    gammaC q (ev q P) (ev q Q) =
      lap q (ev q P * ev q Q) - lap q (ev q P) * ev q Q - ev q P * lap q (ev q Q) := by
  rw [lap_mul_ev]; abel

local notation "Pj" n => ev q (jacobiPoly q n)

section Law

variable (hq : ∀ n, qSqNum q n ≠ 0)
include hq

/-- `h(P_k · L f) = λ_k h(P_k f)` for `f ∈ K[ζ]`. -/
theorem haarState_jacobi_mul_lap (k : ℕ) (F : K[X]) :
    haarState q ((Pj k) * lap q (ev q F)) = lam q k * haarState q ((Pj k) * ev q F) := by
  rw [haarState_poly_lap_symm q (fun n => (hq n).isUnit), lap_ev_jacobiPoly, mul_smul_comm, map_smul, smul_eq_mul,
    ev_comm]

/-- **Exact triad law.** `h(P_k Γ(P_m, P_n)) = (λ_k − λ_m − λ_n) h(P_k P_m P_n)`. -/
theorem haarState_gamma_jacobi (k m n : ℕ) :
    haarState q ((Pj k) * gammaC q (Pj m) (Pj n)) =
      (lam q k - lam q m - lam q n) * haarState q ((Pj k) * ((Pj m) * (Pj n))) := by
  have hL := haarState_jacobi_mul_lap q hq k (jacobiPoly q m * jacobiPoly q n)
  rw [map_mul (ev q)] at hL
  rw [gammaC_ev, lap_ev_jacobiPoly, lap_ev_jacobiPoly, smul_mul_assoc, mul_smul_comm,
    mul_sub, mul_sub, map_sub, map_sub, hL, mul_smul_comm, mul_smul_comm, map_smul, map_smul,
    smul_eq_mul, smul_eq_mul]
  ring

/-- `h(Π(P_n, P_n)) = −q⁻² λ_n h(P_n²)`: the lowest-mode component of `Π(P_n, P_n)`. -/
theorem haarState_pair_jacobi_self (n : ℕ) :
    haarState q (pairC q (Pj n) (Pj n)) =
      -((q : K)⁻¹ * (q : K)⁻¹) * (lam q n * haarState q ((Pj n) * (Pj n))) := by
  rw [pairC, haarState_budget_poly q (fun n => (hq n).isUnit), lap_ev_jacobiPoly, mul_smul_comm,
    map_smul, smul_eq_mul, qi_eq_inv]

end Law

section Triangle

variable (hp : ∀ m : ℕ, ((q : K) * q) ^ (m + 1) ≠ 1)
include hp

omit hp in
theorem jacobi_mul_mem (k m : ℕ) :
    jacobiPoly q k * jacobiPoly q m ∈ degreeLT K (k + m + 1) := by
  rw [degreeLT_succ_eq_degreeLE, mem_degreeLE]
  have hk := jacobiPoly_mem q k
  have hm := jacobiPoly_mem q m
  rw [degreeLT_succ_eq_degreeLE, mem_degreeLE] at hk hm
  calc (jacobiPoly q k * jacobiPoly q m).degree
      ≤ (jacobiPoly q k).degree + (jacobiPoly q m).degree := degree_mul_le _ _
    _ ≤ (k : WithBot ℕ) + (m : WithBot ℕ) := add_le_add hk hm
    _ = ((k + m : ℕ) : WithBot ℕ) := by push_cast; rfl

/-- The triple product vanishes when one index exceeds the sum of the other two. -/
theorem haarState_triple_eq_zero {k m n : ℕ} (h : k + m < n) :
    haarState q ((Pj n) * ((Pj k) * (Pj m))) = 0 := by
  rw [← map_mul]
  exact TriadRaising.haarState_jacobiPoly_mul_eq_zero_of_mem q
    (TriadRaising.jk_isUnit_of_not_root q hp) (j := k + m + 1) (by omega)
    (jacobi_mul_mem q k m)

/-- **Triangle rule, low side.** No coupling into `k` when `k + m < n`. -/
theorem haarState_gamma_jacobi_eq_zero_of_lt {k m n : ℕ} (h : k + m < n) :
    haarState q ((Pj k) * gammaC q (Pj m) (Pj n)) = 0 := by
  have hq : ∀ n, qSqNum q n ≠ 0 := qSqNum_ne_zero_of_not_root q hp
  have e : (Pj k) * ((Pj m) * (Pj n)) = (Pj n) * ((Pj m) * (Pj k)) := by
    simp only [← map_mul (ev q)]; congr 1; ring
  rw [haarState_gamma_jacobi q hq, e, haarState_triple_eq_zero q hp (by omega : m + k < n),
    mul_zero]

/-- **Triangle rule, high side.** No coupling into `k` when `m + n < k`. -/
theorem haarState_gamma_jacobi_eq_zero_of_gt {k m n : ℕ} (h : m + n < k) :
    haarState q ((Pj k) * gammaC q (Pj m) (Pj n)) = 0 := by
  have hq : ∀ n, qSqNum q n ≠ 0 := qSqNum_ne_zero_of_not_root q hp
  rw [haarState_gamma_jacobi q hq, haarState_triple_eq_zero q hp h, mul_zero]

/-- **Backscatter of `Π`.** For `n ≥ 1`, `Π(P_n, P_n)` has a nonzero lowest-mode component. -/
theorem haarState_pair_jacobi_self_ne_zero {n : ℕ} (hn : 0 < n) :
    haarState q (pairC q (Pj n) (Pj n)) ≠ 0 := by
  have hq : ∀ n, qSqNum q n ≠ 0 := qSqNum_ne_zero_of_not_root q hp
  rw [haarState_pair_jacobi_self q hq]
  have hq0 : (q : K)⁻¹ ≠ 0 := inv_ne_zero q.ne_zero
  have hl : lam q n ≠ 0 := by
    have := lam_injective_of_not_root q hp hn
    rwa [lam_zero] at this
  exact mul_ne_zero (neg_ne_zero.mpr (mul_ne_zero hq0 hq0))
    (mul_ne_zero hl (haarState_jacobiPoly_sq_isUnit q (fun m => (sub_ne_zero.2 (Ne.symm (hp m))).isUnit) n).ne_zero)

end Triangle

section Sign

variable [LinearOrder K] [IsStrictOrderedRing K]
variable (hq : ∀ n, qSqNum q n ≠ 0)
include hq

/-- **Sign rule, gain.** If `h(P_k P_m P_n) > 0`, the pair `(m, n)` feeds `k` positively exactly
when `λ_m + λ_n < λ_k`. -/
theorem gamma_coupling_pos_iff {k m n : ℕ}
    (hG : 0 < haarState q ((Pj k) * ((Pj m) * (Pj n)))) :
    0 < haarState q ((Pj k) * gammaC q (Pj m) (Pj n)) ↔ lam q m + lam q n < lam q k := by
  rw [haarState_gamma_jacobi q hq, mul_pos_iff_of_pos_right hG]
  constructor <;> intro h <;> linarith

/-- **Sign rule, loss.** If `h(P_k P_m P_n) > 0`, the coefficient is negative exactly when
`λ_k < λ_m + λ_n`. -/
theorem gamma_coupling_neg_iff {k m n : ℕ}
    (hG : 0 < haarState q ((Pj k) * ((Pj m) * (Pj n)))) :
    haarState q ((Pj k) * gammaC q (Pj m) (Pj n)) < 0 ↔ lam q k < lam q m + lam q n := by
  rw [haarState_gamma_jacobi q hq, mul_neg_iff]
  constructor
  · rintro (⟨-, h⟩ | ⟨h, -⟩)
    · exact absurd hG (not_lt.mpr h.le)
    · linarith
  · intro h; right; exact ⟨by linarith, hG⟩

end Sign

end QOU.FluidDynamics.TriadEigenSigns
