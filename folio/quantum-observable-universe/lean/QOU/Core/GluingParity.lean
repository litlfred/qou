import Mathlib.Data.Sym.Sym2
import MathlibExt.SignedMatching
import QOU.Core.AngledGluingCorner
import QOU.Core.GluingPieces

/-!
# A parity on the closed normal surfaces of a gluing

Let `A` be a set of edges of a gluing that meets every face in none or two edges. It is the set of
edges cut by a closed surface made of triangles and quadrilaterals, with at most one of them in each
tetrahedron. The flags in `A` are the corners of this surface, with a direction. They have three
perfect matchings: `flip` changes the direction, `across` goes through the face `(i, k)`, and
`other` goes to the other corner in this face. The relative signs of the three matchings multiply to
`1`. For the first two this is a product over the edges in `A`, and for the other pairs a product
over the faces and over the tetrahedra, where every factor is `1`.

`prod_edges_eq_one` is the resulting relation between signs at the edges. For signs that come from
a triangulated 3-manifold it is Wu's relation `χ(S) = w₁(S)²` for the surface.
-/

set_option autoImplicit false

namespace QOU.Core.AngledGluing

open QOU.Core.IdealGluingCombinatorics MathlibExt.SignedMatching

variable {n : ℕ} {G : Gluing n}

/-- The same edge, in the other direction. -/
def flip (φ : Flag n) : Flag n := (φ.1, φ.2.2, φ.2.1)

/-- The same edge and face, seen from the other side of the face. -/
def across (G : Gluing n) (φ : Flag n) : Flag n :=
  ((G.partner φ.1 φ.2.1).1, G.perm φ.1 φ.2.1 φ.2.1, G.perm φ.1 φ.2.1 φ.2.2)

theorem flip_flip (φ : Flag n) : flip (flip φ) = φ := rfl

theorem flip_across (φ : Flag n) : flip (across G φ) = G.next φ := rfl

theorem flip_next (φ : Flag n) : flip (G.next φ) = across G φ := rfl

theorem exitFace_across (h : G.WellFormed) (φ : Flag n) :
    exitFace (across G φ) = G.partner φ.1 φ.2.1 := Prod.ext rfl (h.2.2.1 _ _)

theorem across_across (h : G.WellFormed) (φ : Flag n) : across G (across G φ) = φ := by
  have o := h.2.2.1 φ.1 φ.2.1
  have q := h.2.2.2.1 φ.1 φ.2.1
  have r := h.2.1 φ.1 φ.2.1
  rw [← o] at q r
  simp only [across, q, r]

theorem next_flip_next (h : G.WellFormed) (φ : Flag n) : G.next (flip (G.next φ)) = flip φ := by
  rw [flip_next, ← flip_across, across_across h]

theorem units_neg_ne : ∀ u : ℤˣ, -u ≠ u := by decide

