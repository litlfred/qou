-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.Surface
import BraidKnotOctonion.Topology.PL.TwistedBand
import BraidKnotOctonion.Topology.PL.ReverseComponents

set_option autoImplicit false

/-!
# An embedded annulus is a Seifert surface of genus zero

* `annSurface` : an embedded realization of the standard annulus with at least three columns is a
  Seifert surface of every link whose directed edges are row `0` forwards and row `2` backwards,
* `annSurface_hasGenus` : if that link has two components, the surface is connected of genus `0`.
-/

namespace QOU.MathlibExt.PL

open Finset

variable {N : ℕ}

lemma nx_injective (hN : 0 < N) : Function.Injective (nx hN) := by
  intro a b h
  have h1 := congrArg Fin.val h
  simp only [nx] at h1
  have ha := a.isLt
  have hb := b.isLt
  apply Fin.ext
  rcases Nat.lt_or_ge (a.val + 1) N with h2 | h2 <;> rcases Nat.lt_or_ge (b.val + 1) N with h3 | h3
  · rw [Nat.mod_eq_of_lt h2, Nat.mod_eq_of_lt h3] at h1; omega
  · rw [Nat.mod_eq_of_lt h2, show b.val + 1 = N by omega, Nat.mod_self] at h1; omega
  · rw [Nat.mod_eq_of_lt h3, show a.val + 1 = N by omega, Nat.mod_self] at h1; omega
  · omega

lemma nx_nx_ne (hN : 3 ≤ N) (k : Fin N) : nx (by omega) (nx (by omega) k) ≠ k := by
  intro h
  have h1 := congrArg Fin.val h
  simp only [nx] at h1
  have hk := k.isLt
  rcases Nat.lt_or_ge (k.val + 1) N with h2 | h2
  · rw [Nat.mod_eq_of_lt h2] at h1
    rcases Nat.lt_or_ge (k.val + 1 + 1) N with h3 | h3
    · rw [Nat.mod_eq_of_lt h3] at h1; omega
    · rw [show k.val + 1 + 1 = N by omega, Nat.mod_self] at h1; omega
  · rw [show k.val + 1 = N by omega, Nat.mod_self, Nat.zero_add, Nat.mod_eq_of_lt (by omega)] at h1
    omega

lemma nx_surjective (hN : 0 < N) : Function.Surjective (nx hN) :=
  Finite.surjective_of_injective (nx_injective hN)

/-- The oriented triangles for any successor function on the columns. -/
def oriOf {K : Type} (n : K → K) (k : K) (p : Fin 4) : Fin 3 → Fin 3 × K :=
  ![![(0, k), (0, n k), (1, n k)], ![(0, k), (1, n k), (1, k)],
    ![(1, k), (1, n k), (2, n k)], ![(1, k), (2, n k), (2, k)]] p

