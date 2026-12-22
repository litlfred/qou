import MathlibExt.Electrical.RingKirchhoff
import MathlibExt.Electrical.CitedStarTriangle

/-!
# The star–triangle move does not change the response of the whole network

A network on `V` over a commutative ring is seen from a set `S` of boundary vertices through the
pairs (boundary potentials `f`, boundary currents `J`) that it allows: there is a potential on `V`
that agrees with `f` on `S`, has current `J` out of each vertex of `S`, and is harmonic at every
other vertex (`Responds`). A family `Λ` is a response matrix when the allowed pairs are exactly the
pairs `J = Λ f` (`IsResponse`).

* `responds_star_iff_triangle`: let `G` be any network, let `x, y, z, u` be distinct, with `u` not in
  `S` and isolated in `G`. Joining `u` to `x, y, z` with conductances `a, b, c` allows the same pairs
  as joining `y–z`, `x–z`, `x–y` with conductances `bc·d, ac·d, ab·d`, where `d` inverts `a + b + c`.
  No order, no positivity and no connectedness are used.
* `isResponse_star_iff_triangle`: hence the two networks have the same response matrices.
* `isResponse_kennelly_YDelta`, `isResponse_kennelly_DeltaY`: Kennelly's two parametrisations over a
  field.

## References

* A. E. Kennelly, Electrical World and Engineer 34 (1899) 413–414.
* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015),
  Prop. 2.2. [lam-pylyavskyy2015]
-/

namespace MathlibExt.Electrical

open Finset

variable {V : Type*} [Fintype V] [DecidableEq V] {R : Type*} [CommRing R]

namespace RNetwork

/-- The pairs (boundary potentials, boundary currents) that a network allows on `S`. -/
def Responds (N : RNetwork V R) (S : Finset V) (f J : V → R) : Prop :=
  ∃ φ : V → R, (∀ s ∈ S, φ s = f s ∧ N.lap φ s = J s) ∧ ∀ x, x ∉ S → N.lap φ x = 0

/-- `Λ` is the response matrix of `N` on `S`: the allowed pairs are the pairs `J = Λ f`. -/
def IsResponse (N : RNetwork V R) (S : Finset V) (Λ : V → V → R) : Prop :=
  ∀ f J, N.Responds S f J ↔ ∀ s ∈ S, J s = ∑ t ∈ S, Λ s t * f t

/-- The network `G` with one more edge of conductance `g` between `x` and `y`. -/
def addEdge (G : RNetwork V R) (x y : V) (g : R) : RNetwork V R where
  c p q := G.c p q + if (p = x ∧ q = y) ∨ (p = y ∧ q = x) then g else 0
  symm p q := by
    rw [G.symm p q]
    congr 1
    refine if_congr ?_ rfl rfl
    tauto

/-- An added edge changes the divergence at its two ends only. -/
theorem lap_addEdge (G : RNetwork V R) {x y : V} (hxy : x ≠ y) (g : R) (φ : V → R) (p : V) :
    (G.addEdge x y g).lap φ p = G.lap φ p
      + ((if p = x then g * (φ x - φ y) else 0) + if p = y then g * (φ y - φ x) else 0) := by
  simp only [lap, addEdge, add_mul, sum_add_distrib]
  congr 1
  by_cases h1 : p = x
  · subst h1
    simp [hxy, ite_mul]
  · by_cases h2 : p = y
    · subst h2
      simp [h1, ite_mul]
    · simp [h1, h2]

/-- `G` with a star: the vertex `u` joined to `x, y, z` with conductances `a, b, c`. -/
def addStar (G : RNetwork V R) (u x y z : V) (a b c : R) : RNetwork V R :=
  ((G.addEdge u x a).addEdge u y b).addEdge u z c

/-- `G` with a triangle: conductance `A` on `y–z`, `B` on `x–z`, `C` on `x–y`. -/
def addTriangle (G : RNetwork V R) (x y z : V) (A B C : R) : RNetwork V R :=
  ((G.addEdge y z A).addEdge x z B).addEdge x y C

