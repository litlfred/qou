import QOU.BraidsAndKnots.PureBraidGenerators
import QOU.LiftingDescent.CrossedModuleSurfaceHolonomy
import QOU.BringsSurface.NonabelianStokesTrace
import QOU.StandardModel.TransferMatrixLie

set_option autoImplicit false

/-!
# Non-abelian Stokes for the exchange

Label every exchange of two neighbours by a braid generator `σ i`. This is one use of the braiding Dirac operator `D`.
Going there and back on the same two strands is `σ i ^ 2`, one meeting, the `X ⊗ Y` part of `D²`. So `D` labels edges and
`D²` is the holonomy round a cell with two edges.

* `ker_eq_normalClosure`: on any number of strands, the closed walks are exactly the products of carried meetings.
* `stokes`: every braid that brings all strands home is an ordered product of cells `u σᵢ^{±2} u⁻¹`. `walk_stokes` is the
  same in any group in which the braid acts, and `exponentSum_surface` counts the cells with their signs.
* `meetingModule`: the meetings with the exchanges are a crossed module: the paths are the braids, the surfaces are the
  pure braids. Its feedback is injective (`feedback_injective`), so there is no abelian remainder.
* `flat_iff`: an action of the braids kills all closed walks exactly when it kills every meeting.
* `two_cells_le`: a closed walk that is not trivial and has exponent sum zero needs at least two cells, and
  `core_two_cells`: the Borromean word has a filling with two.
* `closes_iff_frames`: round an edge of a triangulation the ordered product is `1` exactly when frames can be chosen in
  the pieces so that every step is `1`.

-- Ref: [artin1925] Theorie der Zöpfe
-- Ref: [yekutieli2015] Nonabelian multiplicative integration on surfaces
-/

namespace QOU.BraidsAndKnots.ExchangeStokes

open QOU.HeckeTemperleyLieb.BraidedStrandAction (braidPerm braidPerm_σ)
open QOU.HeckeTemperleyLieb.BraidedTensorPowerAction (σ_braid)
open QOU.MathlibExt.Braid QOU.BraidsAndKnots.PureBraid QOU.LiftingDescent.CrossedModuleSurfaceHolonomy
open QOU.BringsSurface.NonabelianStokesTrace (hol gaugeHol_closed)

variable {n : ℕ}

/-- The cells: one meeting of two neighbours. -/
def cells (n : ℕ) : Set (BraidGroup n) := Set.range fun i : Fin n => σ i ^ 2

theorem twist_mem_normalClosure (i d : ℕ) (hd : i + d < n) :
    A n i d ∈ Subgroup.normalClosure (cells n) := by
  induction d with
  | zero =>
    refine Subgroup.subset_normalClosure ⟨⟨i, hd⟩, ?_⟩
    show σ _ ^ 2 = gen n i * gen n i
    rw [gen_of_lt (show i < n from hd), pow_two]
  | succ d ih => exact Subgroup.normalClosure_normal.conj_mem _ (ih (by omega)) _

/-- **Closed walks are filled by meetings.** The braids that bring every strand home are the products of conjugates of
`σ i ^ 2`. -/
theorem ker_eq_normalClosure (n : ℕ) : (braidPerm n).ker = Subgroup.normalClosure (cells n) := by
  apply le_antisymm
  · rw [ker_braidPerm_eq_closure, Subgroup.closure_le]
    rintro _ ⟨i, d, hd, rfl⟩
    exact twist_mem_normalClosure i d hd
  · refine Subgroup.normalClosure_le_normal ?_
    rintro _ ⟨i, rfl⟩
    show braidPerm n (σ i ^ 2) = 1
    rw [map_pow, braidPerm_σ, pow_two, Equiv.swap_mul_self]

/-- A cell of a filling: the walk to it, the two neighbours, and the sense. -/
abbrev Cell (n : ℕ) := BraidGroup n × Fin n × Bool

/-- The holonomy of a cell, carried to the start of the walk. -/
def carried (c : Cell n) : BraidGroup n := c.1 * (if c.2.2 then σ c.2.1 ^ 2 else (σ c.2.1 ^ 2)⁻¹) * c.1⁻¹

/-- The ordered product of the cells. -/
def surface (L : List (Cell n)) : BraidGroup n := (L.map carried).prod

