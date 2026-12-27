import QOU.MathlibExt.RiemannHurwitz.BringContact
import QOU.MathlibExt.RiemannHurwitz.BringPoints
import QOU.MathlibExt.RiemannHurwitz.PointDivisors
import QOU.MathlibExt.RiemannHurwitz.CoordinateDifferential

/-!
# Plane sections of Bring's curve

`k` is an algebraically closed field of characteristic zero and `E` the function field over `k` of Bring's curve, with
homogeneous coordinates `z₀, …, z₄`.

* `exists_coordinate_divisor`: there is a canonical divisor `K` of degree 6 with `K(ν) = -minᵢ ν(zᵢ)` at every point `ν`.
* `section_divisor`: if a linear form `l ≠ 0` in the coordinates vanishes at the points of the curve at least as often as an
  effective divisor `D` of degree 6 says, then `D = K + div l`. So `D` is canonical and is the divisor of a
  differential.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain

namespace RiemannRoch

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E]

/-- `D` is the divisor of the differential `f dx`: where `x` has the value `c`, the order of `dx` is `ord (x - c) - 1`, and
at a pole of `x` it is `ord x - 1`. -/
def IsDifferentialDivisor (x f : E) (D : curvePoints k E →₀ ℤ) : Prop :=
  ∀ ν : curvePoints k E, (∀ c : k, Near ν.1 1 (x - algebraMap k E c) →
    D ν = ν.1 f + (ν.1 (x - algebraMap k E c) - 1)) ∧ (ν.1 x < 0 → D ν = ν.1 f + (ν.1 x - 1))

