import QOU.Transcendental.MassTheory.KZPullbackTrivialHolonomy.NotOfImageOne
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

This file is split into a chain under `KZPullbackTrivialHolonomy/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import the chain end for the whole file.
Names and namespaces are unchanged.

-/

namespace QOU.Mass.KZPullbackTrivial
open QOU.Mass.KZPullbackKZ QOU.Mass.KohnoAssembly QOU.MathlibExt.OcneanuTrace
variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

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
end QOU.Mass.KZPullbackTrivial
