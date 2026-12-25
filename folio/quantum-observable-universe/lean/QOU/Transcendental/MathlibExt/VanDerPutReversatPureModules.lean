import Mathlib.LinearAlgebra.Dimension.Free
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
import Mathlib.Analysis.Complex.Basic
import QOU.Core.VanDerPutReversatAlgebra

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# van der Put–Reversat, Prop. 1.3: the irreducible `q`-difference modules over `ℂ((z))`

-- Ref: [afst-2007-6-16-3-665-0] van der Put, Reversat, *Galois theory of q-difference
--   equations*, Ann. Fac. Sci. Toulouse Math. (6) XVI:3 (2007) 665–718,
--   Prop. 1.3 (§1.4, p. 670 = paper p. 7), Cor. 1.5 (p. 671); notation §1.1 (p. 667).

## Scope modelled

* **Pre-fibre algebraic half (`QOU.Core.VanDerPutReversatAlgebra`, Stage `T2`).** Everything before
  the archimedean fixed-field condition `0 < ‖q‖ < 1` and `Module.finrank` — the formal Laurent
  ring `K̂ = HahnSeries ℤ K`, the `q`-difference automorphism `φ(∑ aₘ zᵐ) = ∑ qᵐ aₘ zᵐ` (`phiR`),
  difference structures and morphisms (`DiffStructure`, `DiffHom`, `DiffIso`), the restricted
  difference structure `Res_{K̂_n/K̂} E(c z^{t/n})` (`resER`), and Prop. 1.3 (1)
  (`resER_isoRootOfUnity`, `resER_depends_only_on_pow`) — is proved over any commutative ring `K`
  with invertible parameters in `Kˣ` and re-exported here.
* **Post-transcription / archimedean surface.** `finrank_resE` records `dim_{K̂} E = n`,
  `phi_fixed_eq_C` proves `K̂^φ = ℂ` for `0 < ‖q‖ < 1` (the archimedean ingredient behind
  `End = ℂ` in Prop. 1.3 (2)), and `Prop1_3_part2` / `Prop1_3_part3` state parts (2) and (3).
  They are proved in the `VanDerPutReversatPureModules/` chain (`prop1_3_part2`,
  `prop1_3_part3`), over the algebra of `QCalculus.VanDerPutReversat*`.

Archimedean step: T2 phi_fixed_eq_C

No `sorry`, no axiom, no empirical input.
-/

open HahnSeries QOU.Core.VanDerPutReversatAlgebra

noncomputable section

namespace VanDerPutReversat

export QOU.Core.VanDerPutReversatAlgebra
  (KhatR monoR twistFunR twistFunR_coeff twistFunR_support twistHomR phiR phiR_coeff phiR_mono
   phiR_C phiR_ne_refl monoR_eq_C_mul DiffStructure DiffHom DiffIso monomialDiff
   monomialDiff_Φ_apply shiftFun shiftFun_val shiftFun_injective shiftPerm shiftPerm_apply
   zpow_shiftR resCoeffR resER resER_isoRootOfUnity resER_depends_only_on_pow)

/-- `K̂ = ℂ((z))`, written as `HahnSeries ℤ ℂ`. -/
abbrev Khat := KhatR ℂ

/-- The Laurent monomial `a z^m` in `ℂ((z))`. -/
abbrev mono (m : ℤ) (a : ℂ) : Khat := monoR m a

/-- **The difference automorphism** `φ` of `K̂ = ℂ((z))`, `φ f(z) = f(qz)`, for `q ≠ 0`. -/
def phi (q : ℂ) (hq : q ≠ 0) : Khat ≃+* Khat := phiR (Units.mk0 q hq)

/-- **The model of `E = Res_{K̂_n/K̂} E(c z^{t/n})`** over `ℂ((z))` for `q, p, c ≠ 0`. -/
def resE (q : ℂ) (hq : q ≠ 0) (n : ℕ) (hn : n ≠ 0) (t : ℤ) (p c : ℂ) (hp : p ≠ 0)
    (hc : c ≠ 0) : DiffStructure (phi q hq) (Fin n → Khat) :=
  resER (Units.mk0 q hq) n hn t (Units.mk0 p hp) (Units.mk0 c hc)

/-- `dim_{K̂} E = n` (`= [K̂_n : K̂] · dim_{K̂_n} E(c z^{t/n})`). -/
theorem finrank_resE (n : ℕ) : Module.finrank Khat (Fin n → Khat) = n :=
  Module.finrank_fin_fun Khat

/-- For `0 < ‖q‖ < 1`, an element of `K̂` fixed by `φ` is a constant. (Applied to `qⁿ` this says
the `φⁿ`-invariants of `K̂` are `ℂ`.) -/
theorem phi_fixed_eq_C (q : ℂ) (hq : q ≠ 0) (hq1 : ‖q‖ < 1) (a : Khat)
    (ha : phi q hq a = a) : a = C (a.coeff 0) := by
  ext m
  by_cases hm : m = 0
  · subst hm; simp
  · have h := congrArg (fun f : Khat => f.coeff m) ha
    simp only [phi, phiR_coeff] at h
    have hpow : ((Units.mk0 q hq ^ m : ℂˣ) : ℂ) = q ^ m := by
      cases m <;> simp
    rw [hpow] at h
    have hqm : q ^ m ≠ 1 := by
      intro h1
      have hn := congrArg norm h1
      rw [norm_zpow, norm_one] at hn
      have hpos : 0 < ‖q‖ := norm_pos_iff.mpr hq
      exact hm ((zpow_right_injective₀ hpos hq1.ne) (by simpa using hn))
    have : (q ^ m - 1) * a.coeff m = 0 := by rw [sub_mul, h, one_mul, sub_self]
    rcases mul_eq_zero.mp this with h0 | h0
    · exact absurd (sub_eq_zero.mp h0) hqm
    · simp [h0, hm]

