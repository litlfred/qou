import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Prod
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Logic.Relation

/-!
# Triangulated surfaces with mirrors

A surface that is cut into triangles with corners labelled `0, 1, 2` is a set `T` of triangles with
three maps `r i : T → T`: `r i t` is the triangle on the other side of the side of `t` opposite the
corner `i`. If `r i t = t`, that side is a mirror, i.e. a piece of the boundary.

When the triangles are hyperbolic with angle `π / m k` at the corner `k`, the surface is an orbifold,
and its signature is read off the triangles that meet at each vertex:

* at a vertex away from the mirrors `2 m k / d` triangles meet, and it is a cone point of order `d`;
* at a vertex on a mirror `m k / d` triangles meet, and it is a corner reflector of order `d`.

`IsSignature r m s` says that the orbifold has the signature `s`: the Euler characteristic of the
underlying surface, whether it is orientable, the number of boundary curves, and the orders of the
cone points and of the corner reflectors. It is invariant under isomorphism
(`IsSignature.of_equiv`), and `isSignature_of_cert` computes it for finite `T`.
-/

set_option autoImplicit false

namespace MathlibExt.MirrorComplex

open Finset

variable {T T' : Type} (r : Fin 3 → T → T) (r' : Fin 3 → T' → T')

/-- The sides opposite the corners `i`. -/
def Side (i : Fin 3) : Type := Quot fun s t : T => r i s = t

/-- The vertices at the corners `k`: triangles that share one are linked by the other two sides. -/
def Vert (k : Fin 3) : Type := Quot fun s t : T => ∃ i, i ≠ k ∧ r i s = t

/-- The vertex of the triangle `t` at its corner `k`. -/
def vert (k : Fin 3) (t : T) : Vert r k := Quot.mk _ t

