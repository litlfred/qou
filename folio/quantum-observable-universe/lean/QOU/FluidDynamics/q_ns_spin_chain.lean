import QOU.FluidDynamics.q_ns_haar_field_invariance_full
import QOU.FluidDynamics.q_ns_qlegendre_recurrence

/-!
# QOU.FluidDynamics.q_ns_spin_chain — the `U_q(sl₂)` relation and the spin chains of an eigenvector

Bean `qou-q3dc` (q-NS Part A). Step 2 of the triple-product positivity
(`q_ns_triple_product_positivity`).

The left-invariant fields `E = X₊`, `F = X₋` of `OqSU2OffDiagonal` are twisted derivations with
twist `k = θ_{q⁻¹,q}` (`field_leibniz`). Together with `k` they satisfy the `U_q(sl₂)` relations
in the form

* `k E = q⁻² E k`, `k F = q² F k` (`tw_fieldPlus`, `tw_fieldMinus`),
* `(1 − q⁻²)(E F − q² F E) = 1 − k²` (`comm_rel`).

* `D F = q⁴ F D − q²(1 + q²) F`, `D E = q⁻⁴ E D + (1 + q⁻²) E` for `D = E F − q² F E`
  (`commD_fieldMinus`, `commD_fieldPlus`), which carry the weight also where `q² = 1`.

Starting from a `k`-invariant eigenvector `p` of the Casimir `L = E F` with eigenvalue `λ`
(for example a little q-Legendre polynomial in `ζ`), the vectors `F^i p` and `E^i p` form the two
halves of a spin chain:

* `k (F^i p) = q^{2i} F^i p`, `k (E^i p) = q^{−2i} E^i p`;
* `E (F^{i+1} p) = μ_i F^i p` with `μ_i = q^{2i} (λ − λ_i)` (`fieldPlus_chainF`);
* `F (E^{i+1} p) = ν_i E^i p` with `ν_i = q^{−2i−2} (λ − λ_i)` (`fieldMinus_chainE`);

over any commutative ring, with no hypothesis on `q` beyond being a unit, for `p` killed by
`D = E F − q² F E`, as every `P(ζ)` is (`commD_ev`),
where `λ_i = lam q i = [i]_{q⁻²}[i+1]_{q²}` is the Casimir spectrum. So `μ_m = ν_m = 0` when
`λ = λ_m`. Finally `lap_mul_of_weight` is the Leibniz rule of `L` on a product whose right factor
is a `k`-weight vector, and `counit_chainF`, `counit_chainE` say the counit kills `F^i p` and `E^i p`
for `i ≥ 1`.

Everything is algebraic. No empirical value enters any proof. Sorry-free.

-- Ref: [woronowicz1987-twisted-su2]
-/

namespace QOU.FluidDynamics.SpinChain

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2
open QOU.FluidDynamics.HaarFieldInvarianceFull

section General

variable {R : Type*} [CommRing R] (q : Rˣ)

local notation "qiR" => (((q⁻¹ : Rˣ) : R))
local notation "twR" => torusScaleAlgHom q q⁻¹ q⁻¹⁻¹
local notation "tw2" => AlgHom.comp (torusScaleAlgHom q q⁻¹ q⁻¹⁻¹) (torusScaleAlgHom q q⁻¹ q⁻¹⁻¹)

/-- `k E = q⁻² E k`. -/
theorem tw_fieldPlus (x : OqSU2 R q) : twR (fieldPlus q x) = (qiR * qiR) • fieldPlus q (twR x) := by
  rw [torus_fieldPlus]; simp

/-- `k F = q² F k`. -/
theorem tw_fieldMinus (x : OqSU2 R q) :
    twR (fieldMinus q x) = ((q : R) * q) • fieldMinus q (twR x) := by
  rw [torus_fieldMinus]; simp

theorem fieldPlus_tw (x : OqSU2 R q) : fieldPlus q (twR x) = ((q : R) * q) • twR (fieldPlus q x) := by
  rw [tw_fieldPlus, smul_smul,
    show (q : R) * q * (qiR * qiR) = 1 by
      rw [show (q : R) * q * (qiR * qiR) = ((q : R) * qiR) * ((q : R) * qiR) by ring]; simp,
    one_smul]

