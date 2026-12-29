import BraidKnotOctonion.BMWVectorSpectral
import BraidKnotOctonion.BMWMultiCoproduct
import QOU.Transcendental.BraidKnotOctonion.KohnoBCDVectorParameterZero
import QOU.Transcendental.MassTheory.KohnoThm128.KZTransportFlipBCD

/-!
# Kohno, Theorem 1.2.8 in types B, C, D: the statement

`KohnoBCD ε d simple n` is Kohno's theorem for the vector representation `V = ℂ^N` of the Lie
algebra `𝔤 = formLie (d 1)` of the form with weights `d 1`, on `V^{⊗(n+2)}`. It is stated for
`𝔤 = so(N)` (`ε = 1`, `d = soWeight`, `KohnoSo`), every `N`, and for `𝔤 = sp(N)` (`ε = -1`,
`d = spWeight`, `KohnoSp`), `N` even. The statement contains no assumed data:

* the Casimir is `Σ_c X_c ⊗ Y_c` for an arbitrary basis `X` of `𝔤` and its dual `Y` for the trace
  form of `V`;
* the monodromy is `P_{j,j+1} U(1)` for an arbitrary solution `U` of the KZ transport equation along
  the half-turn `γ_j` (`IsKZTransport`; solutions exist by `exists_isKZTransport`);
* Jimbo's matrix `Ř(x, q)` is the explicit quadratic polynomial `rSpectral` in `x`, and
  `T(q)` is its coefficient of `x²`, the explicit operator `rMat`;
* the generators of `U_q(𝔤)` are the explicit operators `genE`, `genF`, `genK` for the simple pairs
  `(a, b)` of basis vectors, with `q = s²`.

## Differences from the text of the theorem

* The connection is `κ Σ_{a ≠ b} Ω_ab d log(z_a - z_b)`, so Kohno's `λ` is `2κ`. The value of `q` in
  terms of `λ` is illegible in the source held in the library; here it is
  computed, `q = e^{πiκ}`, for the trace form of `V`. No scalar factor is needed.
* The conjugating operator `U` is analytic at `κ = 0`, and the conjugacy holds for `κ` near `0`. `U`
  does not depend on the basis or on the choice of the transports.
* The commutation is stated for the generators. That they satisfy the defining relations of
  `U_q(𝔤)`, with `genE` multiplied by `s + s⁻¹` for the short root of `so(N)`, `N` odd, and that
  `T(q)` commutes with the action of the whole algebra, is proved in
  `BraidKnotOctonion/BMWVectorUqAction` (`so_commute_act`, `sp_commute_act`).
  On one factor `V`, `genF` and `genE` act by the operators `root a b` and `root b a`, which lie in
  `𝔤` (`so_root_mem`, `sp_root_mem`).

-- Ref: [kohno1987] T. Kohno, *Monodromy representations of braid groups and Yang–Baxter
--   equations*, Ann. Inst. Fourier 37 (1987) 139–160, Thm 1.2.8 and (1.2.7), p. 145–146.

Archimedean step: T1 `KohnoBCD`
-/

set_option autoImplicit false

namespace QOU.Mass.KohnoThm128

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

open QOU.KohnoBCD QOU.KohnoBCD.BMWTensor QOU.KohnoBCD.RMatrixBraid
open HeckeTemperleyLieb.YangBaxterBraidAction

/-- `T(q)` on the factors `j`, `j + 1` of `(ℂ^N)^{⊗(n+2)}`, `q = s²`. -/
noncomputable def tAt {N : ℕ} (d : ℂˣ → Fin N → ℂˣ) (n : ℕ) (s : ℂˣ) (j : Fin (n + 1)) :
    Module.End ℂ (TPow ℂ (Fin N → ℂ) (n + 2)) :=
  strand (rMat (s ^ 2 : ℂˣ).1 ((s ^ 2)⁻¹ : ℂˣ).1 (d s)) n j

/-- **Kohno, Thm 1.2.8, types B, C, D**, for the Lie algebra `𝔤 = formLie (d 1)` on
`(ℂ^N)^{⊗(n+2)}`.

1. There is one operator `U(κ)`, analytic at `κ = 0` and invertible for `κ` near `0`, that
   conjugates the monodromy `P_{j,j+1} W(1)` of the KZ connection to `T_{j,j+1}(q)`,
   `q = e^{πiκ}`, for all `j`, for every basis `X` of `𝔤` with trace dual `Y`, and for every
   transport `W`.
2. `T_{j,j+1}(q)` commutes with the action of the generators `f`, `e`, `K` of `U_q(𝔤)`, for every
   `q = s² ≠ 0`.
3. `Ř(x, q)` satisfies the braid relation with spectral parameter, and `T(q)` is its coefficient of
   `x²`. -/