lemma oriOf_injective {K : Type} {n : K → K} (h1 : ∀ k, n k ≠ k) (k : K) (p : Fin 4) :
    Function.Injective (oriOf n k p) := by
  have h := h1 k
  have h' := (h1 k).symm
  intro i j e
  revert e
  fin_cases p <;> fin_cases i <;> fin_cases j <;> simp [oriOf, h, h']

lemma oriOf_coherent {K : Type} {n : K → K} (hn : Function.Injective n) (h1 : ∀ k, n k ≠ k)
    (h2 : ∀ k, n (n k) ≠ k) {k k' : K} {p p' : Fin 4} {i i' : Fin 3}
    (e : (oriOf n k p i, oriOf n k p (i + 1)) = (oriOf n k' p' i', oriOf n k' p' (i' + 1))) :
    k = k' ∧ p = p' ∧ i = i' := by
  have h1' := fun k => (h1 k).symm
  have h2' := fun k => (h2 k).symm
  have hi : ∀ a b, n a = n b ↔ a = b := fun a b => hn.eq_iff
  revert e
  fin_cases p <;> fin_cases i <;> fin_cases p' <;> fin_cases i' <;>
    simp [oriOf, hi] <;> first | done | (intro e; subst e; simp [h1, h1', h2, h2'])

lemma image_oriOf (hN : 0 < N) (k : Fin N) (p : Fin 4) :
    univ.image (oriOf (nx hN) k p) = annTri hN k p := by
  fin_cases p <;> ext y <;> simp [oriOf, annTri, Fin.exists_fin_succ, eq_comm]

/-- Two triangles at `v` with a second common vertex. -/
def StripAdj {K : Type} (n : K → K) (v : Fin 3 × K) (i j : K × Fin 4) : Prop :=
  ∃ w, w ≠ v ∧ (∃ k, oriOf n i.1 i.2 k = v) ∧ (∃ k, oriOf n i.1 i.2 k = w) ∧
    (∃ k, oriOf n j.1 j.2 k = v) ∧ ∃ k, oriOf n j.1 j.2 k = w

lemma StripAdj.symm {K : Type} {n : K → K} {v : Fin 3 × K} {i j : K × Fin 4}
    (h : StripAdj n v i j) : StripAdj n v j i := by
  obtain ⟨w, h0, h1, h2, h3, h4⟩ := h
  exact ⟨w, h0, h3, h4, h1, h2⟩

/-- **The triangles at a vertex of the strip form one fan.** -/
lemma strip_fan {K : Type} {n : K → K} (hn : Function.Bijective n) (h1 : ∀ k, n k ≠ k)
    (v : Fin 3 × K) (i j : K × Fin 4) (hi : ∃ k, oriOf n i.1 i.2 k = v)
    (hj : ∃ k, oriOf n j.1 j.2 k = v) : Relation.ReflTransGen (StripAdj n v) i j := by
  have hinj : ∀ a b, n a = n b ↔ a = b := fun a b => hn.1.eq_iff
  obtain ⟨r, k⟩ := v
  obtain ⟨k₀, rfl⟩ := hn.2 k
  have h' := fun k => (h1 k).symm
  set Q := Relation.ReflTransGen (StripAdj n (r, n k₀))
  have sy : ∀ {a b}, Q a b → Q b a := fun h =>
    (@Relation.ReflTransGen.stdSymm _ _ ⟨fun _ _ => StripAdj.symm⟩).symm _ _ h
  have one : ∀ {a b}, StripAdj n (r, n k₀) a b → Q a b := fun h => Relation.ReflTransGen.single h
  have hub : ∀ i : K × Fin 4, (∃ k, oriOf n i.1 i.2 k = (r, n k₀)) →
      Q (![(n k₀, 1), (n k₀, 1), (n k₀, 3)] r) i := by
    fin_cases r
    · have e1 : Q (n k₀, 1) (n k₀, 0) := one ⟨(1, n (n k₀)), by simp, ⟨0, rfl⟩, ⟨1, rfl⟩, ⟨0, rfl⟩, ⟨2, rfl⟩⟩
      have e2 : Q (n k₀, 1) (k₀, 0) := one ⟨(1, n k₀), by simp, ⟨0, rfl⟩, ⟨2, rfl⟩, ⟨1, rfl⟩, ⟨2, rfl⟩⟩
      rintro ⟨k, p⟩ ⟨l, hl⟩
      revert hl
      fin_cases p <;> fin_cases l <;> simp [oriOf, hinj] <;> rintro rfl <;>
        first | exact e1 | exact e2 | exact .refl
    · have e1 : Q (n k₀, 1) (n k₀, 2) := one ⟨(1, n (n k₀)), by simp [h1], ⟨2, rfl⟩, ⟨1, rfl⟩, ⟨0, rfl⟩, ⟨1, rfl⟩⟩
      have e2 : Q (n k₀, 1) (n k₀, 3) := e1.trans (one ⟨(2, n (n k₀)), by simp, ⟨0, rfl⟩, ⟨2, rfl⟩, ⟨0, rfl⟩, ⟨1, rfl⟩⟩)
      have e3 : Q (n k₀, 1) (k₀, 2) := e2.trans (one ⟨(2, n k₀), by simp, ⟨0, rfl⟩, ⟨2, rfl⟩, ⟨1, rfl⟩, ⟨2, rfl⟩⟩)
      have e4 : Q (n k₀, 1) (k₀, 1) := e3.trans (one ⟨(1, k₀), by simp [h'], ⟨1, rfl⟩, ⟨0, rfl⟩, ⟨1, rfl⟩, ⟨2, rfl⟩⟩)
      have e5 : Q (n k₀, 1) (k₀, 0) := one ⟨(0, n k₀), by simp, ⟨2, rfl⟩, ⟨0, rfl⟩, ⟨2, rfl⟩, ⟨1, rfl⟩⟩
      rintro ⟨k, p⟩ ⟨l, hl⟩
      revert hl
      fin_cases p <;> fin_cases l <;> simp [oriOf, hinj] <;> rintro rfl <;>
        first | exact e1 | exact e2 | exact e3 | exact e4 | exact e5 | exact .refl
    · have e1 : Q (n k₀, 3) (k₀, 2) := one ⟨(1, n k₀), by simp, ⟨2, rfl⟩, ⟨0, rfl⟩, ⟨2, rfl⟩, ⟨1, rfl⟩⟩
      have e2 : Q (n k₀, 3) (k₀, 3) := e1.trans (one ⟨(1, k₀), by simp, ⟨2, rfl⟩, ⟨0, rfl⟩, ⟨1, rfl⟩, ⟨0, rfl⟩⟩)
      rintro ⟨k, p⟩ ⟨l, hl⟩
      revert hl
      fin_cases p <;> fin_cases l <;> simp [oriOf, hinj] <;> rintro rfl <;>
        first | exact e1 | exact e2 | exact .refl
  exact (sy (hub i hi)).trans (hub j hj)

/-- **The directed edges of the strip with no opposite** are row `0` forwards and row `2`
backwards. -/
lemma strip_boundary {K : Type} {n : K → K} (hn : Function.Bijective n)
    (h2 : ∀ k, n (n k) ≠ k) (x y : Fin 3 × K) :
    ((∃ (i : K × Fin 4) (k : Fin 3), (x, y) = (oriOf n i.1 i.2 k, oriOf n i.1 i.2 (k + 1))) ∧
      ∀ (j : K × Fin 4) (l : Fin 3), (oriOf n j.1 j.2 l, oriOf n j.1 j.2 (l + 1)) ≠ (y, x)) ↔
    ∃ k, (x, y) = ((0, k), (0, n k)) ∨ (x, y) = ((2, n k), (2, k)) := by
  constructor
  · rintro ⟨⟨⟨k, p⟩, i, h⟩, ho⟩
    obtain ⟨hx, hy⟩ := Prod.mk.inj h
    obtain ⟨k₀, hk⟩ := hn.2 k
    subst hx hy
    fin_cases p <;> fin_cases i
    · exact ⟨k, Or.inl rfl⟩
    · exact (ho (n k, 1) 2 rfl).elim
    · exact (ho (k, 1) 0 rfl).elim
    · exact (ho (k, 0) 2 rfl).elim
    · exact (ho (k, 2) 0 rfl).elim
    · subst hk; exact (ho (k₀, 0) 1 rfl).elim
    · exact (ho (k, 1) 1 rfl).elim
    · exact (ho (n k, 3) 2 rfl).elim
    · exact (ho (k, 3) 0 rfl).elim
    · exact (ho (k, 2) 2 rfl).elim
    · exact ⟨k, Or.inr rfl⟩
    · subst hk; exact (ho (k₀, 2) 1 rfl).elim
  · rintro ⟨k, h | h⟩ <;> obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
    · refine ⟨⟨(k, 0), 0, rfl⟩, ?_⟩
      rintro ⟨k', p⟩ l h
      revert h
      fin_cases p <;> fin_cases l <;> simp [oriOf] <;> rintro rfl <;> exact h2 _
    · refine ⟨⟨(k, 3), 1, rfl⟩, ?_⟩
      rintro ⟨k', p⟩ l h
      revert h
      fin_cases p <;> fin_cases l <;> simp [oriOf] <;> rintro e rfl <;> exact h2 _ e

/-- **An embedded strip is a Seifert surface.** Let `n` permute the columns with no column fixed by
`n` or `n²`. If the triangles of the strip meet properly under `f`, they form a Seifert surface of
every link whose directed edges are row `0` forwards and row `2` backwards. -/
def stripSurface {K : Type} [Fintype K] [DecidableEq K] {n : K → K} (hn : Function.Bijective n)
    (h1 : ∀ k, n k ≠ k) (h2 : ∀ k, n (n k) ≠ k) {f : Fin 3 × K → Fin 3 → ℝ}
    (hm : ∀ k p k' p', MeetsProperly f (univ.image (oriOf n k p)) (univ.image (oriOf n k' p')))
    {L : PolygonalLink ℝ (Fin 3 → ℝ)}
    (hL : ∀ a b, (a, b) ∈ L.dedges ↔ ∃ k, (a, b) = (f (0, k), f (0, n k)) ∨
      (a, b) = (f (2, n k), f (2, k))) : SeifertSurface L where
  V := Fin 3 × K
  T := K × Fin 4
  pos := f
  tri x := oriOf n x.1 x.2
  tri_injective x := oriOf_injective h1 x.1 x.2
  meets i j := hm _ _ _ _
  coherent := by
    rintro ⟨⟨k, p⟩, i⟩ ⟨⟨k', p'⟩, i'⟩ e
    obtain ⟨rfl, rfl, rfl⟩ := oriOf_coherent hn.1 h1 h2 e
    rfl
  used := by
    rintro ⟨r, k⟩
    fin_cases r
    exacts [⟨(k, 0), 0, rfl⟩, ⟨(k, 2), 0, rfl⟩, ⟨(k, 3), 2, rfl⟩]
  fan v i j hi hj := strip_fan hn h1 v i j hi hj
  boundary := by
    ext ⟨a, b⟩
    rw [hL]
    constructor
    · rintro ⟨k, h | h⟩
      · obtain ⟨⟨i, l, e⟩, ho⟩ := (strip_boundary hn h2 (0, k) (0, n k)).2 ⟨k, Or.inl rfl⟩
        obtain ⟨e1, e2⟩ := Prod.mk.inj e
        exact ⟨i, l, by rw [h, ← e1, ← e2], fun j m => by rw [← e1, ← e2]; exact ho j m⟩
      · obtain ⟨⟨i, l, e⟩, ho⟩ := (strip_boundary hn h2 (2, n k) (2, k)).2 ⟨k, Or.inr rfl⟩
        obtain ⟨e1, e2⟩ := Prod.mk.inj e
        exact ⟨i, l, by rw [h, ← e1, ← e2], fun j m => by rw [← e1, ← e2]; exact ho j m⟩
    · rintro ⟨i, l, e, ho⟩
      obtain ⟨k, h⟩ := (strip_boundary hn h2 _ _).1 ⟨⟨i, l, rfl⟩, ho⟩
      refine ⟨k, h.imp (fun h => ?_) fun h => ?_⟩ <;> obtain ⟨e1, e2⟩ := Prod.mk.inj h <;>
        rw [e, e1, e2]

section Strip

variable {K : Type} [Fintype K] [DecidableEq K] {n : K → K} (hn : Function.Bijective n)
    (h1 : ∀ k, n k ≠ k) (h2 : ∀ k, n (n k) ≠ k) {f : Fin 3 × K → Fin 3 → ℝ}
    (hm : ∀ k p k' p', MeetsProperly f (univ.image (oriOf n k p)) (univ.image (oriOf n k' p')))
    {L : PolygonalLink ℝ (Fin 3 → ℝ)}
    (hL : ∀ a b, (a, b) ∈ L.dedges ↔ ∃ k, (a, b) = (f (0, k), f (0, n k)) ∨
      (a, b) = (f (2, n k), f (2, k)))

/-- The strip has Euler characteristic `0`. -/
theorem stripSurface_euler : (stripSurface hn h1 h2 hm hL).euler = 0 := by
  set S := stripSurface hn h1 h2 hm hL with hS
  have hb : S.bdry.card = 2 * Fintype.card K := by
    let g : Fin 2 × K → (Fin 3 × K) × (Fin 3 × K) := fun x =>
      ![((0, x.2), (0, n x.2)), ((2, n x.2), (2, x.2))] x.1
    have hg : Function.Injective g := by
      rintro ⟨r, k⟩ ⟨r', k'⟩ h
      revert h
      fin_cases r <;> fin_cases r' <;> simp +contextual [g]
    have e : S.bdry = univ.image g := by
      ext ⟨x, y⟩
      have := strip_boundary hn h2 x y
      constructor
      · intro h
        obtain ⟨h3, h4⟩ := Finset.mem_filter.1 h
        obtain ⟨⟨i, l⟩, -, h5⟩ := Finset.mem_image.1 h3
        obtain ⟨k, h6 | h6⟩ := this.1 ⟨⟨i, l, h5.symm⟩, fun j m h7 =>
          h4 (Finset.mem_image.2 ⟨(j, m), Finset.mem_univ _, h7⟩)⟩
        exacts [Finset.mem_image.2 ⟨(0, k), Finset.mem_univ _, h6.symm⟩,
          Finset.mem_image.2 ⟨(1, k), Finset.mem_univ _, h6.symm⟩]
      · intro h
        obtain ⟨⟨r, k⟩, -, h3⟩ := Finset.mem_image.1 h
        obtain ⟨⟨i, l, h4⟩, h5⟩ := this.2 ⟨k, by
          fin_cases r
          exacts [Or.inl h3.symm, Or.inr h3.symm]⟩
        refine Finset.mem_filter.2 ⟨Finset.mem_image.2 ⟨(i, l), Finset.mem_univ _, h4.symm⟩, ?_⟩
        intro h6
        obtain ⟨⟨j, m⟩, -, h7⟩ := Finset.mem_image.1 h6
        exact h5 j m h7
    refine (congrArg Finset.card e).trans ((Finset.card_image_of_injective univ hg).trans ?_)
    simp
  have h := S.two_mul_euler
  have hV : Fintype.card S.V = 3 * Fintype.card K := by
    change Fintype.card (Fin 3 × K) = _
    simp
  have hT : Fintype.card S.T = Fintype.card K * 4 := by
    change Fintype.card (K × Fin 4) = _
    simp
  rw [hb, hV, hT] at h
  push_cast at h
  linarith

/-- **An embedded annulus has genus `0`.** The columns form one cycle and the link has two
components. -/
theorem stripSurface_hasGenus (k₀ : K)
    (hc : ∀ k k' : K, Relation.ReflTransGen (fun a b => b = n a) k k') (hk : L.k = 2) :
    (stripSurface hn h1 h2 hm hL).HasGenus 0 := by
  refine ⟨⟨⟨(k₀, 0)⟩, ?_⟩, by rw [stripSurface_euler, hk]; norm_num⟩
  let R : K × Fin 4 → K × Fin 4 → Prop := fun i j => ∃ k l, oriOf n i.1 i.2 k = oriOf n j.1 j.2 l
  have sy : ∀ {i j}, Relation.ReflTransGen R i j → Relation.ReflTransGen R j i := fun h =>
    by
    haveI : Std.Symm R := ⟨fun _ _ ⟨k, l, h⟩ => ⟨l, k, h.symm⟩⟩
    exact Std.Symm.symm _ _ h
  have a1 : ∀ k p, Relation.ReflTransGen R (k, 0) (k, p) := by
    intro k p
    have b1 : R (k, 0) (k, 1) := ⟨0, 0, rfl⟩
    have b2 : R (k, 1) (k, 2) := ⟨2, 0, rfl⟩
    have b3 : R (k, 2) (k, 3) := ⟨0, 0, rfl⟩
    fin_cases p
    exacts [.refl, .single b1, (Relation.ReflTransGen.single b1).tail b2,
      ((Relation.ReflTransGen.single b1).tail b2).tail b3]
  have a2 : ∀ k k', Relation.ReflTransGen R (k, 0) (k', 0) := fun k k' =>
    Relation.ReflTransGen.lift (p := R) (fun k => (k, (0 : Fin 4)))
      (fun a b h => ⟨1, 0, by subst h; rfl⟩) _ _ (hc k k')
  rintro ⟨k, p⟩ ⟨k', p'⟩
  exact ((sy (a1 k p)).trans (a2 k k')).trans (a1 k' p')

end Strip

lemma nx_reach (hN : 0 < N) (k k' : Fin N) :
    Relation.ReflTransGen (fun a b => b = nx hN a) k k' := by
  have up : ∀ m (h : m < N), Relation.ReflTransGen (fun a b => b = nx hN a) ⟨0, hN⟩ ⟨m, h⟩ := by
    intro m
    induction m with
    | zero => exact fun _ => .refl
    | succ m ih =>
      exact fun h => (ih (by omega)).tail (Fin.ext (Nat.mod_eq_of_lt h).symm)
  have down : ∀ d (k : Fin N), k.val + d + 1 = N →
      Relation.ReflTransGen (fun a b => b = nx hN a) k ⟨0, hN⟩ := by
    intro d
    induction d with
    | zero =>
      intro k h
      exact .single (Fin.ext (by simp only [nx]; rw [show k.val + 1 = N by omega, Nat.mod_self]))
    | succ d ih =>
      intro k h
      refine .head rfl (ih _ ?_)
      simp only [nx]
      rw [Nat.mod_eq_of_lt (by omega)]
      omega
  exact (down (N - 1 - k.val) k (by have := k.isLt; omega)).trans (up k'.val k'.isLt)

/-- **Two polygons that cobound an embedded annulus, one of them reversed, bound a Seifert surface
of genus `0`.** -/
theorem GeomBraid.CoboundAnnulus.exists_genus_zero {P Q : Polygon ℝ (Fin 3 → ℝ)} (h : GeomBraid.CoboundAnnulus P Q)
    {L : PolygonalLink ℝ (Fin 3 → ℝ)} (hk : L.k = 2)
    (hL : ∀ a b, (a, b) ∈ L.dedges ↔ (a, b) ∈ P.dedges ∨ (b, a) ∈ Q.dedges) :
    ∃ S : SeifertSurface L, S.HasGenus 0 := by
  obtain ⟨N, hN, eP, eQ, f, hf, h0, h2⟩ := h
  have hN3 : 3 ≤ N := by have := P.two_le; omega
  have hN0 : 0 < N := by omega
  have cP : ∀ k : Fin N, P.next (Fin.cast eP.symm k) = Fin.cast eP.symm (nx hN0 k) := fun k => by
    apply Fin.ext
    rw [P.next_val_eq_mod]
    simp only [nx, Fin.coe_cast, eP]
  have cQ : ∀ k : Fin N, Q.next (Fin.cast eQ.symm k) = Fin.cast eQ.symm (nx hN0 k) := fun k => by
    apply Fin.ext
    rw [Q.next_val_eq_mod]
    simp only [nx, Fin.coe_cast, eQ]
  have hm : ∀ k p k' p', MeetsProperly f (univ.image (oriOf (nx hN0) k p))
      (univ.image (oriOf (nx hN0) k' p')) := by
    intro k p k' p' t t' ht ht' e
    rw [image_oriOf] at ht ht'
    refine hf ⟨finProdFinEquiv (k, p), ?_⟩ ⟨finProdFinEquiv (k', p'), ?_⟩ e
    · change IsBaryOn (annTri hN0 (finProdFinEquiv.symm (finProdFinEquiv (k, p))).1 (finProdFinEquiv.symm (finProdFinEquiv (k, p))).2) _
      rw [Equiv.symm_apply_apply]
      exact ht
    · change IsBaryOn (annTri hN0 (finProdFinEquiv.symm (finProdFinEquiv (k', p'))).1 (finProdFinEquiv.symm (finProdFinEquiv (k', p'))).2) _
      rw [Equiv.symm_apply_apply]
      exact ht'
  have hL' : ∀ a b, (a, b) ∈ L.dedges ↔ ∃ k, (a, b) = (f (0, k), f (0, nx hN0 k)) ∨
      (a, b) = (f (2, nx hN0 k), f (2, k)) := by
    intro a b
    rw [hL, exists_or]
    refine or_congr ?_ ?_
    · constructor
      · rintro ⟨j, e⟩
        refine ⟨Fin.cast eP j, ?_⟩
        rw [h0, h0, ← cP]; exact e
      · rintro ⟨k, e⟩
        refine ⟨Fin.cast eP.symm k, ?_⟩
        rw [cP, ← h0, ← h0]; exact e
    · constructor
      · rintro ⟨j, e⟩
        refine ⟨Fin.cast eQ j, ?_⟩
        rw [h2, h2, ← cQ]; exact Prod.ext (congrArg Prod.snd e) (congrArg Prod.fst e)
      · rintro ⟨k, e⟩
        refine ⟨Fin.cast eQ.symm k, ?_⟩
        rw [cQ, ← h2, ← h2]; exact Prod.ext (congrArg Prod.snd e) (congrArg Prod.fst e)
  exact ⟨_, stripSurface_hasGenus (Finite.injective_iff_bijective.1 (nx_injective hN0))
    (nx_ne (by omega)) (nx_nx_ne hN3) hm hL' ⟨0, hN0⟩ (nx_reach hN0) hk⟩

/-- **The link bounds an annulus**: it has two components, and a link of the same type has a
connected Seifert surface of genus `0`. -/
def BoundsAnnulus (L : PolygonalLink ℝ (Fin 3 → ℝ)) : Prop :=
  L.k = 2 ∧ ∃ (L' : PolygonalLink ℝ (Fin 3 → ℝ)) (S : SeifertSurface L'), DeltaEquiv L L' ∧ S.HasGenus 0

lemma BoundsAnnulus.genus {L : PolygonalLink ℝ (Fin 3 → ℝ)} (h : BoundsAnnulus L) :
    seifertGenus L = 0 := by
  obtain ⟨-, L', S, h1, h2⟩ := h
  exact Nat.le_zero.1 (seifertGenus_le h1 S h2)

namespace GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure

variable (w : BraidWord 2)

/-- **The closure of a two-strand braid with the component of the second strand reversed.** -/
noncomputable def antiparallelClosure : PolygonalLink ℝ (Fin 3 → ℝ) :=
  haveI : DecidablePred fun a : Fin (closureLink w).k => repOf w a = 1 := fun a =>
    inferInstanceAs (Decidable ((repOf w a : Fin 2) = 1))
  (closureLink w).revComps fun a => repOf w a = 1

lemma reps_of_pure (hw : endPerm w = 1) : reps w = univ := by
  ext r
  simp only [reps, hw, Finset.mem_filter, Finset.mem_univ, true_and, iff_true]
  intro s h
  exact (Equiv.Perm.sameCycle_one.1 h).le

/-- **A closed pure two-strand braid with one component reversed bounds an annulus**, the twisted
band between its two strands. -/
theorem antiparallelClosure_boundsAnnulus (hw : endPerm w = 1) (hm : 0 < w.length) :
    BoundsAnnulus (antiparallelClosure w) := by
  have hk : (antiparallelClosure w).k = 2 := by
    change (reps w).card = 2
    rw [reps_of_pure w hw]; rfl
  have hs : ∀ r, ∃ a, repOf w a = r := fun r => by
    have h : r ∈ Set.range ((reps w).orderEmbOfFin rfl) := by
      rw [Finset.range_orderEmbOfFin, reps_of_pure w hw]; exact Finset.mem_coe.2 (Finset.mem_univ r)
    exact h
  obtain ⟨S, hS⟩ := (closure_cobound w hw hm).exists_genus_zero hk (fun a b => by
    rw [antiparallelClosure, PolygonalLink.mem_dedges_revComps]
    change (∃ i : Fin (reps w).card,
      (repOf w i = 1 ∧ (b, a) ∈ (closureComp w (repOf w i)).dedges) ∨
        (¬repOf w i = 1 ∧ (a, b) ∈ (closureComp w (repOf w i)).dedges)) ↔ _
    constructor
    · rintro ⟨i, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩
      · exact Or.inr (h1 ▸ h2)
      · refine Or.inl ?_
        have h3 : repOf w i = 0 := by revert h1; generalize repOf w i = r; revert r; decide
        rwa [h3] at h2
    · rintro (h | h)
      · obtain ⟨i, hi⟩ := hs 0
        exact ⟨i, Or.inr ⟨by rw [hi]; decide, by rwa [hi]⟩⟩
      · obtain ⟨i, hi⟩ := hs 1
        exact ⟨i, Or.inl ⟨hi, by rwa [hi]⟩⟩)
  exact ⟨hk, _, S, Relation.EqvGen.refl _, hS⟩

end GeomBraid

end QOU.MathlibExt.PL