/-- The Casimir-type combination `D = E F − q² F E`. -/
noncomputable def commD : OqSU2 R q →ₗ[R] OqSU2 R q :=
  fieldPlus q ∘ₗ fieldMinus q - ((q : R) * q) • (fieldMinus q ∘ₗ fieldPlus q)

theorem commD_apply (x : OqSU2 R q) :
    commD q x = fieldPlus q (fieldMinus q x) - ((q : R) * q) • fieldMinus q (fieldPlus q x) := rfl

/-- `D` is a `k²`-twisted derivation. -/
theorem commD_leibniz (f g : OqSU2 R q) :
    commD q (f * g) = commD q f * twR (twR g) + f * commD q g := by
  have e1 := field_leibniz q 0 0 1 f g
  have e2 := field_leibniz q 0 1 0 f g
  have e3 := field_leibniz q 0 1 0 (fieldMinus q f) (twR g)
  have e4 := field_leibniz q 0 1 0 f (fieldMinus q g)
  have e5 := field_leibniz q 0 0 1 (fieldPlus q f) (twR g)
  have e6 := field_leibniz q 0 0 1 f (fieldPlus q g)
  have t1 := fieldPlus_tw q g
  have t2 := tw_fieldMinus q g
  simp only [fieldPlus, fieldMinus] at *
  rw [commD_apply, commD_apply, commD_apply]
  simp only [fieldPlus, fieldMinus]
  rw [e1, e2, map_add, map_add, e3, e4, e5, e6, t1, t2]
  simp only [mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, smul_add]
  module

/-- `1 − k²` as a linear map. -/
noncomputable def oneSubK2 : OqSU2 R q →ₗ[R] OqSU2 R q :=
  LinearMap.id - AlgHom.toLinearMap tw2

theorem oneSubK2_apply (x : OqSU2 R q) : oneSubK2 q x = x - twR (twR x) := rfl

theorem tw_tw_leibniz (f g : OqSU2 R q) :
    oneSubK2 q (f * g) =
      oneSubK2 q f * tw2 g +
        (AlgHom.id R (OqSU2 R q)) f * oneSubK2 q g := by
  simp only [oneSubK2_apply, AlgHom.comp_apply, map_mul, AlgHom.id_apply, mul_sub, sub_mul]
  abel

/-- **The `U_q(sl₂)` relation.** `(1 − q⁻²)(E F − q² F E) = 1 − k²`. -/
theorem comm_rel (x : OqSU2 R q) :
    (1 - qiR * qiR) • commD q x = x - twR (twR x) := by
  obtain ⟨pa, pb, pg, pd⟩ := fieldPlus_generators (R := R) q
  obtain ⟨ma, mb, mg, md⟩ := fieldMinus_generators (R := R) q
  obtain ⟨ta, tb, tg, td⟩ := field_twist_generators (R := R) q
  have hqq : (q : R) * qiR = 1 := by simp
  have key := twistedLeibniz_ext q (AlgHom.id R (OqSU2 R q)) tw2
    ((1 - qiR * qiR) • commD q) (oneSubK2 q)
    (fun f g => by
      simp only [LinearMap.smul_apply, commD_leibniz, smul_add, smul_mul_assoc, AlgHom.comp_apply,
        AlgHom.id_apply, mul_smul_comm])
    (tw_tw_leibniz q) ?_ ?_ ?_ ?_ x
  · simpa [oneSubK2_apply] using key
  all_goals
    simp only [LinearMap.smul_apply, commD_apply, oneSubK2_apply, pa, pb, pg, pd, ma, mb, mg, md,
      ta, tb, tg, td, map_zero, smul_zero, sub_zero, zero_sub, map_smul, smul_smul,
      smul_neg]
  all_goals (match_scalars; first | ring1 | linear_combination ((q : R) * qiR + 1) * hqq)

/-- `D` commutes with `k`. -/
theorem commD_tw (x : OqSU2 R q) : commD q (twR x) = twR (commD q x) := by
  have hqq : (q : R) * q * (qiR * qiR) = 1 := by
    rw [show (q : R) * q * (qiR * qiR) = ((q : R) * qiR) * ((q : R) * qiR) by ring]; simp
  have h1 := fieldPlus_tw q (fieldMinus q x)
  have h2 := tw_fieldMinus q (fieldPlus q x)
  have h3 : fieldMinus q (twR x) = (qiR * qiR) • twR (fieldMinus q x) := by
    rw [tw_fieldMinus, smul_smul, mul_comm, hqq, one_smul]
  rw [commD_apply, commD_apply, h3, map_smul, h1, fieldPlus_tw, map_smul, map_sub, map_smul, h2,
    smul_smul, mul_comm (qiR * qiR), hqq, one_smul]

