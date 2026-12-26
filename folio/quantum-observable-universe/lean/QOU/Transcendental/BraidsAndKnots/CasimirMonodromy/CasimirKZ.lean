import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CasimirUntwist
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.GenFundOfSmul
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.WeightsRows
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.TitsRows
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.PolyKZSplit

/-!
# The Casimir monodromy of `𝔤𝔩_{m+1}` is the KZ monodromy of `𝔤𝔩_{n+1}`

Both groups act on the polynomials in a matrix with `n+1` rows and `m+1` columns. `𝔤𝔩_{m+1}` preserves the degree of each row.

**`casimir_kz`**: on the polynomials with row degrees `ν`, up to conjugation by one operator, the monodromy of `σ_j` for the Casimir
connection of `𝔤𝔩_{m+1}` with coupling `κ/2` is the KZ monodromy of `σ_j` on `m+1` polynomials in `n+1` variables, with coupling `κ`, times
`(−1)^{d_j} s^{d_j + d_{j+1}}`. Here `d_a` is the degree of the column `a`, and `s = e^{πiκ}`. The operator
commutes with everything that commutes with the `x_aa`.

*Proof.* The residues `x_ab x_ba + x_ba x_ab − x_aa − x_bb` are twice the Casimir tensors `Ω_ab` (`colL_casimirK`), so the coupling `κ/2`
becomes `κ` (`genFundOf_smul`). The Tits lift is the exchange of two columns times `(−1)^{d_j}` (`tits_rows`). The weights
`x_jj + x_{j+1,j+1}` give the power of `s` (`casimir_untwist`). ∎

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), Theorem 3.5, Cor. 3.6.

Archimedean step: T3 `casimir_kz`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.BraidsAndKnots.CasimirFlatness QOU.KZ.AssociatorLaws KZHolonomy.Cabling QOU.Mass.KohnoAssemblyGL

open QOU.SchurWeyl.MatrixFock QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.GlCasimir QOU.SchurWeyl.PolyGl QOU.SchurWeyl.PolyR

open QOU.SchurWeyl QOU.SchurWeyl.QuantumGLRing


attribute [local instance 50] finNormedRing finNormedAlgebra finCompleteSpace

variable {n k D m : ℕ}

