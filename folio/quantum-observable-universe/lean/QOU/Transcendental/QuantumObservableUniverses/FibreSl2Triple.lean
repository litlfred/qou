import QOU.Core.InvariantFormUnique
import QOU.Transcendental.QuantumObservableUniverses.ProjectorOrbitFibre

/-!
# The `sl₂` triple and three `SU(2)` elements on the two-dimensional fibre

Archimedean step: T3 sl2Realisation

On a two-dimensional complex inner product space `V` with orthonormal basis `e₀, e₁`, the
operators `H = ρ₀ − ρ₁`, `E : x ↦ ⟪e₁, x⟫ e₀`, `F : x ↦ ⟪e₀, x⟫ e₁` span the traceless part,
and the three unitaries of determinant one

* `tor = z ρ₀ + z̄ ρ₁` with `z = (3 + 4i)/5`,
* `weyl = E − F`,
* `rot = (3/5) + (4/5)(F − E)`,

separate the weights, so `End V` is a `QOU.ProjectorOrbitAlgebra.Sl2Fibre`. All three
elements have rational entries: the realisation uses no limit, only the inner product and the
determinant of `V`. Every statement about invariant forms on the adjoint object is the
ring-first one in `QOU.Core.InvariantFormUnique`, applied to `sl2Realisation`.
-/

set_option autoImplicit false

namespace QOU.ProjectorOrbitFibre

open LinearMap

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [FiniteDimensional ℂ V]