/-- **The parity on a closed normal surface.** -/
theorem prod_edges_eq_one (h : G.WellFormed) {A : Flag n → Bool}
    (hB : ∀ i, IsPiece fun k l => A (i, k, l)) (hN : ∀ φ, A φ = true → A (G.next φ) = true)
    {t : Flag n → ℤˣ} (ht : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → t (flip φ) = -t φ)
    (ht' : ∀ (i : Fin n) (k l : Fin 4), k ≠ l →
      t (i, k, l) * t (i, l, rotFace k l) * t (i, rotFace k l, k) = 1)
    {η : Fin n × Fin 4 → ℤˣ} (hη : ∀ i k, η (G.partner i k) = -η (i, k))
    {H : Flag n → Prop} [DecidablePred H] (H1 : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → (H (flip φ) ↔ ¬H φ))
    (H2 : ∀ φ, H (G.next φ) ↔ H φ) {Q : Type*} [DecidableEq Q] (q : Flag n → Q)
    (hq : ∀ φ ψ, q φ = q ψ ↔ ∃ k : ℕ, G.next^[k] φ = ψ) :
    ∏ c ∈ (Finset.univ.filter fun φ => A φ = true ∧ H φ).image q,
      -∏ φ with (A φ = true ∧ H φ) ∧ q φ = c, -(η (exitFace φ) * t φ) = 1 := by
  have hne : ∀ φ, A φ = true → φ.2.1 ≠ φ.2.2 := fun ⟨i, k, l⟩ hφ e => by
    change k = l at e
    subst e
    exact absurd (hφ.symm.trans ((hB i).1 k)) (by decide)
  have hflip : ∀ φ, A φ = true → A (flip φ) = true := fun ⟨i, k, l⟩ hφ =>
    ((hB i).2.1 l k).trans hφ
  have hacr : ∀ φ, A φ = true → A (across G φ) = true := fun φ hφ => hflip _ (hN φ hφ)
  let oth : Flag n → Flag n := fun φ => (φ.1, φ.2.1, other (fun k l => A (φ.1, k, l)) φ.2.1 φ.2.2)
  let d : Flag n → ℤˣ := fun φ => dirSign (fun k l => A (φ.1, k, l)) φ.2.1 φ.2.2
  have hc : ∀ φ (hφ : A φ = true), _ := fun φ hφ => (hB φ.1).corner (k := φ.2.1) (l := φ.2.2) hφ
  -- crossing a face reverses the direction of the side in it
  have hrot : ∀ φ, A φ = true → (A (φ.1, φ.2.1, rotFace φ.2.1 φ.2.2) = true ↔
      ¬A ((across G φ).1, (across G φ).2.1, rotFace (across G φ).2.1 (across G φ).2.2) = true) :=
      fun φ hφ => by
    have e : ((across G φ).1, (across G φ).2.1, rotFace (across G φ).2.1 (across G φ).2.2) =
        across G (φ.1, φ.2.1, rotFace φ.2.1 (rotFace φ.2.1 φ.2.2)) := by
      simp only [across]
      rw [rotFace_perm h _ _ _ _ (hne φ hφ)]
    have e' : A (across G (φ.1, φ.2.1, rotFace φ.2.1 (rotFace φ.2.1 φ.2.2))) =
        A (φ.1, φ.2.1, rotFace φ.2.1 (rotFace φ.2.1 φ.2.2)) := by
      rw [Bool.eq_iff_iff]
      exact ⟨fun a => by have := hacr _ a; rwa [across_across h] at this, hacr _⟩
    rw [e, e']
    have := (hB φ.1).2.2 φ.2.1 φ.2.2 hφ
    change A (φ.1, φ.2.1, _) = !A (φ.1, φ.2.1, _) at this
    rw [this]
    cases A (φ.1, φ.2.1, rotFace φ.2.1 φ.2.2) <;> simp
  let S := {φ : Flag n // A φ = true}
  let M₁ : S → S := fun x => ⟨across G x.1, hacr _ x.2⟩
  let M₂ : S → S := fun x => ⟨flip x.1, hflip _ x.2⟩
  let M₃ : S → S := fun x => ⟨oth x.1, (hc x.1 x.2).1⟩
  have m1 : ∀ x, M₁ (M₁ x) = x := fun x => Subtype.ext (across_across h _)
  have m2 : ∀ x, M₂ (M₂ x) = x := fun x => rfl
  have m3 : ∀ x, M₃ (M₃ x) = x := fun x => Subtype.ext
    (Prod.ext rfl (Prod.ext rfl (hc x.1 x.2).2.1))
  let o₁ : S → ℤˣ := fun x => η (exitFace x.1)
  let o₂ : S → ℤˣ := fun x => t x.1
  let o₃ : S → ℤˣ := fun x => d x.1
  have p1 : ∀ x, o₁ (M₁ x) = -o₁ x := fun x => by
    change η (exitFace (across G x.1)) = _
    rw [exitFace_across h, hη]
    rfl
  have p2 : ∀ x, o₂ (M₂ x) = -o₂ x := fun x => ht x.1 (hne _ x.2)
  have p3 : ∀ x, o₃ (M₃ x) = -o₃ x := fun x => (hc x.1 x.2).2.2.1
  have d1 : ∀ x : S, d x.1 = 1 ↔ A (x.1.1, x.1.2.1, rotFace x.1.2.1 x.1.2.2) = true := fun x => by
    simp only [d, dirSign]
    exact ite_eq_left_iff.trans ⟨fun e => by_contra fun a => absurd (e a) (by decide),
      fun a b => absurd a b⟩
  have d2 : ∀ x, d (M₁ x).1 = 1 ↔ ¬d x.1 = 1 := fun x => by
    rw [d1, d1, hrot _ x.2, not_not]
  have d3 : ∀ x, d (M₃ x).1 = 1 ↔ ¬d x.1 = 1 := fun x => by
    have := p3 x
    change d (M₃ x).1 = -d x.1 at this
    rw [this]
    rcases Int.units_eq_one_or (d x.1) with e | e <;> rw [e] <;> decide
  have bnot : ∀ {a b : Bool}, a = !b → (a = true ↔ ¬b = true) := by decide
  -- the edges
  obtain ⟨a, a1, a2, a3⟩ := exists_intertwiner_fibers (M := M₁) (M' := M₂) m1 m2 p1 p2
    (Z := fun x => H x.1) (fun x => by
      change H (flip (G.next x.1)) ↔ _
      rw [H1 _ (hne _ (hN _ x.2)), H2]) (fun x => H1 _ (hne _ x.2)) (fun x => q x.1)
    fun x y _ _ => by
      have it : ∀ k : ℕ, ((M₂ ∘ M₁)^[k] x).1 = G.next^[k] x.1 := fun k =>
        (Function.Semiconj.iterate_right (f := Subtype.val) (ga := M₂ ∘ M₁) (gb := G.next)
          (fun _ => rfl) k) x
      rw [hq]
      exact exists_congr fun k => by rw [← it, Subtype.ext_iff]
  -- the tetrahedra
  obtain ⟨b, b1, b2, b3⟩ := exists_intertwiner_fibers (M := M₂) (M' := M₃) m2 m3 p2 p3
    (Z := fun x => half (fun k l => A (x.1.1, k, l)) x.1.2.1 x.1.2.2 = true)
    (fun x => bnot (hc x.1 x.2).2.2.2.1) (fun x => bnot (hc x.1 x.2).2.2.2.2) (fun x => x.1.1)
    fun x y hx hy => by
      have it : ∀ k : ℕ, ((M₃ ∘ M₂)^[k] x).1 =
          (x.1.1, (pieceStep fun k l => A (x.1.1, k, l))^[k] x.1.2) := fun k => by
        induction k with
        | zero => rfl
        | succ k ih =>
          rw [Function.iterate_succ_apply', Function.iterate_succ_apply']
          change oth (flip _) = _
          rw [ih]
          rfl
      constructor
      · intro e
        obtain ⟨⟨i, k, l⟩, hx'⟩ := x
        obtain ⟨⟨j, k', l'⟩, hy'⟩ := y
        change i = j at e
        subst e
        obtain ⟨m, hm⟩ := (hB i).connected hx' hy' hx hy
        exact ⟨m, Subtype.ext ((it m).trans (by rw [hm]))⟩
      · rintro ⟨k, rfl⟩
        exact (congrArg Prod.fst (it k)).symm
  have b4 : Equiv.Perm.sign b = 1 := by
    rw [b3]
    refine Finset.prod_eq_one fun i hi => ?_
    obtain ⟨⟨⟨i', k, l⟩, hx⟩, -, e⟩ := Finset.mem_image.1 hi
    change i' = i at e
    subst e
    rw [neg_eq_iff_eq_neg, ← (hB i').prod_half hx (τ := fun k l => t (i', k, l))
      (fun k l hkl => ht (i', k, l) hkl) (ht' i'), ← Finset.prod_filter]
    refine Finset.prod_bij' (fun x _ => x.1.2) (fun u hu => ⟨(i', u), (Finset.mem_filter.1 hu).2.1⟩)
      (fun x hx => ?_) (fun u hu => ?_) (fun x hx => ?_) (fun _ _ => rfl) fun x hx => ?_
    · obtain ⟨⟨j, u⟩, hu⟩ := x
      obtain ⟨-, h1, h2⟩ := Finset.mem_filter.1 hx
      change j = i' at h2
      subst h2
      exact Finset.mem_filter.2 ⟨Finset.mem_univ _, hu, h1⟩
    · exact Finset.mem_filter.2 ⟨Finset.mem_univ _, (Finset.mem_filter.1 hu).2.2, rfl⟩
    · exact Subtype.ext (Prod.ext (Finset.mem_filter.1 hx).2.2.symm rfl)
    · obtain ⟨⟨j, u⟩, hu⟩ := x
      obtain ⟨-, h1, h2⟩ := Finset.mem_filter.1 hx
      change j = i' at h2
      subst h2
      rfl
  -- the faces
  have hcomm : ∀ x, (M₃ (M₁ (M₃ (M₁ x)))) = x := fun x => by
    have e : M₁ (M₃ (M₁ x)) = M₃ x := by
      refine Subtype.ext ?_
      change across G (oth (across G x.1)) = oth x.1
      have r := hrot x.1 x.2
      have hv := hne _ x.2
      have e1 : oth (across G x.1) = across G (oth x.1) := by
        change ((across G x.1).1, (across G x.1).2.1, other _ (across G x.1).2.1
          (across G x.1).2.2) = _
        by_cases a : A (x.1.1, x.1.2.1, rotFace x.1.2.1 x.1.2.2) = true
        · have a' := r.1 a
          simp only [other, if_neg a', oth, if_pos a]
          simp only [across]
          rw [rotFace_perm h _ _ _ _ hv, rotFace_perm h _ _ _ _ (rotFace_ne _ _
            (rotFace_ne _ _ hv).1).1, rotFace_rotFace_rotFace]
        · have a' := not_not.1 (mt r.2 a)
          simp only [other, if_pos a', oth, if_neg a]
          simp only [across]
          rw [rotFace_perm h _ _ _ _ hv]
      rw [e1, across_across h]
    rw [e, m3]
  have hface : ∀ x : S, exitFace (M₃ (M₁ x)).1 = G.partner x.1.1 x.1.2.1 := fun x =>
    exitFace_across h x.1
  have huniq : ∀ x y : S, d x.1 = 1 → d y.1 = 1 → exitFace x.1 = exitFace y.1 → x = y := by
    rintro ⟨⟨i, k, l⟩, hx⟩ ⟨⟨i', k', l'⟩, hy⟩ dx dy e
    simp only [exitFace, Prod.mk.injEq] at e
    obtain ⟨rfl, rfl⟩ := e
    rw [d1] at dx dy
    have u := (hB i).2.2 k l hx
    have u' := (hB i).2.2 k l' hy
    have three : ∀ k l l' : Fin 4, k ≠ l → k ≠ l' → l' = l ∨ l' = rotFace k l ∨
        l' = rotFace k (rotFace k l) := by decide
    rcases three k l l' (hne _ hx) (hne _ hy) with rfl | rfl | rfl
    · rfl
    · change A (i, k, _) = !A (i, k, _) at u
      rw [dx, dy] at u
      exact absurd u (by decide)
    · change A (i, k, _) = !A (i, k, _) at u
      rw [dx, hy] at u
      exact absurd u (by decide)
  let N : S → S := M₃ ∘ M₁
  have hN2 : ∀ x, N (N x) = x := hcomm
  have hZN : ∀ x, d (N x).1 = 1 ↔ d x.1 = 1 := fun x =>
    (d3 _).trans ((not_congr (d2 _)).trans not_not)
  let f : S → Sym2 (Fin n × Fin 4) := fun x => s(exitFace x.1, G.partner x.1.1 x.1.2.1)
  have fN : ∀ x, f (N x) = f x := fun x => by
    have e : f (N x) = s(exitFace (N x).1,
      G.partner (exitFace (N x).1).1 (exitFace (N x).1).2) := rfl
    rw [e, show exitFace (N x).1 = _ from hface x, h.2.1, Sym2.eq_swap]
    rfl
  have hf : ∀ x y, d x.1 = 1 → d y.1 = 1 → f x = f y → y = x ∨ y = N x := fun x y hx hy e => by
    rcases Sym2.eq_iff.1 e with ⟨e, -⟩ | ⟨-, e⟩
    · exact .inl (huniq _ _ hx hy e).symm
    · exact .inr (huniq _ _ ((hZN x).2 hx) hy ((hface x).trans e)).symm
  obtain ⟨c, c1, c2, c3⟩ := exists_intertwiner_fibers (M := M₁) (M' := M₃) m1 m3 p1 p3
    (Z := fun x => d x.1 = 1) d2 d3 f fun x y hx hy => by
      constructor
      · intro e
        rcases hf x y hx hy e with rfl | rfl
        · exact ⟨0, rfl⟩
        · exact ⟨1, rfl⟩
      · rintro ⟨k, rfl⟩
        clear hy
        induction k with
        | zero => rfl
        | succ k ih =>
          rw [Function.iterate_succ_apply', ih]
          exact (fN _).symm
  have c4 : Equiv.Perm.sign c = 1 := by
    rw [c3]
    refine Finset.prod_eq_one fun u hu => ?_
    obtain ⟨x, hx, rfl⟩ := Finset.mem_image.1 hu
    have hx := (Finset.mem_filter.1 hx).2
    have e1 : o₁ (N x) = -o₁ x := by
      change η (exitFace (M₃ (M₁ x)).1) = _
      rw [hface, hη]
      rfl
    have hxN : x ≠ N x := fun e => by
      rw [← e] at e1
      exact absurd e1.symm (units_neg_ne _)
    have e2 : (Finset.univ.filter fun y : S => d y.1 = 1 ∧ f y = f x) = {x, N x} := by
      ext y
      rw [Finset.mem_filter, Finset.mem_insert, Finset.mem_singleton]
      constructor
      · exact fun hy => hf x y hx hy.2.1 hy.2.2.symm
      · rintro (rfl | rfl)
        · exact ⟨Finset.mem_univ _, hx, rfl⟩
        · exact ⟨Finset.mem_univ _, (hZN x).2 hx, fN x⟩
    rw [e2, Finset.prod_pair hxN, e1, show o₃ x = 1 from hx, show o₃ (N x) = 1 from (hZN x).2 hx,
      mul_one, mul_one, neg_neg, neg_mul, neg_neg, Int.units_mul_self]
  rw [← c4, ← sign_mul_sign_mul_sign m1 p1 a1 a2 b1 b2 c1 c2, b4, mul_one, a3]
  refine Finset.prod_congr ?_ fun c _ => congrArg _ ?_
  · ext c
    simp only [Finset.mem_image, Finset.mem_filter, Finset.mem_univ, true_and]
    exact ⟨fun ⟨φ, hφ, e⟩ => ⟨⟨φ, hφ.1⟩, hφ.2, e⟩, fun ⟨x, hx, e⟩ => ⟨x.1, ⟨x.2, hx⟩, e⟩⟩
  · refine Finset.prod_bij' (fun φ hφ => (⟨φ, (Finset.mem_filter.1 hφ).2.1.1⟩ : S))
      (fun x _ => x.1) (fun φ hφ => ?_) (fun x hx => ?_) (fun _ _ => rfl) (fun _ _ => rfl)
      fun _ _ => rfl
    · obtain ⟨-, ⟨-, h1⟩, h2⟩ := Finset.mem_filter.1 hφ
      exact Finset.mem_filter.2 ⟨Finset.mem_univ _, h1, h2⟩
    · obtain ⟨-, h1, h2⟩ := Finset.mem_filter.1 hx
      exact Finset.mem_filter.2 ⟨Finset.mem_univ _, ⟨x.2, h1⟩, h2⟩

end QOU.Core.AngledGluing
