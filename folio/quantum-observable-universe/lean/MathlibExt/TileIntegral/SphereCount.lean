import Mathlib.Algebra.Field.ZMod
import Mathlib.Data.Set.Card
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.Tactic.Group
import Mathlib.Tactic.LinearCombination

/-!
# A connected graph on a surface with `V + F = E + 2` has no holes, for any group

`V`, `E`, `F` are the vertices, the edges and the faces of a graph on a closed surface. Every edge `e` has the ends `a e`, `b e` and the sides
`s e`, `t e`. The two structures are symmetric, so each result has a dual.

* `exact`: over the field with two elements, a set of edges that meets every vertex an even number of times is the boundary of a set of faces.
* `trivial_of_ends`: **an element of a group on each edge is a quotient of elements on the faces**, if it never happens, for any choice of
  base points on the faces, that exactly one end at a vertex is different from one. No commutativity is used.
-/

set_option autoImplicit false

open Finset Module

namespace MathlibExt.TileIntegral

/-- **A connected graph on a closed surface, with the number of a sphere.** -/
structure SphereGraph (V E F : Type*) [Fintype V] [Fintype E] [Fintype F] [DecidableEq V] [DecidableEq F] where
  /-- the vertex at which an edge begins -/
  a : E → V
  /-- the vertex at which it ends -/
  b : E → V
  /-- the face on the left -/
  s : E → F
  /-- the face on the right -/
  t : E → F
  /-- the vertices are connected through the edges -/
  connV : ∀ f : V → ZMod 2, (∀ e, f (a e) = f (b e)) → ∀ u v, f u = f v
  /-- the faces are connected through the edges -/
  connF : ∀ f : F → ZMod 2, (∀ e, f (s e) = f (t e)) → ∀ u v, f u = f v
  /-- a face has an even number of edge ends at each of its vertices -/
  inc : ∀ u r, ∑ e, ((if a e = u then 1 else 0) + (if b e = u then 1 else 0)) * ((if s e = r then 1 else 0) + (if t e = r then 1 else 0)) = (0 : ZMod 2)
  euler : Fintype.card V + Fintype.card F = Fintype.card E + 2

namespace SphereGraph

variable {V E F : Type*} [Fintype V] [Fintype E] [Fintype F] [DecidableEq V] [DecidableEq F] (S : SphereGraph V E F)

/-- Vertices and faces exchanged. -/
def dual : SphereGraph F E V where
  a := S.s
  b := S.t
  s := S.a
  t := S.b
  connV := S.connF
  connF := S.connV
  inc u r := (sum_congr rfl fun e _ => mul_comm _ _).trans (S.inc r u)
  euler := by rw [add_comm, S.euler]

/-- The ends of a set of edges at each vertex, modulo two. -/
def ends : (E → ZMod 2) →ₗ[ZMod 2] V → ZMod 2 where
  toFun v u := ∑ e, v e * ((if S.a e = u then 1 else 0) + (if S.b e = u then 1 else 0))
  map_add' v w := by ext u; simp only [Pi.add_apply, add_mul, sum_add_distrib]
  map_smul' c v := by ext u; simp only [Pi.smul_apply, smul_eq_mul, mul_assoc, mul_sum, RingHom.id_apply]

/-- The boundary of a set of faces, modulo two. -/
def bdry : (F → ZMod 2) →ₗ[ZMod 2] E → ZMod 2 where
  toFun y e := y (S.s e) + y (S.t e)
  map_add' v w := by ext u; simp only [Pi.add_apply]; ring
  map_smul' c v := by ext u; simp only [Pi.smul_apply, smul_eq_mul, mul_add, RingHom.id_apply]

theorem two (x y : ZMod 2) : x + y = 0 ↔ x = y := by revert x y; decide

theorem ends_bdry (y : F → ZMod 2) : S.ends (S.bdry y) = 0 := by
  ext u
  have h : ∀ e, S.bdry y e = ∑ r, y r * ((if S.s e = r then 1 else 0) + (if S.t e = r then 1 else 0)) := fun e => by
    simp [bdry, mul_add, sum_add_distrib]
  simp only [ends, LinearMap.coe_mk, AddHom.coe_mk, h, sum_mul, Pi.zero_apply]
  rw [sum_comm]
  refine sum_eq_zero fun r _ => ?_
  refine Eq.trans ?_ ((congrArg (y r * ·) (S.inc u r)).trans (mul_zero _))
  simp only [mul_sum]
  exact sum_congr rfl fun e _ => by rw [mul_assoc, mul_comm (_ + _) (_ + _)]

