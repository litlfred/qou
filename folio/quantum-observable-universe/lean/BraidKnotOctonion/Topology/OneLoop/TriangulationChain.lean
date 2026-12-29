import BraidKnotOctonion.Topology.OneLoop.TriangulationRelabel
import BraidKnotOctonion.Topology.OneLoop.ZeroTwoTriangulationCurve

/-!
# The 1-loop invariant along a chain of moves of ideal triangulations

`CuspedSolution A` is an ideal triangulation of an oriented manifold with one cusp, with a solution of the gluing
equations of the edges and of a closed curve. The shape parameters are units of the commutative ring `A`.
`CuspedSolution.Move` is one 2–3 move, one 0–2 move, a new numbering, or an isotopy of the curve.

* `CuspedSolution.hasOneLoop_iff_of_eqvGen`: the 1-loop invariant has the same values, up to the sign, for two
  solutions that a chain of moves joins, in either direction.
* `CuspedSolution.exists_oneLoop_eq`: the 1-loop invariants of Dimofte and Garoufalidis, for any choices, are equal up
  to a factor with square `1`.

Garoufalidis and Yoon (arXiv 2411.03801, Theorem 1.1) use this together with a theorem of Kalelkar, Schleimer and
Segerman (arXiv 2405.03539): 2–3 and 0–2 moves join any two essential ideal triangulations. That theorem is not proved
here. The chain of moves is a hypothesis.
-/

set_option autoImplicit false

namespace OneLoopTorsion

open Finset QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing OneLoop

variable {A : Type*} [CommRing A]

section Meridian

variable {n : ℕ} (T : Triangulation n)

theorem isFlattening_reverse {L : Loop T.gluing} {f : Fin n × Fin 3 → ℤ} (h : IsFlattening T L f) :
    IsFlattening T (L.reverse T.wellFormed) f := by
  refine ⟨h.tet, h.edge, ?_⟩
  simp only [curveRow_reverse, Pi.neg_apply, neg_mul, sum_neg_distrib, h.curve, neg_zero]

/-- The values of the 1-loop invariant, by the flattenings of the triangulation. -/
theorem triangulationValue_iff_twiceOneLoop {x : Fin n × Fin 3 → Aˣ} (hx : OneLoop.IsShape x)
    (he : ∀ I, Solves x (edgeRow T I)) (L : Loop T.gluing) (hL : Solves x (curveRow T L)) (I₀ : Fin n) (v : A) :
    TriangulationValue T x L I₀ v ↔
      ∃ f, IsFlattening T L f ∧ ∃ ε : ℤˣ, twiceOneLoop T x (fun _ => 0) I₀ L f = ((ε : ℤ) : A) * v :=
  hasValue_triangulationDatum_iff T hx he L hL I₀ v