/-- `D F = q⁴ F D − q²(1 + q²) F`. No hypothesis on `q`: the relation stays true at `q² = 1`,
where `k` no longer determines the weight. -/
theorem commD_fieldMinus (x : OqSU2 R q) :
    commD q (fieldMinus q x) = ((q : R) ^ 4) • fieldMinus q (commD q x) -
      ((q : R) ^ 2 * (1 + (q : R) ^ 2)) • fieldMinus q x := by
  obtain ⟨pa, pb, pg, pd⟩ := fieldPlus_generators (R := R) q
  obtain ⟨ma, mb, mg, md⟩ := fieldMinus_generators (R := R) q
  have hqq : (q : R) * qiR = 1 := by simp
  have key := twistedLeibniz_ext q (AlgHom.id R (OqSU2 R q)) (AlgHom.comp twR tw2)
    (commD q ∘ₗ fieldMinus q - ((q : R) ^ 4) • (fieldMinus q ∘ₗ commD q) +
      ((q : R) ^ 2 * (1 + (q : R) ^ 2)) • fieldMinus q) 0
    (fun f g => by
      have e1 : ∀ f g : OqSU2 R q, fieldMinus q (f * g) =
          fieldMinus q f * twR g + f * fieldMinus q g := field_leibniz q 0 0 1
      have hr := comm_rel q (twR g)
      have t1 : twR (twR (fieldMinus q g)) =
          ((q : R) ^ 4) • fieldMinus q (twR (twR g)) := by
        rw [tw_fieldMinus, map_smul, tw_fieldMinus, smul_smul]; congr 1; ring
      simp only [LinearMap.add_apply, LinearMap.sub_apply, LinearMap.smul_apply,
        LinearMap.comp_apply, AlgHom.comp_apply, AlgHom.id_apply, e1, commD_leibniz, map_add, t1]
      have h5 : fieldMinus q f * commD q (twR g) =
          ((q : R) ^ 4) • (fieldMinus q f * commD q (twR g)) -
          ((q : R) ^ 2 * (1 + (q : R) ^ 2)) •
            (fieldMinus q f * (twR g - twR (twR (twR g)))) := by
        have hs : (1 : R) = (q : R) ^ 4 - (q : R) ^ 2 * (1 + (q : R) ^ 2) * (1 - qiR * qiR) := by
          linear_combination (-((q : R) * qiR + 1) * (1 + (q : R) ^ 2)) * hqq
        rw [← hr, mul_smul_comm, smul_smul]
        conv_lhs => rw [← one_smul R (fieldMinus q f * commD q (twR g)), hs, sub_smul]
      rw [← commD_tw]
      simp only [mul_add, mul_sub, add_mul, sub_mul, smul_add, smul_sub, smul_mul_assoc,
        mul_smul_comm] at h5 ⊢
      linear_combination (norm := module) h5)
    (fun f g => by simp) ?_ ?_ ?_ ?_ x
  · have h := key
    simp only [LinearMap.add_apply, LinearMap.sub_apply, LinearMap.smul_apply,
      LinearMap.comp_apply, LinearMap.zero_apply] at h
    linear_combination (norm := module) h
  all_goals
    simp only [LinearMap.add_apply, LinearMap.sub_apply, LinearMap.smul_apply,
      LinearMap.comp_apply, LinearMap.zero_apply, commD_apply, pa, pb, pg, pd, ma, mb, mg, md,
      map_zero, map_neg, map_smul, smul_zero, sub_zero, zero_sub, add_zero, neg_zero]
  all_goals (try module)