theorem casimir_kz (mon : Num n (k + 1) D) (κ : ℂ) (ν : Fin (n + 1) → ℕ) :
    ∃ G : (Module.End ℂ (rows ℂ m ν))ˣ, (∀ c : Module.End ℂ (rows ℂ m ν), (∀ a, Commute c (rE ℂ m ν a a)) → Commute c (G : Module.End ℂ (rows ℂ m ν))) ∧
      ∀ j : Fin m,
      (colL ℂ m mon ∘ₗ (rows ℂ m ν).subtype) ∘ₗ
          ((↑G⁻¹ : Module.End ℂ (rows ℂ m ν)) * (casimirRep (rE_relations (R := ℂ) (m := m) ν) (κ / 2) (σ j) : Module.End ℂ (rows ℂ m ν)) *
            (G : Module.End ℂ (rows ℂ m ν))) =
        (endOf ℂ D (m + 1) (polyKZ mon κ m (σ j) : (MatN D m)ˣ) * (degS mon j.castSucc (fun d => (-1) ^ d) *
          (degS mon j.castSucc (fun d => sC κ ^ d) * degS mon j.succ fun d => sC κ ^ d))) ∘ₗ
          (colL ℂ m mon ∘ₗ (rows ℂ m ν).subtype) := by
  set L := colL ℂ m mon ∘ₗ (rows ℂ m ν).subtype with hL
  obtain ⟨G, hGc, hG⟩ := casimir_untwist (rE_relations (R := ℂ) (m := m) ν) (κ / 2)
  refine ⟨G, hGc, fun j => ?_⟩
  have key : ∀ {V W : Type} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W] {L : V →ₗ[ℂ] W}
      {Ω : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V} {Ω' : Fin (m + 1) → Fin (m + 1) → Module.End ℂ W} (hΩ : General.FourT Ω) (hΩ' : General.FourT Ω')
      (_ : ∀ a b, a ≠ b → L ∘ₗ Ω a b = Ω' a b ∘ₗ L) (κ : ℂ) (j : Fin m), L ∘ₗ halfTurnEnd hΩ κ j = halfTurnEnd hΩ' κ j ∘ₗ L :=
    fun {_ _ _ _ _ _ _ _ L _ _} hΩ hΩ' h κ j => genFundOf_mem_fin (LinearMap.intertwined L) hΩ hΩ' h κ j
  have hg : IsGl (polyX (R := ℂ) mon) := isGl_polyX (R := ℂ) mon fun m => isUnit_iff_ne_zero.2 (by exact_mod_cast Nat.succ_ne_zero m)
  have h4 := glR_fourT (n := m + 1) hg
  -- the lift
  have hS : L ∘ₗ titsEnd (rE ℂ m ν) j =
      (permE ℂ D (Equiv.swap j.castSucc j.succ) * degS mon j.castSucc fun d => (-1) ^ d) ∘ₗ L := by
    rw [hL, LinearMap.comp_assoc, tits_rows, ← LinearMap.comp_assoc, colL_titsM, LinearMap.comp_assoc]
  -- the transport
  have hT : L ∘ₗ halfTurnEnd (casimirRest_fourT (rE_relations (R := ℂ) (m := m) ν)) (κ / 2) j = halfTurnEnd h4 κ j ∘ₗ L := by
    have h4' : General.FourT fun a b => (2 : ℂ) • glR (polyX mon) (m + 1) a b :=
      ⟨fun a b => congrArg _ (h4.symm a b), fun a b c d h1 h2 h3 h5 => ((h4.disj a b c d h1 h2 h3 h5).smul_left _).smul_right _,
        fun a b c h1 h2 h3 => by
          have := ((h4.tri a b c h1 h2 h3).smul_left (2 : ℂ)).smul_right (2 : ℂ)
          rwa [smul_add] at this⟩
    have h1 : halfTurnEnd h4' (κ / 2) j = halfTurnEnd h4 κ j := by
      refine (genFundOf_smul (c := 2) (fun _ _ _ => rfl) h4 h4' (κ / 2) j).trans ?_
      rw [mul_div_cancel₀ κ two_ne_zero]; rfl
    rw [← h1]
    have h2 : ∀ a b, a ≠ b → L ∘ₗ casimirRest (rE ℂ m ν) a b = ((2 : ℂ) • glR (polyX mon) (m + 1) a b) ∘ₗ L := fun a b hab =>
      LinearMap.ext fun f => LinearMap.congr_fun (colL_casimirK (R := ℂ) (m := m) mon hab) f
    exact key _ h4' h2 _ j
  -- the weights
  have hs : Complex.exp (2 * Real.pi * Complex.I * (κ / 2)) = sC κ := congrArg Complex.exp (by ring)
  have hE := exp_weights_rows (m := m) ν j.castSucc j.succ (2 * Real.pi * Complex.I * (κ / 2))
  rw [hs] at hE
  have hE' : L ∘ₗ expEnd ((2 * Real.pi * Complex.I * (κ / 2)) • (rE ℂ m ν j.castSucc j.castSucc + rE ℂ m ν j.succ j.succ)) =
      (degS mon j.castSucc (fun d => sC κ ^ d) * degS mon j.succ fun d => sC κ ^ d) ∘ₗ L := LinearMap.ext fun f => by
    have c := fun a x => LinearMap.congr_fun (colL_degS (R := ℂ) (m := m) mon a fun d => sC κ ^ d) x
    exact (congrArg (colL ℂ m mon) (LinearMap.congr_fun hE f)).trans ((c _ _).trans (congrArg (degS mon j.castSucc fun d => sC κ ^ d) (c _ _)))
  -- the transport of the KZ equation
  obtain ⟨hK, hc⟩ := polyKZ_split (m := m) mon hg κ j
  have hcomm := (hc j.castSucc fun d => (-1) ^ d).symm.eq
  have hX : ∀ X : Module.End ℂ (rows ℂ m ν), (↑G⁻¹ : Module.End ℂ (rows ℂ m ν)) * (↑G * X * ↑G⁻¹) * ↑G = X := fun X => by
    rw [mul_assoc (G : Module.End ℂ (rows ℂ m ν)), Units.inv_mul_cancel_left, Units.inv_mul_cancel_right]
  rw [hG, hK]
  refine (congrArg (L ∘ₗ ·) (hX _)).trans ?_
  refine (LinearMap.comp_mul_of (LinearMap.comp_mul_of hS hT) hE').trans (congrArg (· ∘ₗ L) ?_)
  rw [mul_assoc (permE ℂ D _), hcomm]
  simp only [mul_assoc]

end KZHolonomy
