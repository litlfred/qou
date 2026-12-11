import QOU.Transcendental.MassTheory.KZPullbackGeneratorsKZ

/-!
# A connection with trivial holonomy cannot realise `KZPullbackGeneratorsKZ` away from `q = 1`

Bean `qou-z5xp` / `qou-d0qq`, task (b) of the 2026-12-04 red-team item 3. The only framework
connection tried on the colour-cubic family, `A⁰ = X dz`, has trivial holonomy
(`conj:hecke-monodromy-step-two`, measured). This file records the sharp consequence for the
`n = 3` hypothesis `KZPullbackKZ.KZPullbackGeneratorsKZ`:

* `coupling_eq_zero_of_image_one` — if `φ` sends **any one** of the two tower generators to the
  identity (trivial holonomy around that branch point), the class forces `t = 0`, i.e. `q = e^t = 1`.
* `not_of_image_one` — at every `t ≠ 0` (in particular `t = ln q₀` for any `q₀ ≠ 1`) no `φ` with a
  trivial-holonomy generator satisfies the class.

So the trivial-holonomy connection is excluded as the aether connection at the physical pin; this
is a structural (scope-(b)) exclusion of **that connection**, by the invariant "the KZ generator
satisfies `K² = (q − q⁻¹)K + 1`, and `1` satisfies it only if `q = q⁻¹`". It says nothing about any
other connection: an instance of the class for the substrate tower remains open.

Nothing archimedean beyond `q = e^t` with `t : ℝ`; no measured value enters.

-- Ref: [kohno1987] Kohno, Ann. Inst. Fourier 37 (1987); held copy `library/kohno1987-aif`.
-/

namespace QOU.Mass.KZPullbackTrivial

open QOU.Mass.KZPullbackKZ QOU.Mass.KohnoAssembly QOU.MathlibExt.OcneanuTrace

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- `q = e^t` with `t` real equals its own inverse only at `t = 0`. -/
theorem t_eq_zero_of_qOf_sub_inv {t : ℝ} (h : qOf t - (qOf t)⁻¹ = 0) : t = 0 := by
  rw [qOf_eq] at h
  have h' : ((Real.exp t - (Real.exp t)⁻¹ : ℝ) : ℂ) = 0 := by
    rw [Complex.ofReal_sub, Complex.ofReal_inv]; exact h
  have hr : Real.exp t - (Real.exp t)⁻¹ = 0 := by exact_mod_cast h'
  have hpos := Real.exp_pos t
  have hsq : Real.exp t * Real.exp t = 1 := by
    field_simp at hr; nlinarith [hr]
  have h2 : Real.exp (t + t) = Real.exp 0 := by rw [Real.exp_add, hsq, Real.exp_zero]
  have := Real.exp_injective h2
  linarith

/-- **Trivial holonomy forces `q = 1`.** If one tower generator maps to the identity, the
strengthened `n = 3` KZ pull-back hypothesis forces the coupling `t = 0`. -/
theorem coupling_eq_zero_of_image_one (T : MarkovTrace R A) (φ : A →+* KZMat3) (ι : Fin 2 → ℕ)
    (c : ℂ) (t : ℝ) [KZPullbackGeneratorsKZ T φ ι c t] (j : Fin 2)
    (h1 : φ (T.g (ι j)) = 1) : t = 0 := by
  have hq := image_quad T φ ι c t j
  rw [h1, mul_one] at hq
  have hz : (qOf t - (qOf t)⁻¹) • (1 : KZMat3) = 0 := by
    have : (1 : KZMat3) = (qOf t - (qOf t)⁻¹) • (1 : KZMat3) + 1 := hq
    have h0 := congrArg (fun x => x - (1 : KZMat3)) this
    simpa using h0.symm
  rcases smul_eq_zero.mp hz with h | h
  · exact t_eq_zero_of_qOf_sub_inv h
  · exact absurd h one_ne_zero

/-- **No trivial-holonomy realisation at `q ≠ 1`.** -/
theorem not_of_image_one (T : MarkovTrace R A) (φ : A →+* KZMat3) (ι : Fin 2 → ℕ) (c : ℂ)
    {t : ℝ} (ht : t ≠ 0) (j : Fin 2) (h1 : φ (T.g (ι j)) = 1) :
    ¬ KZPullbackGeneratorsKZ T φ ι c t := fun h =>
  ht (by haveI := h; exact coupling_eq_zero_of_image_one T φ ι c t j h1)


/-! ### Scalar holonomy: excluded at every coupling

