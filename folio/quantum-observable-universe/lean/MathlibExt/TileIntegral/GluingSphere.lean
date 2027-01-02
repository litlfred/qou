import MathlibExt.TileIntegral.Gluing
import MathlibExt.TileIntegral.SphereCount

/-!
# A connected diagram with two more regions than crossings is drawn on a sphere

`MathlibExt.TileIntegral.Gluing` shows that the glued octahedra of a diagram have the link group as fundamental group, if the diagram is
connected and "drawn on a sphere". Here both hypotheses follow from a count.

* `Drawn`: the crossings are connected through the arcs, and the corners are labelled by `F`, with one label along each side of an arc, where `F` has two more
  elements than there are crossings. Then `F` is the set of the regions.
* `Drawn.spherical`, `Drawn.connected`: the two hypotheses, for every group.
* `link_group_of_count`: **the glued octahedra have the link group as fundamental group**.
* `path_side`, `meridian_down`, `meridian_up`: on the boundary of the glued space, the way along the left side of a strand is the product of the
  elements of the strands above it, and the loop around an arc whose level changes is the element of the arc. So the torus of a component has the meridian and the longitude of the component.
-/

set_option autoImplicit false

open Finset

namespace MathlibExt.TileIntegral.Gluing

variable {χ : Type*} [Fintype χ] [DecidableEq χ] (D : Gluing χ) {G : Type*} [Group G]

/-- **A connected diagram with two more regions than crossings.** -/
structure Drawn (F : Type*) [Fintype F] where
  /-- the region of a corner -/
  reg : Corner χ → F
  side : ∀ p s, reg (D.start p s) = reg (D.enter (D.next p) s)
  onto : Function.Surjective reg
  linked : ∀ f : χ → ZMod 2, (∀ p, f p.1 = f (D.next p).1) → ∀ c c', f c = f c'
  count : Fintype.card F = Fintype.card χ + 2

variable {D} {F : Type*} [Fintype F]