theorem IsDifferentialDivisor.add {x f g : E} {D D' : curvePoints k E →₀ ℤ} (hD : IsDifferentialDivisor x f D)
    (hf : f ≠ 0) (hg : g ≠ 0) (h : ∀ ν : curvePoints k E, D' ν = D ν + ν.1 g) :
    IsDifferentialDivisor x (f * g) D' := fun ν => by
  have e := ν.2.1.mul _ _ hf hg
  exact ⟨fun c hc => by rw [h, (hD ν).1 c hc, e]; ring, fun hx => by rw [h, (hD ν).2 hx, e]; ring⟩

section field

variable [IsAlgClosed k] [CharZero k] [Algebra k[X] E]
  [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]

/-- Every divisor on places belongs to a divisor on points. -/
theorem exists_toPlaces (W : Divisor (chart₁ k E) (chart₂ k E)) :
    ∃ D : curvePoints k E →₀ ℤ, toPlaces D = W := by
  refine ⟨((divEquiv k E).symm W).equivMapDomain (Equiv.ofBijective _ toPoint_bijective), ?_⟩
  rw [toPlaces, ← Finsupp.equivMapDomain_trans, Equiv.self_trans_symm, Finsupp.equivMapDomain_refl,
    AddEquiv.apply_symm_apply]

theorem toPlaces_apply {D : curvePoints k E →₀ ℤ} {W : Divisor (chart₁ k E) (chart₂ k E)} (h : toPlaces D = W)
    (P : Place (chart₁ k E) (chart₂ k E)) : D (toPoint P) = dcoeff W P := by
  rw [← h, dcoeff_toPlaces]

/-- The divisor of a function has degree 0. -/
theorem exists_div {f : E} (hf : f ≠ 0) : ∃ D : curvePoints k E →₀ ℤ, (∀ ν, D ν = ν.1 f) ∧
    (D.sum fun _ n => n) = 0 := by
  obtain ⟨D, hD⟩ := exists_toPlaces (pdiv (chart₁ k E) (chart₂ k E) f⁻¹)
  refine ⟨D, fun ν => ?_, by rw [← deg_toPlaces, hD, deg_pdiv k E (inv_ne_zero hf)]⟩
  obtain ⟨P, rfl⟩ := toPoint_bijective.2 ν
  rw [toPlaces_apply hD, Plucker.dcoeff_pdiv, (isNormVal_pord P).inv hf, neg_neg]
  rfl

end field

/-- The space of a divisor changes by multiplication when the divisor of a function is added. -/
theorem finrank_riemannSpace_add {f : E} (hf : f ≠ 0) {D D' : curvePoints k E →₀ ℤ}
    (h : ∀ ν : curvePoints k E, D' ν = D ν + ν.1 f) :
    Module.finrank k (riemannSpace D') = Module.finrank k (riemannSpace D) := by
  let e : E ≃ₗ[k] E := LinearEquiv.ofBijective (LinearMap.mulLeft k f)
    ⟨mul_right_injective₀ hf, fun y => ⟨f⁻¹ * y, mul_inv_cancel_left₀ hf y⟩⟩
  have h1 : (riemannSpace D').map e.toLinearMap = riemannSpace D := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩ ν
      have h2 := Near.mul ν.2.1 (.inr le_rfl : Near ν.1 (ν.1 f) f) (hx ν)
      rwa [h, show ν.1 f + -(D ν + ν.1 f) = -D ν by ring] at h2
    · intro hy
      refine ⟨f⁻¹ * y, fun ν => ?_, mul_inv_cancel_left₀ hf y⟩
      have h2 := Near.mul ν.2.1 (.inr le_rfl : Near ν.1 (ν.1 f⁻¹) f⁻¹) (hy ν)
      rwa [ν.2.1.inv hf, show -ν.1 f + -D ν = -D' ν by rw [h]; ring] at h2
  rw [← h1]
  exact (e.submoduleMap _).finrank_eq

/-- A canonical divisor plus the divisor of a function is canonical. -/
theorem IsCanonicalDivisor.add {g : ℕ} {W W' : curvePoints k E →₀ ℤ} (hW : IsCanonicalDivisor k g W) {f : E} (hf : f ≠ 0)
    (h : ∀ ν : curvePoints k E, W' ν = W ν + ν.1 f) : IsCanonicalDivisor k g W' := fun D => by
  rw [finrank_riemannSpace_add hf (D := W - D) (D' := W' - D) fun ν => by
    rw [Finsupp.sub_apply, Finsupp.sub_apply, h]; ring]
  exact hW D

variable [IsAlgClosed k] [CharZero k]

set_option maxHeartbeats 1600000 in
/-- **The canonical divisor of the coordinates of Bring's curve.** `K(ν) = -minᵢ ν(zᵢ)` has degree 6, and it is canonical and the
divisor of a differential. -/
theorem exists_coordinate_divisor {z : Fin 5 → E} (h : IsBring k z) : ∃ K : curvePoints k E →₀ ℤ,
    IsCanonicalDivisor k 4 K ∧ (K.sum fun _ n => n) = 6 ∧
    (∀ ν : curvePoints k E, (∀ i, Near ν.1 (-K ν) (z i)) ∧ ∃ i, ¬ Near ν.1 (-K ν + 1) (z i)) ∧
    (∃ x f : E, Transcendental k x ∧ f ≠ 0 ∧ IsDifferentialDivisor x f K) ∧
    ∀ f : E, f ≠ 0 → ∃ D : curvePoints k E →₀ ℤ, (∀ ν, D ν = ν.1 f) ∧ (D.sum fun _ n => n) = 0 := by
  obtain ⟨ζ, hζ⟩ := exists_primitiveRoot (k := k) (by norm_num : 5 ≠ 0)
  obtain ⟨x, t, c, hm, hc, rfl⟩ := exists_model_of_isBring h hζ
  have h2 : (2 : k) ≠ 0 := by norm_num
  have h5 : (5 : k) ≠ 0 := by norm_num
  obtain ⟨i1, i2, i3, i4, i5, i6, i7, rfl, hg, hcd⟩ := hm.exists_functionField hζ h2 h5
  obtain ⟨W, hRR, hW, hlW, hL, hbase⟩ := model_canonical hm hζ h2 h5
  rw [hg] at hRR hW hlW
  obtain ⟨K₀, hK₀⟩ := exists_toPlaces W
  obtain ⟨C, hC, hC0⟩ := exists_div (k := k) (inv_ne_zero hc)
  have hK : ∀ ν : curvePoints k E, (K₀ + C) ν = K₀ ν + ν.1 c⁻¹ := fun ν => by rw [Finsupp.add_apply, hC]
  have hcan : IsCanonicalDivisor k 4 K₀ :=
    isCanonicalDivisor_of_places (fun P => (toPlaces_apply hK₀ P).symm) hRR
  refine ⟨K₀ + C, hcan.add (inv_ne_zero hc) hK, ?_, fun ν => ?_, ?_, fun f hf => exists_div hf⟩
  · rw [Finsupp.sum_add_index' (fun _ => rfl) (fun _ _ _ => rfl), hC0, ← deg_toPlaces, hK₀, hW]
    norm_num
  · have e1 : -(K₀ + C) ν = ν.1 c + -K₀ ν := by rw [hK, ν.2.1.inv hc]; ring
    rw [e1]
    have hsp : ∀ n : ℤ, (∀ i, Near ν.1 n (bl (algebraMap k E ζ) (eig (algebraMap k[X] E X) t) i)) ↔
        ∀ i, Near ν.1 n (eig (algebraMap k[X] E X) t i) := by
      let S : ℤ → Submodule k E := fun n =>
        { carrier := {f | Near ν.1 n f}
          zero_mem' := .inl rfl
          add_mem' := fun h h' => Near.add ν.2.1 h h'
          smul_mem' := fun a f h => by
            rw [Algebra.smul_def]
            exact Near.mul_left ν.2.1 (Near.const ν.2.1 ν.2.2.2 a) h }
      intro n
      have h1 : ∀ {m : ℕ} (e : Fin m → E), (∀ i, Near ν.1 n (e i)) ↔ Submodule.span k (Set.range e) ≤ S n :=
        fun e => by rw [Submodule.span_le, Set.range_subset_iff]; rfl
      rw [h1, h1, ← span_bl hζ]
    constructor
    · intro i
      refine Near.mul ν.2.1 (.inr le_rfl) ((hsp _).2 (fun j => ?_) i)
      have h1 : eig (algebraMap k[X] E X) t j ∈ riemannSpace K₀ := by
        rw [riemannSpace_eq, hK₀, hL]; exact Submodule.subset_span ⟨j, rfl⟩
      exact h1 ν
    · by_contra hn
      push_neg at hn
      obtain ⟨P, rfl⟩ := toPoint_bijective.2 ν
      obtain ⟨j, hj⟩ := hbase P
      have h1 := (hsp (-K₀ (toPoint P) + 1)).1 (fun i => by
        have h2 := Near.mul (toPoint P).2.1 (.inr le_rfl : Near (toPoint P).1 ((toPoint P).1 c⁻¹) c⁻¹) (hn i)
        rwa [(toPoint P).2.1.inv hc, inv_mul_cancel_left₀ hc, add_assoc, neg_add_cancel_left] at h2) j
      obtain ⟨hx, -, -, ht⟩ := hm.ne_zero h2
      have hne : eig (algebraMap k[X] E X) t j ≠ 0 := by
        fin_cases j
        · exact one_ne_zero
        · exact ht
        · exact mul_ne_zero hx (pow_ne_zero 2 ht)
        · exact mul_ne_zero hx (pow_ne_zero 3 ht)
      have h3 := h1.resolve_left hne
      rw [toPlaces_apply hK₀] at h3
      have h4 : (toPoint P).1 (eig (algebraMap k[X] E X) t j) = -dcoeff W P := hj
      omega
  · obtain ⟨δ, hδ, hlδ, d1, d2⟩ := coordinate_divisor_deg (k := k) (F := E)
    rw [hg] at hδ hlδ
    obtain ⟨u, hu, hu', -⟩ := canonical_of_finrank (4 : ℤ) hRR (by rw [hW]; norm_num) (fun f hf => deg_pdiv k E hf) (D := δ)
      (by rw [hδ]; norm_num) (by rw [hlδ]; norm_num)
    obtain ⟨D, hD⟩ := exists_toPlaces δ
    have hdx : IsDifferentialDivisor (k := k) (algebraMap k[X] E X) 1 D := fun ν => by
      obtain ⟨P, rfl⟩ := toPoint_bijective.2 ν
      rw [(toPoint P).2.1.one, zero_add, toPlaces_apply hD]
      refine ⟨fun a ha => ?_, fun hx => ?_⟩
      · rw [zero_add]; exact d1 P a ha
      · exact d2 P hx
    refine ⟨_, 1 * (u⁻¹ * c⁻¹), hm.trans, by simp [hu, hc], hdx.add one_ne_zero
      (mul_ne_zero (inv_ne_zero hu) (inv_ne_zero hc)) fun ν => ?_⟩
    rw [hK, ν.2.1.mul _ _ (inv_ne_zero hu) (inv_ne_zero hc), ← add_assoc]
    congr 1
    obtain ⟨P, rfl⟩ := toPoint_bijective.2 ν
    rw [toPlaces_apply hK₀, toPlaces_apply hD, ← hu', dcoeff_add', Plucker.dcoeff_pdiv,
      (toPoint P).2.1.inv hu]
    rfl

/-- **The divisor of a plane section.** A linear form with at least the zeros of an effective divisor of degree 6 has
exactly these zeros. -/
theorem section_divisor {z : Fin 5 → E} {K : curvePoints k E →₀ ℤ} (hK : (K.sum fun _ n => n) = 6)
    (hz : ∀ ν : curvePoints k E, ∀ i, Near ν.1 (-K ν) (z i))
    (hdiv : ∀ f : E, f ≠ 0 → ∃ D : curvePoints k E →₀ ℤ, (∀ ν, D ν = ν.1 f) ∧ (D.sum fun _ n => n) = 0)
    {a : Fin 5 → k} (ha : ∑ i, algebraMap k E (a i) * z i ≠ 0) {D : curvePoints k E →₀ ℤ}
    (hD6 : (D.sum fun _ n => n) = 6)
    (hD : ∀ ν : curvePoints k E, 0 < D ν → Near ν.1 (-K ν + D ν) (∑ i, algebraMap k E (a i) * z i)) (ν : curvePoints k E) :
    D ν = K ν + ν.1 (∑ i, algebraMap k E (a i) * z i) := by
  obtain ⟨L, hL, hL0⟩ := hdiv _ ha
  have h1 : 0 ≤ K + L - D := fun μ => by
    rw [Finsupp.coe_zero, Pi.zero_apply, Finsupp.sub_apply, Finsupp.add_apply, hL]
    by_cases h0 : 0 < D μ
    · have := (hD μ h0).resolve_left ha
      omega
    · have := (Near.sum μ.2.1 Finset.univ (fun i => algebraMap k E (a i) * z i) fun i _ =>
        Near.mul_left μ.2.1 (Near.const μ.2.1 μ.2.2.2 (a i)) (hz μ i)).resolve_left ha
      omega
  have h2 : ((K + L - D).sum fun _ n => n) = 0 := by
    rw [Finsupp.sum_sub_index (fun _ _ _ => rfl), Finsupp.sum_add_index' (fun _ => rfl) (fun _ _ _ => rfl), hK, hL0, hD6]
    norm_num
  have h3 : (K + L - D) ν = 0 := by
    by_contra h0
    exact h0 ((Finset.sum_eq_zero_iff_of_nonneg fun μ _ => h1 μ).1 h2 ν (Finsupp.mem_support_iff.2 h0))
  rw [Finsupp.sub_apply, Finsupp.add_apply, hL] at h3
  omega

end RiemannRoch
