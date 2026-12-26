import MathlibExt.CentreSelectionAreaBound
import Mathlib.Algebra.BigOperators.Group.List.Basic

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Holonomy along a word of edges, and multiplication of the links by central elements

`G` is any group, `U : E → G` the link variables, and `w` a word of edges with orientations.
`hol w U` is the ordered product along `w`, and `wch w` the chain that counts the edges of `w` with
sign. If `φ : ZMod p → G` takes sums to products and has central values, then multiplying each link
`U e` by `φ (c e)` multiplies the holonomy by `φ` of the pairing of `c` with `wch w`
(`hol_central`). The order of the product does not matter for this, only the chain.
-/

namespace PeelingAreaBound

variable {E G : Type*} [Group G] {p : ℕ} [Fact p.Prime]

/-- The ordered product of links along a word; `false` means against the orientation. -/
def hol (w : List (E × Bool)) (U : E → G) : G :=
  (w.map fun s => if s.2 then U s.1 else (U s.1)⁻¹).prod

/-- The chain of a word: each edge with its sign. -/
noncomputable def wch (p : ℕ) (w : List (E × Bool)) : E →₀ ZMod p :=
  (w.map fun s => if s.2 then Finsupp.single s.1 1 else -Finsupp.single s.1 1).sum

@[simp] theorem wch_nil : wch p ([] : List (E × Bool)) = 0 := rfl

theorem wch_cons (s : E × Bool) (w : List (E × Bool)) : wch p (s :: w) =
    (if s.2 then Finsupp.single s.1 1 else -Finsupp.single s.1 1) + wch p w := by
  simp [wch]

theorem wch_append (w w' : List (E × Bool)) : wch p (w ++ w') = wch p w + wch p w' := by
  simp [wch]

theorem pair_add_right (c : E → ZMod p) (f g : E →₀ ZMod p) :
    pair c (f + g) = pair c f + pair c g :=
  Finsupp.sum_add_index' (fun _ => by ring) fun _ _ _ => by ring

theorem pair_single (c : E → ZMod p) (e : E) (v : ZMod p) :
    pair c (Finsupp.single e v) = v * c e := Finsupp.sum_single_index (by ring)

/-- A central copy of `ZMod p` in `G`. -/
structure CentralHom (p : ℕ) (G : Type*) [Group G] where
  φ : ZMod p → G
  map_zero : φ 0 = 1
  map_add : ∀ a b, φ (a + b) = φ a * φ b
  central : ∀ a g, φ a * g = g * φ a

theorem CentralHom.map_neg (z : CentralHom p G) (a : ZMod p) : z.φ (-a) = (z.φ a)⁻¹ :=
  eq_inv_of_mul_eq_one_left (by rw [← z.map_add, neg_add_cancel, z.map_zero])

/-- **The holonomy sees central multiplications only through its chain.** -/
theorem hol_central (z : CentralHom p G) (c : E → ZMod p) (w : List (E × Bool)) (U : E → G) :
    hol w (fun e => z.φ (c e) * U e) = z.φ (pair c (wch p w)) * hol w U := by
  induction w with
  | nil => simp [hol, pair, z.map_zero]
  | cons s w ih =>
    obtain ⟨e, b⟩ := s
    have hcons : ∀ V : E → G, hol ((e, b) :: w) V = (if b then V e else (V e)⁻¹) * hol w V := by
      intro V; simp [hol]
    rw [hcons, hcons, ih, wch_cons, pair_add_right, z.map_add]
    cases b
    · have h1 : pair c (-Finsupp.single e (1 : ZMod p)) = -c e := by
        rw [← Finsupp.single_neg, pair_single]; ring
      simp only [Bool.false_eq_true, if_false, h1, z.map_neg, mul_inv_rev]
      have hc := z.central (c e)
      have h2 : (U e)⁻¹ * (z.φ (c e))⁻¹ = (z.φ (c e))⁻¹ * (U e)⁻¹ := by
        rw [← mul_inv_rev, ← mul_inv_rev, hc]
      rw [h2]
      simp only [mul_assoc]
      rw [← mul_assoc (U e)⁻¹ (z.φ _), ← z.central]
      simp only [mul_assoc]
    · simp only [if_true, pair_single, one_mul, mul_assoc]
      rw [← mul_assoc (U e) (z.φ _), ← z.central]
      simp only [mul_assoc]

end PeelingAreaBound
