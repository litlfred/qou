import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CasimirUntwistPairs
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.HalfTurnDouble
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.TitsExchange
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.PolynomialKZ
import BraidKnotOctonion.TraceFreeCasimir

/-!
# The Casimir monodromy of `𝔤𝔩_{m+1}` is the KZ monodromy of `𝔰𝔩_{n+1}`

Both groups act on the polynomials in a matrix with `n+1` rows and `m+1` columns. Fix the degree of
each row. `slKZ` is the monodromy of the KZ equation with the split Casimir of `𝔰𝔩_{n+1}`, on `m+1`
polynomials in `n+1` variables.

**`casimir_slKZ`**: up to conjugation of the Casimir monodromy by one operator,

  `KZ(σ_j) = Cas(σ_j) · exp(−πi h (x_jj + x_{j+1,j+1} + 2 x_jj x_{j+1,j+1} / k)) · exp(πi x_jj)`,

with `k = n + 1` and `x_jj` the degree of the column `j`. The coupling `h` counts each unordered
pair of points twice, so the residue of the first connection is `h κ_ab`, and that of the second is
`2h Ω_ab`, as in the source. The operator commutes with everything that commutes with the `x_aa`.

*Proof.* The residues `κ_ab − x_aa − x_bb − 2 x_aa x_bb / k` are twice the Casimir tensors of `𝔰𝔩_k`
(`colL_traceFree`). The subtracted terms commute with each other and with the residues, so they
twist the monodromy by the first exponential (`casimir_untwist_pairs`). The Tits lift times `exp(πi
x_jj)` is the exchange of two columns (`tits_exchange`). ∎

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), §3.

Archimedean step: T3 `casimir_slKZ`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.BraidsAndKnots.CasimirFlatness QOU.KZ.AssociatorLaws
  KZHolonomy.Cabling

open QOU.SchurWeyl.MatrixFock QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.GlCasimir
  QOU.SchurWeyl.PolyGl QOU.SchurWeyl.PolyR

open QOU.SchurWeyl QOU.SchurWeyl.QuantumGLRing

attribute [local instance 50] finNormedRing finNormedAlgebra finCompleteSpace

variable {n k D m : ℕ}

/-- **The KZ monodromy with the split Casimir of `𝔰𝔩_{n+1}`**, with the polynomials of degree at
most `k+1` in `n+1` variables at each of `m+1` points. -/
noncomputable def slKZ (mon : Num n (k + 1) D) (κ : ℂ) (m : ℕ) : BraidGroup m →*
    (Module.End ℂ (Tensor ℂ D (m + 1)))ˣ :=
  kzBraidRepOf (glR_fourT (n := m + 1) (isGl_traceFree ((n + 1 : ℕ) : ℂ)⁻¹ (isGl_polyX (R := ℂ) mon
    fun d => isUnit_iff_ne_zero.2 (Nat.cast_ne_zero.2 d.succ_ne_zero)))) κ (glR_equivariant _)

/-- **Toledano Laredo, Corollary 3.6.** The monodromy of the KZ connection of `𝔰𝔩_{n+1}` and of the
Casimir connection of `𝔤𝔩_{m+1}`, on the polynomials with row degrees `ν`.