/-! ### Parts (2) and (3): the statements -/

/-- `M` is *irreducible*: nonzero, and its only `R`-submodules stable under `Φ` and `Φ⁻¹`
are `⊥` and `⊤`. -/
def IsIrreducible {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
    {φ : R ≃+* R} (D : DiffStructure φ M) : Prop :=
  Nontrivial M ∧ ∀ W : Submodule R M, (∀ m, m ∈ W ↔ D.Φ m ∈ W) → W = ⊥ ∨ W = ⊤

/-- `D` has *slope `t/n`, witnessed by a cyclic vector*: there is `e` with
`e, Φe, …, Φ^{n-1}e` a basis and `Φⁿ e = a zᵗ e` for some `a ∈ ℂ^*`; then the minimal monic
operator of `e` is `L = Φⁿ − a zᵗ`, whose Newton polygon is one segment of slope `t/n`. -/
def HasCyclicSlope {M : Type*} [AddCommGroup M] [Module Khat M]
    {φ : Khat ≃+* Khat} (D : DiffStructure φ M) (t : ℤ) (n : ℕ) : Prop :=
  ∃ e : M, LinearIndependent Khat (fun k : Fin n => (⇑D.Φ)^[k] e) ∧
    Submodule.span Khat (Set.range fun k : Fin n => (⇑D.Φ)^[k] e) = ⊤ ∧
    ∃ a : ℂ, a ≠ 0 ∧ (⇑D.Φ)^[n] e = mono t a • e

/-- **Prop. 1.3 (2)**, proved in `prop1_3_part2`: for `0 < |q| < 1`, `gcd(t, n) = 1`, `pⁿ = q` and
`c ≠ 0`, the module `E = Res(E(c z^{t/n}))` is irreducible, of dimension `n` (proved separately
as `finrank_resE`) and slope `t/n`, and every `K̂`-linear endomorphism of `E` commuting with `Φ`
is multiplication by a scalar in `ℂ`.
Cited result: afst-2007-6-16-3-665-0#proposition:1.3 -/
def Prop1_3_part2 : Prop :=
  ∀ (q : ℂ) (hq : q ≠ 0), ‖q‖ < 1 →
  ∀ (n : ℕ) (hn : n ≠ 0) (t : ℤ), Int.gcd t n = 1 →
  ∀ (p c : ℂ) (hp : p ≠ 0) (hc : c ≠ 0), p ^ n = q →
    IsIrreducible (R := Khat) (M := Fin n → Khat) (resE q hq n hn t p c hp hc) ∧
    HasCyclicSlope (M := Fin n → Khat) (resE q hq n hn t p c hp hc) t n ∧
    ∀ f : DiffHom (resE q hq n hn t p c hp hc) (resE q hq n hn t p c hp hc),
      ∃ a : ℂ, ∀ v, f.toAddHom v = (C a : Khat) • v

/-- **Prop. 1.3 (3)**, proved in `prop1_3_part3`: fix `0 < |q| < 1` and `n`-th roots `p n` of `q`
(the source's `e^{2πiτ/n}`). Every irreducible difference module `M` over `K̂` is isomorphic to
`Res(E(c z^{t/n}))` for some `t`, `n ≥ 1`, `c` with `gcd(t, n) = 1` and `|q| < |cⁿ| ≤ 1`, and
`(t, n, cⁿ)` is unique.
Cited result: afst-2007-6-16-3-665-0#proposition:1.3 -/
def Prop1_3_part3 : Prop :=
  ∀ (q : ℂ) (hq : q ≠ 0), ‖q‖ < 1 →
  ∀ (p : ℕ → ℂ) (hp : ∀ n, p n ≠ 0), (∀ n, n ≠ 0 → p n ^ n = q) →
  ∀ (M : Type) [AddCommGroup M] [Module Khat M] [Module.Free Khat M] [Module.Finite Khat M]
    (D : DiffStructure (phi q hq) M), IsIrreducible D →
    (∃ (n : ℕ) (hn : n ≠ 0) (t : ℤ) (c : ℂ) (hc : c ≠ 0),
        Int.gcd t n = 1 ∧ ‖q‖ < ‖c ^ n‖ ∧ ‖c ^ n‖ ≤ 1 ∧
        Nonempty (DiffIso D (resE q hq n hn t (p n) c (hp n) hc))) ∧
    (∀ (n : ℕ) (hn : n ≠ 0) (t : ℤ) (c : ℂ) (hc : c ≠ 0)
        (n' : ℕ) (hn' : n' ≠ 0) (t' : ℤ) (c' : ℂ) (hc' : c' ≠ 0),
        Int.gcd t n = 1 → ‖q‖ < ‖c ^ n‖ → ‖c ^ n‖ ≤ 1 →
        Int.gcd t' n' = 1 → ‖q‖ < ‖c' ^ n'‖ → ‖c' ^ n'‖ ≤ 1 →
        Nonempty (DiffIso D (resE q hq n hn t (p n) c (hp n) hc)) →
        Nonempty (DiffIso D (resE q hq n' hn' t' (p n') c' (hp n') hc')) →
        n = n' ∧ t = t' ∧ c ^ n = c' ^ n)

end VanDerPutReversat
