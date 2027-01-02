import CompactQuantumMetrics.OqSU2Characters
import CompactQuantumMetrics.OqSU2PBW
import CompactQuantumMetrics.OqSU2Coproduct

/-!
# Hopf algebra maps of `O_q(SU(2))` that preserve the fundamental object and its volume form

`R` is a commutative ring, `q` a unit of `R` with `q² − 1` a unit. Write `u = (α β; γ δ)` for the matrix
of the fundamental comodule `V`. An algebra map `φ` of `O_q(SU(2))` to itself carries `V` to the comodule
with matrix `φ(u)`. It *preserves the fundamental object and its volume form* when `φ(u) = g u g⁻¹` for a
matrix `g` over `R` of determinant one (`PreservesFundamental`): `g` is the isomorphism `V ≅ φ(V)`, and the
determinant is its effect on `Λ²V ≅ 𝟙`.

* `preservesFundamental_iff`: these maps are exactly the maps
  `(α, β, γ, δ) ↦ (α, u²β, u⁻²γ, δ)`, `u` a unit of `R`. Each is conjugation by the point `χ_u` of the
  automorphism group of the fibre functor (`gaugeConj`).
* `gaugeConj_coprod`, `gaugeConj_counit`, `gaugeConj_zeroWeight`: they are maps of bialgebras and preserve
  every functional of weight zero, in particular the Haar functional.
* `gaugeConj_ne_id`: for `u = q` the map is not the identity. So the coalgebra structure, the Haar
  functional, the fundamental object and its volume form do not determine the map: only its class up to
  conjugation is determined.

Neshveyev and Tuset (arXiv 1012.4700, Theorem 5) determine the monoidal autoequivalences of the category of
`U_q(𝔤)`-modules over `ℂ`; for `𝔤 = 𝔰𝔩₂` every one is isomorphic to the identity. The classification here is
the part of that statement for functors that commute with the fibre functor, over a commutative ring.
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqSU2.FundamentalMaps

open TensorProduct QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2

variable {R : Type*} [CommRing R] (q : Rˣ)

/-- `φ(u) = g u g⁻¹` for a matrix `g = (a b; c d)` of determinant one. -/
def PreservesFundamental (φ : OqSU2 R q →ₐ[R] OqSU2 R q) : Prop :=
  ∃ a b c d : R, a * d - b * c = 1 ∧
    φ (α q) = (a * d) • α q + (b * d) • γ q - (a * c) • β q - (b * c) • δ q ∧
    φ (β q) = (a * a) • β q + (a * b) • δ q - (a * b) • α q - (b * b) • γ q ∧
    φ (γ q) = (c * d) • α q + (d * d) • γ q - (c * c) • β q - (c * d) • δ q ∧
    φ (δ q) = (a * c) • β q + (a * d) • δ q - (b * c) • α q - (b * d) • γ q

/-- Conjugation by the point `χ_u` of the automorphism group of the fibre functor:
`x ↦ χ_u(x₁) x₂ χ_u⁻¹(x₃)`. -/
noncomputable def gaugeConj (u : Rˣ) : OqSU2 R q →ₐ[R] OqSU2 R q :=
  (rightTrans q (diagCharAlgHom q u⁻¹)).comp (leftTrans q (diagCharAlgHom q u))

theorem gaugeConj_eq (u : Rˣ) : gaugeConj q u = torusScaleAlgHom q 1 (u * u) := by
  rw [gaugeConj, rightTrans_diagChar, leftTrans_diagChar, torusScaleAlgHom_comp, inv_inv,
    mul_inv_cancel]

theorem gaugeConj_gens (u : Rˣ) :
    gaugeConj q u (α q) = α q ∧ gaugeConj q u (β q) = ((u : R) * u) • β q ∧
      gaugeConj q u (γ q) = (((u⁻¹ : Rˣ) : R) * ((u⁻¹ : Rˣ) : R)) • γ q ∧
      gaugeConj q u (δ q) = δ q := by
  rw [gaugeConj_eq]
  simp [torusScaleAlgHom]

theorem gaugeConj_mul (u v : Rˣ) : (gaugeConj q u).comp (gaugeConj q v) = gaugeConj q (u * v) := by
  rw [gaugeConj_eq, gaugeConj_eq, gaugeConj_eq, torusScaleAlgHom_comp, one_mul]
  congr 1
  exact Units.ext (by push_cast; ring)