Cited result: arxiv-math-0009181v3#corollary:3.6 -/
theorem casimir_slKZ (mon : Num n (k + 1) D) (h : ℂ) (ν : Fin (n + 1) → ℕ) :
    ∃ G : (Module.End ℂ (rows ℂ m ν))ˣ,
      (∀ c : Module.End ℂ (rows ℂ m ν), (∀ a, Commute c (rE ℂ m ν a a)) →
          Commute c (G : Module.End ℂ (rows ℂ m ν))) ∧
      ∀ j : Fin m,
      (slKZ mon h m (σ j) : Module.End ℂ (Tensor ℂ D (m + 1))) ∘ₗ
          (colL ℂ m mon ∘ₗ (rows ℂ m ν).subtype) =
        (colL ℂ m mon ∘ₗ (rows ℂ m ν).subtype) ∘ₗ
          ((↑G⁻¹ : Module.End ℂ (rows ℂ m ν)) *
              (casimirRep (rE_relations (R := ℂ) (m := m) ν) (h / 2) (σ j) :
              Module.End ℂ (rows ℂ m ν)) * (G : Module.End ℂ (rows ℂ m ν)) *
            expEnd (-((Real.pi * Complex.I * h) • (rE ℂ m ν j.castSucc j.castSucc +
                rE ℂ m ν j.succ j.succ +
              (2 * ((n + 1 : ℕ) : ℂ)⁻¹) • (rE ℂ m ν j.castSucc j.castSucc *
                  rE ℂ m ν j.succ j.succ)))) *
            expEnd ((Real.pi * Complex.I) • rE ℂ m ν j.castSucc j.castSucc)) := by
  set L := colL ℂ m mon ∘ₗ (rows ℂ m ν).subtype with hL
  have hk : ((n + 1 : ℕ) : ℂ) * ((n + 1 : ℕ) : ℂ)⁻¹ = 1 :=
      mul_inv_cancel₀ (by exact_mod_cast Nat.succ_ne_zero n)
  set c : ℂ := ((n + 1 : ℕ) : ℂ)⁻¹ with hc
  have hx := rE_relations (R := ℂ) (m := m) ν
  have h4 : General.FourT (glR (traceFree c (polyX (R := ℂ) mon)) (m + 1)) :=
    glR_fourT (isGl_traceFree _ (isGl_polyX (R := ℂ) mon
    fun d => isUnit_iff_ne_zero.2 (Nat.cast_ne_zero.2 d.succ_ne_zero)))
  obtain ⟨G, hGc, hG⟩ := casimir_untwist_pairs hx (2 * c) (h / 2)
  refine ⟨G, hGc, fun j => ?_⟩
  obtain ⟨h1, h2⟩ := hG j
  rw [show 2 * Real.pi * Complex.I * (h / 2) = Real.pi * Complex.I * h by ring] at h1
  -- twice the residues at half the coupling: the general case is quick, the instances are not
  have hD : ∀ {V W : Type} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] [AddCommGroup W]
      [Module ℂ W] [FiniteDimensional ℂ W] {Ω : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V}
      {Ω' : Fin (m + 1) → Fin (m + 1) → Module.End ℂ W} (hΩ : General.FourT Ω)
      (hΩ' : General.FourT Ω') {M : V →ₗ[ℂ] W}
      (_ : ∀ a b, a ≠ b → M ∘ₗ Ω a b = ((2 : ℂ) • Ω' a b) ∘ₗ M),
      M ∘ₗ halfTurnEnd hΩ (h / 2) j = halfTurnEnd hΩ' h j ∘ₗ M := by
    intro V W _ _ _ _ _ _ Ω Ω' hΩ hΩ' M hM
    exact genFundOf_double (LinearMap.intertwined M) hΩ hΩ' hM h j
  have hTL := hD (M := L) (casimirPairRest_fourT hx (2 * c)) h4
    fun a b hab => colL_rows_traceFree mon hk ν hab
  have hKZ : (slKZ mon h m (σ j) : Module.End ℂ (Tensor ℂ D (m + 1))) =
      permE ℂ D (Equiv.swap j.castSucc j.succ) * halfTurnEnd h4 h j := by
    rw [slKZ, kzBraidRepOf_σ, permHom_apply]; rfl
  have hEx := tits_exchange mon ν j
  rw [← hL] at hEx
  clear_value L
  set T := halfTurnEnd (casimirPairRest_fourT hx (2 * c)) (h / 2) j
  clear_value T
  have hTE := exp_intertwine (L := T) (x := (Real.pi * Complex.I) • rE ℂ m ν j.castSucc j.castSucc)
    (y := (Real.pi * Complex.I) • rE ℂ m ν j.castSucc j.castSucc)
    ((h2 j.castSucc).smul_right (Real.pi * Complex.I)).eq
  set E := expEnd ((Real.pi * Complex.I) • rE ℂ m ν j.castSucc j.castSucc)
  refine Eq.trans ?_ (congrArg (fun z => L ∘ₗ (z * E)) h1).symm
  have hTE' : T * E = E * T := hTE
  rw [mul_assoc, hTE', ← mul_assoc, LinearMap.comp_mul_of hEx hTL, hKZ]

end KZHolonomy
