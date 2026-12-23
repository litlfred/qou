import QOU.Core.OctahedralCollapse

/-!
# QOU.Core.CrushedPaths — reading the face pairings of a collapse

Crushing glues a face of a kept tetrahedron to the first kept face reached by crossing crushed
tetrahedra (`Crushing.glue`), a definition by a search. Here is the tool to compute it. A `Path`
leads from a face to a face through crushed tetrahedra, one crossing at a time, with its vertex
correspondence. **A path between faces of kept tetrahedra gives the glued face and the
correspondence** (`Crushing.Path.target_eq`).

For the collapse of a knot diagram the same is said in corners (`Diagram.Through`): to pass a
removed corner it is enough to know one crushed edge `{a, b}` of it, and the transposition is
`(a b)`; `Diagram.Through.glue_partner` and `Diagram.Through.glue_perm` read off the collapsed
gluing. Finite combinatorics; no ring.
-/

set_option autoImplicit false

namespace QOU.Core.CrushedGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.InvolutionReturn

namespace Crushing

variable {n : ℕ} {G : Gluing n} (C : Crushing G) (hG : G.WellFormed)

/-- **A path through crushed tetrahedra** from the face `x`, with its vertex correspondence. -/
inductive Path (x : Fin n × Fin 4) : Fin n × Fin 4 → (Fin 4 → Fin 4) → Prop
  /-- Cross the face `x`. -/
  | cross : Path x (cross G x) (G.perm x.1 x.2)
  /-- Pass a crushed tetrahedron and cross its other face. -/
  | step {y : Fin n × Fin 4} {σ : Fin 4 → Fin 4} : Path x y σ → C.kept y.1 = false →
      Path x (Crushing.cross G (C.pass y))
        (G.perm y.1 (C.fold y.1 y.2) ∘ C.fold y.1 ∘ σ)

variable {C}

/-- A path is a run that passes crushed tetrahedra only. -/
theorem Path.exists_run {x y : Fin n × Fin 4} {σ : Fin 4 → Fin 4} (h : C.Path x y σ) :
    ∃ j, run (Crushing.cross G) C.pass j x = y ∧ C.carry j x = σ ∧
      ∀ i < j, C.kept (run (Crushing.cross G) C.pass i x).1 = false := by
  induction h with
  | cross => exact ⟨0, rfl, rfl, fun i hi => absurd hi (Nat.not_lt_zero i)⟩
  | @step y σ _ hy ih =>
    obtain ⟨j, h1, h2, h3⟩ := ih
    refine ⟨j + 1, by rw [run_succ, h1], ?_, fun i hi => ?_⟩
    · funext m; rw [carry_succ, h1, h2]; rfl
    · rcases Nat.lt_succ_iff_lt_or_eq.1 hi with h | rfl
      · exact h3 i h
      · rw [h1]; exact hy

/-- The faces on a path from a kept tetrahedron survive. -/
theorem Path.good {x y : Fin n × Fin 4} {σ : Fin 4 → Fin 4} (h : C.Path x y σ)
    (hx : C.Stop x) : C.good y := by
  induction h with
  | cross => exact C.good_partner _ _ (C.good_kept _ _ hx)
  | step _ _ ih => exact C.good_partner _ _ (C.good_fold _ _ ih)

/-- **A path between kept faces computes the crushed gluing.** -/
theorem Path.target_eq {x y : Fin n × Fin 4} {σ : Fin 4 → Fin 4} (h : C.Path x y σ)
    (hx : C.Stop x) (hy : C.Stop y) :
    C.target hG x hx = y ∧ C.carry (C.len hG x hx) x = σ := by
  obtain ⟨j, h1, h2, h3⟩ := h.exists_run
  have hj : C.len hG x hx = j := (Nat.find_eq_iff _).2 ⟨by rw [h1]; exact hy, fun i hi h4 => by
    have h5 := h3 i hi
    rw [show C.kept (run (Crushing.cross G) C.pass i x).1 = true from h4] at h5
    exact Bool.noConfusion h5⟩
  refine ⟨?_, by rw [hj, h2]⟩
  change run (Crushing.cross G) C.pass (C.len hG x hx) x = y
  rw [hj, h1]

end Crushing

end QOU.Core.CrushedGluing

namespace QOU.Core.OctahedralGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.CrushedGluing

namespace Diagram

variable {N : ℕ} (D : Diagram N) (s : Fin N × Fin 4)

/-- **A path of corners through removed corners**, from the face `p.2` of the corner `p.1`: a
removed corner with the crushed edge `{a, b}` is passed by the transposition `(a b)`. -/
inductive Through (p : (Fin N × Fin 4) × Fin 4) :
    (Fin N × Fin 4) × Fin 4 → (Fin 4 → Fin 4) → Prop
  /-- Cross the face `p`. -/
  | cross : Through p (D.cornerPartner p.1 p.2) (D.cornerPerm p.1 p.2)
  /-- Pass a removed corner and cross its other face. -/
  | step {q : (Fin N × Fin 4) × Fin 4} {σ : Fin 4 → Fin 4} (a b : Fin 4) : Through p q σ →
      D.CrushedEdge s q.1 a b →
      Through p (D.cornerPartner q.1 (Equiv.swap a b q.2))
        (D.cornerPerm q.1 (Equiv.swap a b q.2) ∘ Equiv.swap a b ∘ σ)