theorem gaugeConj_one : gaugeConj q 1 = AlgHom.id R (OqSU2 R q) := by
  obtain ⟨h1, h2, h3, h4⟩ := gaugeConj_gens q (1 : Rˣ)
  apply algHom_ext <;> simp [h1, h2, h3, h4]

/-- Conjugation is a map of coalgebras. -/
theorem gaugeConj_coprod (u : Rˣ) :
    (Algebra.TensorProduct.map (gaugeConj q u) (gaugeConj q u)).comp (coprod q)
      = (coprod q).comp (gaugeConj q u) := by
  obtain ⟨h1, h2, h3, h4⟩ := gaugeConj_gens q u
  have hu : (u : R) * u * (((u⁻¹ : Rˣ) : R) * ((u⁻¹ : Rˣ) : R)) = 1 := by
    have := u.mul_inv
    linear_combination ((u : R) * ((u⁻¹ : Rˣ) : R) + 1) * this
  refine algHom_ext (B := OqSU2 R q ⊗[R] OqSU2 R q) (q := q) ?_ ?_ ?_ ?_ <;>
    simp [h1, h2, h3, h4, smul_tmul', tmul_smul, smul_smul, hu,
      mul_comm ((((u⁻¹ : Rˣ) : R)) * ((u⁻¹ : Rˣ) : R)), smul_add]

/-- Conjugation preserves the counit. -/
theorem gaugeConj_counit (u : Rˣ) : (counit q).comp (gaugeConj q u) = counit (R := R) q := by
  obtain ⟨h1, h2, h3, h4⟩ := gaugeConj_gens q u
  apply algHom_ext <;> simp [h1, h2, h3, h4, diagCharAlgHom]

/-- Conjugation preserves every functional of weight zero, in particular the Haar functional. -/
theorem gaugeConj_zeroWeight (lam : ℕ → R) (u : Rˣ) (x : OqSU2 R q) :
    zeroWeightFunctional q lam (gaugeConj q u x) = zeroWeightFunctional q lam x := by
  rw [gaugeConj, AlgHom.comp_apply, zeroWeightFunctional_rightTrans_diagChar,
    zeroWeightFunctional_leftTrans_diagChar]

theorem smul_pbw_eq_zero (i : MonoIdx) {r : R} (h : r • pbwMono (R := R) q i = 0) : r = 0 := by
  have h1 := congrArg (fun x => (pbwBasis (R := R) q).repr x i) h
  simpa [← pbwBasis_apply] using h1