/-- `D E = q⁻⁴ E D + (1 + q⁻²) E`. -/
theorem commD_fieldPlus (x : OqSU2 R q) :
    commD q (fieldPlus q x) = (qiR ^ 4) • fieldPlus q (commD q x) +
      (1 + qiR ^ 2) • fieldPlus q x := by
  obtain ⟨pa, pb, pg, pd⟩ := fieldPlus_generators (R := R) q
  obtain ⟨ma, mb, mg, md⟩ := fieldMinus_generators (R := R) q
  have hqq : (q : R) * qiR = 1 := by simp
  have key := twistedLeibniz_ext q (AlgHom.id R (OqSU2 R q)) (AlgHom.comp twR tw2)
    (commD q ∘ₗ fieldPlus q - (qiR ^ 4) • (fieldPlus q ∘ₗ commD q) -
      (1 + qiR ^ 2) • fieldPlus q) 0
    (fun f g => by
      have e1 : ∀ f g : OqSU2 R q, fieldPlus q (f * g) =
          fieldPlus q f * twR g + f * fieldPlus q g := field_leibniz q 0 1 0
      have hr := comm_rel q (twR g)
      have t1 : twR (twR (fieldPlus q g)) = (qiR ^ 4) • fieldPlus q (twR (twR g)) := by
        rw [tw_fieldPlus, map_smul, tw_fieldPlus, smul_smul]; congr 1; ring
      simp only [LinearMap.sub_apply, LinearMap.smul_apply,
        LinearMap.comp_apply, AlgHom.comp_apply, AlgHom.id_apply, e1, commD_leibniz, map_add, t1]
      have h5 : fieldPlus q f * commD q (twR g) =
          (qiR ^ 4) • (fieldPlus q f * commD q (twR g)) +
          (1 + qiR ^ 2) •
            (fieldPlus q f * (twR g - twR (twR (twR g)))) := by
        have hs : (1 : R) = qiR ^ 4 + (1 + qiR ^ 2) * (1 - qiR * qiR) := by ring
        rw [← hr, mul_smul_comm, smul_smul]
        conv_lhs => rw [← one_smul R (fieldPlus q f * commD q (twR g)), hs, add_smul]
      rw [← commD_tw]
      simp only [mul_sub, sub_mul, smul_add, smul_sub, smul_mul_assoc,
        mul_smul_comm] at h5 ⊢
      linear_combination (norm := module) h5)
    (fun f g => by simp) ?_ ?_ ?_ ?_ x
  · have h := key
    simp only [LinearMap.sub_apply, LinearMap.smul_apply,
      LinearMap.comp_apply, LinearMap.zero_apply] at h
    linear_combination (norm := module) h
  all_goals
    simp only [LinearMap.sub_apply, LinearMap.smul_apply,
      LinearMap.comp_apply, LinearMap.zero_apply, commD_apply, pa, pb, pg, pd, ma, mb, mg, md,
      map_zero, map_smul, smul_zero, sub_zero, zero_sub, smul_neg, smul_smul, map_neg]
  all_goals (try (match_scalars; first
    | ring1
    | linear_combination (-(((q : R) * qiR + 1) * qiR ^ 2)) * hqq
    | linear_combination ((((q : R) * qiR + 1) * qiR ^ 2)) * hqq))

/-- `D` kills the Cartan block `R[ζ]`. -/
theorem commD_ev (P : Polynomial R) : commD q (ev q P) = 0 := by
  have hz : commD q (zetaB q) = 0 := by
    obtain ⟨pa, pb, pg, pd⟩ := fieldPlus_generators (R := R) q
    obtain ⟨ma, mb, mg, md⟩ := fieldMinus_generators (R := R) q
    obtain ⟨ta, tb, tg, td⟩ := field_twist_generators (R := R) q
    have hqq : (q : R) * qiR = 1 := by simp
    have hs : (-((q : R) * q)) * (qiR * qiR) + 1 = 0 := by
      linear_combination (-((q : R) * qiR + 1)) * hqq
    have h1 : commD q (β (R := R) q) = (-((q : R) * q)) • β q := by
      rw [commD_apply, mb, pb, ma, map_zero]
      exact (zero_sub _).trans (neg_smul (R := R) (M := OqSU2 R q) _ _).symm
    have h2 : commD q (γ (R := R) q) = γ q := by
      rw [commD_apply, mg, pd, pg, map_zero, smul_zero, sub_zero]
    rw [zetaB, commD_leibniz, h1, h2, tg, map_smul, tg, smul_smul, smul_mul_smul_comm]
    conv_lhs => rw [← one_smul R (β (R := R) q * γ q), smul_smul, ← add_smul]
    rw [mul_one, hs, zero_smul]
  have hp : ∀ n : ℕ, commD q (zetaB (R := R) q ^ n) = 0 := by
    intro n
    induction n with
    | zero =>
      rw [pow_zero, commD_apply, fieldPlus_one, fieldMinus_one, map_zero, map_zero, smul_zero,
        sub_zero]
    | succ n ih => rw [pow_succ, commD_leibniz, ih, hz, zero_mul, mul_zero, add_zero]
  induction P using Polynomial.induction_on' with
  | add P Q hP hQ => rw [map_add, map_add, hP, hQ, add_zero]
  | monomial n c => rw [ev_monomial, map_smul, hp, smul_zero]