variable {D s}

/-- Paths compose at a removed corner. -/
theorem Through.trans {p q r : (Fin N × Fin 4) × Fin 4} {σ τ : Fin 4 → Fin 4} {a b : Fin 4}
    (h : D.Through s p q σ) (hq : D.CrushedEdge s q.1 a b)
    (h' : D.Through s (q.1, Equiv.swap a b q.2) r τ) :
    D.Through s p r (τ ∘ Equiv.swap a b ∘ σ) := by
  induction h' with
  | cross => exact h.step a b hq
  | step c d _ hr ih => exact ih.step c d hr

variable [∀ x a b, Decidable (D.CrushedEdge s x a b)]

/-- A corner is kept exactly when it has no crushed edge. -/
theorem Collapsible.kept_iff (h : D.Collapsible s) (x : Fin N × Fin 4) :
    h.crushing.kept (finProdFinEquiv x) = true ↔ ¬ ∃ a b, D.CrushedEdge s x a b := by
  change decide (¬ ∃ a b, D.CrushedEdge s (finProdFinEquiv.symm (finProdFinEquiv x)) a b) = true ↔ _
  rw [decide_eq_true_eq, Equiv.symm_apply_apply]

/-- A path of corners from a kept corner is a path of the crushing. -/
theorem Through.path (h : D.Collapsible s) {p q : (Fin N × Fin 4) × Fin 4} {σ : Fin 4 → Fin 4}
    (hp : ¬ ∃ a b, D.CrushedEdge s p.1 a b) (hq : D.Through s p q σ) :
    h.crushing.Path (finProdFinEquiv p.1, p.2) (finProdFinEquiv q.1, q.2) σ := by
  induction hq with
  | cross =>
    have := Crushing.Path.cross (C := h.crushing) (x := (finProdFinEquiv p.1, p.2))
    simpa only [Crushing.cross, octGluing, Equiv.symm_apply_apply] using this
  | @step q σ a b _ hr ih =>
    have hgood := ih.good ((h.kept_iff p.1).2 hp)
    have hk : h.crushing.kept (finProdFinEquiv q.1) = false :=
      Bool.eq_false_iff.2 fun h1 => (h.kept_iff q.1).1 h1 ⟨a, b, hr⟩
    have hf : h.crushing.fold (finProdFinEquiv q.1) = Equiv.swap a b := by
      letI : ∀ t a b, Decidable (h.edgeCrush.K t a b) := fun t a b =>
        inferInstanceAs (Decidable (D.CrushedEdge s (finProdFinEquiv.symm t) a b))
      have hK : h.edgeCrush.K (finProdFinEquiv q.1) a b := by
        change D.CrushedEdge s (finProdFinEquiv.symm (finProdFinEquiv q.1)) a b
        rwa [Equiv.symm_apply_apply]
      obtain ⟨a', b', hK', hs⟩ := h.edgeCrush.fold_eq ⟨a, b, hK⟩
      change h.edgeCrush.fold (finProdFinEquiv q.1) = _
      rw [hs]
      rcases h.edgeCrush.single _ q.2 hgood a b a' b' hK hK' with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · rfl
      · exact Equiv.swap_comm _ _
    have := ih.step hk
    simpa only [Crushing.cross, Crushing.pass, hf, octGluing, Equiv.symm_apply_apply] using this

variable (h : D.Collapsible s) {n' : ℕ} (e : Fin n' ≃ {t // h.crushing.kept t = true})

/-- **The collapsed gluing in corners.** If the tetrahedron `i` is the corner `x` and a path leads
from its face `f` to the face `g` of a corner `y` that stays, then `f` is glued to `g`, by the
correspondence of the path. -/
theorem Through.glue_eq {i i' : Fin n'} {x y : Fin N × Fin 4} {f g : Fin 4} {σ : Fin 4 → Fin 4}
    (hx : (e i).1 = finProdFinEquiv x) (hy : (e i').1 = finProdFinEquiv y)
    (hp : D.Through s (x, f) (y, g) σ) :
    (h.crushing.glue D.octGluing_wellFormed e).partner i f = (i', g) ∧
      (h.crushing.glue D.octGluing_wellFormed e).perm i f = σ := by
  have hkx : h.crushing.kept (finProdFinEquiv x) = true := hx ▸ (e i).2
  have hky : h.crushing.kept (finProdFinEquiv y) = true := hy ▸ (e i').2
  have hpath := hp.path h ((h.kept_iff x).1 hkx)
  have hface : h.crushing.face e i f = (finProdFinEquiv x, f) := Prod.ext hx rfl
  rw [show ((finProdFinEquiv (x, f).1, (x, f).2) : Fin (N * 4) × Fin 4) =
    h.crushing.face e i f from hface.symm] at hpath
  obtain ⟨h1, h2⟩ := hpath.target_eq D.octGluing_wellFormed (h.crushing.face_stop e i f) hky
  have h3 := congrArg Prod.fst h1
  have h4 := congrArg Prod.snd h1
  refine ⟨Prod.ext ?_ h4, h2⟩
  exact (Equiv.symm_apply_eq e).2 (Subtype.ext (h3.trans hy.symm))

end Diagram

end QOU.Core.OctahedralGluing