/-- The number of triangles that meet at a vertex. -/
noncomputable def size {k : Fin 3} (v : Vert r k) : ℕ := Nat.card {t // vert r k t = v}

/-- The vertex lies on a mirror. -/
def OnMirror {k : Fin 3} (v : Vert r k) : Prop := ∃ t i, i ≠ k ∧ vert r k t = v ∧ r i t = t

/-- The Euler characteristic of the underlying surface. -/
noncomputable def chi : ℤ :=
  ∑ k, (Nat.card (Vert r k) : ℤ) - ∑ i, (Nat.card (Side r i) : ℤ) + Nat.card T

/-- The number of cone points of order `d`, for angles `π / m k`. -/
noncomputable def cones (m : Fin 3 → ℕ) (d : ℕ) : ℕ :=
  ∑ k, Nat.card {v : Vert r k // ¬ OnMirror r v ∧ size r v * d = 2 * m k}

/-- The number of corner reflectors of order `d`, for angles `π / m k`. -/
noncomputable def corners (m : Fin 3 → ℕ) (d : ℕ) : ℕ :=
  ∑ k, Nat.card {v : Vert r k // OnMirror r v ∧ size r v * d = m k}

/-- The mirror sides. -/
def Mirror : Type := {p : T × Fin 3 // r p.2 p.1 = p.1}

/-- Two mirror sides end at a common vertex. -/
def Meet (p q : Mirror r) : Prop :=
  ∃ k, p.1.2 ≠ k ∧ q.1.2 ≠ k ∧ vert r k p.1.1 = vert r k q.1.1

/-- The number of boundary curves. -/
noncomputable def boundary : ℕ := Nat.card (Quot (MirrorComplex.Meet r))

/-- The triangles have a two-colouring that changes across every side that is not a mirror. -/
def Orientable : Prop := ∃ f : T → Bool, ∀ i t, r i t ≠ t → f (r i t) ≠ f t

/-- The orbifold with angles `π / m k` has the signature `s`: Euler characteristic, orientability,
number of boundary curves, orders of the cone points, orders of the corner reflectors. -/
def IsSignature (m : Fin 3 → ℕ) (s : ℤ × Bool × ℕ × List ℕ × List ℕ) : Prop :=
  chi r = s.1 ∧ (Orientable r ↔ s.2.1 = true) ∧ boundary r = s.2.2.1 ∧
    ∀ d, 2 ≤ d → cones r m d = s.2.2.2.1.count d ∧ corners r m d = s.2.2.2.2.count d

/-! ## Invariance -/

section Equiv

variable {r r'} (e : T ≃ T') (he : ∀ i t, e (r i t) = r' i (e t))
include he

/-- An isomorphism maps vertices to vertices. -/
def vertEquiv (k : Fin 3) : Vert r k ≃ Vert r' k :=
  Quot.congr e fun s t => exists_congr fun i => and_congr_right fun _ => by
    rw [← he, e.apply_eq_iff_eq]

/-- An isomorphism maps sides to sides. -/
def sideEquiv (i : Fin 3) : Side r i ≃ Side r' i :=
  Quot.congr e fun s t => by rw [← he, e.apply_eq_iff_eq]

theorem vertEquiv_vert (k : Fin 3) (t : T) : vertEquiv e he k (vert r k t) = vert r' k (e t) := rfl

theorem size_vertEquiv {k : Fin 3} (v : Vert r k) : size r' (vertEquiv e he k v) = size r v :=
  (Nat.card_congr (e.subtypeEquiv fun t => by
    rw [← vertEquiv_vert e he, (vertEquiv e he k).apply_eq_iff_eq])).symm

theorem onMirror_vertEquiv {k : Fin 3} (v : Vert r k) :
    OnMirror r' (vertEquiv e he k v) ↔ OnMirror r v := by
  constructor
  · rintro ⟨t, i, hi, hv, ht⟩
    obtain ⟨t, rfl⟩ := e.surjective t
    rw [← he, e.apply_eq_iff_eq] at ht
    rw [← vertEquiv_vert e he, (vertEquiv e he k).apply_eq_iff_eq] at hv
    exact ⟨t, i, hi, hv, ht⟩
  · rintro ⟨t, i, hi, rfl, ht⟩
    exact ⟨e t, i, hi, rfl, by rw [← he, ht]⟩

theorem chi_congr : chi r' = chi r := by
  simp only [chi, Nat.card_congr (vertEquiv e he _), Nat.card_congr (sideEquiv e he _),
    Nat.card_congr e]

theorem cones_congr (m : Fin 3 → ℕ) (d : ℕ) : cones r' m d = cones r m d :=
  sum_congr rfl fun k _ => (Nat.card_congr ((vertEquiv e he k).subtypeEquiv fun v => by
    rw [onMirror_vertEquiv, size_vertEquiv])).symm

theorem corners_congr (m : Fin 3 → ℕ) (d : ℕ) : corners r' m d = corners r m d :=
  sum_congr rfl fun k _ => (Nat.card_congr ((vertEquiv e he k).subtypeEquiv fun v => by
    rw [onMirror_vertEquiv, size_vertEquiv])).symm

theorem boundary_congr : boundary r' = boundary r := by
  let f : Mirror r ≃ Mirror r' := (e.prodCongr (Equiv.refl _)).subtypeEquiv fun p => by
    show _ ↔ r' p.2 (e p.1) = e p.1
    rw [← he, e.apply_eq_iff_eq]
  refine (Nat.card_congr (Quot.congr f fun p q => exists_congr fun k => ?_)).symm
  show _ ↔ p.1.2 ≠ k ∧ q.1.2 ≠ k ∧ vert r' k (e p.1.1) = vert r' k (e q.1.1)
  rw [← vertEquiv_vert e he, ← vertEquiv_vert e he, (vertEquiv e he k).apply_eq_iff_eq]

theorem orientable_congr : Orientable r' ↔ Orientable r := by
  constructor
  · rintro ⟨f, hf⟩
    refine ⟨f ∘ e, fun i t h => ?_⟩
    have := hf i (e t)
    rw [← he, e.injective.ne_iff] at this
    exact this h
  · rintro ⟨f, hf⟩
    refine ⟨f ∘ e.symm, fun i t h => ?_⟩
    obtain ⟨t, rfl⟩ := e.surjective t
    rw [← he, e.injective.ne_iff] at h
    simpa [← he] using hf i t h

/-- **The signature is invariant under isomorphism.** -/
theorem IsSignature.of_equiv {m : Fin 3 → ℕ} {s : ℤ × Bool × ℕ × List ℕ × List ℕ}
    (h : IsSignature r m s) : IsSignature r' m s := by
  simpa only [IsSignature, chi_congr e he, orientable_congr e he, boundary_congr e he,
    cones_congr e he, corners_congr e he] using h

end Equiv

/-! ## Computing the signature -/

section Orbits

variable {R : T → T → Prop} (c : T → T) (hc : ∀ s t, R s t → c s = c t)
  (hr : ∀ t, Quot.mk R (c t) = Quot.mk R t)
include hc hr

theorem mk_eq_iff {s t : T} : Quot.mk R s = Quot.mk R t ↔ c s = c t :=
  ⟨fun h => congrArg (Quot.lift c hc) h, fun h => by rw [← hr s, h, hr t]⟩

/-- Classes are counted by their chosen representatives. -/
theorem card_quot [Fintype T] [DecidableEq T] (P : Quot R → Prop) (Q : T → Prop) [DecidablePred Q]
    (hPQ : ∀ t, P (Quot.mk R t) ↔ Q t) :
    Nat.card {v // P v} = (univ.filter fun t => c t = t ∧ Q t).card := by
  rw [← Nat.card_eq_finsetCard]
  refine (Nat.card_congr (Equiv.ofBijective
    (fun t => ⟨Quot.mk R t.1, (hPQ _).2 (mem_filter.1 t.2).2.2⟩) ⟨?_, ?_⟩)).symm
  · rintro ⟨s, hs⟩ ⟨t, ht⟩ h
    have h' := (mk_eq_iff c hc hr).1 (congrArg Subtype.val h)
    rw [(mem_filter.1 hs).2.1, (mem_filter.1 ht).2.1] at h'
    exact Subtype.ext h'
  · rintro ⟨v, hv⟩
    induction v using Quot.ind with | _ t =>
    have hcc : c (c t) = c t := (mk_eq_iff c hc hr).1 (hr t)
    exact ⟨⟨c t, mem_filter.2 ⟨mem_univ _, hcc, (hPQ _).1 (by rw [hr]; exact hv)⟩⟩,
      Subtype.ext (hr t)⟩

theorem card_quot_univ [Fintype T] [DecidableEq T] :
    Nat.card (Quot R) = (univ.filter fun t => c t = t).card := by
  rw [← Nat.card_congr (Equiv.subtypeUnivEquiv (p := fun _ : Quot R => True) fun _ => trivial),
    card_quot c hc hr (fun _ => True) (fun _ => True) fun _ => Iff.rfl]
  simp

end Orbits

/-- Apply `a`, `b`, `a`, … in turn, `n` times. -/
def alt (a b : T → T) : ℕ → T → T
  | 0, t => t
  | n + 1, t => alt b a n (a t)

theorem vert_alt {k i j : Fin 3} (hi : i ≠ k) (hj : j ≠ k) (n : ℕ) (t : T) :
    vert r k (alt (r i) (r j) n t) = vert r k t := by
  induction n generalizing i j t with
  | zero => rfl
  | succ n ih => exact (ih hj hi _).trans (Quot.sound ⟨i, hi, rfl⟩).symm

/-- A walk through the sides in the list. -/
def walk : T → List (Fin 3) → T
  | t, [] => t
  | t, i :: l => walk (r i t) l

/-- No step of the walk meets a mirror. -/
def Free : T → List (Fin 3) → Prop
  | _, [] => True
  | t, i :: l => r i t ≠ t ∧ Free (r i t) l

/-- `Free` is decidable. -/
instance decFree [DecidableEq T] : ∀ (t : T) (l : List (Fin 3)), Decidable (Free r t l)
  | _, [] => isTrue trivial
  | t, i :: l => @instDecidableAnd _ _ _ (decFree (r i t) l)

theorem colour_walk {f : T → Bool} (hf : ∀ i t, r i t ≠ t → f (r i t) ≠ f t) :
    ∀ (l : List (Fin 3)) (t : T), Free r t l →
      f (walk r t l) = if l.length % 2 = 0 then f t else !f t
  | [], t, _ => by simp [walk]
  | i :: l, t, h => by
    have h1 := hf i t h.1
    rw [walk, colour_walk hf l _ h.2, List.length_cons]
    rcases Nat.mod_two_eq_zero_or_one l.length with h2 | h2
    · rw [if_pos h2, if_neg (by omega)]; revert h1; cases f (r i t) <;> cases f t <;> simp
    · rw [if_neg (by omega), if_pos (by omega)]; revert h1; cases f (r i t) <;> cases f t <;> simp

/-- A closed walk of odd length that meets no mirror rules out a two-colouring. -/
theorem not_orientable {t : T} {l : List (Fin 3)} (h : Free r t l) (h1 : l.length % 2 = 1)
    (h2 : walk r t l = t) : ¬ Orientable r := by
  rintro ⟨f, hf⟩
  have := colour_walk r hf l t h
  rw [h2, if_neg (by omega)] at this
  revert this; cases f t <;> simp

/-- The data from which the signature of a finite complex is computed: a representative `c k t` of
the vertex of `t` at the corner `k`, a two-colouring `f` or a closed walk `w` of odd length from
`t₀`, and the mirror sides `b` in the order in which they follow one another. -/
structure Cert (T : Type) where
  /-- a representative of each vertex -/
  c : Fin 3 → T → T
  /-- a colouring -/
  f : T → Bool
  /-- a triangle -/
  t₀ : T
  /-- a closed walk of odd length, or nothing -/
  w : List (Fin 3)
  /-- the mirror sides, in order -/
  b : List (T × Fin 3)

variable [Fintype T] [LinearOrder T]

/-- The number of triangles at the vertex of `t`. -/
def Cert.size (C : Cert T) (k : Fin 3) (t : T) : ℕ := (univ.filter fun s => C.c k s = C.c k t).card

/-- The vertex of `t` lies on a mirror. -/
def Cert.OnMirror (C : Cert T) (k : Fin 3) (t : T) : Prop :=
  ∃ s, C.c k s = C.c k t ∧ (r (k + 1) s = s ∨ r (k + 2) s = s)

instance (C : Cert T) (k : Fin 3) (t : T) : Decidable (C.OnMirror r k t) := by
  unfold Cert.OnMirror; infer_instance

/-- Consecutive mirror sides meet. -/
def Cert.Meet (C : Cert T) (p q : T × Fin 3) : Prop :=
  ∃ k, p.2 ≠ k ∧ q.2 ≠ k ∧ C.c k p.1 = C.c k q.1

instance (C : Cert T) (p q : T × Fin 3) : Decidable (C.Meet p q) := by
  unfold Cert.Meet; infer_instance

/-- Each member of the list meets the next one. -/
def Cert.Chain (C : Cert T) : List (T × Fin 3) → Prop
  | p :: q :: l => C.Meet p q ∧ C.Chain (q :: l)
  | _ => True

/-- `Chain` is decidable. -/
instance Cert.decChain (C : Cert T) : ∀ l, Decidable (C.Chain l)
  | _ :: q :: l => @instDecidableAnd _ _ _ (C.decChain (q :: l))
  | [] => isTrue trivial
  | [_] => isTrue trivial

/-- The conditions on the data: `c` is constant on vertices and reachable, `f` is a colouring or
`w` an odd closed walk, and `b` runs through all mirror sides. -/
structure Cert.Good (C : Cert T) (o : Bool) : Prop where
  invol : ∀ i t, r i (r i t) = t
  const : ∀ k t, C.c k (r (k + 1) t) = C.c k t ∧ C.c k (r (k + 2) t) = C.c k t
  reach : ∀ k t, ∃ j ∈ List.range 10, alt (r (k + 1)) (r (k + 2)) j t = C.c k t
  orient : (o = true ∧ ∀ i t, r i t ≠ t → C.f (r i t) ≠ C.f t) ∨
    (o = false ∧ Free r C.t₀ C.w ∧ C.w.length % 2 = 1 ∧ walk r C.t₀ C.w = C.t₀)
  mirrors : ∀ t i, r i t = t → (t, i) ∈ C.b
  mirror : ∀ p ∈ C.b, r p.2 p.1 = p.1
  chain : C.Chain C.b

set_option synthInstance.maxSize 1000 in
set_option synthInstance.maxHeartbeats 200000 in
instance (C : Cert T) (o : Bool) : Decidable (C.Good r o) :=
  decidable_of_iff ((∀ i t, r i (r i t) = t) ∧
    (∀ k t, C.c k (r (k + 1) t) = C.c k t ∧ C.c k (r (k + 2) t) = C.c k t) ∧
    (∀ k t, ∃ j ∈ List.range 10, alt (r (k + 1)) (r (k + 2)) j t = C.c k t) ∧
    ((o = true ∧ ∀ i t, r i t ≠ t → C.f (r i t) ≠ C.f t) ∨
      (o = false ∧ Free r C.t₀ C.w ∧ C.w.length % 2 = 1 ∧ walk r C.t₀ C.w = C.t₀)) ∧
    (∀ t i, r i t = t → (t, i) ∈ C.b) ∧ (∀ p ∈ C.b, r p.2 p.1 = p.1) ∧ C.Chain C.b)
    ⟨fun ⟨a, b, c, d, e, f, g⟩ => ⟨a, b, c, d, e, f, g⟩,
      fun ⟨a, b, c, d, e, f, g⟩ => ⟨a, b, c, d, e, f, g⟩⟩

section Good

variable {r} {C : Cert T} {o : Bool} (h : C.Good r o)
include h

omit [Fintype T] [LinearOrder T] in
theorem Cert.Good.c_eq (k : Fin 3) (s t : T) (hst : ∃ i, i ≠ k ∧ r i s = t) :
    C.c k s = C.c k t := by
  obtain ⟨i, hi, rfl⟩ := hst
  have hk : i = k + 1 ∨ i = k + 2 := by revert i k; decide
  rcases hk with rfl | rfl
  · exact (h.const k s).1.symm
  · exact (h.const k s).2.symm

omit [Fintype T] [LinearOrder T] in
theorem Cert.Good.vert_c (k : Fin 3) (t : T) : vert r k (C.c k t) = vert r k t := by
  obtain ⟨j, -, hj⟩ := h.reach k t
  have h1 : ∀ k : Fin 3, k + 1 ≠ k ∧ k + 2 ≠ k := by decide
  rw [← hj, vert_alt r (h1 k).1 (h1 k).2]

omit [Fintype T] [LinearOrder T] in
theorem Cert.Good.vert_eq_iff {k : Fin 3} {s t : T} :
    vert r k s = vert r k t ↔ C.c k s = C.c k t :=
  mk_eq_iff (C.c k) (h.c_eq k) (h.vert_c k)

theorem Cert.Good.size_eq (k : Fin 3) (t : T) : MirrorComplex.size r (vert r k t) = C.size k t := by
  rw [MirrorComplex.size, Cert.size, ← Nat.card_eq_finsetCard]
  exact Nat.card_congr (Equiv.subtypeEquivRight fun s => by simp [h.vert_eq_iff])

omit [Fintype T] [LinearOrder T] in
theorem Cert.Good.onMirror_iff (k : Fin 3) (t : T) :
    MirrorComplex.OnMirror r (vert r k t) ↔ C.OnMirror r k t := by
  have h1 : ∀ k : Fin 3, k + 1 ≠ k ∧ k + 2 ≠ k := by decide
  have h2 : ∀ i k : Fin 3, i ≠ k → i = k + 1 ∨ i = k + 2 := by decide
  constructor
  · rintro ⟨s, i, hi, hs, hr⟩
    refine ⟨s, h.vert_eq_iff.1 hs, ?_⟩
    rcases h2 i k hi with rfl | rfl
    · exact Or.inl hr
    · exact Or.inr hr
  · rintro ⟨s, hs, hr | hr⟩
    · exact ⟨s, _, (h1 k).1, h.vert_eq_iff.2 hs, hr⟩
    · exact ⟨s, _, (h1 k).2, h.vert_eq_iff.2 hs, hr⟩

theorem Cert.Good.chi_eq : chi r = ∑ k, ((univ.filter fun t => C.c k t = t).card : ℤ) -
    ∑ i, ((univ.filter fun t => t ≤ r i t).card : ℤ) + Fintype.card T := by
  rw [chi, Nat.card_eq_fintype_card (α := T)]
  congr 2
  · exact sum_congr rfl fun k _ => congrArg _ (card_quot_univ (C.c k) (h.c_eq k) (h.vert_c k))
  · refine sum_congr rfl fun i _ => congrArg _ ?_
    refine (card_quot_univ (fun t => min t (r i t)) ?_ ?_).trans ?_
    · rintro s t rfl
      show min s (r i s) = min (r i s) (r i (r i s))
      rw [h.invol, min_comm]
    · intro t
      show Quot.mk _ (min t (r i t)) = _
      rcases min_choice t (r i t) with h1 | h1 <;> rw [h1]
      exact (Quot.sound (r := fun s t => r i s = t) rfl).symm
    · exact congrArg _ (filter_congr fun t _ => min_eq_left_iff)

theorem Cert.Good.cones_eq (m : Fin 3 → ℕ) (d : ℕ) : cones r m d =
    ∑ k, (univ.filter fun t => C.c k t = t ∧ ¬ C.OnMirror r k t ∧ C.size k t * d = 2 * m k).card :=
  sum_congr rfl fun k _ => card_quot (C.c k) (h.c_eq k) (h.vert_c k) _ _ fun t => by
    rw [← h.onMirror_iff, ← h.size_eq]; rfl

theorem Cert.Good.corners_eq (m : Fin 3 → ℕ) (d : ℕ) : corners r m d =
    ∑ k, (univ.filter fun t => C.c k t = t ∧ C.OnMirror r k t ∧ C.size k t * d = m k).card :=
  sum_congr rfl fun k _ => card_quot (C.c k) (h.c_eq k) (h.vert_c k) _ _ fun t => by
    rw [← h.onMirror_iff, ← h.size_eq]; rfl

omit [Fintype T] [LinearOrder T] in
theorem Cert.Good.orientable_iff : Orientable r ↔ o = true := by
  rcases h.orient with ⟨rfl, h1⟩ | ⟨rfl, h1, h2, h3⟩
  · exact ⟨fun _ => rfl, fun _ => ⟨C.f, h1⟩⟩
  · simpa using not_orientable r h1 h2 h3

omit [Fintype T] [LinearOrder T] in
theorem Cert.Good.connected : ∀ (l : List (T × Fin 3)) (p : T × Fin 3), C.Chain (p :: l) →
    (∀ q ∈ p :: l, r q.2 q.1 = q.1) → ∀ q ∈ p :: l, ∀ (hp : r p.2 p.1 = p.1) (hq : r q.2 q.1 = q.1),
      Quot.mk (MirrorComplex.Meet r) ⟨q, hq⟩ = Quot.mk (MirrorComplex.Meet r) ⟨p, hp⟩
  | [], p, _, _, q, hq, _, _ => by
    obtain rfl := List.mem_singleton.1 hq
    rfl
  | a :: l, p, hc, hm, q, hq, hp, hq' => by
    rcases List.mem_cons.1 hq with rfl | hq
    · rfl
    · have ha : r a.2 a.1 = a.1 := hm a (by simp)
      rw [Cert.Good.connected l a hc.2 (fun q hq => hm q (List.mem_cons_of_mem _ hq)) q hq ha hq']
      obtain ⟨k, h1, h2, h3⟩ := hc.1
      exact (Quot.sound ⟨k, h1, h2, h.vert_eq_iff.2 h3⟩).symm

theorem Cert.Good.boundary_eq : boundary r = if C.b = [] then 0 else 1 := by
  rcases hb : C.b with _ | ⟨p, l⟩
  · rw [if_pos rfl, boundary, Nat.card_eq_zero]
    refine Or.inl ⟨fun v => ?_⟩
    induction v using Quot.ind with | _ q =>
    have := h.mirrors q.1.1 q.1.2 q.2
    rw [hb] at this
    simp at this
  · rw [if_neg (by simp), boundary, Nat.card_eq_one_iff_unique]
    have h1 := h.chain
    have h2 := h.mirror
    rw [hb] at h1 h2
    have hp := h2 p (by simp)
    refine ⟨⟨fun v w => ?_⟩, ⟨Quot.mk _ ⟨p, hp⟩⟩⟩
    have key : ∀ v : Quot (MirrorComplex.Meet r), v = Quot.mk _ ⟨p, hp⟩ := fun v => by
      induction v using Quot.ind with | _ q =>
      have := h.mirrors q.1.1 q.1.2 q.2
      rw [hb] at this
      exact h.connected l p h1 h2 q.1 this hp q.2
    rw [key v, key w]

/-- **The signature of a finite complex, computed.** -/
theorem isSignature_of_cert (m : Fin 3 → ℕ) (s : ℤ × Bool × ℕ × List ℕ × List ℕ)
    (hm : ∀ k, m k ≤ 5) (ho : s.2.1 = o)
    (hχ : ∑ k, ((univ.filter fun t => C.c k t = t).card : ℤ) -
      ∑ i, ((univ.filter fun t => t ≤ r i t).card : ℤ) + Fintype.card T = s.1)
    (hb : s.2.2.1 = if C.b = [] then 0 else 1)
    (hs : ∀ d ∈ s.2.2.2.1 ++ s.2.2.2.2, d ≤ 10)
    (hd : ∀ d < 11, 2 ≤ d →
      ∑ k, (univ.filter fun t =>
        C.c k t = t ∧ ¬ C.OnMirror r k t ∧ C.size k t * d = 2 * m k).card = s.2.2.2.1.count d ∧
      ∑ k, (univ.filter fun t =>
        C.c k t = t ∧ C.OnMirror r k t ∧ C.size k t * d = m k).card = s.2.2.2.2.count d) :
    IsSignature r m s := by
  refine ⟨h.chi_eq.trans hχ, h.orientable_iff.trans (by rw [ho]), h.boundary_eq.trans hb.symm,
    fun d h2 => ?_⟩
  rw [h.cones_eq, h.corners_eq]
  rcases Nat.lt_or_ge d 11 with hd' | hd'
  · exact hd d hd' h2
  · have hpos : ∀ k t, 1 ≤ C.size k t := fun k t => card_pos.2 ⟨t, by simp⟩
    have hbig : ∀ k t, 11 ≤ C.size k t * d := fun k t => 
      hd'.trans (Nat.le_mul_of_pos_left d (hpos k t))
    rw [List.count_eq_zero_of_not_mem fun h' => by
        have := hs d (List.mem_append_left _ h'); omega,
      List.count_eq_zero_of_not_mem fun h' => by
        have := hs d (List.mem_append_right _ h'); omega]
    constructor <;>
    · refine sum_eq_zero fun k _ => ?_
      rw [card_eq_zero, filter_eq_empty_iff]
      rintro t - ⟨-, -, h'⟩
      have := hbig k t
      have := hm k
      omega

end Good

end MathlibExt.MirrorComplex