end General

/-! ## The Leibniz rule of `L = E F` on a weight product -/

section Leibniz

variable {R : Type*} [CommRing R] (q : Rˣ)

local notation "twR" => torusScaleAlgHom q q⁻¹ q⁻¹⁻¹

/-- **Leibniz rule of the Casimir on a weight product.** If `k b = κ b`, then
`L(a b) = κ² (L a) b + κ (F a)(E b) + q² κ (E a)(F b) + a (L b)`. -/
theorem lap_mul_of_weight (a b : OqSU2 R q) (κ : R) (hb : twR b = κ • b) :
    fieldPlus q (fieldMinus q (a * b)) =
      (κ * κ) • (fieldPlus q (fieldMinus q a) * b) + κ • (fieldMinus q a * fieldPlus q b) +
        ((q : R) * q * κ) • (fieldPlus q a * fieldMinus q b) +
          a * fieldPlus q (fieldMinus q b) := by
  have e1 := field_leibniz q 0 0 1 a b
  have e2 := field_leibniz q 0 1 0 (fieldMinus q a) b
  have e3 := field_leibniz q 0 1 0 a (fieldMinus q b)
  have t2 := tw_fieldMinus q b
  simp only [fieldPlus, fieldMinus] at *
  rw [e1, hb, mul_smul_comm, map_add, map_smul, e2, e3, t2, hb]
  simp only [map_smul, mul_smul_comm, smul_smul, smul_add]
  module

end Leibniz

/-! ## The spin chains of a Casimir eigenvector -/

section Chain

variable {K : Type*} [CommRing K] (q : Kˣ)

local notation "qi" => (((q⁻¹ : Kˣ) : K))
local notation "tw" => torusScaleAlgHom q q⁻¹ q⁻¹⁻¹
local notation "PP" => ((q : K) * q)

/-- `F^i p`. -/
noncomputable def chainF (p : OqSU2 K q) (i : ℕ) : OqSU2 K q := (⇑(fieldMinus q))^[i] p

/-- `E^i p`. -/
noncomputable def chainE (p : OqSU2 K q) (i : ℕ) : OqSU2 K q := (⇑(fieldPlus q))^[i] p

theorem chainF_zero (p : OqSU2 K q) : chainF q p 0 = p := rfl
theorem chainE_zero (p : OqSU2 K q) : chainE q p 0 = p := rfl

theorem chainF_succ (p : OqSU2 K q) (i : ℕ) :
    chainF q p (i + 1) = fieldMinus q (chainF q p i) :=
  Function.iterate_succ_apply' _ _ _

theorem chainE_succ (p : OqSU2 K q) (i : ℕ) :
    chainE q p (i + 1) = fieldPlus q (chainE q p i) :=
  Function.iterate_succ_apply' _ _ _

/-- `μ_i = q^{2i} (λ − λ_i)`. -/
noncomputable def muC (lamv : K) (i : ℕ) : K := PP ^ i * (lamv - lam q i)

/-- `ν_i = q^{−2i−2} (λ − λ_i)`. -/
noncomputable def nuC (lamv : K) (i : ℕ) : K := (qi * qi) ^ (i + 1) * (lamv - lam q i)

theorem qi_sq_mul : qi * qi * PP = 1 := by
  rw [show qi * qi * ((q : K) * q) = (qi * q) * (qi * q) by ring]; simp

section Weights

variable (p : OqSU2 K q) (hk : torusScaleAlgHom q q⁻¹ q⁻¹⁻¹ p = p)
include hk

theorem tw_chainF (i : ℕ) : tw (chainF q p i) = PP ^ i • chainF q p i := by
  induction i with
  | zero => simpa [chainF_zero] using hk
  | succ i ih => rw [chainF_succ, tw_fieldMinus, ih, map_smul, smul_smul, pow_succ, mul_comm]