omit [Fintype χ] [DecidableEq χ] in
/-- A function on the regions with equal values on the two sides of each arc takes one value at a crossing. -/
theorem same_at {T : Type*} {z : Corner χ → T} (h : ∀ p s, z (D.start p s) = z (D.enter (D.next p) s))
    (h' : ∀ p, z (D.start p true) = z (D.start p false)) (c : χ) (l o : Bool) : z (c, l, o) = z (c, true, true) := by
  have h1 : z (c, true, true) = z (c, false, true) := h' (c, true)
  have h2 : z (c, true, false) = z (c, false, false) := by
    have e := h' (D.next.symm (c, true))
    rwa [h, h, Equiv.apply_symm_apply] at e
  have h3 := h' (c, false)
  have h4 := h' (D.next.symm (c, false))
  rw [h, h, Equiv.apply_symm_apply] at h4
  cases hc : D.pos c <;> cases l <;> cases o <;> simp [start, enter, hc] at h3 h4 ⊢ <;> simp_all

namespace Drawn

variable (S : D.Drawn F)

omit [DecidableEq χ] in
include S in
/-- The regions are connected through the arcs. -/
theorem const {T : Type*} {z : Corner χ → T} (h : ∀ p s, z (D.start p s) = z (D.enter (D.next p) s))
    (h' : ∀ p, z (D.start p true) = z (D.start p false)) (k k' : Corner χ) : z k = z k' := by
  have at' := same_at h h'
  have step : ∀ p : χ × Bool, z (p.1, true, true) = z ((D.next p).1, true, true) := fun p => by
    have e := h p true
    have hk : ∀ q, (D.start q true).1 = q.1 ∧ (D.enter q true).1 = q.1 := by rintro ⟨c, b⟩; cases b <;> simp [start, enter]
    have e' := (at' (D.start p true).1 _ _).symm.trans (e.trans (at' (D.enter (D.next p) true).1 _ _))
    rwa [(hk _).1, (hk _).2] at e'
  have : ∀ c, ∃ i : ZMod 2, i = 1 ↔ z (c, true, true) = z (k.1, true, true) := fun c => by
    by_cases hc : z (c, true, true) = z (k.1, true, true)
    · exact ⟨1, by simp [hc]⟩
    · exact ⟨0, by simp [hc]⟩
  choose i hi using this
  have two : ∀ x y : ZMod 2, (x = 1 ↔ y = 1) → x = y := by decide
  have h1 := S.linked i (fun p => two _ _ (by rw [hi, hi, step])) k'.1 k.1
  have h2 := (hi k'.1).1 (h1.trans ((hi k.1).2 rfl))
  exact (at' k.1 _ _).trans (h2.symm.trans (at' k'.1 _ _).symm)

omit [DecidableEq χ] in
include S in
/-- The second hypothesis, for every group. -/
theorem connected : D.Connected G := fun z h1 h2 => by
  rcases isEmpty_or_nonempty (Corner χ) with h | ⟨⟨k⟩⟩
  · exact ⟨1, fun k => h.elim k⟩
  · exact ⟨z k, fun k' => S.const h1 h2 k' k⟩

/-- The graph of the crossings, the arcs and the regions. -/
def graph [DecidableEq F] : SphereGraph χ (χ × Bool) F where
  a p := p.1
  b p := (D.next p).1
  s p := S.reg (D.start p true)
  t p := S.reg (D.start p false)
  connV := S.linked
  connF f h r r' := by
    obtain ⟨k, rfl⟩ := S.onto r
    obtain ⟨k', rfl⟩ := S.onto r'
    exact S.const (z := fun k => f (S.reg k)) (fun p s => congrArg f (S.side p s)) h k k'
  inc u r := by
    let g : Corner χ → ZMod 2 := fun k => if S.reg k = r then 1 else 0
    have h1 : ∀ w : χ × Bool → ZMod 2, ∑ p : χ × Bool, (if p.1 = u then 1 else 0) * w p = w (u, true) + w (u, false) := fun w => by
      rw [Fintype.sum_prod_type]; simp [Finset.sum_ite_eq']
    have h2 : ∑ p : χ × Bool, (if (D.next p).1 = u then 1 else 0) * (g (D.start p true) + g (D.start p false)) =
        ∑ q : χ × Bool, (if q.1 = u then 1 else 0) * (g (D.enter q true) + g (D.enter q false)) :=
      Fintype.sum_equiv D.next _ _ fun p => by simp only [g, S.side]
    simp only [add_mul, sum_add_distrib]
    refine (congrArg₂ (· + ·) (h1 fun p => g (D.start p true) + g (D.start p false)) (h2.trans (h1 _))).trans ?_
    have c2 : ∀ x y z w : ZMod 2, x + y + (z + w) + (x + z + (y + w)) = 0 := by decide
    have c3 : ∀ x y z w : ZMod 2, x + y + (z + w) + (w + z + (y + x)) = 0 := by decide
    cases hc : D.pos u <;> simp only [start, enter, hc, Bool.false_eq_true, ite_false, ite_true, Bool.not_true, Bool.not_false] <;>
      generalize g (u, true, true) = x <;> generalize g (u, false, true) = y <;> generalize g (u, true, false) = z <;>
      generalize g (u, false, false) = w <;> revert x y z w <;> decide
  euler := by rw [S.count, Fintype.card_prod, Fintype.card_bool]; omega

include S in
/-- **A connected diagram with two more regions than crossings is drawn on a sphere**, as far as any group can see. -/
theorem spherical [DecidableEq F] : D.Spherical G := by
  intro o ho
  rcases isEmpty_or_nonempty χ with h | h
  · exact ⟨fun k => h.elim k.1, fun p => h.elim p.1, fun p => h.elim p.1⟩
  have : Nonempty F := Nonempty.map (fun x : χ => S.reg (x, true, true)) inferInstance
  obtain ⟨z, hz⟩ := S.graph.trivial_of_ends o (by
    intro z e u he hu
    by_contra hcon
    push Not at hcon
    obtain ⟨loop, other⟩ := hcon
    let o' := S.graph.move o z
    have hpf : D.PlaneFlat o' := by
      intro c
      have h1 := ho c
      have hs : ∀ q s, S.reg (D.start (D.next.symm q) s) = S.reg (D.enter q s) := fun q s => by rw [S.side, Equiv.apply_symm_apply]
      simp only [o', SphereGraph.move, graph, hs]
      rw [h1]
      cases hc : D.pos c <;> simp [start, enter, hc] <;> group
    have triv : ∀ q : χ × Bool, (q.1 = u ∨ (D.next q).1 = u) → q ≠ e → o' q = 1 := fun q hq hne => by
      by_contra h; exact hq.elim (other q hne h).1 (other q hne h).2
    have h1 := hpf u
    have p1 : ∀ b, (D.next (D.next.symm (u, b))).1 = u := fun b => by rw [Equiv.apply_symm_apply]
    have nl : ∀ b b', (u, b) = e → D.next.symm (u, b') ≠ e := fun b b' h h' => loop (by
      change e.1 = (D.next e).1
      rw [← h', Equiv.apply_symm_apply, h', ← h])
    have ne : D.next.symm (u, true) ≠ D.next.symm (u, false) := fun h => by simpa using D.next.symm.injective h
    refine he (show o' e = 1 from ?_)
    rcases hu with hu | hu
    · obtain ⟨c, b⟩ := e
      obtain rfl : c = u := hu
      have t1 := triv (D.next.symm (c, true)) (.inr (p1 _)) (nl b true rfl)
      have t2 := triv (D.next.symm (c, false)) (.inr (p1 _)) (nl b false rfl)
      cases b
      · have t3 := triv (c, true) (.inl rfl) (by simp)
        rw [t1, t2, t3] at h1
        cases hc : D.pos c <;> simpa [hc] using h1
      · have t3 := triv (c, false) (.inl rfl) (by simp)
        rw [t1, t2, t3] at h1
        cases hc : D.pos c <;> simpa [hc] using h1
    · obtain ⟨b, rfl⟩ : ∃ b, e = D.next.symm (u, b) := ⟨(D.next e).2, by rw [Equiv.eq_symm_apply]; exact Prod.ext hu rfl⟩
      have t1 := triv (u, true) (.inl rfl) fun h => nl _ _ h rfl
      have t2 := triv (u, false) (.inl rfl) fun h => nl _ _ h rfl
      cases b
      · have t3 := triv _ (.inr (p1 true)) ne
        rw [t1, t2, t3] at h1
        cases hc : D.pos u <;> simpa [hc] using h1.symm
      · have t3 := triv _ (.inr (p1 false)) ne.symm
        rw [t1, t2, t3] at h1
        cases hc : D.pos u <;> simpa [hc] using h1.symm)
  refine ⟨fun k => z (S.reg k), fun p s => congrArg z (S.side p s), fun p => ?_⟩
  have h1 : z (S.reg (D.start p true)) * o p * (z (S.reg (D.start p false)))⁻¹ = 1 := hz p
  rw [mul_inv_eq_one] at h1
  simp only [← h1]; group

end Drawn

/-- **The glued octahedra have the link group as fundamental group**, for a connected diagram with two more regions than crossings in which every
strand passes above and below. -/
theorem link_group_of_count [DecidableEq F] (S : D.Drawn F) (hD : D.BothLevels) :
    (∀ m : χ × Bool → G, D.Wirtinger m → D.Flat (D.ofColouring m)) ∧
    (∀ g : System χ G, D.Flat g → ∃ m, D.Wirtinger m ∧ D.Gauge g (D.ofColouring m)) ∧
    ∀ m m' : χ × Bool → G, D.Wirtinger m → D.Wirtinger m' →
      (D.Gauge (D.ofColouring m) (D.ofColouring m') ↔ ∃ a : G, ∀ p, m' p = a * m p * a⁻¹) :=
  D.link_group hD S.spherical S.connected

/-! ## Meridian and longitude -/

omit [Fintype χ] [DecidableEq χ]

variable (D) in
/-- What a passage adds to the longitude: nothing above, and the element of the upper strand or its inverse below. -/
def over (m : χ × Bool → G) (p : χ × Bool) : G := if p.2 then 1 else if D.pos p.1 then (m (p.1, true))⁻¹ else m (p.1, true)

/-- **The longitude**: the way along the left side of a strand is the product of the elements of the strands above it. -/
theorem path_left (m : χ × Bool → G) (p : χ × Bool) (n : ℕ) :
    path D.next (fun p => D.ofColouring m p true) p n =
      way m (D.start p true) * path D.next (fun q => D.over m (D.next q)) p n * (way m (D.start ((D.next ^ n) p) true))⁻¹ := by
  have step : ∀ q, (way m (D.enter q true))⁻¹ * way m (D.start q true) = D.over m q := by
    rintro ⟨c, b⟩; cases b <;> cases h : D.pos c <;> simp [way, enter, start, over, h]
  induction n with
  | zero => simp [path_zero]
  | succ n ih =>
    rw [path_succ, path_succ, ih, pow_succ', Equiv.Perm.mul_apply, ← step]; simp only [ofColouring, ofWays]; group

/-- **The meridian**: through the left face of an arc from a passage above to one below, and back through the right face, one goes round the strand. -/
theorem meridian_down (m : χ × Bool → G) {p : χ × Bool} (h : p.2 = true) (h' : (D.next p).2 = false) :
    D.ofColouring m p true * (D.ofColouring m p false)⁻¹ = (m p)⁻¹ := by
  obtain ⟨c, b⟩ := p
  cases h
  generalize hq : D.next (c, true) = q at h'
  obtain ⟨c', b'⟩ := q
  cases h'
  cases hc : D.pos c' <;> simp [ofColouring, ofWays, way, start, enter, hq, hc]

/-- The same for an arc from a passage below to one above, seen from the left region. -/
theorem meridian_up {m : χ × Bool → G} (hm : D.Wirtinger m) {p : χ × Bool} (h : p.2 = false) (h' : (D.next p).2 = true) :
    (way m (D.start p true))⁻¹ * (D.ofColouring m p true * (D.ofColouring m p false)⁻¹) * way m (D.start p true) = m p := by
  obtain ⟨c, b⟩ := p
  cases h
  have h1 := (hm (D.next (c, false)).1).1
  generalize hq : D.next (c, false) = q at h' h1
  obtain ⟨c', b'⟩ := q
  cases h'
  rw [← hq, Equiv.symm_apply_apply, hq] at h1
  cases hc : D.pos c <;> simp [ofColouring, ofWays, way, start, enter, hq, hc, h1]

/-! ## The figure-eight knot -/

/-- The figure-eight knot: four crossings and six regions. -/
def eightDrawn : eight.Drawn (Fin 6) where
  reg := eightRegion
  side := eight_regions
  onto := by decide
  linked := by decide
  count := by decide

end MathlibExt.TileIntegral.Gluing
