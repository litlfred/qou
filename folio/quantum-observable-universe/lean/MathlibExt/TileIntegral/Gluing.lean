import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Algebra.Group.End
import Mathlib.GroupTheory.Perm.Cycle.Basic
import Mathlib.Tactic.Group
import Mathlib.Tactic.FinCases
import MathlibExt.TileIntegral.DiagramKnots

/-!
# The glued octahedra of a link diagram have the link group as their fundamental group

A diagram is given by its crossings `χ`, the sign of each, and the permutation `next` of the passages `(c, over)` and `(c, under)`: after a
passage the strand comes to the next one. Put an octahedron at each crossing, with one pole on each of the two strands. Its eight faces
belong to the two sides of the four arcs that end there, and the two ends of an arc are glued, left side to left side and right to right.

The fundamental groupoid of the glued space without its vertices has one object for each octahedron, one generator for each face, and one
relation for each edge. A homomorphism to a group `G` is a `System`: an element for each side of each arc. The edges are

* one for each region: the faces met when one walks round the region (`Regions`);
* one for each piece of a strand from one passage below to the next passage below, and one from one passage above to the next one above: the left
  sides and the right sides of the arcs on the way have the same product (`Runs`).

Results, for every group `G`:

* `flat_ofColouring`: a solution of the Wirtinger relations gives a flat system.
* `exists_colouring`: if the diagram is drawn on a sphere, every flat system comes from a solution of the Wirtinger relations, up to
  the choice of the base points.
* `gauge_iff_conj`: for a connected diagram two solutions give the same system up to base points if and only if they are conjugate.
* `link_group` puts the three together, and `eight_group` is the figure-eight knot, where nothing is assumed.

"Drawn on a sphere" enters only through `Spherical`: an assignment to the arcs whose product round each crossing is one is a quotient
of an assignment to the regions. If a strand stays on one level, two more edges run along it, which `Runs` does not list; the results exclude this
by `BothLevels`. That the generators and relations above present the fundamental groupoid, and that the space is the complement
of the link and two points, is not in Lean.

-- Ref: [kim-kim-yoon2018] Kim, Kim, Yoon, Octahedral developing of knot complement I, arXiv:1612.02928.
-/

set_option autoImplicit false

namespace MathlibExt.TileIntegral

/-- **A link diagram**: signs and the order of the passages. `(c, true)` is the passage above at `c`, `(c, false)` the one below. -/
structure Gluing (χ : Type*) where
  /-- is the sign `+1`? -/
  pos : χ → Bool
  /-- the next passage of the strand -/
  next : Equiv.Perm (χ × Bool)

namespace Gluing

variable {χ : Type*} (D : Gluing χ) {G : Type*} [Group G]

/-- A corner of a region at a crossing: left or right of the upper strand, and after (`true`) or before the crossing on that strand. -/
abbrev Corner (χ : Type*) := χ × Bool × Bool

/-- The corner at which the left (`true`) or right side of the arc after a passage begins. At sign `+1` the lower strand goes from right to left. -/
def start : χ × Bool → Bool → Corner χ
  | (c, true), s => (c, s, true)
  | (c, false), s => (c, D.pos c, if D.pos c then !s else s)

/-- The corner at which a side of the arc before a passage ends. -/
def enter : χ × Bool → Bool → Corner χ
  | (c, true), s => (c, s, false)
  | (c, false), s => (c, !D.pos c, if D.pos c then !s else s)

/-! ## Walks round the regions -/

/-- Walk with the region on the left: along the left side of an arc, and back along the right side. Here the side begins. -/
def source (x : (χ × Bool) × Bool) : Corner χ := if x.2 then D.start x.1 true else D.enter (D.next x.1) false

/-- Here the side ends. -/
def target (x : (χ × Bool) × Bool) : Corner χ := if x.2 then D.enter (D.next x.1) true else D.start x.1 false

/-- The side that begins at a corner. -/
def sourceInv : Corner χ → (χ × Bool) × Bool
  | (c, true, true) => ((c, true), true)
  | (c, false, false) => (D.next.symm (c, true), false)
  | (c, false, true) => if D.pos c then (D.next.symm (c, false), false) else ((c, false), true)
  | (c, true, false) => if D.pos c then ((c, false), true) else (D.next.symm (c, false), false)

/-- The side that ends at a corner. -/
def targetInv : Corner χ → (χ × Bool) × Bool
  | (c, false, true) => ((c, true), false)
  | (c, true, false) => (D.next.symm (c, true), true)
  | (c, false, false) => if D.pos c then (D.next.symm (c, false), true) else ((c, false), false)
  | (c, true, true) => if D.pos c then ((c, false), false) else (D.next.symm (c, false), true)

/-- Every corner is the beginning of one side. -/
def sourceEquiv : (χ × Bool) × Bool ≃ Corner χ where
  toFun := D.source
  invFun := D.sourceInv
  left_inv := by
    rintro ⟨p, s⟩
    cases s
    · obtain ⟨⟨c, b⟩, rfl⟩ := D.next.symm.surjective p
      cases b <;> cases h : D.pos c <;> simp [source, sourceInv, enter, h]
    · obtain ⟨c, b⟩ := p
      cases b <;> cases h : D.pos c <;> simp [source, sourceInv, start, h]
  right_inv := by
    rintro ⟨c, l, o⟩
    cases l <;> cases o <;> cases h : D.pos c <;> simp [source, sourceInv, start, enter, h]