set_option maxHeartbeats 4000000 in
/-- **The archimedean step.** The two-dimensional Hermitian fibre with its `sl₂` triple and
three rational elements of `SU(2)`. -/
noncomputable def sl2Realisation (hV : Module.finrank ℂ V = 2)
    (e : OrthonormalBasis (Fin 2) ℂ V) :
    QOU.ProjectorOrbitAlgebra.Sl2Fibre ℂ (V →ₗ[ℂ] V) := by
  -- matrix units `u i j : x ↦ ⟪e j, x⟫ e i`
  let u : Fin 2 → Fin 2 → (V →ₗ[ℂ] V) := fun i j => (innerₛₗ ℂ (e j)).smulRight (e i)
  have u_apply : ∀ i j x, u i j x = inner ℂ (e j) x • e i := fun _ _ _ => rfl
  have ein := orthonormal_iff_ite.1 e.orthonormal
  have e00 : inner ℂ (e 0) (e 0) = 1 := by simp [ein]
  have e11 : inner ℂ (e 1) (e 1) = 1 := by simp [ein]
  have e01 : inner ℂ (e 0) (e 1) = 0 := by simp [ein]
  have e10 : inner ℂ (e 1) (e 0) = 0 := by simp [ein]
  have hext : ∀ f g : V →ₗ[ℂ] V, f (e 0) = g (e 0) → f (e 1) = g (e 1) → f = g := by
    intro f g h0 h1
    apply e.toBasis.ext; intro i
    simp only [OrthonormalBasis.coe_toBasis]
    fin_cases i
    · exact h0
    · exact h1
  have star_u : ∀ i j, star (u i j) = u j i := by
    intro i j
    rw [LinearMap.star_eq_adjoint]; symm
    rw [LinearMap.eq_adjoint_iff]
    intro x y
    simp only [u_apply, inner_smul_left, inner_smul_right, inner_conj_symm]
    ring
  have tr_u : ∀ i j, trace ℂ V (u i j) = inner ℂ (e j) (e i) := fun i j =>
    LinearMap.trace_smulRight _ _
  have one_eq : (1 : V →ₗ[ℂ] V) = u 0 0 + u 1 1 := by
    apply hext <;> simp [u_apply, e00, e11, e01, e10]
  -- the determinant of a `2 × 2` operator in the basis `e`
  have det2 : ∀ (T : V →ₗ[ℂ] V) (a b c d : ℂ), T (e 0) = a • e 0 + c • e 1 →
      T (e 1) = b • e 0 + d • e 1 → LinearMap.det T = a * d - b * c := by
    intro T a b c d h0 h1
    set D := e.toBasis.det
    have hself : D e = 1 := by
      simpa [OrthonormalBasis.coe_toBasis] using e.toBasis.det_self
    have hc := Module.Basis.det_comp e.toBasis T e
    change D _ = _ * D _ at hc
    rw [hself, mul_one] at hc
    have hv : (⇑T ∘ ⇑e) = Function.update (Function.update (⇑e) 0 (a • e 0 + c • e 1)) 1
        (b • e 0 + d • e 1) := by
      funext i; fin_cases i
      · simp [h0]
      · simp [h1]
    have hsw : D (Function.update (Function.update (⇑e) 0 (e 1)) 1 (e 0)) = -1 := by
      have : Function.update (Function.update (⇑e) 0 (e 1)) 1 (e 0) =
          ⇑e ∘ ⇑(Equiv.swap (0 : Fin 2) 1) := by
        funext i; fin_cases i <;> simp
      rw [this, D.map_swap _ (by decide), hself]
    have z1 : D (Function.update (Function.update (⇑e) 0 (e 0)) 1 (e 0)) = 0 :=
      D.map_eq_zero_of_eq _ (i := 0) (j := 1) (by simp) (by decide)
    have z2 : D (Function.update (Function.update (⇑e) 0 (e 1)) 1 (e 1)) = 0 :=
      D.map_eq_zero_of_eq _ (i := 0) (j := 1) (by simp) (by decide)
    have i1 : D (Function.update (Function.update (⇑e) 0 (e 0)) 1 (e 1)) = 1 := by
      rw [show Function.update (Function.update (⇑e) 0 (e 0)) 1 (e 1) = ⇑e by
        funext i; fin_cases i <;> simp]
      exact hself
    have expand : ∀ x y : V, ∀ (p q r s : ℂ),
        D (Function.update (Function.update (⇑e) 0 (p • x + q • y)) 1 (r • e 0 + s • e 1)) =
          r * D (Function.update (Function.update (⇑e) 0 (p • x + q • y)) 1 (e 0)) +
          s * D (Function.update (Function.update (⇑e) 0 (p • x + q • y)) 1 (e 1)) := by
      intro x y p q r s
      rw [D.map_update_add, D.map_update_smul, D.map_update_smul, smul_eq_mul, smul_eq_mul]
    have expand0 : ∀ w : V, ∀ (p q : ℂ),
        D (Function.update (Function.update (⇑e) 0 (p • e 0 + q • e 1)) 1 w) =
          p * D (Function.update (Function.update (⇑e) 0 (e 0)) 1 w) +
          q * D (Function.update (Function.update (⇑e) 0 (e 1)) 1 w) := by
      intro w p q
      have h01 : (0 : Fin 2) ≠ 1 := by decide
      simp only [Function.update_comm (β := fun _ : Fin 2 => V) h01 _ w]
      rw [D.map_update_add, D.map_update_smul, D.map_update_smul, smul_eq_mul, smul_eq_mul]
    rw [← hc, hv, expand, expand0, expand0, z1, z2, hsw, i1]
    ring
  -- the complex number `z = (3 + 4i)/5` on the unit circle
  let z : ℂ := ⟨3 / 5, 4 / 5⟩
  have hz : (starRingEnd ℂ) z * z = 1 := by
    apply Complex.ext <;> simp [z, Complex.mul_re, Complex.mul_im] <;> norm_num
  have hz' : z * (starRingEnd ℂ) z = 1 := by rw [mul_comm, hz]
  have hzz : (starRingEnd ℂ) z * (starRingEnd ℂ) z * (z * z) = 1 := by
    linear_combination ((starRingEnd ℂ) z * z + 1) * hz
  have mul_u : ∀ i j k l, u i j * u k l = inner ℂ (e j) (e k) • u i l := by
    intro i j k l; ext x
    simp only [Module.End.mul_apply, u_apply, inner_smul_right, smul_apply, smul_smul]
    ring_nf
  have hsE : ((z * z) ^ 2 - 1) ≠ 0 := by
    intro h; have := congrArg Complex.im h
    simp [z, pow_two, Complex.mul_re, Complex.mul_im] at this; norm_num at this
  have hsF : (((starRingEnd ℂ) z * (starRingEnd ℂ) z) ^ 2 - 1) ≠ 0 := by
    intro h; have := congrArg Complex.im h
    simp [z, pow_two, Complex.mul_re, Complex.mul_im] at this; norm_num at this
  let F0 := fibreRealisation hV e
  have F0tr : F0.tr = trace ℂ V := rfl
  have F0det : ∀ T, F0.det T = LinearMap.det T := fun _ => rfl
  have F0rho : F0.rho0 = u 0 0 := rfl
  let tor : V →ₗ[ℂ] V := z • u 0 0 + (starRingEnd ℂ) z • u 1 1
  let weyl : V →ₗ[ℂ] V := u 0 1 - u 1 0
  let rot : V →ₗ[ℂ] V := (3 / 5 : ℂ) • 1 + (4 / 5 : ℂ) • (u 1 0 - u 0 1)
  have star_tor : star tor = (starRingEnd ℂ) z • u 0 0 + z • u 1 1 := by
    simp [tor, star_add, star_smul, star_u]
  have star_weyl : star weyl = u 1 0 - u 0 1 := by
    simp [weyl, star_sub, star_u]
  have star_rot : star rot = (3 / 5 : ℂ) • 1 + (4 / 5 : ℂ) • (u 0 1 - u 1 0) := by
    simp only [rot, star_add, star_smul, star_one, star_sub, star_u]
    congr 2 <;> simp [map_div₀, map_ofNat]
  exact
  { F0 with
    eH := u 0 0 - u 1 1
    eE := u 0 1
    eF := u 1 0
    tr_HH := by
      rw [F0tr]; simp [sub_mul, mul_sub, mul_u, tr_u, e00, e11, e01, e10]; norm_num
    tr_EF := by rw [F0tr]; simp [mul_u, tr_u, e00, e11, e01, e10]
    tr_FE := by rw [F0tr]; simp [mul_u, tr_u, e00, e11, e01, e10]
    tr_HE := by rw [F0tr]; simp [sub_mul, mul_u, tr_u, e00, e11, e01, e10]
    tr_EH := by rw [F0tr]; simp [mul_sub, mul_u, tr_u, e00, e11, e01, e10]
    tr_HF := by rw [F0tr]; simp [sub_mul, mul_u, tr_u, e00, e11, e01, e10]
    tr_FH := by rw [F0tr]; simp [mul_sub, mul_u, tr_u, e00, e11, e01, e10]
    tr_EE := by rw [F0tr]; simp [mul_u, tr_u, e00, e11, e01, e10]
    tr_FF := by rw [F0tr]; simp [mul_u, tr_u, e00, e11, e01, e10]
    traceless_span := fun X hX => by
      rw [F0tr] at hX
      have x0 : X (e 0) = inner ℂ (e 0) (X (e 0)) • e 0 + inner ℂ (e 1) (X (e 0)) • e 1 := by
        rw [← Fin.sum_univ_two (fun i => inner ℂ (e i) (X (e 0)) • e i), e.sum_repr']
      have x1 : X (e 1) = inner ℂ (e 0) (X (e 1)) • e 0 + inner ℂ (e 1) (X (e 1)) • e 1 := by
        rw [← Fin.sum_univ_two (fun i => inner ℂ (e i) (X (e 1)) • e i), e.sum_repr']
      have hXu : X = inner ℂ (e 0) (X (e 0)) • u 0 0 + inner ℂ (e 0) (X (e 1)) • u 0 1 +
          inner ℂ (e 1) (X (e 0)) • u 1 0 + inner ℂ (e 1) (X (e 1)) • u 1 1 := by
        apply hext
        · conv_lhs => rw [x0]
          simp [u_apply, e00, e11, e01, e10]
        · conv_lhs => rw [x1]
          simp [u_apply, e00, e11, e01, e10]
      have htr : inner ℂ (e 0) (X (e 0)) + inner ℂ (e 1) (X (e 1)) = 0 := by
        rw [hXu] at hX
        simpa [tr_u, e00, e11, e01, e10] using hX
      refine ⟨inner ℂ (e 0) (X (e 0)), inner ℂ (e 0) (X (e 1)), inner ℂ (e 1) (X (e 0)), ?_⟩
      have h11 : inner ℂ (e 1) (X (e 1)) = -inner ℂ (e 0) (X (e 0)) := by
        linear_combination htr
      conv_lhs => rw [hXu]
      rw [h11]; module
    tor := tor
    tor_mem := by
      rw [unitary.mem_iff, star_tor]
      constructor <;> apply hext <;>
        simp [tor, u_apply, e00, e11, e01, e10, smul_smul, hz, hz']
    tor_det := by
      rw [F0det, det2 tor z 0 0 ((starRingEnd ℂ) z) (by simp [tor, u_apply, e00, e11, e01, e10])
        (by simp [tor, u_apply, e00, e11, e01, e10])]
      rw [hz']; ring
    sE := z * z
    sF := (starRingEnd ℂ) z * (starRingEnd ℂ) z
    tor_H := by
      rw [star_tor]; apply hext <;>
        simp [tor, u_apply, e00, e11, e01, e10, smul_smul, hz, hz']
    tor_E := by
      rw [star_tor]; apply hext <;>
        simp [tor, u_apply, e00, e11, e01, e10, smul_smul, hz, hz']
    tor_F := by
      rw [star_tor]; apply hext <;>
        simp [tor, u_apply, e00, e11, e01, e10, smul_smul, hz, hz']
    sE_cancel := fun k hk => (mul_eq_zero.1 hk).resolve_left hsE
    sF_cancel := fun k hk => (mul_eq_zero.1 hk).resolve_left hsF
    weyl := weyl
    weyl_mem := by
      rw [unitary.mem_iff, star_weyl]
      constructor <;> apply hext <;> simp [weyl, u_apply, e00, e11, e01, e10]
    weyl_det := by
      rw [F0det, det2 weyl 0 1 (-1) 0 (by simp [weyl, u_apply, e00, e11, e01, e10])
        (by simp [weyl, u_apply, e00, e11, e01, e10])]
      ring
    weyl_E := by
      rw [star_weyl]; apply hext <;> simp [weyl, u_apply, e00, e11, e01, e10]
    weyl_F := by
      rw [star_weyl]; apply hext <;> simp [weyl, u_apply, e00, e11, e01, e10]
    rot := rot
    rot_mem := by
      rw [unitary.mem_iff, star_rot]
      constructor <;> apply hext <;> simp [rot, u_apply, e00, e11, e01, e10, smul_smul, inner_add_right, inner_smul_right,
        inner_neg_right, inner_sub_right] <;>
        module
    rot_det := by
      rw [F0det, det2 rot (3 / 5) (-(4 / 5)) (4 / 5) (3 / 5)
        (by simp [rot, u_apply, e00, e11, e01, e10] <;> module)
        (by simp [rot, u_apply, e00, e11, e01, e10] <;> module)]
      norm_num
    ra := 3 / 5
    rb := 4 / 5
    rot_H := by
      rw [star_rot]; apply hext <;> simp [rot, u_apply, e00, e11, e01, e10, smul_smul, inner_add_right, inner_smul_right,
        inner_neg_right, inner_sub_right] <;>
        module
    rot_norm := by norm_num
    rot_cancel := fun k hk => (mul_eq_zero.1 hk).resolve_left (by norm_num)
    J_rho0 := by rw [F0rho, one_eq]; module }

end QOU.ProjectorOrbitFibre