/-- **An isotopy of the curve, or the opposite direction,** keeps the values. -/
theorem triangulationValue_meridian {x : Fin n × Fin 3 → Aˣ} (hx : OneLoop.IsShape x)
    (he : ∀ I, Solves x (edgeRow T I)) {L L' : Loop T.gluing} (hL : Solves x (curveRow T L))
    (hL' : Solves x (curveRow T L')) (h : SameMeridian T L L') (I₀ : Fin n) (v : A) :
    TriangulationValue T x L I₀ v ↔ TriangulationValue T x L' I₀ v := by
  rw [triangulationValue_iff_twiceOneLoop T hx he L hL, triangulationValue_iff_twiceOneLoop T hx he L' hL']
  rcases h with h | h
  · constructor
    · rintro ⟨f, hf, ε, e⟩
      exact ⟨f, hf.isotopic T (h.symm _ _), ε, (twiceOneLoop_isotopic T x _ I₀ h f).trans e⟩
    · rintro ⟨f, hf, ε, e⟩
      exact ⟨f, hf.isotopic T h, ε, (twiceOneLoop_isotopic T x _ I₀ h f).symm.trans e⟩
  · have e1 : ∀ f, twiceOneLoop T x (fun _ => 0) I₀ L' f = -twiceOneLoop T x (fun _ => 0) I₀ L f := fun f =>
      (twiceOneLoop_isotopic T x _ I₀ h f).trans (twiceOneLoop_reverse T x _ I₀ L f)
    constructor
    · rintro ⟨f, hf, ε, e⟩
      refine ⟨f, (isFlattening_reverse T hf).isotopic T (h.symm _ _), -ε, ?_⟩
      rw [e1, e]
      push_cast
      ring
    · rintro ⟨f, hf, ε, e⟩
      refine ⟨f, (hf.isotopic T h).of_reverse T, -ε, ?_⟩
      rw [e1] at e
      push_cast
      linear_combination -e

end Meridian

variable (A) in
/-- **An ideal triangulation with one cusp and a solution** of the gluing equations of the edges and of a closed
curve. -/
structure CuspedSolution where
  /-- The number of tetrahedra. -/
  size : ℕ
  /-- The triangulation. -/
  tri : Triangulation size
  /-- The shape parameters. -/
  shape : Fin size × Fin 3 → Aˣ
  isShape : OneLoop.IsShape shape
  edges : ∀ I, Solves shape (edgeRow tri I)
  /-- The closed curve. -/
  loop : Loop tri.gluing
  curve : Solves shape (curveRow tri loop)

namespace CuspedSolution

/-- **One move**, for the triangulation, the solution and the curve. -/
inductive Move : CuspedSolution A → CuspedSolution A → Prop
  | twoThree (S S' : CuspedSolution A) {K : Type} [Fintype K] [DecidableEq K] (j : K ⊕ Fin 2 ≃ Fin S.size)
      (j' : K ⊕ Fin 3 ≃ Fin S'.size) (h : IsTwoThree S.tri.gluing S'.tri.gluing j j')
      (hK : ∀ k q, S'.shape (j' (.inl k), q) = S.shape (j (.inl k), q))
      (ht : TwoThree (fun i q => S.shape (j (.inr i), q)) fun l q => S'.shape (j' (.inr l), q))
      (hL : SameCurve j j' S.loop.count S'.loop.count) : Move S S'
  | zeroTwo (S S' : CuspedSolution A) {K : Type} [Fintype K] [DecidableEq K] (j : K ≃ Fin S.size)
      (j' : K ⊕ Fin 2 ≃ Fin S'.size) (h : IsZeroTwo S.tri.gluing S'.tri.gluing j j')
      (hK : ∀ k q, S'.shape (j' (.inl k), q) = S.shape (j k, q))
      (hL : SameCurveOpen j j' S.loop.count S'.loop.count) : Move S S'
  | relabel (S S' : CuspedSolution A) (κ : Fin S'.size ≃ Fin S.size) (ρ : Fin S'.size → Equiv.Perm (Fin 4))
      (r : Fin S'.size → Fin 3) (h : IsRelabel S.tri.gluing S'.tri.gluing κ ρ r)
      (hx : ∀ i q, S'.shape (i, q) = S.shape (κ i, q + r i))
      (hL : ∀ s, S.loop.count (relabelSide κ ρ s) = S'.loop.count s) : Move S S'
  | meridian (S : CuspedSolution A) (L : Loop S.tri.gluing) (hL : Solves S.shape (curveRow S.tri L))
      (h : SameMeridian S.tri S.loop L) : Move S { S with loop := L, curve := hL }

/-- **The 1-loop invariant is `v`, up to the sign**, for some flattening. The factor `1/2` is left out. -/
def HasOneLoop (S : CuspedSolution A) (v : A) : Prop := ∃ I₀, TriangulationValue S.tri S.shape S.loop I₀ v

theorem hasOneLoop_iff_twiceOneLoop (S : CuspedSolution A) (v : A) : S.HasOneLoop v ↔
    ∃ I₀ f, IsFlattening S.tri S.loop f ∧ ∃ ε : ℤˣ,
      twiceOneLoop S.tri S.shape (fun _ => 0) I₀ S.loop f = ((ε : ℤ) : A) * v :=
  exists_congr fun I₀ => triangulationValue_iff_twiceOneLoop S.tri S.isShape S.edges S.loop S.curve I₀ v

/-- **One move keeps the values of the 1-loop invariant.** -/
theorem Move.hasOneLoop_iff {S S' : CuspedSolution A} (h : Move S S') (v : A) :
    S.HasOneLoop v ↔ S'.HasOneLoop v := by
  cases h with
  | twoThree _ j j' h hK ht hL =>
    have key := fun I₀ I₁ => h.triangulationValue_iff S'.isShape hK ht hL I₀ I₁ v
    exact ⟨fun ⟨I, hI⟩ => ⟨j' (.inr 0), (key _ _).1 hI⟩, fun ⟨I, hI⟩ => ⟨j (.inr 0), (key _ _).2 hI⟩⟩
  | zeroTwo _ j j' h hK hL =>
    have key := fun I₀ I₁ => h.triangulationValue_iff S.isShape S'.isShape S'.edges hK hL I₀ I₁ v
    obtain ⟨a, -⟩ := h.outer 0 (0, 2) (Or.inl rfl)
    exact ⟨fun ⟨I, hI⟩ => ⟨j' (.inr 0), (key _ _).1 hI⟩, fun ⟨I, hI⟩ => ⟨j a.1, (key _ _).2 hI⟩⟩
  | relabel _ κ ρ r h hx hL =>
    have key := fun I₀ I₁ => h.triangulationValue_iff S.isShape S'.isShape hx hL I₀ I₁ v
    exact ⟨fun ⟨I, hI⟩ => ⟨κ.symm I, (key _ _).1 hI⟩, fun ⟨I, hI⟩ => ⟨κ I, (key _ _).2 hI⟩⟩
  | meridian L hL h =>
    exact exists_congr fun I₀ => triangulationValue_meridian S.tri S.isShape S.edges S.curve hL h I₀ v

/-- **The 1-loop invariant does not change along a chain of moves**, in either direction. -/
theorem hasOneLoop_iff_of_eqvGen {S S' : CuspedSolution A} (h : Relation.EqvGen Move S S') (v : A) :
    S.HasOneLoop v ↔ S'.HasOneLoop v := by
  induction h with
  | rel _ _ h => exact h.hasOneLoop_iff v
  | refl => exact Iff.rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih ih' => exact ih.trans ih'

/-- **The 1-loop invariants of two ideal triangulations that a chain of 2–3 and 0–2 moves joins are equal**, up to a
factor with square `1`. The choices `c`, `c'` of the quad types, of the edges that are left out, and of the
flattenings are arbitrary. -/
theorem exists_oneLoop_eq [Invertible (2 : A)] {S S' : CuspedSolution A} (h : Relation.EqvGen Move S S')
    (c : Choice S.tri) (c' : Choice S'.tri) (hc : c.loop = S.loop) (hc' : c'.loop = S'.loop) :
    ∃ u : A, u * u = 1 ∧ oneLoop S'.tri S'.shape c' = u * oneLoop S.tri S.shape c := by
  have hS : Solves S.shape (curveRow S.tri c.loop) := hc ▸ S.curve
  have hS' : Solves S'.shape (curveRow S'.tri c'.loop) := hc' ▸ S'.curve
  let b : Choice S.tri := { c with quad := fun _ => 0 }
  obtain ⟨u₁, h₁, e₁⟩ := dimofte_garoufalidis_theorem_1_3 S.tri S.isShape S.edges c b hS
    (Or.inl (Relation.EqvGen.refl _))
  have hv : S.HasOneLoop (twiceOneLoop S.tri S.shape (fun _ => 0) c.omitted S.loop c.flat) :=
    (S.hasOneLoop_iff_twiceOneLoop _).2 ⟨c.omitted, c.flat, hc ▸ c.isFlattening, 1, by simp⟩
  obtain ⟨I₀, f, hf, ε, e⟩ := (S'.hasOneLoop_iff_twiceOneLoop _).1 ((hasOneLoop_iff_of_eqvGen h _).1 hv)
  let b' : Choice S'.tri := ⟨fun _ => 0, I₀, c'.loop, c'.primitive, f, hc'.symm ▸ hf⟩
  obtain ⟨u₂, h₂, e₂⟩ := dimofte_garoufalidis_theorem_1_3 S'.tri S'.isShape S'.edges b' c' hS'
    (Or.inl (Relation.EqvGen.refl _))
  have e₃ : oneLoop S'.tri S'.shape b' = ((ε : ℤ) : A) * oneLoop S.tri S.shape b := by
    change ⅟2 * twiceOneLoop S'.tri S'.shape (fun _ => 0) I₀ c'.loop f =
      _ * (⅟2 * twiceOneLoop S.tri S.shape (fun _ => 0) c.omitted c.loop c.flat)
    rw [hc, hc', e]
    ring
  refine ⟨u₂ * ((ε : ℤ) : A) * u₁, ?_, by rw [e₂, e₃, e₁]; ring⟩
  linear_combination ((ε : ℤ) : A) * ((ε : ℤ) : A) * u₁ * u₁ * h₂ + u₁ * u₁ * sign_mul_self (A := A) ε + h₁

end CuspedSolution

end OneLoopTorsion