/-- Every corner is the end of one side. -/
def targetEquiv : (χ × Bool) × Bool ≃ Corner χ where
  toFun := D.target
  invFun := D.targetInv
  left_inv := by
    rintro ⟨p, s⟩
    cases s
    · obtain ⟨c, b⟩ := p
      cases b <;> cases h : D.pos c <;> simp [target, targetInv, start, h]
    · obtain ⟨⟨c, b⟩, rfl⟩ := D.next.symm.surjective p
      cases b <;> cases h : D.pos c <;> simp [target, targetInv, enter, h]
  right_inv := by
    rintro ⟨c, l, o⟩
    cases l <;> cases o <;> cases h : D.pos c <;> simp [target, targetInv, start, enter, h]

/-- **The walk round the regions**: the next side. Its cycles are the regions. -/
def walk : Equiv.Perm ((χ × Bool) × Bool) := D.targetEquiv.trans D.sourceEquiv.symm

theorem source_walk (x : (χ × Bool) × Bool) : D.source (D.walk x) = D.target x := D.sourceEquiv.apply_symm_apply _

/-! ## Flat systems -/

/-- An element for each side of each arc: the way from one octahedron to the next, through the two faces that are glued there. -/
abbrev System (χ G : Type*) := χ × Bool → Bool → G

/-- The element of a side in the direction of the walk. -/
def along (g : System χ G) (x : (χ × Bool) × Bool) : G := if x.2 then g x.1 true else (g x.1 false)⁻¹

/-- The product along the first `n` steps of a permutation. -/
def path {X : Type*} (π : Equiv.Perm X) (f : X → G) (x : X) (n : ℕ) : G := ((List.range n).map fun i => f ((π ^ i) x)).prod

/-- **The edges of the regions**: round each region the product is one. -/
def Regions (g : System χ G) : Prop := ∀ x n, (D.walk ^ n) x = x → path D.walk (along g) x n = 1

/-- **The edges that end on the strands.** Between two consecutive passages on one level the two sides have the same product. -/
def Runs (g : System χ G) : Prop := ∀ (b : Bool) (p : χ × Bool) (n : ℕ), p.2 = b → ((D.next ^ (n + 1)) p).2 = b →
  (∀ i, 0 < i → i ≤ n → ((D.next ^ i) p).2 ≠ b) → path D.next (fun p => g p true) p (n + 1) = path D.next (fun p => g p false) p (n + 1)

/-- **A flat system**: a homomorphism from the fundamental groupoid of the glued octahedra to `G`, if every strand passes on both levels. -/
def Flat (g : System χ G) : Prop := D.Regions g ∧ D.Runs g