/-- **Non-abelian Stokes for the exchange, on any number of strands.** A braid brings every strand home exactly when it
is the ordered product of meetings, each carried to the start. -/
theorem stokes (β : BraidGroup n) : braidPerm n β = 1 ↔ ∃ L : List (Cell n), β = surface L := by
  rw [← MonoidHom.mem_ker, ker_eq_normalClosure]
  constructor
  · intro h
    refine Subgroup.closure_induction (p := fun x _ => ∃ L : List (Cell n), x = surface L) ?_ ⟨[], rfl⟩ ?_ ?_ h
    · intro x hx
      obtain ⟨_, ⟨i, rfl⟩, hc⟩ := Group.mem_conjugatesOfSet_iff.mp hx
      obtain ⟨u, rfl⟩ := isConj_iff.mp hc
      exact ⟨[(u, i, true)], by simp [surface, carried]⟩
    · rintro _ _ _ _ ⟨L, rfl⟩ ⟨M, rfl⟩
      exact ⟨L ++ M, by simp [surface]⟩
    · rintro _ _ ⟨L, rfl⟩
      refine ⟨(L.map fun c => (c.1, c.2.1, !c.2.2)).reverse, ?_⟩
      rw [surface, surface, List.prod_inv_reverse, List.map_reverse, List.map_map, List.map_map]
      congr 2
      refine List.map_congr_left ?_
      rintro ⟨u, i, b⟩ _
      cases b <;> simp [carried, mul_assoc]
  · rintro ⟨L, rfl⟩
    refine Subgroup.list_prod_mem _ fun x hx => ?_
    obtain ⟨⟨u, i, b⟩, -, rfl⟩ := List.mem_map.mp hx
    refine Subgroup.normalClosure_normal.conj_mem _ ?_ _
    have : σ i ^ 2 ∈ Subgroup.normalClosure (cells n) := Subgroup.subset_normalClosure ⟨i, rfl⟩
    cases b
    · exact inv_mem this
    · exact this

/-- The same in every group in which the braids act, for instance the automorphisms of a tensor power. -/
theorem walk_stokes {U : Type*} [Group U] (ρ : BraidGroup n →* U) (β : BraidGroup n) (h : braidPerm n β = 1) :
    ∃ L : List (Cell n), ρ β = (L.map fun c => ρ c.1 * (if c.2.2 then ρ (σ c.2.1) ^ 2 else (ρ (σ c.2.1) ^ 2)⁻¹) *
      (ρ c.1)⁻¹).prod := by
  obtain ⟨L, rfl⟩ := (stokes β).mp h
  refine ⟨L, ?_⟩
  rw [surface, map_list_prod, List.map_map]
  congr 1
  refine List.map_congr_left ?_
  rintro ⟨u, i, b⟩ _
  cases b <;> simp [carried]

/-- The number of cells, each with its sense. -/
def count (L : List (Cell n)) : ℤ := (L.map fun c => if c.2.2 then (1 : ℤ) else -1).sum

/-- The exponent sum counts the cells twice. -/
theorem exponentSum_surface (L : List (Cell n)) :
    exponentSum n (surface L) = Multiplicative.ofAdd (2 * count L) := by
  induction L with
  | nil => rfl
  | cons c L ih =>
    obtain ⟨u, i, b⟩ := c
    have e : surface ((u, i, b) :: L) = carried (u, i, b) * surface L := by simp [surface]
    rw [e, map_mul, ih]
    apply Multiplicative.toAdd.injective
    cases b <;> simp [carried, count] <;> ring

/-! ### The crossed module -/

/-- A normal subgroup with conjugation is a crossed module. -/
def ofNormal {G : Type*} [Group G] (N : Subgroup G) [N.Normal] : CrossedModule G N where
  Φ := N.subtype
  Ψ := MulAut.conjNormal
  equivariant _ _ := MulAut.conjNormal_apply _ _
  peiffer _ _ := Subtype.ext (MulAut.conjNormal_apply _ _)

/-- **The two-dimensional data of the pairing.** Paths are braids, products of exchanges. Surfaces are pure braids,
products of carried meetings. -/
def meetingModule (n : ℕ) : CrossedModule (BraidGroup n) (braidPerm n).ker := ofNormal _

/-- Nothing is lost at the boundary, so there is no abelian remainder. -/
theorem feedback_injective (n : ℕ) : Function.Injective (meetingModule n).Φ := Subtype.val_injective

/-! ### Flatness -/

/-- **Flat means that every meeting is trivial.** Then the action depends on the permutation only. -/
theorem flat_iff {U : Type*} [Group U] (ρ : BraidGroup n →* U) :
    (∀ β γ, braidPerm n β = braidPerm n γ → ρ β = ρ γ) ↔ ∀ i, ρ (σ i) ^ 2 = 1 := by
  constructor
  · intro h i
    rw [← map_pow, h (σ i ^ 2) 1, map_one]
    rw [map_pow, braidPerm_σ, pow_two, Equiv.swap_mul_self, map_one]
  · intro h β γ hβ
    have hk : (braidPerm n).ker ≤ ρ.ker := by
      rw [ker_eq_normalClosure]
      refine Subgroup.normalClosure_le_normal ?_
      rintro _ ⟨i, rfl⟩
      show ρ (σ i ^ 2) = 1
      rw [map_pow, h]
    have : ρ (β * γ⁻¹) = 1 := hk (by rw [MonoidHom.mem_ker, map_mul, map_inv, hβ, mul_inv_cancel])
    rwa [map_mul, map_inv, mul_inv_eq_one] at this