theorem finrank_le_one {W : Type*} [AddCommGroup W] [Module (ZMod 2) W] (f : W →ₗ[ZMod 2] ZMod 2) (h : ∀ w, f w = 0 → w = 0) :
    finrank (ZMod 2) W ≤ 1 := by
  have := LinearMap.finrank_le_finrank_of_injective (f := f) ((injective_iff_map_eq_zero f).2 h)
  simpa using this

/-- **A set of edges that meets every vertex an even number of times is the boundary of a set of faces.** -/
theorem exact [DecidableEq E] [Nonempty V] [Nonempty F] {v : E → ZMod 2} (h : S.ends v = 0) : ∃ y, S.bdry y = v := by
  obtain ⟨u₀⟩ := ‹Nonempty V›
  obtain ⟨r₀⟩ := ‹Nonempty F›
  have k1 : finrank (ZMod 2) (LinearMap.ker S.bdry) ≤ 1 := by
    refine finrank_le_one ((LinearMap.proj r₀).comp (LinearMap.ker S.bdry).subtype) ?_
    rintro ⟨y, hy⟩ h0
    refine Subtype.ext (funext fun r => ?_)
    have := S.connF y (fun e => (two _ _).1 (congrFun (LinearMap.mem_ker.1 hy) e)) r r₀
    exact this.trans h0
  have k2 : finrank (ZMod 2) (LinearMap.ker S.ends.dualMap) ≤ 1 := by
    refine finrank_le_one { toFun := fun φ : LinearMap.ker S.ends.dualMap => φ.1 (Pi.single u₀ 1), map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl } ?_
    rintro ⟨φ, hφ⟩ h0
    refine Subtype.ext ((Pi.basisFun (ZMod 2) V).ext fun u => ?_)
    have h1 : ∀ e, φ (Pi.single (S.a e) 1) = φ (Pi.single (S.b e) 1) := fun e => by
      have h2 := LinearMap.congr_fun (LinearMap.mem_ker.1 hφ) (Pi.single e 1)
      have h3 : S.ends (Pi.single e 1) = Pi.single (S.a e) 1 + Pi.single (S.b e) 1 := by
        ext u; simp [ends, Pi.single_apply, eq_comm]
      rw [LinearMap.dualMap_apply, h3, map_add] at h2
      exact (two _ _).1 h2
    have := S.connV (fun u => φ (Pi.single u 1)) h1 u u₀
    rw [Pi.basisFun_apply]; exact this.trans h0
  have r1 := S.bdry.finrank_range_add_finrank_ker
  have r2 := S.ends.finrank_range_add_finrank_ker
  have r3 := S.ends.dualMap.finrank_range_add_finrank_ker
  rw [LinearMap.finrank_range_dualMap_eq_finrank_range, Subspace.dual_finrank_eq] at r3
  rw [finrank_fintype_fun_eq_card] at r1 r2 r3
  have e := S.euler
  have le : LinearMap.range S.bdry ≤ LinearMap.ker S.ends := by
    rintro _ ⟨y, rfl⟩; exact S.ends_bdry y
  have := Submodule.eq_of_le_of_finrank_le le (by omega)
  have m : v ∈ LinearMap.ker S.ends := LinearMap.mem_ker.2 h
  rw [← this] at m
  exact m

/-- The two ends of each edge, counted at the vertices. -/
theorem sum_ends (q : E → ZMod 2) : ∑ u, S.ends q u = 0 := by
  simp only [ends, LinearMap.coe_mk, AddHom.coe_mk]
  rw [sum_comm]
  refine sum_eq_zero fun e _ => ?_
  rw [← mul_sum, sum_add_distrib]
  simp [CharTwo.add_self_eq_zero]

