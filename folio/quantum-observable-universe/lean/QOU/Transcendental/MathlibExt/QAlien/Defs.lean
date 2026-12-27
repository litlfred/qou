import QOU.Transcendental.MathlibExt.QAlien.Twist
import QOU.Transcendental.MathlibExt.QAlien.Intertwiner
import QOU.Transcendental.MathlibExt.QDiffSummation.PoleBound


/-!
# `q`-difference modules with integral slopes and their summations

An object is a finite-dimensional space `E` with a decomposition by integral slopes, an invertible
operator `G` which preserves the slopes, and a strictly block triangular `U(z)`. Its graded part is
`A₀(z) = z^μ G`, where `z^μ` acts by the slope, and its matrix is `A(z) = A₀(z) + U(z)`. This is the
normal form `A_U` of Ramis and Sauloy, with the blocks written without coordinates.

Archimedean step: T1 W_joint
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open MathlibExt.QDiffSummation

/-- A `q`-difference module with integral slopes, in block triangular form. -/
structure QModule where
  /-- the underlying space -/
  E : Type
  [normed : NormedAddCommGroup E]
  [space : NormedSpace ℂ E]
  [finite : FiniteDimensional ℂ E]
  /-- the decomposition by slopes -/
  σ : Slopes ℂ E
  /-- the constant part of the graded module -/
  G : (E →L[ℂ] E)ˣ
  G_comm : ∀ μ x, σ.P μ (G.1 x) = G.1 (σ.P μ x)
  /-- the part above the diagonal -/
  U : ℂ → E →L[ℂ] E
  U_holo : DifferentiableOn ℂ U {0}ᶜ
  U_mero : MeromorphicAt U 0
  U_up : ∀ z, Slopes.Up σ σ 1 (U z)

end MathlibExt.QAlien

namespace MathlibExt.QAlien

open MathlibExt.QDiffSummation

namespace QModule

attribute [instance] normed space finite

end QModule

end MathlibExt.QAlien

namespace MathlibExt.QAlien

open MathlibExt.QDiffSummation

namespace QModule

variable (A : QModule)

/-- The matrix `A₀(z)` of the graded module. -/
noncomputable def gr (z : ℂ) : A.E →L[ℂ] A.E := A.σ.w z * A.G

/-- The matrix `A(z)` of the module. -/
noncomputable def mat (z : ℂ) : A.E →L[ℂ] A.E := A.gr z + A.U z

/-- `F` is a summation in the direction `c` of the formal isomorphism from the graded module to the
module: it is unipotent and block triangular, the block from slope `ν` to slope `μ < ν` has poles
only on `[-c; q]`, of order at most `ν - μ`, and `F(q z) A₀(z) = A(z) F(z)`. -/
structure IsSummation (q c : ℂ) (F : ℂ → A.E →L[ℂ] A.E) : Prop where
  unipotent : ∀ z, Slopes.Up A.σ A.σ 1 (F z - 1)
  pole : ∀ μ ν, μ < ν → PoleBound q c (ν - μ) fun z => (A.σ.P μ).comp ((F z).comp (A.σ.P ν))
  gauge : ∀ z : ℂ, z ≠ 0 → OffSpiral q c z → F (q * z) * A.gr z = A.mat z * F z

/-- The direction `c` is not resonant for `(A, B)`: for weights `(l, ν)` of `A` and `(l', μ)` of `B`
with `μ < ν` the sets `q^ℤ c^ν l` and `q^ℤ c^μ l'` are disjoint. For `A = B` this is the condition
(3) of Ramis and Sauloy, and `c` is outside the finite set `Σ_{A₀}` of the elliptic curve. -/
def NonResonant (q c : ℂ) (A B : QModule) : Prop := ∀ μ ν l l', μ < ν → IsWeight A.σ A.G l ν →
  IsWeight B.σ B.G l' μ → ∀ n : ℤ, q ^ n * (c ^ ν * l) ≠ c ^ μ * l'

/-- The part above the diagonal after the gauge transformation by `θ_c^μ`. -/
noncomputable def W (Θ : ℂ → ℂ) (c z : ℂ) : A.E →L[ℂ] A.E :=
  A.σ.w (z / c)⁻¹ * A.σ.low A.σ (Θ (z / c)) (A.U z)

/-- `W` is holomorphic in the direction and in the variable. -/
theorem W_joint {Θ : ℂ → ℂ} (hΘ : DifferentiableOn ℂ Θ {0}ᶜ) {D : Set ℂ} (h0 : (0 : ℂ) ∉ D) :
    Joint D (A.W Θ) := by
  have hz : Joint D fun _ z => z := Joint.ofRight differentiableOn_id
  have hc : Joint D fun c _ => c⁻¹ := Joint.ofLeft
    (differentiableOn_id.inv fun c hc h => h0 (h ▸ hc))
  have h1 : Joint D fun c z => z / c := (hz.smul hc).congr fun c _ z _ => div_eq_mul_inv z c
  have hne : ∀ c ∈ D, ∀ z : ℂ, z ≠ 0 → z / c ≠ 0 := fun c hc z hz =>
    div_ne_zero hz fun h => h0 (h ▸ hc)
  have h2 : Joint D fun c z => Θ (z / c) :=
    ⟨hΘ.continuousOn.comp h1.cont fun p hp => hne p.1 hp.1 p.2 hp.2,
      fun z hz => hΘ.comp (h1.left z hz) fun c hc => hne c hc z hz,
      fun c hc => hΘ.comp (h1.right c hc) fun z hz => hne c hc z hz⟩
  have h3 : Joint D fun c z => (z / c)⁻¹ :=
    ⟨h1.cont.inv₀ fun p hp => hne p.1 hp.1 p.2 hp.2,
      fun z hz => (h1.left z hz).inv fun c hc => hne c hc z hz,
      fun c hc => (h1.right c hc).inv fun z hz => hne c hc z hz⟩
  exact (Joint.w A.σ h3 fun c hc z hz => inv_ne_zero (hne c hc z hz)).comp
    (Joint.low A.σ A.σ h2 (Joint.ofRight A.U_holo))

end QModule

end MathlibExt.QAlien