/-! ### The least surface -/

/-- **At least two cells.** A closed walk that is not trivial and has exponent sum zero has no filling with fewer than
two meetings. -/
theorem two_cells_le {β : BraidGroup n} (h1 : β ≠ 1) (h0 : exponentSum n β = 1) (L : List (Cell n))
    (hL : β = surface L) : 2 ≤ L.length := by
  subst hL
  have hc : count L = 0 := by
    have := congrArg Multiplicative.toAdd ((exponentSum_surface L).symm.trans h0)
    simpa using this
  rcases L with _ | ⟨⟨u, i, b⟩, _ | ⟨d, L⟩⟩
  · exact absurd rfl h1
  · cases b <;> simp [count] at hc
  · simp

/-- **The Borromean word is filled by two meetings of opposite sense.** -/
theorem core_two_cells :
    ((σ 0 : BraidGroup 2) * (σ 1)⁻¹) ^ 3 = surface [(1, 0, true), (σ 1 ^ 2, 0, false)] := by
  rw [TransferMatrixLie.vertex_cube_eq_commutatorElement (σ_braid (by rfl)), commutatorElement_def]
  simp [surface, carried, mul_assoc]

/-! ### Round an edge -/

/-- **The product round an edge is `1` exactly when frames fit.** `g i` is the step from the `i`-th piece round the edge to
the next. The product of one round is `1` if and only if every piece has a frame `h i`, the last equal to the first, in which
all steps are `1`. -/
theorem closes_iff_frames {G : Type*} [Group G] (g : ℕ → G) (m : ℕ) :
    hol g m = 1 ↔ ∃ h : ℕ → G, h m = h 0 ∧ ∀ i < m, BringsSurface.NonabelianStokesTrace.gauge h g i = 1 := by
  constructor
  · intro hg
    refine ⟨fun i => (hol g i)⁻¹, by simp [hg, hol], fun i _ => ?_⟩
    simp [BringsSurface.NonabelianStokesTrace.gauge, hol]
  · rintro ⟨h, hc, hf⟩
    have key : ∀ k ≤ m, hol (BringsSurface.NonabelianStokesTrace.gauge h g) k = 1 := by
      intro k hk
      induction k with
      | zero => rfl
      | succ k ih => rw [hol, hf k (by omega), ih (by omega), one_mul]
    have := gaugeHol_closed h g m hc
    rw [key m le_rfl] at this
    have e : hol g m = (h 0)⁻¹ * (h 0 * hol g m * (h 0)⁻¹) * h 0 := by group
    rw [e, ← this]; group

/-! ### The statement of the page -/

/-- **`prop:exchange-stokes`**, its five items in order: Stokes, the crossed module with its injective feedback, flatness,
gluing round an edge, and the least surface with the Borromean word. -/
theorem exchange_stokes (n : ℕ) :
    (∀ β : BraidGroup n, braidPerm n β = 1 ↔ ∃ L : List (Cell n), β = surface L) ∧
    ((∀ x, (meetingModule n).Φ x = x) ∧ (∀ β x, ((meetingModule n).Ψ β x : BraidGroup n) = β * x * β⁻¹) ∧
      Function.Injective (meetingModule n).Φ) ∧
    (∀ (U : Type*) [Group U] (ρ : BraidGroup n →* U),
      (∀ β γ, braidPerm n β = braidPerm n γ → ρ β = ρ γ) ↔ ∀ i, ρ (σ i) ^ 2 = 1) ∧
    (∀ (G : Type*) [Group G] (g : ℕ → G) (m : ℕ),
      hol g m = 1 ↔ ∃ h : ℕ → G, h m = h 0 ∧ ∀ i < m, h (i + 1) * g i * (h i)⁻¹ = 1) ∧
    (∀ β : BraidGroup n, β ≠ 1 → exponentSum n β = 1 → ∀ L : List (Cell n), β = surface L → 2 ≤ L.length) ∧
    ((σ 0 : BraidGroup 2) * (σ 1)⁻¹) ^ 3 = surface [(1, 0, true), (σ 1 ^ 2, 0, false)] :=
  ⟨stokes, ⟨fun _ => rfl, fun β x => MulAut.conjNormal_apply β x, feedback_injective n⟩, fun _ _ ρ => flat_iff ρ,
    fun _ _ g m => closes_iff_frames g m, fun _ h1 h0 L hL => two_cells_le h1 h0 L hL, core_two_cells⟩

end QOU.BraidsAndKnots.ExchangeStokes