/-- **A nonempty set of edges that has no vertex with exactly one end contains a nonempty set that meets every vertex an even number of times.** -/
theorem exists_even [DecidableEq E] {q : E → Prop} [DecidablePred q] {e₀ : E} (h₀ : q e₀)
    (h : ∀ e u, q e → S.a e = u ∨ S.b e = u → S.a e = S.b e ∨ ∃ e', e' ≠ e ∧ q e' ∧ (S.a e' = u ∨ S.b e' = u)) :
    ∃ v : E → ZMod 2, v ≠ 0 ∧ (∀ e, v e ≠ 0 → q e) ∧ S.ends v = 0 := by
  let Q := {e // q e}
  let T := {u // ∃ e, q e ∧ (S.a e = u ∨ S.b e = u)}
  let ext : (Q → ZMod 2) →ₗ[ZMod 2] E → ZMod 2 :=
    { toFun := fun v e => if he : q e then v ⟨e, he⟩ else 0
      map_add' := fun v w => by ext e; by_cases he : q e <;> simp [he]
      map_smul' := fun c v => by ext e; by_cases he : q e <;> simp [he] }
  let L : (Q → ZMod 2) →ₗ[ZMod 2] T → ZMod 2 := (LinearMap.funLeft (ZMod 2) (ZMod 2) Subtype.val).comp (S.ends.comp ext)
  have off : ∀ (v : Q → ZMod 2) u, (¬ ∃ e, q e ∧ (S.a e = u ∨ S.b e = u)) → S.ends (ext v) u = 0 := fun v u hu => by
    refine sum_eq_zero fun e _ => ?_
    by_cases he : q e
    · have h1 : S.a e ≠ u := fun h => hu ⟨e, he, .inl h⟩
      have h2 : S.b e ≠ u := fun h => hu ⟨e, he, .inr h⟩
      simp [h1, h2]
    · simp [ext, he]
  by_cases inj : Function.Injective L
  · exfalso
    have c1 : Fintype.card Q ≤ Fintype.card T := by
      have := LinearMap.finrank_le_finrank_of_injective inj
      rwa [finrank_fintype_fun_eq_card, finrank_fintype_fun_eq_card] at this
    have c2 : 2 * Fintype.card T ≤ 2 * Fintype.card Q := by
      have d : ∀ u : T, 2 ≤ ∑ e : Q, ((if S.a e.1 = u.1 then 1 else 0) + (if S.b e.1 = u.1 then 1 else 0)) := by
        rintro ⟨u, e, he, hu⟩
        rcases h e u he hu with hl | ⟨e', hne, he', hu'⟩
        · refine le_trans ?_ (single_le_sum (fun _ _ => Nat.zero_le _) (mem_univ (⟨e, he⟩ : Q)))
          rw [← hl, or_self] at hu
          simp [← hl, hu]
        · have hne' : (⟨e, he⟩ : Q) ≠ ⟨e', he'⟩ := fun h => hne (congrArg Subtype.val h).symm
          refine le_trans ?_ (sum_le_sum_of_subset (subset_univ {(⟨e, he⟩ : Q), ⟨e', he'⟩}))
          rw [sum_pair hne']
          refine Nat.add_le_add (a := 1) (c := 1) ?_ ?_
          · rcases hu with h | h <;> simp [h]
          · rcases hu' with h | h <;> simp [h]
      calc 2 * Fintype.card T = ∑ _u : T, 2 := by simp [mul_comm]
        _ ≤ ∑ u : T, ∑ e : Q, ((if S.a e.1 = u.1 then 1 else 0) + (if S.b e.1 = u.1 then 1 else 0)) := sum_le_sum fun u _ => d u
        _ = ∑ e : Q, ∑ u : T, ((if S.a e.1 = u.1 then 1 else 0) + (if S.b e.1 = u.1 then 1 else 0)) := sum_comm
        _ ≤ ∑ _e : Q, 2 := sum_le_sum fun e _ => by
          have k : ∀ x : V, ∑ u : T, (if x = u.1 then 1 else 0) ≤ 1 := fun x => by
            rw [← card_filter]
            exact card_le_one.2 fun u hu v hv => Subtype.ext ((mem_filter.1 hu).2.symm.trans (mem_filter.1 hv).2)
          rw [sum_add_distrib]; exact Nat.add_le_add (k _) (k _)
        _ = 2 * Fintype.card Q := by simp [mul_comm]
    have eq : finrank (ZMod 2) (Q → ZMod 2) = finrank (ZMod 2) (T → ZMod 2) := by
      rw [finrank_fintype_fun_eq_card, finrank_fintype_fun_eq_card]; omega
    have sur := (LinearMap.injective_iff_surjective_of_finrank_eq_finrank eq).1 inj
    obtain ⟨v, hv⟩ := sur (Pi.single ⟨S.a e₀, e₀, h₀, .inl rfl⟩ 1)
    have t1 := S.sum_ends (ext v)
    have t2 : ∑ u, S.ends (ext v) u = ∑ u : T, L v u := by
      have := sum_subtype_eq_sum_filter (s := univ) (p := fun u => ∃ e, q e ∧ (S.a e = u ∨ S.b e = u)) (fun u => S.ends (ext v) u)
      rw [← sum_filter_add_sum_filter_not univ (fun u => ∃ e, q e ∧ (S.a e = u ∨ S.b e = u)),
        sum_eq_zero (s := univ.filter fun u => ¬ ∃ e, q e ∧ (S.a e = u ∨ S.b e = u)) (fun u hu => off v u (mem_filter.1 hu).2), add_zero, ← this]
      refine sum_congr ?_ fun _ _ => rfl
      ext u; simp
    rw [t2, hv] at t1
    simp at t1
  · rw [injective_iff_map_eq_zero] at inj
    push Not at inj
    obtain ⟨v, hv, hne⟩ := inj
    refine ⟨ext v, fun h0 => hne (funext fun e => ?_), fun e he => ?_, funext fun u => ?_⟩
    · simpa [ext, e.2] using congrFun h0 e.1
    · by_contra hq; exact he (by simp [ext, hq])
    · by_cases hu : ∃ e, q e ∧ (S.a e = u ∨ S.b e = u)
      · exact congrFun hv ⟨u, hu⟩
      · exact off v u hu

variable {G : Type*} [Group G]

/-- The element of an edge after a change of the base points on the faces. -/
def move (o : E → G) (z : F → G) (e : E) : G := z (S.s e) * o e * (z (S.t e))⁻¹

/-- **On a sphere an element on each edge is a quotient of elements on the faces**, if for no choice of base points exactly one end at a
vertex is different from one. -/
theorem trivial_of_ends [DecidableEq E] [Nonempty V] [Nonempty F] (o : E → G)
    (h : ∀ z e u, S.move o z e ≠ 1 → S.a e = u ∨ S.b e = u →
      S.a e = S.b e ∨ ∃ e', e' ≠ e ∧ S.move o z e' ≠ 1 ∧ (S.a e' = u ∨ S.b e' = u)) :
    ∃ z, ∀ e, S.move o z e = 1 := by
  have key : ∀ (n : ℕ) (z : F → G), {e | S.move o z e ≠ 1}.ncard = n → ∃ z, ∀ e, S.move o z e = 1 := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
    intro z hn
    by_cases all : ∀ e, S.move o z e = 1
    · exact ⟨z, all⟩
    push Not at all
    obtain ⟨e₀, h₀⟩ := all
    have : ∀ e, ∃ i : Bool, i = true ↔ S.move o z e ≠ 1 := fun e => by
      by_cases he : S.move o z e = 1
      · exact ⟨false, by simp [he]⟩
      · exact ⟨true, by simp [he]⟩
    choose i hi using this
    obtain ⟨v, hv, hq, hv0⟩ := S.exists_even (q := fun e => i e = true) ((hi e₀).2 h₀) fun e u he hu => by
      rcases h z e u ((hi e).1 he) hu with hl | ⟨e', h1, h2, h3⟩
      · exact .inl hl
      · exact .inr ⟨e', h1, (hi e').2 h2, h3⟩
    obtain ⟨y, rfl⟩ := S.exact hv0
    obtain ⟨e₁, h₁⟩ := Function.ne_iff.1 hv
    have one : ∀ x : ZMod 2, x ≠ 1 ↔ x = 0 := by decide
    have side : ∀ e, S.bdry y e ≠ 0 ↔ y (S.s e) ≠ y (S.t e) := fun e => not_congr (two _ _)
    obtain ⟨g, hg⟩ : ∃ g : G, S.move o (fun r => if y r = 1 then g * z r else z r) e₁ = 1 := by
      have h2 := (side e₁).1 h₁
      by_cases hs : y (S.s e₁) = 1
      · have ht : y (S.t e₁) ≠ 1 := fun h => h2 (hs.trans h.symm)
        exact ⟨(S.move o z e₁)⁻¹, by simp only [move, hs, ht, ite_true, ite_false]; group⟩
      · have ht : y (S.t e₁) = 1 := by
          by_contra hc; exact h2 (((one _).1 hs).trans ((one _).1 hc).symm)
        exact ⟨S.move o z e₁, by simp only [move, hs, ht, ite_true, ite_false]; group⟩
    refine ih _ ?_ (fun r => if y r = 1 then g * z r else z r) rfl
    rw [← hn]
    refine Set.ncard_lt_ncard ⟨fun e he => ?_, fun hsub => ?_⟩ (Set.toFinite _)
    · intro hc
      refine he ?_
      by_cases hb : S.bdry y e = 0
      · have hst := (two _ _).1 hb
        by_cases hs : y (S.s e) = 1
        · have ht : y (S.t e) = 1 := hst ▸ hs
          simp only [move, hs, ht, ite_true] at hc ⊢
          rw [show g * z (S.s e) * o e * (g * z (S.t e))⁻¹ = g * (z (S.s e) * o e * (z (S.t e))⁻¹) * g⁻¹ by group, hc]; group
        · have ht : y (S.t e) ≠ 1 := hst ▸ hs
          simpa only [move, hs, ht, ite_false] using hc
      · exact absurd hc ((hi e).1 (hq e hb))
    · exact hsub ((hi e₁).1 (hq e₁ h₁)) hg
  exact key _ (fun _ => 1) rfl

end SphereGraph

end MathlibExt.TileIntegral
