import MathlibExt.StraightDegree.Geometry
import Mathlib.Order.Filter.Germ.Basic

/-!
# The degree of a chain along a generic filter

A filter `l` on `Y` is *generic* (`Geom.Generic`) if it avoids each hyperplane section `{y | ψ (L
y) = 0}`, `ψ ≠ 0`. Along a generic filter the degree is a cocycle: with values in germs along `l`
of functions to any `k`-module `N`, the degree of a boundary is zero (`Geom.degGerm_sbd`). The
filter of conull sets for a measure without mass on hyperplanes is generic, and so is a filter of
small neighbourhoods of a point with finitely many hyperplanes removed.

The degree of flat simplices is zero (`Geom.degGerm_flat`), and so is the degree along `l` of the
simplices away from a point `x` if `l` is finer than the neighbourhoods of `x`
(`Geom.degGerm_away`).

**Why.** The degree is a cocycle at every point off finitely many hyperplanes
(`OrderedConeCocycle.sum_deg_faces`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Filter Finsupp MathlibExt.OrderedConeCocycle MathlibExt.LinearSimplices
  MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains MathlibExt.SingularAffine
  MathlibExt.MayerVietorisChains

variable {d : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {Y : Type*} [TopologicalSpace Y] (g : Geom d V Y)

/-- The filter avoids every hyperplane section. -/
def Geom.Generic (l : Filter Y) : Prop := ∀ ψ : V →ₗ[ℝ] ℝ, ψ ≠ 0 → ∀ᶠ y in l, ψ (g.L y) ≠ 0

/-- The filter contains every open set around `x`. -/
def Near (l : Filter Y) (x : Y) : Prop := ∀ U : Set Y, IsOpen U → x ∈ U → U ∈ l

variable {g} {l : Filter Y}

/-- **The cocycle identity at generic points.** -/
theorem Geom.Generic.sum_dg (hl : g.Generic l) (u : Fin (d + 2) → Y) :
    ∀ᶠ y in l, ∑ j : Fin (d + 2), (-1 : ℤ) ^ (j : ℕ) * g.dg (u ∘ j.succAbove) y = 0 := by
  have h : ∀ᶠ y in l, ∀ i j, i ≠ j → ¬ Special (K := ℝ) (g.L ∘ u) i j (g.L y) := by
    refine eventually_all.2 fun i => eventually_all.2 fun j => ?_
    by_cases hij : i = j
    · exact Eventually.of_forall fun _ h => absurd hij h
    · haveI := g.finiteDimensional
      obtain ⟨ψ, hψ, hk⟩ := exists_kill_special g.rank (g.L ∘ u) hij
      filter_upwards [hl ψ hψ] with y hy _ hs using hy (hk _ hs)
  filter_upwards [h] with y hy
  exact sum_deg_faces g.top g.ω (g.L ∘ u) g.φ (fun k => by simp [g.φ_L]) hy

variable {k : Type*} [CommRing k] {N : Type*} [AddCommGroup N] [Module k N] (n₀ : N)

variable (g l) in
/-- The degree of a chain, as a germ of functions along the filter `l`. -/
def Geom.degGerm : SC (singular Y) k d →ₗ[k] Germ l N :=
  linearCombination k fun σ => ((fun y => g.dg (vts σ) y • n₀ : Y → N) : Germ l N)

theorem Geom.degGerm_single (σ : (singular Y).S d) :
    g.degGerm (k := k) l n₀ (single σ 1) = ((fun y => g.dg (vts σ) y • n₀ : Y → N) : Germ l N) := by
  simp [Geom.degGerm]

/-- **The degree of a boundary is zero.** -/
theorem Geom.degGerm_sbd (hl : g.Generic l) (y : SC (singular Y) k (d + 1)) :
    g.degGerm (k := k) l n₀ (sbd d y) = 0 := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy, add_zero]
  | single τ c =>
    rw [← smul_single_one, map_smul, map_smul, sbd_single, map_sum]
    simp only [map_smul, Geom.degGerm_single]
    have h : (∑ i : Fin (d + 2), ((-1 : k) ^ (i : ℕ)) •
        ((fun y => g.dg (vts ((singular Y).act (fv d i) τ)) y • n₀ : Y → N) : Germ l N)) =
        ((fun y => (∑ j : Fin (d + 2), (-1 : ℤ) ^ (j : ℕ) * g.dg (vts τ ∘ j.succAbove) y) • n₀ :
          Y → N) : Germ l N) := by
      have e : ∀ F : Fin (d + 2) → Y → N, (∑ i, ((F i : Y → N) : Germ l N)) =
          ((∑ i, F i : Y → N) : Germ l N) := fun F =>
        (map_sum (Germ.coeAddHom l) F Finset.univ).symm
      refine (e fun i => ((-1 : k) ^ (i : ℕ)) • fun y =>
        g.dg (vts ((singular Y).act (fv d i) τ)) y • n₀).trans (congrArg _ (funext fun y => ?_))
      rw [Finset.sum_apply, Finset.sum_smul]
      refine Finset.sum_congr rfl fun i _ => ?_
      have hv : vts ((singular Y).act (fv d i) τ) = vts τ ∘ i.succAbove :=
        funext fun a => vts_act τ (fv d i) a
      rw [Pi.smul_apply, hv, MulAction.mul_smul]
      rcases neg_one_pow_eq_or k (i : ℕ) with h | h <;>
        rcases Nat.even_or_odd (i : ℕ) with h' | h' <;>
        simp [h'.neg_one_pow]
    have h0 : (fun y => (∑ j : Fin (d + 2), (-1 : ℤ) ^ (j : ℕ) * g.dg (vts τ ∘ j.succAbove) y) • n₀)
        =ᶠ[l] fun _ => (0 : N) := by
      filter_upwards [hl.sum_dg (vts τ)] with y hy
      rw [hy, zero_smul]
    rw [h, Germ.coe_eq.2 h0]
    exact smul_zero c

/-- Flat simplices have degree zero. -/
theorem Geom.degGerm_flat {σ : (singular Y).S d} (h : g.flat.P σ) :
    g.degGerm (k := k) l n₀ (single σ 1) = 0 := by
  rw [Geom.degGerm_single, g.dg_flat h]
  simp only [Pi.zero_apply, zero_smul]; rfl

/-- Simplices away from `x` have degree zero near `x`. -/
theorem Geom.degGerm_away {x : Y} (hx : Near l x) {σ : (singular Y).S d} (h : (g.away x).P σ) :
    g.degGerm (k := k) l n₀ (single σ 1) = 0 := by
  obtain ⟨⟨C, hC, hCx⟩, hσ⟩ := h
  rw [Geom.degGerm_single]
  refine Germ.coe_eq.2 (?_ : _ =ᶠ[l] fun _ => (0 : N))
  filter_upwards [hx _ isClosed_closure.isOpen_compl hCx] with y hy
  rw [Geom.dg_eq_zero fun hc => hy (subset_closure (hC _ (vts σ) (fun i => hσ ⟨vert d i, rfl⟩) hc)),
    zero_smul]

omit [TopologicalSpace Y] in
/-- Germs of constant functions along a proper filter are equal only if the constants are. -/
theorem const_germ_inj {N : Type*} [NeBot l] {a b : N}
    (h : ((fun _ => a : Y → N) : Germ l N) = ((fun _ => b : Y → N) : Germ l N)) : a = b :=
  eventually_const.1 (Germ.coe_eq.1 h)

end MathlibExt.StraightDegree