/-- **Star–triangle move, response form.** Replacing a star at an interior vertex by the Kennelly
triangle keeps the allowed boundary pairs of the whole network. -/
theorem responds_star_iff_triangle (G : RNetwork V R) {u x y z : V} (hux : u ≠ x) (huy : u ≠ y)
    (huz : u ≠ z) (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z) (hu : ∀ p, G.c u p = 0)
    {S : Finset V} (huS : u ∉ S) (a b c d : R) (hd : (a + b + c) * d = 1) (f J : V → R) :
    (G.addStar u x y z a b c).Responds S f J ↔
      (G.addTriangle x y z (b * c * d) (a * c * d) (a * b * d)).Responds S f J := by
  -- `G` does not see the value at `u`
  have hG : ∀ (φ ψ : V → R), (∀ p, p ≠ u → φ p = ψ p) → ∀ p, G.lap φ p = G.lap ψ p := by
    intro φ ψ h p
    refine sum_congr rfl fun q _ => ?_
    by_cases hp : p = u
    · subst hp; simp [hu]
    · by_cases hq : q = u
      · subst hq; rw [G.symm, hu]; simp
      · rw [h p hp, h q hq]
  have hGu : ∀ φ : V → R, G.lap φ u = 0 := fun φ => sum_eq_zero fun q _ => by rw [hu, zero_mul]
  -- away from `u` the two networks have the same divergence once `φ u` is the weighted mean
  have key : ∀ (φ ψ : V → R), (∀ p, p ≠ u → φ p = ψ p) →
      φ u = d * (a * φ x + b * φ y + c * φ z) → ∀ p, p ≠ u →
      (G.addStar u x y z a b c).lap φ p
        = (G.addTriangle x y z (b * c * d) (a * c * d) (a * b * d)).lap ψ p := by
    intro φ ψ h hφ p hp
    simp only [addStar, addTriangle, lap_addEdge _ hux, lap_addEdge _ huy, lap_addEdge _ huz,
      lap_addEdge _ hxy, lap_addEdge _ hxz, lap_addEdge _ hyz, hG φ ψ h p, if_neg hp, hφ,
      ← h x hux.symm, ← h y huy.symm, ← h z huz.symm]
    by_cases h1 : p = x
    · subst h1
      simp only [if_true, if_neg hxy, if_neg hxz]
      linear_combination (-(a * φ p)) * hd
    · by_cases h2 : p = y
      · subst h2
        simp only [if_true, if_neg h1, if_neg hyz]
        linear_combination (-(b * φ p)) * hd
      · by_cases h3 : p = z
        · subst h3
          simp only [if_true, if_neg h1, if_neg h2]
          linear_combination (-(c * φ p)) * hd
        · simp [h1, h2, h3]
  have hstar : ∀ φ : V → R, (G.addStar u x y z a b c).lap φ u
      = (a + b + c) * φ u - (a * φ x + b * φ y + c * φ z) := by
    intro φ
    simp only [addStar, lap_addEdge _ hux, lap_addEdge _ huy, lap_addEdge _ huz, hGu, if_true,
      if_neg hux, if_neg huy, if_neg huz]
    ring
  have htri : ∀ ψ : V → R,
      (G.addTriangle x y z (b * c * d) (a * c * d) (a * b * d)).lap ψ u = 0 := by
    intro ψ
    simp [addTriangle, lap_addEdge _ hxy, lap_addEdge _ hxz, lap_addEdge _ hyz, hGu, hux, huy, huz]
  have hne : ∀ s ∈ S, s ≠ u := fun s hs h => huS (h ▸ hs)
  constructor
  · rintro ⟨φ, h1, h2⟩
    have h0 := h2 u huS
    rw [hstar] at h0
    have hm : φ u = d * (a * φ x + b * φ y + c * φ z) := by
      linear_combination d * h0 - φ u * hd
    have hk := key φ φ (fun _ _ => rfl) hm
    refine ⟨φ, fun s hs => ⟨(h1 s hs).1, ?_⟩, fun p hp => ?_⟩
    · rw [← hk s (hne s hs)]; exact (h1 s hs).2
    · by_cases hpu : p = u
      · subst hpu; exact htri φ
      · rw [← hk p hpu]; exact h2 p hp
  · rintro ⟨ψ, h1, h2⟩
    set φ := Function.update ψ u (d * (a * ψ x + b * ψ y + c * ψ z)) with hφ
    have hoff : ∀ p, p ≠ u → φ p = ψ p := fun p hp => Function.update_of_ne hp _ _
    have hm : φ u = d * (a * φ x + b * φ y + c * φ z) := by
      rw [hoff x hux.symm, hoff y huy.symm, hoff z huz.symm, hφ, Function.update_self]
    have hk := key φ ψ hoff hm
    refine ⟨φ, fun s hs => ⟨(hoff s (hne s hs)).trans (h1 s hs).1, ?_⟩, fun p hp => ?_⟩
    · rw [hk s (hne s hs)]; exact (h1 s hs).2
    · by_cases hpu : p = u
      · subst hpu
        rw [hstar, hm]
        linear_combination (a * φ x + b * φ y + c * φ z) * hd
      · rw [hk p hpu]; exact h2 p hp