/-- Two systems differ by a choice of base points, one in each octahedron. -/
def Gauge (g g' : System χ G) : Prop := ∃ h : χ → G, ∀ p s, g' p s = h p.1 * g p s * (h (D.next p).1)⁻¹

/-- **The Wirtinger relations** for an element `m` on each arc. -/
def Wirtinger (m : χ × Bool → G) : Prop := ∀ c, m (c, true) = m (D.next.symm (c, true)) ∧
  m (c, false) = if D.pos c then m (c, true) * m (D.next.symm (c, false)) * (m (c, true))⁻¹ else
    (m (c, true))⁻¹ * m (D.next.symm (c, false)) * m (c, true)

/-- The way from an octahedron to a corner, for a solution of the Wirtinger relations: on the right of the upper strand one has passed below it. -/
def way (m : χ × Bool → G) (k : Corner χ) : G := if k.2.1 then 1 else m (k.1, true)

/-- A system that is given by ways from the octahedra to the corners. -/
def ofWays (e : Corner χ → G) : System χ G := fun p s => e (D.start p s) * (e (D.enter (D.next p) s))⁻¹

/-- **The system of a solution of the Wirtinger relations.** -/
def ofColouring (m : χ × Bool → G) : System χ G := D.ofWays (way m)

/-! ## Potentials -/

theorem path_zero {X : Type*} (π : Equiv.Perm X) (f : X → G) (x : X) : path π f x 0 = 1 := by simp [path]

theorem path_succ {X : Type*} (π : Equiv.Perm X) (f : X → G) (x : X) (n : ℕ) : path π f x (n + 1) = path π f x n * f ((π ^ n) x) := by
  simp [path, List.range_succ]

/-- The permutation of `X × G` that carries the product along. -/
def lift {X : Type*} (π : Equiv.Perm X) (f : X → G) : Equiv.Perm (X × G) where
  toFun z := (π z.1, z.2 * f z.1)
  invFun z := (π.symm z.1, z.2 * (f (π.symm z.1))⁻¹)
  left_inv z := by simp
  right_inv z := by simp

theorem lift_pow {X : Type*} (π : Equiv.Perm X) (f : X → G) (n : ℕ) (z : X × G) : (lift π f ^ n) z = ((π ^ n) z.1, z.2 * path π f z.1 n) := by
  induction n with
  | zero => simp [path_zero]
  | succ n ih => rw [pow_succ', Equiv.Perm.mul_apply, ih, path_succ, pow_succ']; simp [lift, mul_assoc]

theorem lift_zpow_fst {X : Type*} (π : Equiv.Perm X) (f : X → G) (k : ℤ) (z : X × G) : ((lift π f ^ k) z).1 = (π ^ k) z.1 := by
  obtain ⟨n, rfl | rfl⟩ := k.eq_nat_or_neg
  · rw [zpow_natCast, lift_pow, zpow_natCast]
  · rw [zpow_neg, zpow_neg, zpow_natCast, zpow_natCast, Equiv.Perm.eq_inv_iff_eq]
    have := lift_pow π f n (((lift π f ^ n)⁻¹) z)
    rw [← Equiv.Perm.mul_apply, mul_inv_cancel, Equiv.Perm.one_apply] at this
    exact (congrArg Prod.fst this).symm

/-- If the product along every closed walk is one, then `f` is a quotient. -/
theorem exists_potential {X : Type*} (π : Equiv.Perm X) (f : X → G) (h : ∀ x n, (π ^ n) x = x → path π f x n = 1) :
    ∃ u : X → G, ∀ x, f x = u x * (u (π x))⁻¹ := by
  have closed : ∀ (k : ℤ) (z : X × G), ((lift π f ^ k) z).1 = z.1 → (lift π f ^ k) z = z := by
    have nat : ∀ (n : ℕ) (z : X × G), ((lift π f ^ n) z).1 = z.1 → (lift π f ^ n) z = z := fun n z hz => by
      rw [lift_pow] at hz ⊢
      rw [h _ _ hz, mul_one]; exact Prod.ext hz rfl
    intro k z hz
    obtain ⟨n, rfl | rfl⟩ := k.eq_nat_or_neg
    · rw [zpow_natCast] at hz ⊢; exact nat n z hz
    · rw [zpow_neg, zpow_natCast] at hz ⊢
      rw [Equiv.Perm.inv_eq_iff_eq]
      refine (nat n z ?_).symm
      have e := lift_zpow_fst π f (-(n : ℤ)) z
      rw [zpow_neg, zpow_natCast, hz, zpow_neg, zpow_natCast, Equiv.Perm.eq_inv_iff_eq] at e
      rw [lift_pow]; exact e
  let S := Equiv.Perm.SameCycle.setoid π
  have hr : ∀ x, ∃ k : ℤ, (π ^ k) (Quotient.mk S x).out = x := fun x => Quotient.exact (Quotient.out_eq (Quotient.mk S x))
  choose k hk using hr
  let a : X → G := fun x => ((lift π f ^ k x) ((Quotient.mk S x).out, 1)).2
  have ha : ∀ x, (lift π f ^ k x) ((Quotient.mk S x).out, 1) = (x, a x) := fun x =>
    Prod.ext (by rw [lift_zpow_fst]; exact hk x) rfl
  refine ⟨fun x => (a x)⁻¹, fun x => ?_⟩
  have e : Quotient.mk S (π x) = Quotient.mk S x := Quotient.sound ⟨-1, by simp⟩
  have h1 : (lift π f ^ (k x + 1)) ((Quotient.mk S x).out, 1) = (π x, a x * f x) := by
    rw [add_comm, zpow_add, Equiv.Perm.mul_apply, ha, zpow_one]; rfl
  have h2 := ha (π x)
  rw [e] at h2
  have h3 : (lift π f ^ (k (π x) - (k x + 1))) (π x, a x * f x) = (π x, a (π x)) := by
    rw [← h1, ← Equiv.Perm.mul_apply, ← zpow_add, sub_add_cancel, h2]
  have h4 := closed (k (π x) - (k x + 1)) (π x, a x * f x) (by rw [h3])
  rw [h3] at h4
  have h5 : a (π x) = a x * f x := congrArg Prod.snd h4
  simp [h5]

/-- **Round the regions a system is flat if and only if it is given by ways to the corners.** -/
theorem regions_iff (g : System χ G) : D.Regions g ↔ ∃ e, g = D.ofWays e := by
  constructor
  · intro h
    obtain ⟨u, hu⟩ := exists_potential D.walk (along g) h
    refine ⟨fun k => u (D.sourceEquiv.symm k), ?_⟩
    have hs : ∀ x, u (D.sourceEquiv.symm (D.source x)) = u x := fun x => by rw [show D.source x = D.sourceEquiv x from rfl, Equiv.symm_apply_apply]
    have ht : ∀ x, u (D.sourceEquiv.symm (D.target x)) = u (D.walk x) := fun x => by rw [← source_walk, hs]
    funext p s
    cases s
    · have h1 := hu (p, false)
      have h2 := hs (p, false)
      have h3 := ht (p, false)
      simp only [along, source, target, Bool.false_eq_true, ite_false] at h1 h2 h3
      rw [ofWays, h2, h3, ← inv_inj, h1]; group
    · have h1 := hu (p, true)
      have h2 := hs (p, true)
      have h3 := ht (p, true)
      simp only [along, source, target, ite_true] at h1 h2 h3
      rw [ofWays, h2, h3, h1]
  · rintro ⟨e, rfl⟩ x n hx
    have h1 : ∀ x, along (D.ofWays e) x = e (D.source x) * (e (D.source (D.walk x)))⁻¹ := by
      rintro ⟨p, s⟩
      rw [source_walk]
      cases s <;> simp [along, ofWays, source, target]
    have h2 : ∀ n, path D.walk (along (D.ofWays e)) x n = e (D.source x) * (e (D.source ((D.walk ^ n) x)))⁻¹ := fun n => by
      induction n with
      | zero => simp [path_zero]
      | succ n ih => rw [path_succ, ih, h1, pow_succ', Equiv.Perm.mul_apply]; group
    rw [h2, hx, mul_inv_cancel]

/-! ## The two ways across an arc -/

/-- **A way across each arc, on one side of the strand.** `t p` leads from the region on the left of the arc after `p` to the one on the
right. At a passage on the level `b` it goes through the octahedron, and at a passage on the other level it is carried along the strand. -/
structure Across (e : Corner χ → G) (b : Bool) (t : χ × Bool → G) : Prop where
  out : ∀ p, p.2 = b → t p = (e (D.start p true))⁻¹ * e (D.start p false)
  inn : ∀ p, (D.next p).2 = b → t p = (e (D.enter (D.next p) true))⁻¹ * e (D.enter (D.next p) false)
  carry : ∀ p, (D.next p).2 ≠ b → t (D.next p) =
    (e (D.start (D.next p) true))⁻¹ * e (D.enter (D.next p) true) * t p * (e (D.enter (D.next p) false))⁻¹ * e (D.start (D.next p) false)

/-- Ways across give the equations of the runs. -/
theorem runs_of_across {e : Corner χ → G} (h : ∀ b, ∃ t, D.Across e b t) : D.Runs (D.ofWays e) := by
  intro b p n hp hn hi
  obtain ⟨t, ht⟩ := h b
  have key : ∀ k, k ≤ n → e (D.start p true) * t p * (e (D.start p false))⁻¹ = path D.next (fun p => D.ofWays e p true) p k *
      (e (D.start ((D.next ^ k) p) true) * t ((D.next ^ k) p) * (e (D.start ((D.next ^ k) p) false))⁻¹) *
      (path D.next (fun p => D.ofWays e p false) p k)⁻¹ := fun k hk => by
    induction k with
    | zero => simp [path_zero]
    | succ k ih =>
      have hc := ht.carry ((D.next ^ k) p) (by rw [← Equiv.Perm.mul_apply, ← pow_succ']; exact hi _ (Nat.succ_pos k) hk)
      rw [ih (by omega), path_succ, path_succ, pow_succ', Equiv.Perm.mul_apply, hc, ofWays]; simp only [ofWays]; group
  have h1 := key n le_rfl
  rw [ht.out p hp, ht.inn _ (by rwa [← Equiv.Perm.mul_apply, ← pow_succ'])] at h1
  have h2 : (1 : G) = path D.next (fun p => D.ofWays e p true) p (n + 1) * (path D.next (fun p => D.ofWays e p false) p (n + 1))⁻¹ := by
    rw [path_succ, path_succ]
    refine Eq.trans ?_ (h1.trans ?_)
    · group
    · simp only [ofWays]; group
  exact (mul_inv_eq_one.1 h2.symm)

/-- Every strand passes above and below. -/
def BothLevels : Prop := ∀ (b : Bool) (p : χ × Bool), ∃ n : ℕ, ((D.next.symm ^ n) p).2 = b

theorem path_comp {X : Type*} (π : Equiv.Perm X) (f : X → G) (x : X) (n : ℕ) :
    path π f ((π.symm ^ (n + 1)) (π x)) (n + 1) = path π f ((π.symm ^ n) x) n * f x := by
  have h1 : (π.symm ^ (n + 1)) (π x) = (π.symm ^ n) x := by rw [pow_succ, Equiv.Perm.mul_apply, Equiv.symm_apply_apply]
  have h2 : (π ^ n) ((π.symm ^ n) x) = x := by
    rw [← Equiv.Perm.mul_apply, show π.symm = π⁻¹ from rfl, inv_pow, mul_inv_cancel, Equiv.Perm.one_apply]
  rw [h1, path_succ, h2]

/-- **The equations of the runs give ways across.** -/
theorem across_of_runs (hD : D.BothLevels) {e : Corner χ → G} (h : D.Runs (D.ofWays e)) (b : Bool) : ∃ t, D.Across e b t := by
  let N : χ × Bool → ℕ := fun p => Nat.find (hD b p)
  let P : Bool → χ × Bool → G := fun s p => path D.next (fun p => D.ofWays e p s) ((D.next.symm ^ N p) p) (N p)
  have hN0 : ∀ p, p.2 = b → N p = 0 := fun p hp => (Nat.find_eq_zero _).2 (by simpa using hp)
  have hNs : ∀ p, (D.next p).2 ≠ b → N (D.next p) = N p + 1 := fun p hp => by
    have e1 : ∀ n, (D.next.symm ^ (n + 1)) (D.next p) = (D.next.symm ^ n) p := fun n => by
      rw [pow_succ, Equiv.Perm.mul_apply, Equiv.symm_apply_apply]
    refine (Nat.find_eq_iff _).2 ⟨by rw [e1]; exact Nat.find_spec (hD b p), fun n hn => ?_⟩
    cases n with
    | zero => simpa using hp
    | succ n => rw [e1]; exact Nat.find_min (hD b p) (by change _ < N p; omega)
  refine ⟨fun p => (e (D.start p true))⁻¹ * (P true p)⁻¹ * P false p * e (D.start p false), ?_, ?_, ?_⟩
  · intro p hp
    have : ∀ s, P s p = 1 := fun s => by simp only [P, hN0 p hp, path_zero]
    rw [this, this]; group
  · intro p hp
    have back : ∀ i ≤ N p, (D.next ^ i) ((D.next.symm ^ N p) p) = (D.next.symm ^ (N p - i)) p := fun i hi => by
      obtain ⟨j, hj⟩ := Nat.exists_eq_add_of_le hi
      rw [hj, Nat.add_sub_cancel_left, pow_add, Equiv.Perm.mul_apply, ← Equiv.Perm.mul_apply, show D.next.symm = D.next⁻¹ from rfl, inv_pow,
        mul_inv_cancel, Equiv.Perm.one_apply]
    have hr := h b ((D.next.symm ^ N p) p) (N p) (Nat.find_spec (hD b p))
      (by rw [pow_succ', Equiv.Perm.mul_apply, back _ le_rfl]; simpa using hp)
      (fun i hi hi' => by rw [back i hi']; exact Nat.find_min (hD b p) (by change _ < N p; omega))
    rw [path_succ, path_succ, back _ le_rfl, Nat.sub_self, pow_zero, Equiv.Perm.one_apply] at hr
    change P true p * _ = P false p * _ at hr
    have h2 : (P true p)⁻¹ * P false p = D.ofWays e p true * (D.ofWays e p false)⁻¹ := by
      rw [inv_mul_eq_iff_eq_mul, ← mul_assoc, hr]; group
    rw [mul_assoc (e (D.start p true))⁻¹, h2]; simp only [ofWays]; group
  · intro p hp
    have : ∀ s, P s (D.next p) = P s p * D.ofWays e p s := fun s => by simp only [P, hNs p hp]; exact path_comp _ _ _ _
    simp only [this, ofWays]; group

/-! ## From the Wirtinger relations to a flat system -/

/-- **A solution of the Wirtinger relations gives a flat system.** -/
theorem flat_ofColouring {m : χ × Bool → G} (hm : D.Wirtinger m) : D.Flat (D.ofColouring m) := by
  refine ⟨(D.regions_iff _).2 ⟨_, rfl⟩, D.runs_of_across fun b => ?_⟩
  cases b
  · refine ⟨fun _ => 1, ?_, ?_, ?_⟩
    · rintro ⟨c, b⟩ rfl; cases h : D.pos c <;> simp [start, way, h]
    · intro p hp; generalize D.next p = q at hp; obtain ⟨c, b⟩ := q; cases hp; cases h : D.pos c <;> simp [enter, way, h]
    · intro p hp; generalize D.next p = q at hp; obtain ⟨c, b⟩ := q
      cases b
      · exact absurd rfl hp
      · simp [start, enter, way]
  · refine ⟨m, ?_, ?_, ?_⟩
    · rintro ⟨c, b⟩ rfl; simp [start, way]
    · intro p hp
      have h1 := (hm (D.next p).1).1
      generalize hq : D.next p = q at hp h1; obtain ⟨c, b⟩ := q; cases hp
      rw [← hq, Equiv.symm_apply_apply] at h1
      rw [← h1, hq]; simp [enter, way]
    · intro p hp
      have h1 := (hm (D.next p).1).2
      generalize hq : D.next p = q at hp h1; obtain ⟨c, b⟩ := q
      cases b
      · simp only at h1
        rw [h1, ← hq, Equiv.symm_apply_apply, hq]
        cases h : D.pos c <;> simp [start, enter, way, h]
      · exact absurd rfl hp

/-! ## From a flat system to the Wirtinger relations -/

/-- An element on each arc whose product round each crossing is one. -/
def PlaneFlat (o : χ × Bool → G) : Prop := ∀ c, o (c, true) = if D.pos c then
  (o (c, false))⁻¹ * o (D.next.symm (c, true)) * o (D.next.symm (c, false)) else
  o (D.next.symm (c, false)) * o (D.next.symm (c, true)) * (o (c, false))⁻¹

/-- An element of `G` for each region, as a function on the corners. -/
def OnRegions (z : Corner χ → G) : Prop := ∀ p s, z (D.start p s) = z (D.enter (D.next p) s)

/-- **The diagram is drawn on a sphere**, as far as `G` can see: an assignment to the arcs whose product round each crossing is one is a
quotient of an assignment to the regions. On a sphere every closed curve can be contracted. -/
def Spherical (G : Type*) [Group G] : Prop := ∀ o : χ × Bool → G, D.PlaneFlat o →
  ∃ z : Corner χ → G, D.OnRegions z ∧ ∀ p, o p = (z (D.start p true))⁻¹ * z (D.start p false)

/-- The ways above the arcs close round every crossing. -/
theorem planeFlat_of_across {e : Corner χ → G} {o : χ × Bool → G} (h : D.Across e false o) : D.PlaneFlat o := by
  intro c
  have h1 := h.carry (D.next.symm (c, true)) (by simp)
  have h2 := h.inn (D.next.symm (c, false)) (by simp)
  have h3 := h.out (c, false) rfl
  simp only [Equiv.apply_symm_apply] at h1 h2
  rw [h1]
  cases hc : D.pos c <;> simp [start, enter, hc] at h1 h2 h3 ⊢ <;> rw [h2, h3] <;> group

/-- **Every flat system comes from a solution of the Wirtinger relations**, up to base points, if the diagram is drawn on a sphere. -/
theorem exists_colouring (hD : D.BothLevels) (hS : D.Spherical G) {g : System χ G} (hg : D.Flat g) :
    ∃ m, D.Wirtinger m ∧ D.Gauge g (D.ofColouring m) := by
  obtain ⟨e, rfl⟩ := (D.regions_iff g).1 hg.1
  obtain ⟨o, ho⟩ := D.across_of_runs hD hg.2 false
  obtain ⟨t, ht⟩ := D.across_of_runs hD hg.2 true
  obtain ⟨z, hz, hoz⟩ := hS o (D.planeFlat_of_across ho)
  have hz' : ∀ c b s, z (D.start (D.next.symm (c, b)) s) = z (D.enter (c, b) s) := fun c b s => by rw [hz, Equiv.apply_symm_apply]
  let d : Corner χ → G := fun k => e k * (z k)⁻¹
  have hd : ∀ c l, d (c, l, true) = d (c, l, false) := by
    intro c l
    have h1 := (hoz (c, false)).symm.trans (ho.out (c, false) rfl)
    have h2 := (hoz (D.next.symm (c, false))).symm.trans (ho.inn (D.next.symm (c, false)) (by simp))
    rw [hz', hz', Equiv.apply_symm_apply] at h2
    have swap : ∀ a b u v : G, a⁻¹ * b = u⁻¹ * v → v * b⁻¹ = u * a⁻¹ := fun a b u v h => by
      rw [eq_mul_inv_iff_mul_eq, mul_assoc, show b⁻¹ * a = (a⁻¹ * b)⁻¹ by group, h]; group
    cases hc : D.pos c <;> cases l <;> simp [start, enter, hc] at h1 h2 <;> simp only [d] <;>
      first | exact swap _ _ _ _ h1 | exact swap _ _ _ _ h2 | exact (swap _ _ _ _ h1).symm | exact (swap _ _ _ _ h2).symm
  let m : χ × Bool → G := fun p => z (D.start p true) * t p * (z (D.start p false))⁻¹
  have hm : ∀ c o', (d (c, true, o'))⁻¹ * d (c, false, o') = m (c, true) := by
    intro c o'
    have : (d (c, true, o'))⁻¹ * d (c, false, o') = (d (c, true, true))⁻¹ * d (c, false, true) := by
      cases o'
      · rw [hd, hd]
      · rfl
    rw [this]; simp only [m, d]; rw [ht.out (c, true) rfl]; simp only [start]; group
  refine ⟨m, fun c => ⟨?_, ?_⟩, fun c => (d (c, true, true))⁻¹, ?_⟩
  · have h1 := ht.inn (D.next.symm (c, true)) (by simp)
    rw [← hm c false]
    simp only [m, d]; rw [hz', hz', h1, Equiv.apply_symm_apply]; simp only [enter]; group
  · have h1 := ht.carry (D.next.symm (c, false)) (by simp)
    rw [Equiv.apply_symm_apply] at h1
    have h2 : m (c, false) = (d (D.start (c, false) true))⁻¹ * d (D.enter (c, false) true) * m (D.next.symm (c, false)) *
        ((d (D.start (c, false) false))⁻¹ * d (D.enter (c, false) false))⁻¹ := by
      simp only [m, d]; rw [hz', hz', h1]; group
    rw [h2]
    cases hc : D.pos c
    · simp only [start, enter, hc, Bool.false_eq_true, ite_false, Bool.not_false]
      rw [← hm c true, show d (c, true, false) = d (c, true, true) from (hd _ _).symm, show d (c, false, false) = d (c, false, true) from (hd _ _).symm]
      simp only [mul_inv_rev, inv_inv]
    · simp only [start, enter, hc, ite_true, Bool.not_true, Bool.not_false]
      rw [← hm c true, show d (c, true, false) = d (c, true, true) from (hd _ _).symm, show d (c, false, false) = d (c, false, true) from (hd _ _).symm]
  · intro p s
    have hw : ∀ k : Corner χ, way m k = (d (k.1, true, true))⁻¹ * d k := by
      rintro ⟨c, l, o'⟩
      have h3 : d (c, true, true) = d (c, true, o') := by cases o'; exacts [hd _ _, rfl]
      cases l
      · rw [h3, hm]; simp [way]
      · rw [h3]; simp [way]
    have hk : ∀ q s, (D.start q s).1 = q.1 ∧ (D.enter q s).1 = q.1 := by rintro ⟨c, b⟩ s; cases b <;> simp [start, enter]
    rw [ofColouring, ofWays, hw, hw, (hk _ _).1, (hk _ _).2, ofWays]
    simp only [d]; rw [hz p s]; group

/-- The diagram is connected: an assignment to the regions that takes equal values on the two sides of every arc is constant. -/
def Connected (G : Type*) [Group G] : Prop := ∀ z : Corner χ → G, D.OnRegions z →
  (∀ p, z (D.start p true) = z (D.start p false)) → ∃ a, ∀ k, z k = a

/-- **Two solutions of the Wirtinger relations give the same system up to base points if and only if they are conjugate.** -/
theorem gauge_iff_conj (hC : D.Connected G) (hD : D.BothLevels) {m m' : χ × Bool → G} (hm : D.Wirtinger m) (hm' : D.Wirtinger m') :
    D.Gauge (D.ofColouring m) (D.ofColouring m') ↔ ∃ a : G, ∀ p, m' p = a * m p * a⁻¹ := by
  have hk : ∀ q s, (D.start q s).1 = q.1 ∧ (D.enter q s).1 = q.1 := by rintro ⟨c, b⟩ s; cases b <;> simp [start, enter]
  constructor
  · rintro ⟨h, hh⟩
    let z : Corner χ → G := fun k => (h k.1 * way m k)⁻¹ * way m' k
    have hz : D.OnRegions z := fun p s => by
      have e := hh p s
      simp only [ofColouring, ofWays] at e
      simp only [z, (hk _ _).1, (hk _ _).2]
      rw [mul_inv_eq_iff_eq_mul] at e
      rw [e]; group
    have side : ∀ c l o o', z (c, l, o) = z (c, l, o') := fun c l o o' => by simp [z, way]
    have low : ∀ c, z (D.start (c, false) true) = z (D.start (c, false) false) := fun c => side _ _ _ _
    have across : ∀ n p, ((D.next.symm ^ n) p).2 = false → z (D.start p true) = z (D.start p false) := by
      intro n
      induction n with
      | zero => rintro ⟨c, b⟩ rfl; exact low c
      | succ n ih =>
        rintro ⟨c, b⟩ hp
        cases b
        · exact low c
        · have e := ih (D.next.symm (c, true)) (by rwa [← Equiv.Perm.mul_apply, ← pow_succ])
          rw [hz, hz, Equiv.apply_symm_apply] at e
          exact (side c true true false).trans (e.trans (side c false false true))
    obtain ⟨a, ha⟩ := hC z hz fun p => (hD false p).elim fun n hn => across n p hn
    have h1 : ∀ c, h c = a⁻¹ := fun c => by
      have e := ha (c, true, true)
      simp only [z, way, ite_true, mul_one] at e
      rw [← e, inv_inv]
    have h2 : ∀ c, m' (c, true) = a⁻¹ * m (c, true) * a⁻¹⁻¹ := fun c => by
      have e := ha (c, false, true)
      simp only [z, way, h1, Bool.false_eq_true, ite_false] at e
      rw [inv_mul_eq_iff_eq_mul] at e
      rw [e, inv_inv]
    refine ⟨a⁻¹, fun p => ?_⟩
    obtain ⟨n, hn⟩ := hD true p
    induction n generalizing p with
    | zero => obtain ⟨c, b⟩ := p; cases hn; exact h2 c
    | succ n ih =>
      obtain ⟨c, b⟩ := p
      cases b
      · rw [(hm' c).2, (hm c).2, h2, ih _ (by rwa [← Equiv.Perm.mul_apply, ← pow_succ])]
        split <;> group
      · exact h2 c
  · rintro ⟨a, ha⟩
    refine ⟨fun _ => a, fun p s => ?_⟩
    have hw : ∀ k, way m' k = a * way m k * a⁻¹ := fun k => by
      unfold way; split
      · group
      · exact ha _
    simp only [ofColouring, ofWays, hw]; group

/-- **The glued octahedra have the link group as fundamental group.** Let every strand pass above and below, and let the diagram be connected and drawn
on a sphere. Then for every group `G` the flat systems up to base points are the solutions of the Wirtinger relations up to conjugation. -/
theorem link_group (hD : D.BothLevels) (hS : D.Spherical G) (hC : D.Connected G) :
    (∀ m : χ × Bool → G, D.Wirtinger m → D.Flat (D.ofColouring m)) ∧
    (∀ g : System χ G, D.Flat g → ∃ m, D.Wirtinger m ∧ D.Gauge g (D.ofColouring m)) ∧
    ∀ m m' : χ × Bool → G, D.Wirtinger m → D.Wirtinger m' →
      (D.Gauge (D.ofColouring m) (D.ofColouring m') ↔ ∃ a : G, ∀ p, m' p = a * m p * a⁻¹) :=
  ⟨fun _ => D.flat_ofColouring, fun _ => D.exists_colouring hD hS, fun _ _ => D.gauge_iff_conj hC hD⟩

/-! ## The figure-eight knot -/

/-- **The figure-eight knot**, as the closed braid of `MathlibExt.TileIntegral.figureEight`. The passages follow each other in the order
`0` above, `1` below, `3` above, `0` below, `2` above, `3` below, `1` above, `2` below. -/
def eight : Gluing (Fin 4) where
  pos := ![true, false, true, false]
  next :=
    { toFun := fun p => if p.2 then (![1, 2, 3, 0] p.1, false) else (![2, 3, 0, 1] p.1, true)
      invFun := fun p => if p.2 then (![2, 3, 0, 1] p.1, false) else (![3, 0, 1, 2] p.1, true)
      left_inv := by decide
      right_inv := by decide }

/-- The region of a corner. At sign `+1` the first line is the upper strand, at sign `-1` the second one. -/
def eightRegion (k : Corner (Fin 4)) : Fin 6 :=
  if (figureEight k.1).s = 1 then
    (if k.2.1 then (if k.2.2 then (figureEight k.1).top else (figureEight k.1).lft) else
      if k.2.2 then (figureEight k.1).rgt else (figureEight k.1).bot)
  else
    (if k.2.1 then (if k.2.2 then (figureEight k.1).lft else (figureEight k.1).bot) else
      if k.2.2 then (figureEight k.1).top else (figureEight k.1).rgt)

theorem eight_pos : ∀ c, eight.pos c = decide ((figureEight c).s = 1) := by decide

/-- The two ends of a side lie at the same region. -/
theorem eight_regions : ∀ p s, eightRegion (eight.start p s) = eightRegion (eight.enter (eight.next p) s) := by decide

theorem eight_bothLevels : eight.BothLevels := fun b p => ⟨if p.2 = b then 0 else 1, by revert b p; decide⟩

theorem eight_connected : eight.Connected G := by
  intro z h1 h2
  refine ⟨z (0, true, true), ?_⟩
  have a := fun c => And.intro (h1 (c, true) true) (And.intro (h1 (c, true) false) (And.intro (h1 (c, false) true) (h1 (c, false) false)))
  have b := fun c => And.intro (h2 (c, true)) (h2 (c, false))
  simp only [Fin.forall_fin_succ, IsEmpty.forall_iff, and_true] at a b
  simp [eight, start, enter] at a b
  rintro ⟨c, l, o⟩
  fin_cases c <;> cases l <;> cases o <;> simp <;> grind

/-- **The standard diagram of the figure-eight knot is drawn on a sphere.** -/
theorem eight_spherical : eight.Spherical G := by
  intro o ho
  have h0 : o (0, true) = (o (0, false))⁻¹ * o (2, false) * o (3, true) := ho 0
  have h1 : o (1, true) = o (0, true) * o (3, false) * (o (1, false))⁻¹ := ho 1
  have h2 : o (2, true) = (o (2, false))⁻¹ * o (0, false) * o (1, true) := ho 2
  let w : Fin 6 → G := ![1, o (2, false), o (0, false), o (0, false) * o (0, true), o (0, false) * o (1, true),
    o (0, false) * o (1, true) * o (1, false)]
  refine ⟨fun k => w (eightRegion k), fun p s => congrArg w (eight_regions p s), ?_⟩
  rintro ⟨c, b⟩
  fin_cases c <;> cases b
  · change o (0, false) = (1 : G)⁻¹ * o (0, false); group
  · change o (0, true) = (o (0, false))⁻¹ * (o (0, false) * o (0, true)); group
  · change o (1, false) = (o (0, false) * o (1, true))⁻¹ * (o (0, false) * o (1, true) * o (1, false)); group
  · change o (1, true) = (o (0, false))⁻¹ * (o (0, false) * o (1, true)); group
  · change o (2, false) = (1 : G)⁻¹ * o (2, false); group
  · change o (2, true) = (o (2, false))⁻¹ * (o (0, false) * o (1, true)); rw [← mul_assoc]; exact h2
  · change o (3, false) = (o (0, false) * o (0, true))⁻¹ * (o (0, false) * o (1, true) * o (1, false)); rw [h1]; group
  · change o (3, true) = (o (2, false))⁻¹ * (o (0, false) * o (0, true)); rw [h0]; group

/-- **The glued octahedra of the figure-eight knot have the group of the knot as fundamental group**: for every group `G` the flat systems, up
to base points, are the solutions of the Wirtinger relations, up to conjugation. -/
theorem eight_group : (∀ m : Fin 4 × Bool → G, eight.Wirtinger m → eight.Flat (eight.ofColouring m)) ∧
    (∀ g : System (Fin 4) G, eight.Flat g → ∃ m, eight.Wirtinger m ∧ eight.Gauge g (eight.ofColouring m)) ∧
    ∀ m m' : Fin 4 × Bool → G, eight.Wirtinger m → eight.Wirtinger m' →
      (eight.Gauge (eight.ofColouring m) (eight.ofColouring m') ↔ ∃ a : G, ∀ p, m' p = a * m p * a⁻¹) :=
  eight.link_group eight_bothLevels eight_spherical eight_connected

end Gluing

end MathlibExt.TileIntegral
