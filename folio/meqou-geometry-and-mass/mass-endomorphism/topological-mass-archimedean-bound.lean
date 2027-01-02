import QOU.LiftingDescent.tm_descended_is_holonomy
import QOU.LiftingDescent.tm_transient_localisation

/-!
# The archimedean form of the bound on the mass

The integrand `α` and its descended part `τα` are functions on the points of a surface with values in
an additive group, `MI ω S` is the multiplicative integral of `ω` over a set `S` of points, with values
in a seminormed group, and `div i` is the integral over the `i`-th exceptional divisor.

* `topological_mass_archimedean_bound`: `‖MI α Σ‖ ≤ ‖hol‖ + ∑ i < N, ‖div i‖`.
* `topological_mass_archimedean_bound_strict`: there are data that satisfy every hypothesis and for
  which the inequality is strict. So the hypotheses do not give an equality.

LaTeX label: `prop:topological-mass-archimedean-bound`

## References
- Ref: [yekutieli2015] A. Yekutieli, Nonabelian Multiplicative Integration on Surfaces, 2015.
-/

set_option autoImplicit false

namespace QOU.LiftingDescent.ArchimedeanBound

open Finset

section Data

variable {Pt 𝔤 G : Type*} [AddGroup 𝔤] [SeminormedGroup G]

/-- The hypotheses of the bound. The letters are those of the content block. -/
structure Hypotheses (MI : (Pt → 𝔤) → Set Pt → G) (α τα : Pt → 𝔤) (Sig Sig0 : Set Pt)
    (D : ℕ → Set Pt) (N : ℕ) (c : ℕ → Pt) (hol : G) (div : ℕ → G) : Prop where
  /-- The centres do not lie on the core disc. -/
  centre : ∀ i < N, c i ∉ Sig0
  /-- (a) The integral of the descended part factors over the discs. -/
  disc : MI τα Sig = MI τα Sig0 * ((List.range N).map fun i => MI τα (D i)).prod
  /-- (b) The descended part has trivial integral over every exceptional disc. -/
  triv : ∀ i < N, MI τα (D i) = 1
  /-- (c) The transient part vanishes away from the centres. -/
  supp : ∀ p, (∀ i < N, p ≠ c i) → α p - τα p = 0
  /-- (d) The nonabelian Stokes theorem on the core disc. -/
  stokes : MI α Sig0 = hol
  /-- (e) The integral is local. -/
  loc : ∀ (ω ω' : Pt → 𝔤) (S : Set Pt), (∀ p ∈ S, ω p = ω' p) → MI ω S = MI ω' S
  /-- (f) The integral factors over the descended and the transient part. -/
  split : MI α Sig = MI τα Sig * MI (α - τα) Sig
  /-- (g) The integral of the transient part is the product over the exceptional divisors. -/
  trans : MI (α - τα) Sig = ((List.range N).map div).prod

/-- **The archimedean form of the bound on the mass.** -/
-- Ref: [leitner2026] mass-endomorphism/topological-mass-archimedean-bound.md
theorem topological_mass_archimedean_bound {MI : (Pt → 𝔤) → Set Pt → G} {α τα : Pt → 𝔤}
    {Sig Sig0 : Set Pt} {D : ℕ → Set Pt} {N : ℕ} {c : ℕ → Pt} {hol : G} {div : ℕ → G}
    (h : Hypotheses MI α τα Sig Sig0 D N c hol div) :
    MI α Sig = hol * ((List.range N).map div).prod ∧
      ‖MI α Sig‖ ≤ ‖hol‖ + ∑ i ∈ range N, ‖div i‖ := by
  have hd := tm_descended_is_holonomy MI α τα Sig Sig0 D N c hol h.loc h.centre h.disc h.triv
    h.supp h.stokes
  have e : MI α Sig = hol * ((List.range N).map div).prod := by rw [h.split, hd, h.trans]
  refine ⟨e, ?_⟩
  rw [e]
  exact (norm_mul_le' _ _).trans (by gcongr; exact norm_prod_range_le div N)

end Data

/-- The abelian model: the integral of a real function over a set of two points is its sum. -/
noncomputable def sumMI (ω : Bool → ℝ) (S : Set Bool) : Multiplicative ℝ :=
  Multiplicative.ofAdd (S.indicator ω false + S.indicator ω true)

/-- **The inequality can be strict.** The point `false` is the core disc and `true` is the one centre.
The integrand is `1` on the core and `-1` at the centre. The mass is `0` and the bound is `2`. -/
theorem topological_mass_archimedean_bound_strict :
    ∃ (α τα : Bool → ℝ) (hol : Multiplicative ℝ) (div : ℕ → Multiplicative ℝ),
      Hypotheses sumMI α τα Set.univ {false} (fun _ => {true}) 1 (fun _ => true) hol div ∧
        ‖sumMI α Set.univ‖ = 0 ∧ ‖hol‖ + ∑ i ∈ range 1, ‖div i‖ = 2 := by
  refine ⟨fun b => bif b then -1 else 1, fun b => bif b then 0 else 1, Multiplicative.ofAdd 1,
    fun _ => Multiplicative.ofAdd (-1), ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ?_, ?_⟩
  · simp
  · simp [sumMI]
  · simp [sumMI]
  · intro p hp
    cases p
    · simp
    · exact absurd rfl (hp 0 one_pos)
  · simp [sumMI]
  · intro ω ω' S h
    have e : S.indicator ω = S.indicator ω' := Set.indicator_congr fun p hp => h p hp
    rw [sumMI, sumMI, e]
  · simp [sumMI]
  · simp [sumMI]
  · simp [sumMI]
  · simp only [sum_range_one, norm_ofAdd]; norm_num

end QOU.LiftingDescent.ArchimedeanBound