/-- **The star–triangle move keeps the response matrix of the whole network.** -/
theorem isResponse_star_iff_triangle (G : RNetwork V R) {u x y z : V} (hux : u ≠ x) (huy : u ≠ y)
    (huz : u ≠ z) (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z) (hu : ∀ p, G.c u p = 0)
    {S : Finset V} (huS : u ∉ S) (a b c d : R) (hd : (a + b + c) * d = 1) (Λ : V → V → R) :
    (G.addStar u x y z a b c).IsResponse S Λ ↔
      (G.addTriangle x y z (b * c * d) (a * c * d) (a * b * d)).IsResponse S Λ :=
  forall₂_congr fun f J => iff_congr
    (G.responds_star_iff_triangle hux huy huz hxy hxz hyz hu huS a b c d hd f J) Iff.rfl

end RNetwork

namespace Cited

open RNetwork

variable {K : Type*} [Field K]

/-- **Lam–Pylyavskyy Prop. 2.2 (Kennelly), star to triangle.** With
`A = bc/(a+b+c)`, `B = ac/(a+b+c)`, `C = ab/(a+b+c)`, switching the star for the triangle does not
change the response matrix of the whole network.
Cited result: arxiv-1103.3475v3#proposition:2.2 -/
theorem isResponse_kennelly_YDelta (G : RNetwork V K) {u x y z : V} (hux : u ≠ x) (huy : u ≠ y)
    (huz : u ≠ z) (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z) (hu : ∀ p, G.c u p = 0)
    {S : Finset V} (huS : u ∉ S) (a b c : K) (hs : a + b + c ≠ 0) (Λ : V → V → K) :
    (G.addStar u x y z a b c).IsResponse S Λ ↔
      (G.addTriangle x y z (kennellyYDelta a b c).1 (kennellyYDelta a b c).2.1
        (kennellyYDelta a b c).2.2).IsResponse S Λ := by
  simpa only [kennellyYDelta, div_eq_mul_inv] using
    G.isResponse_star_iff_triangle hux huy huz hxy hxz hyz hu huS a b c _ (mul_inv_cancel₀ hs) Λ

/-- **Lam–Pylyavskyy Prop. 2.2 (Kennelly), triangle to star.** With `P = AB + AC + BC`,
`a = P/A`, `b = P/B`, `c = P/C`, switching the triangle for the star does not change the response
matrix of the whole network. Cited result: arxiv-1103.3475v3#proposition:2.2 -/
theorem isResponse_kennelly_DeltaY (G : RNetwork V K) {u x y z : V} (hux : u ≠ x) (huy : u ≠ y)
    (huz : u ≠ z) (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z) (hu : ∀ p, G.c u p = 0)
    {S : Finset V} (huS : u ∉ S) (A B C : K) (hA : A ≠ 0) (hB : B ≠ 0) (hC : C ≠ 0)
    (hP : A * B + A * C + B * C ≠ 0) (Λ : V → V → K) :
    (G.addTriangle x y z A B C).IsResponse S Λ ↔
      (G.addStar u x y z (kennellyDeltaY A B C).1 (kennellyDeltaY A B C).2.1
        (kennellyDeltaY A B C).2.2).IsResponse S Λ := by
  have hs : (kennellyDeltaY A B C).1 + (kennellyDeltaY A B C).2.1 + (kennellyDeltaY A B C).2.2
      ≠ 0 := fun h0 => hA <| by
    have h := congrArg Prod.fst (kennelly_YDelta_DeltaY A B C hA hB hC hP)
    simpa only [kennellyYDelta, h0, div_zero] using h.symm
  rw [isResponse_kennelly_YDelta G hux huy huz hxy hxz hyz hu huS _ _ _ hs,
    kennelly_YDelta_DeltaY A B C hA hB hC hP]

end Cited

end MathlibExt.Electrical