An abelian connection (a connection form valued in scalars, e.g. `A⁰ = X dz` acting by a
multiple of the identity on the fibre) has holonomy a scalar multiple of the identity. The KZ
generator is never scalar: it is conjugate to Jimbo's `Ř_{j,j+1}` (`kz_conj_jimbo_real`), which has
an off-diagonal entry equal to `1`. So no scalar-holonomy connection realises the class, at any
real coupling `t`, including `t = 0`. -/

open QOU.IwahoriHecke.TensorEmbed QOU.IwahoriHecke.RMatrix QOU.SchurWeyl QOU.MathlibExt.Braid

/-- Jimbo's `Ř_{0,1}` on `V^{⊗3}` has the off-diagonal entry `1` (`e₁⊗e₀⊗e₀ ← e₀⊗e₁⊗e₀`). -/
theorem strandBraid_offdiag_zero (q qi : ℂ) :
    strandBraid (m := 2) q qi 0 ![1, 0, 0] ![0, 1, 0] = 1 := by
  simp [strandBraid, braidAt, embedPair_apply, rCheck_apply, Fin.forall_fin_succ]

/-- Jimbo's `Ř_{1,2}` on `V^{⊗3}` has the off-diagonal entry `1`. -/
theorem strandBraid_offdiag_one (q qi : ℂ) :
    strandBraid (m := 2) q qi 1 ![0, 1, 0] ![0, 0, 1] = 1 := by
  simp [strandBraid, braidAt, embedPair_apply, rCheck_apply, Fin.forall_fin_succ]

theorem strandBraid_not_scalar (q qi : ℂ) (j : Fin 2) (lam : ℂ) :
    strandBraid (m := 2) q qi j ≠ lam • (1 : KZMat3) := by
  intro h
  rcases j with ⟨_ | _ | k, hj⟩
  · have h1 := congrFun (congrFun h ![1, 0, 0]) ![0, 1, 0]
    have h2 := strandBraid_offdiag_zero q qi
    simp only [Fin.zero_eta] at h1 h2
    rw [h2] at h1
    simp at h1
  · have h1 := congrFun (congrFun h ![0, 1, 0]) ![0, 0, 1]
    have h2 := strandBraid_offdiag_one q qi
    have e : (⟨0 + 1, hj⟩ : Fin 2) = 1 := rfl
    rw [e, h2] at h1
    simp at h1
  · omega

/-- **The KZ monodromy generator is never scalar**, at any real coupling. -/
theorem kzGen3_not_scalar (c : ℂ) (t : ℝ) (j : Fin 2) (lam : ℂ) :
    kzGen3 c t j ≠ lam • (1 : KZMat3) := by
  intro h
  obtain ⟨U, hU⟩ := kz_conj_jimbo_real (m := 2) c t
  have h1 := hU (Hecke.σ ℂ (qOf t) (qOf t)⁻¹ 2 j)
  rw [jimboRep_σ] at h1
  have h2 : kzHeckeRep 2 c t (Hecke.σ ℂ (qOf t) (qOf t)⁻¹ 2 j) = lam • (1 : KZMat3) := h
  rw [h2, mul_smul_comm, mul_one] at h1
  have h3 : strandBraid (qOf t) (qOf t)⁻¹ j = lam • (1 : KZMat3) := by
    have := congrArg (· * ((U⁻¹ : KZMat3ˣ) : KZMat3)) h1
    simp only [smul_mul_assoc, Units.mul_inv, mul_assoc] at this
    simpa using this.symm
  exact strandBraid_not_scalar _ _ j lam h3

/-- **No scalar-holonomy realisation, at any coupling.** If `φ` sends one tower generator to a
scalar multiple of the identity, the strengthened `n = 3` hypothesis fails. -/
theorem not_of_image_scalar (T : MarkovTrace R A) (φ : A →+* KZMat3) (ι : Fin 2 → ℕ) (c : ℂ)
    (t : ℝ) (j : Fin 2) (lam : ℂ) (h1 : φ (T.g (ι j)) = lam • (1 : KZMat3)) :
    ¬ KZPullbackGeneratorsKZ T φ ι c t := by
  intro h
  obtain ⟨u, hu⟩ := h.conj_kz j
  rw [h1] at hu
  apply kzGen3_not_scalar c t j lam
  have : (↑u⁻¹ : KZMat3) * (lam • (1 : KZMat3)) * ↑u =
      (↑u⁻¹ : KZMat3) * (↑u * kzGen3 c t j * ↑u⁻¹) * ↑u := by rw [hu]
  simp only [mul_smul_comm, smul_mul_assoc, mul_one, Units.inv_mul, mul_assoc,
    Units.inv_mul_cancel_left, Units.inv_mul] at this
  rw [this]

end QOU.Mass.KZPullbackTrivial