/-- **Classification.** If `q² − 1` is a unit, the algebra maps that preserve the fundamental object and
its volume form are exactly the conjugations by points of the automorphism group of the fibre functor. -/
theorem preservesFundamental_iff (hq : IsUnit ((q : R) ^ 2 - 1)) (φ : OqSU2 R q →ₐ[R] OqSU2 R q) :
    PreservesFundamental q φ ↔ ∃ u : Rˣ, φ = gaugeConj q u := by
  constructor
  · rintro ⟨a, b, c, d, hdet, hα, hβ, hγ, hδ⟩
    have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
    obtain ⟨hb, hc, -⟩ := char_offdiag_zero hq ((diagCharAlgHom q q).comp φ)
    have hab : a * b = 0 := by
      refine (hq.mul_right_eq_zero).mp ?_
      rw [AlgHom.comp_apply, hβ] at hb
      simp [diagCharAlgHom] at hb
      linear_combination (-(q : R)) * hb + a * b * hqi
    have hcd : c * d = 0 := by
      refine (hq.mul_right_eq_zero).mp ?_
      rw [AlgHom.comp_apply, hγ] at hc
      simp [diagCharAlgHom] at hc
      linear_combination (q : R) * hc + c * d * hqi
    have hac : a * c = 0 := by
      linear_combination (-(a * c)) * hdet + a * a * hcd - c * c * hab
    have hbd : b * d = 0 := by
      linear_combination (-(b * d)) * hdet + d * d * hab - b * b * hcd
    have hα' : φ (α q) = (a * d) • α q - (b * c) • δ q := by rw [hα, hbd, hac]; simp
    have hβ' : φ (β q) = (a * a) • β q - (b * b) • γ q := by rw [hβ, hab]; simp
    have hrel := congrArg φ (rel_ab (R := R) q)
    rw [map_mul, map_smul, map_mul, hα', hβ'] at hrel
    have hdg : pbwMono (R := R) q (-(1 : ℕ), 0, 1) = δ q * γ q := by
      rw [pbwMono_neg_nat]; simp [monoD, monoY]
    have hkey : (((q : R) ^ 2 - 1) * (b ^ 3 * c)) • pbwMono (R := R) q (-(1 : ℕ), 0, 1) = 0 := by
      rw [hdg]
      simp only [sub_mul, mul_sub, smul_mul_smul_comm, smul_sub, rel_ab, rel_gd, smul_smul] at hrel
      have e1 : a * d * (b * b) = 0 := by linear_combination b * d * hab
      have e2 : b * c * (a * a) = 0 := by linear_combination a * c * hab
      have e3 : a * a * (b * c) = 0 := by linear_combination a * c * hab
      have e4 : b * b * (a * d) = 0 := by linear_combination b * d * hab
      simp only [e1, e2, e3, e4, zero_smul, mul_zero, sub_zero, zero_sub] at hrel
      have h0 := sub_eq_zero.mpr hrel
      generalize β q * α q = X at h0
      generalize δ q * γ q = Y at h0 ⊢
      rw [← neg_eq_zero, ← h0]
      module
    have hb3 : b ^ 3 * c = 0 := (hq.mul_right_eq_zero).mp (smul_pbw_eq_zero q _ hkey)
    have hbc : b * c = 0 := by
      -- `x = b c` satisfies `x = -x²`, because `a d x = 0`; so `x = x³ = c² (b³ c)`.
      have h1 : b * c = -(b * c) ^ 2 := by
        linear_combination (-(b * c)) * hdet + c * d * hab
      have h2 : b * c = (b * c) ^ 3 := by
        linear_combination (1 - b * c) * h1
      rw [h2]
      linear_combination c ^ 2 * hb3
    have had : a * d = 1 := by linear_combination hdet + hbc
    have hb0 : b = 0 := by linear_combination (-b) * had + d * hab
    have hc0 : c = 0 := by linear_combination (-c) * had + a * hcd
    refine ⟨Units.mkOfMulEqOne a d had, ?_⟩
    obtain ⟨h1, h2, h3, h4⟩ := gaugeConj_gens q (Units.mkOfMulEqOne a d had)
    have hd : (((Units.mkOfMulEqOne a d had)⁻¹ : Rˣ) : R) = d := rfl
    rw [hd] at h3
    apply algHom_ext
    · rw [h1, hα', had, hbc, one_smul, zero_smul, sub_zero]
    · rw [h2, hβ', hb0, mul_zero, zero_smul, sub_zero]; rfl
    · rw [h3, hγ, hc0]; simp
    · rw [h4, hδ, hc0, hb0, had]; simp
  · rintro ⟨u, rfl⟩
    obtain ⟨h1, h2, h3, h4⟩ := gaugeConj_gens q u
    refine ⟨u, 0, 0, ((u⁻¹ : Rˣ) : R), by simp, ?_, ?_, ?_, ?_⟩ <;> simp [h1, h2, h3, h4]

/-- For `u = q` the conjugation is not the identity. -/
theorem gaugeConj_ne_id [Nontrivial R] (hq : IsUnit ((q : R) ^ 2 - 1)) :
    gaugeConj q q ≠ AlgHom.id R (OqSU2 R q) := by
  intro h
  have h1 := congrArg (fun f : OqSU2 R q →ₐ[R] OqSU2 R q => f (β q)) h
  simp only [(gaugeConj_gens q q).2.1, AlgHom.id_apply] at h1
  have h2 : ((q : R) ^ 2 - 1) • β (R := R) q = 0 := by
    have h2 : ((q : R) ^ 2 - 1) • β (R := R) q = ((q : R) * q) • β q - β q := by module
    rw [h2, h1, sub_self]
  have h3 := congrArg (fun x => ((hq.unit⁻¹ : Rˣ) : R) • x) h2
  simp only [smul_smul, smul_zero] at h3
  rw [hq.val_inv_mul, one_smul] at h3
  exact beta_ne_zero q h3

end QOU.AlgebraicSubstrate.OqSU2.FundamentalMaps
