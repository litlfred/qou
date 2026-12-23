import QOU.Transcendental.MathlibExt.SimplexGluing.Space
import QOU.Core.SimplexGluingCone
import QOU.Core.SimplexGluingHolonomy
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# SimplexGluing: straight segments

* `Point.exists_segment`: two points of a simplex, with the faces of too few vertices removed, are joined
  by a straight segment that varies continuously with its ends; so the simplex is contractible.
* `centres`: the barycentres of the faces.

Archimedean step: T3 `Point.exists_segment`
-/

set_option autoImplicit false

open unitInterval Topology Finset

namespace QOU.Core.SimplexGluing

variable {V : Type*} [Fintype V] [DecidableEq V] {c : ℕ}

/-- The point at time `t` of the segment from `p` to `q`. -/
noncomputable def Point.line (p q : Point V ℝ c) (t : I) : Point V ℝ c :=
  Point.mix (t : ℝ) (σ t) t.2.1 (σ t).2.1 (by simp) q p

/-- **Straight segments**: the segment is a path, moves with the vertices, stays in a face that contains
its ends, and the simplex is contractible. -/
theorem Point.exists_segment :
    (∀ p q : Point V ℝ c, ∃ γ : Path p q, ∀ t, γ t = p.line q t) ∧
    (∀ (p q : Point V ℝ c) (π : Equiv.Perm V) (t : I), (p.line q t).map π = (p.map π).line (q.map π) t) ∧
    (∀ (p q : Point V ℝ c) (k : V) (t : I), p.coord k = 0 → q.coord k = 0 →
      (p.line q t).coord k = 0) ∧
    (Nonempty (Point V ℝ c) → ContractibleSpace (Point V ℝ c)) := by
  have hco : ∀ i, Continuous fun p : Point V ℝ c => p.coord i := fun i =>
    (continuous_apply i).comp continuous_induced_dom
  have hline : ∀ q : Point V ℝ c, Continuous fun w : I × Point V ℝ c => w.2.line q w.1 := fun q =>
    continuous_induced_rng.2 (continuous_pi fun i =>
      ((continuous_subtype_val.comp continuous_fst).mul continuous_const).add
        ((continuous_subtype_val.comp (continuous_symm.comp continuous_fst)).mul
          ((hco i).comp continuous_snd)))
  have h0 : ∀ p q : Point V ℝ c, p.line q 0 = p := fun p q => Point.ext (funext fun i => by
    change ((0 : I) : ℝ) * _ + ((σ 0 : I) : ℝ) * _ = _
    simp)
  have h1 : ∀ p q : Point V ℝ c, p.line q 1 = q := fun p q => Point.ext (funext fun i => by
    change ((1 : I) : ℝ) * _ + ((σ 1 : I) : ℝ) * _ = _
    simp)
  refine ⟨fun p q => ⟨⟨⟨fun t => p.line q t, (hline q).comp (continuous_id.prodMk continuous_const)⟩,
    h0 p q, h1 p q⟩, fun _ => rfl⟩, fun _ _ _ _ => rfl, fun p q k t hp hq => ?_, fun ⟨q⟩ => ?_⟩
  · change (t : ℝ) * q.coord k + (σ t : ℝ) * p.coord k = 0
    rw [hp, hq, mul_zero, mul_zero, add_zero]
  · exact (contractible_iff_id_nullhomotopic _).2 ⟨q, ⟨⟨⟨_, hline q⟩, fun p => h0 p q, fun p => h1 p q⟩⟩⟩

/-- **The barycentres of the faces.** -/
noncomputable def centres (hc : 1 ≤ c) (hV : c ≤ Fintype.card V) : Centres V ℝ c := by
  have hne : ∀ S : Finset V, ∃ m : V → ℝ, (∀ i, 0 ≤ m i) ∧ (∑ i, m i = 1) ∧
      c ≤ (univ.filter fun i => m i ≠ 0).card ∧
      (c ≤ S.card → m = fun i => if i ∈ S then (S.card : ℝ)⁻¹ else 0) := by
    have key : ∀ S : Finset V, c ≤ S.card → (∀ i, 0 ≤ (if i ∈ S then (S.card : ℝ)⁻¹ else 0)) ∧
        (∑ i, (if i ∈ S then (S.card : ℝ)⁻¹ else 0) = 1) ∧
        c ≤ (univ.filter fun i => (if i ∈ S then (S.card : ℝ)⁻¹ else 0) ≠ 0).card := by
      intro S hS
      have hpos : (0 : ℝ) < S.card := by exact_mod_cast hc.trans hS
      refine ⟨fun i => by split_ifs <;> positivity, ?_, ?_⟩
      · rw [sum_ite_mem, univ_inter, sum_const, nsmul_eq_mul, mul_inv_cancel₀ hpos.ne']
      · refine hS.trans (card_le_card fun i hi => ?_)
        rw [mem_filter, if_pos hi]
        exact ⟨mem_univ _, (inv_pos.2 hpos).ne'⟩
    intro S
    by_cases hS : c ≤ S.card
    · exact ⟨_, (key S hS).1, (key S hS).2.1, (key S hS).2.2, fun _ => rfl⟩
    · have hu : c ≤ (univ : Finset V).card := hV
      exact ⟨_, (key _ hu).1, (key _ hu).2.1, (key _ hu).2.2, fun h => absurd h hS⟩
  choose m h1 h2 h3 h4 using hne
  refine ⟨fun S => ⟨m S, h1 S, h2 S, h3 S⟩, fun S hS => ?_, fun S π hS => ?_⟩
  · have hpos : (0 : ℝ) < S.card := by exact_mod_cast hc.trans hS
    ext i
    rw [Point.mem_supp]
    dsimp only
    rw [h4 S hS]
    dsimp only
    split_ifs with hi
    · exact ⟨fun _ => hi, fun _ => (inv_pos.2 hpos).ne'⟩
    · exact ⟨fun h => absurd rfl h, fun h => absurd h hi⟩
  · refine Point.ext (funext fun i => ?_)
    change m S (π.symm i) = m (S.map π.toEmbedding) i
    rw [h4 S hS, h4 _ (hS.trans_eq (card_map _).symm), card_map]
    simp only [mem_map_equiv]

end QOU.Core.SimplexGluing