theorem tw_chainE (i : ℕ) : tw (chainE q p i) = (qi * qi) ^ i • chainE q p i := by
  induction i with
  | zero => simpa [chainE_zero] using hk
  | succ i ih => rw [chainE_succ, tw_fieldPlus, ih, map_smul, smul_smul, pow_succ, mul_comm]

end Weights

/-! ## The counit kills the chain away from its start -/

section Counit

/-- `F^i (P(ζ)) = (βδ)^i Q(ζ)`. -/
theorem chainF_ev (P : Polynomial K) (i : ℕ) :
    ∃ Q : Polynomial K, chainF q (ev q P) i = (β q * δ q) ^ i * ev q Q := by
  induction i with
  | zero => exact ⟨P, by rw [chainF_zero, pow_zero, one_mul]⟩
  | succ i ih =>
    obtain ⟨Q, hQ⟩ := ih
    rw [chainF_succ, hQ]
    clear hQ
    induction Q using Polynomial.induction_on' with
    | add Q₁ Q₂ h₁ h₂ =>
      obtain ⟨S₁, e₁⟩ := h₁; obtain ⟨S₂, e₂⟩ := h₂
      exact ⟨S₁ + S₂, by rw [map_add, mul_add, map_add, e₁, e₂, map_add, mul_add]⟩
    | monomial n c =>
      cases n with
      | zero =>
        refine ⟨0, ?_⟩
        rw [ev_monomial, pow_zero, mul_smul_comm, mul_one, map_smul,
          BlockLadderNeg.fieldMinus_betaDelta_pow, smul_zero, map_zero, mul_zero]
      | succ k =>
        refine ⟨Polynomial.monomial k (c * jk ((q : K) * q) (k + 1)), ?_⟩
        rw [ev_monomial, mul_smul_comm, map_smul, BlockLadderNeg.fieldMinus_ladder, ev_monomial,
          mul_smul_comm, smul_smul]

/-- `E^i (P(ζ)) = (αγ)^i Q(ζ)`. -/
theorem chainE_ev (P : Polynomial K) (i : ℕ) :
    ∃ Q : Polynomial K, chainE q (ev q P) i = (α q * γ q) ^ i * ev q Q := by
  induction i with
  | zero => exact ⟨P, by rw [chainE_zero, pow_zero, one_mul]⟩
  | succ i ih =>
    obtain ⟨Q, hQ⟩ := ih
    rw [chainE_succ, hQ]
    clear hQ
    induction Q using Polynomial.induction_on' with
    | add Q₁ Q₂ h₁ h₂ =>
      obtain ⟨S₁, e₁⟩ := h₁; obtain ⟨S₂, e₂⟩ := h₂
      exact ⟨S₁ + S₂, by rw [map_add, mul_add, map_add, e₁, e₂, map_add, mul_add]⟩
    | monomial n c =>
      cases n with
      | zero =>
        refine ⟨0, ?_⟩
        rw [ev_monomial, pow_zero, mul_smul_comm, mul_one, map_smul,
          BlockLadder.fieldPlus_alphaGamma_pow, smul_zero, map_zero, mul_zero]
      | succ k =>
        refine ⟨Polynomial.monomial k (c * (qi * jk (qi * qi) (k + 1))), ?_⟩
        rw [ev_monomial, mul_smul_comm, map_smul, BlockLadder.fieldPlus_ladder, ev_monomial,
          mul_smul_comm, smul_smul]

/-- `ε(F^{i+1} P(ζ)) = 0`. -/
theorem counit_chainF (P : Polynomial K) (i : ℕ) :
    counit q (chainF q (ev q P) (i + 1)) = 0 := by
  obtain ⟨Q, hQ⟩ := chainF_ev q P (i + 1)
  rw [hQ, map_mul, map_pow, map_mul, show counit q (β (R := K) q) = 0 by
    simp [counit, diagCharAlgHom], zero_mul, pow_succ, mul_zero, zero_mul]

/-- `ε(E^{i+1} P(ζ)) = 0`. -/
theorem counit_chainE (P : Polynomial K) (i : ℕ) :
    counit q (chainE q (ev q P) (i + 1)) = 0 := by
  obtain ⟨Q, hQ⟩ := chainE_ev q P (i + 1)
  rw [hQ, map_mul, map_pow, map_mul, show counit q (γ (R := K) q) = 0 by
    simp [counit, diagCharAlgHom], mul_zero, pow_succ, mul_zero, zero_mul]