def KohnoBCD {N : ℕ} (ε : ℤˣ) (d : ℂˣ → Fin N → ℂˣ) (simple : Fin N → Fin N → Prop) (n : ℕ) :
    Prop :=
  (∃ U : ℂ → Op N n, AnalyticAt ℂ U 0 ∧ ∀ᶠ κ in nhds (0 : ℂ), IsUnit (U κ) ∧
    ∀ (r : ℕ) (X : Module.Basis (Fin r) ℂ (formLie (d 1))) (Y : Fin r → Module.End ℂ (Fin N → ℂ)),
      (∀ c, Y c ∈ formLie (d 1)) →
      (∀ a c, LinearMap.trace ℂ _ ((X a : Module.End ℂ (Fin N → ℂ)) * Y c) =
        if a = c then 1 else 0) →
      ∀ (j : Fin (n + 1)) (W : ℝ → Op N n), IsKZTransport (fun a => (X a : _)) Y κ j W →
        opA N n (tAt d n (sPar κ) j) * U κ = U κ * (flipAt N n j * W 1)) ∧
  (∀ (s : ℂˣ) (a b : Fin N), simple a b → ∀ j : Fin (n + 1),
    Commute (tAt d n s j) (genF s (n + 2) a b) ∧ Commute (tAt d n s j) (genE s (n + 2) a b) ∧
      Commute (tAt d n s j) (genK s (n + 2) a b)) ∧
  (∀ (s : ℂˣ) (x y : ℂ) (i j : Fin (n + 1)), (i : ℕ) + 1 = j →
    strand (rSpectral ε d s x) n i * strand (rSpectral ε d s (x * y)) n j *
        strand (rSpectral ε d s y) n i =
      strand (rSpectral ε d s y) n j * strand (rSpectral ε d s (x * y)) n i *
        strand (rSpectral ε d s x) n j) ∧
  ∀ s : ℂˣ, ∃ R₁ R₀, ∀ x : ℂ, rSpectral ε d s x =
    x ^ 2 • rMat (s ^ 2 : ℂˣ).1 ((s ^ 2)⁻¹ : ℂˣ).1 (d s) + x • R₁ + R₀

/-- **Kohno, Thm 1.2.8 for `so(N)`** (types B and D), on `n + 2` strands.

Cited result: kohno1987-aif#theorem:1.2.8 -/
def KohnoSo (N n : ℕ) : Prop := KohnoBCD (N := N) 1 soWeight SoSimple n

/-- **Kohno, Thm 1.2.8 for `sp(N)`**, `N` even (type C), on `n + 2` strands.

Cited result: kohno1987-aif#theorem:1.2.8 -/
def KohnoSp (N n : ℕ) : Prop := KohnoBCD (N := N) (-1) spWeight SpSimple n

/-- The theorem follows from the conjugacy of the monodromy `kzVec` and the commutation of `Ř`
with the generators. -/
theorem KohnoBCD.of_conj {N : ℕ} {ε : ℤˣ} {d : ℂˣ → Fin N → ℂˣ} (h : IsVectorFamily ε d)
    {simple : Fin N → Fin N → Prop} {n : ℕ}
    (hU : ∃ U : ℂ → Op N n, AnalyticAt ℂ U 0 ∧ ∀ᶠ κ in nhds (0 : ℂ), IsUnit (U κ) ∧
      ∀ j : Fin (n + 1), opA N n (tAt d n (sPar κ) j) * U κ =
        U κ * (kzVec h n κ (QOU.MathlibExt.Braid.σ j) : Op N n))
    (hc : ∀ (s : ℂˣ) (a b : Fin N), simple a b → ∀ j : Fin (n + 1),
      Commute (tAt d n s j) (genF s (n + 2) a b) ∧ Commute (tAt d n s j) (genE s (n + 2) a b) ∧
        Commute (tAt d n s j) (genK s (n + 2) a b)) : KohnoBCD ε d simple n := by
  obtain ⟨U, hUa, key⟩ := hU
  refine ⟨⟨U, hUa, key.mono fun κ ⟨hu, hU⟩ => ⟨hu, fun r X Y hY hdual j W hW => ?_⟩⟩, hc,
    fun s x y i j hij => h.spectral_braid s x y hij, rSpectral_eq ε d⟩
  have hspan : (formLie (d 1)).toSubmodule ≤
      Submodule.span ℂ (Set.range fun a => (X a : Module.End ℂ (Fin N → ℂ))) := by
    intro Z hZ
    have h1 := congrArg (Submodule.map (formLie (d 1)).toSubmodule.subtype) X.span_eq
    rw [Submodule.map_span, Submodule.map_subtype_top, ← Set.range_comp] at h1
    exact h1.symm.le hZ
  rw [hW.flip_mul_eq h hY hspan hdual]
  exact hU j

end QOU.Mass.KohnoThm128