end Counit

/-- The number by which `D` acts on `F^i p`. -/
theorem commD_chainF (p : OqSU2 K q) (hD : commD q p = 0) (i : ℕ) :
    commD q (chainF q p i) = (-(PP * jk PP (2 * i))) • chainF q p i := by
  induction i with
  | zero => rw [chainF_zero, hD]; simp
  | succ i ih =>
    rw [chainF_succ, commD_fieldMinus, ih, map_smul, smul_smul, ← sub_smul]
    congr 1
    rw [show 2 * (i + 1) = 2 * i + 1 + 1 by ring, jk_succ', jk_succ']
    ring

/-- The number by which `D` acts on `E^i p`. -/
theorem commD_chainE (p : OqSU2 K q) (hD : commD q p = 0) (i : ℕ) :
    commD q (chainE q p i) = jk (qi * qi) (2 * i) • chainE q p i := by
  induction i with
  | zero => rw [chainE_zero, hD]; simp
  | succ i ih =>
    rw [chainE_succ, commD_fieldPlus, ih, map_smul, smul_smul, ← add_smul]
    congr 1
    rw [show 2 * (i + 1) = 2 * i + 1 + 1 by ring, jk_succ', jk_succ']
    ring

section Eigen

variable (p : OqSU2 K q) (hD : commD q p = 0) (lamv : K)
  (hL : fieldPlus q (fieldMinus q p) = lamv • p)
include hD hL

/-- **Lowering then raising along the `F`-chain.** `E (F^{i+1} p) = μ_i F^i p`. -/
theorem fieldPlus_chainF (i : ℕ) :
    fieldPlus q (chainF q p (i + 1)) = muC q lamv i • chainF q p i := by
  induction i with
  | zero => rw [chainF_succ, chainF_zero, hL, muC, pow_zero, lam_zero, sub_zero, one_mul]
  | succ i ih =>
    have hc := commD_chainF q p hD (i + 1)
    rw [commD_apply, ← chainF_succ, ih, map_smul, ← chainF_succ] at hc
    have g := QLegendreNorm.pow_mul_lam_succ_sub q i
    rw [show 2 * i + 2 = 2 * (i + 1) by ring] at g
    simp only [muC] at *
    linear_combination (norm := module) hc + (PP * g) • chainF q p (i + 1)

/-- **Raising then lowering along the `E`-chain.** `F (E^{i+1} p) = ν_i E^i p`. -/
theorem fieldMinus_chainE (i : ℕ) :
    fieldMinus q (chainE q p (i + 1)) = nuC q lamv i • chainE q p i := by
  have hr := qi_sq_mul q
  induction i with
  | zero =>
    have hc := hD
    rw [commD_apply, hL] at hc
    rw [chainE_succ, chainE_zero, nuC, zero_add, pow_one, lam_zero, sub_zero]
    linear_combination (norm := module) (-(qi * qi)) • hc - hr • fieldMinus q (fieldPlus q p)
  | succ i ih =>
    have hc := commD_chainE q p hD (i + 1)
    rw [commD_apply, ih, map_smul, ← chainE_succ, ← chainE_succ] at hc
    have g := QLegendreNorm.pow_mul_lam_succ_sub q i
    have h2 : (qi * qi) ^ i * PP ^ i = 1 := by rw [← mul_pow, hr, one_pow]
    have h3 : (qi * qi) ^ (2 * i + 1) * jk PP (2 * i + 2) = jk (qi * qi) (2 * (i + 1)) :=
      jk_reverse hr (2 * i + 1)
    have h4 : (qi * qi) ^ (i + 1) * (lam q (i + 1) - lam q i) = jk (qi * qi) (2 * (i + 1)) := by
      rw [← h3, ← g]
      linear_combination (-((qi * qi) ^ (i + 1) * (lam q (i + 1) - lam q i))) * h2
    simp only [nuC] at *
    linear_combination (norm := module) (-(qi * qi)) • hc -
      hr • fieldMinus q (chainE q p (i + 1 + 1)) + (qi * qi * h4) • chainE q p (i + 1)

end Eigen

end Chain

end QOU.FluidDynamics.SpinChain
