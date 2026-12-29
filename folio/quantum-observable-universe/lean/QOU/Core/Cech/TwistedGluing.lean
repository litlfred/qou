/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Core.Cech.Contraction
import Mathlib.Tactic.Group

/-!
# Twisted objects of a pronilpotent gauge gerbe have a global object, unique up to gauge

A twisted deformation on a cover `U` consists of local objects, gluing maps on overlaps, and
gauge elements `g i j k` on triple overlaps by which the gluing maps fail to compose
(`TwistedGluing`). Assume that the gauge groups carry a complete filtration with abelian layers
(`LayeredBy`), exact over a set `B` of open sets that contains the members of the cover and their
double and triple intersections (`MeetsIn`), and that the Čech cocycles of every layer split
(`SplitsOne`, `SplitsTwo`). They do if the Čech complexes of the layers are contractible
(`Contraction`), for example for a module over a sheaf with partitions of unity. Then:

* `LayeredBy.exists_untwisted`: the gluing maps can be changed by gauge elements so that the twist
  disappears, and then they glue on the nose (`TwistedGluing.strict_of_tw_eq_one`);
* `LayeredBy.exists_gauge`: two such changes differ by gauge elements over the cover.

The proof goes one layer at a time. Modulo the next step, the twist is a 2-cocycle of an abelian
sheaf, which splits because `H² = 0`; completeness lets the corrections converge. Uniqueness is
the same argument with `H¹ = 0`.

No `sorry`, no axiom, no empirical input.

-- Ref: [yekutieli2015-twisted-dq] Thm 7.2 and Cor 7.5, on a fixed cover (bean qou-dm62)
-/

set_option autoImplicit false

universe w u

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech

open CechGerbe

variable {X : Type u} [TopologicalSpace X] {I : Type w}

/-- The gluing data of a twisted deformation on a cover `U`. `N i` is the presheaf of gauge
groups of the `i`-th local object; `φ i j` carries gauge elements of the `j`-th object to the
`i`-th one; the composite `φ i j ∘ φ j k` agrees with `φ i k` only up to conjugation by the
gauge element `g i j k`, and the `g i j k` satisfy the tetrahedron equation. -/
structure TwistedGluing (U : I → Opens X) (N : I → (Opens X)ᵒᵖ ⥤ GrpCat.{w}) where
  /-- Transport of gauge elements. -/
  φ (i j : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j) :
    (N j).obj (op T) →* (N i).obj (op T)
  /-- The twist. -/
  g (i j k : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j) (c : T ⟶ U k) : (N i).obj (op T)
  map_φ (i j : I) ⦃T T' : Opens X⦄ (f : T ⟶ T') (a : T' ⟶ U i) (b : T' ⟶ U j)
    (x : (N j).obj (op T')) :
    (N i).map f.op (φ i j a b x) = φ i j (f ≫ a) (f ≫ b) ((N j).map f.op x)
  map_g (i j k : I) ⦃T T' : Opens X⦄ (f : T ⟶ T') (a : T' ⟶ U i) (b : T' ⟶ U j)
    (c : T' ⟶ U k) : (N i).map f.op (g i j k a b c) = g i j k (f ≫ a) (f ≫ b) (f ≫ c)
  φ_φ (i j k : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j) (c : T ⟶ U k)
    (x : (N k).obj (op T)) :
    φ i j a b (φ j k b c x) = g i j k a b c * φ i k a c x * (g i j k a b c)⁻¹
  tetrahedron (i j k l : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j) (c : T ⟶ U k)
    (d : T ⟶ U l) :
    g i j k a b c * g i k l a c d = φ i j a b (g j k l b c d) * g i j l a b d

/-- A 1-cochain with values in the gauge groups. -/
@[ext]
structure GaugeCochain (U : I → Opens X) (N : I → (Opens X)ᵒᵖ ⥤ GrpCat.{w}) where
  /-- Value on `T ⊆ Uᵢ ∩ Uⱼ`. -/
  ev (i j : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j) : (N i).obj (op T)
  map_ev (i j : I) ⦃T T' : Opens X⦄ (f : T ⟶ T') (a : T' ⟶ U i) (b : T' ⟶ U j) :
    (N i).map f.op (ev i j a b) = ev i j (f ≫ a) (f ≫ b)

variable {U : I → Opens X} {N : I → (Opens X)ᵒᵖ ⥤ GrpCat.{w}}

namespace GaugeCochain

instance : One (GaugeCochain U N) := ⟨⟨fun _ _ _ _ _ => 1, fun _ _ _ _ _ _ _ => map_one _⟩⟩

instance : Mul (GaugeCochain U N) :=
  ⟨fun c b => ⟨fun i j _ p q => c.ev i j p q * b.ev i j p q, fun i j _ _ f p q => by
    rw [map_mul, c.map_ev, b.map_ev]⟩⟩

theorem mul_ev (c b : GaugeCochain U N) (i j : I) ⦃T : Opens X⦄ (p : T ⟶ U i) (q : T ⟶ U j) :
    (c * b).ev i j p q = c.ev i j p q * b.ev i j p q := rfl

/-- The cochain with given values on the intersections `Uᵢ ∩ Uⱼ`. -/
def ofMeet (v : ∀ i j, (N i).obj (op (U i ⊓ U j))) : GaugeCochain U N where
  ev i j _ a b := (N i).map (homOfLE (le_inf (leOfHom a) (leOfHom b))).op (v i j)
  map_ev i j T T' f a b := by
    rw [← ConcreteCategory.comp_apply, ← Functor.map_comp]; rfl

theorem ev_eq (b : GaugeCochain U N) (i j : I) ⦃T : Opens X⦄ (p : T ⟶ U i) (q : T ⟶ U j) :
    b.ev i j p q = (N i).map (homOfLE (le_inf (leOfHom p) (leOfHom q))).op
      (b.ev i j (homOfLE inf_le_left) (homOfLE inf_le_right)) := (b.map_ev i j _ _ _).symm

end GaugeCochain

namespace TwistedGluing

variable (G : TwistedGluing U N)

/-- The twist after a change of the gluing maps by `b`. -/
def tw (b : GaugeCochain U N) (i j k : I) ⦃T : Opens X⦄ (p : T ⟶ U i) (q : T ⟶ U j)
    (r : T ⟶ U k) : (N i).obj (op T) :=
  b.ev i j p q * G.φ i j p q (b.ev j k q r) * G.g i j k p q r * (b.ev i k p r)⁻¹

/-- The change `b` removes the twist. -/
def Untwisted (b : GaugeCochain U N) : Prop :=
  ∀ (i j k : I) ⦃T : Opens X⦄ (p : T ⟶ U i) (q : T ⟶ U j) (r : T ⟶ U k),
    G.tw b i j k p q r = 1

theorem map_tw (b : GaugeCochain U N) (i j k : I) ⦃T T' : Opens X⦄ (f : T ⟶ T') (p : T' ⟶ U i)
    (q : T' ⟶ U j) (r : T' ⟶ U k) :
    (N i).map f.op (G.tw b i j k p q r) = G.tw b i j k (f ≫ p) (f ≫ q) (f ≫ r) := by
  simp only [tw, map_mul, map_inv, b.map_ev, G.map_φ, G.map_g]

/-- The changed twist satisfies the tetrahedron equation for the changed gluing maps. -/
theorem tw_tetrahedron (b : GaugeCochain U N) (i j k l : I) ⦃T : Opens X⦄ (p : T ⟶ U i)
    (q : T ⟶ U j) (r : T ⟶ U k) (s : T ⟶ U l) :
    G.tw b i j k p q r * G.tw b i k l p r s =
      b.ev i j p q * G.φ i j p q (G.tw b j k l q r s) * (b.ev i j p q)⁻¹ *
        G.tw b i j l p q s := by
  have h := G.tetrahedron i j k l p q r s
  simp only [tw, map_mul, map_inv, G.φ_φ]
  simp only [mul_assoc, inv_mul_cancel_left, mul_left_cancel_iff]
  rw [eq_inv_mul_iff_mul_eq, ← mul_assoc, h, mul_assoc]

/-- Effect of a further change on the twist. -/
theorem tw_mul (c b : GaugeCochain U N) (i j k : I) ⦃T : Opens X⦄ (p : T ⟶ U i)
    (q : T ⟶ U j) (r : T ⟶ U k) :
    G.tw (c * b) i j k p q r = c.ev i j p q *
      (b.ev i j p q * G.φ i j p q (c.ev j k q r) * (b.ev i j p q)⁻¹) * G.tw b i j k p q r *
        (c.ev i k p r)⁻¹ := by
  simp only [tw, GaugeCochain.mul_ev, map_mul]
  group

/-- **Strictification.** If `b` removes the twist, the changed maps
`x ↦ bᵢⱼ φᵢⱼ(x) bᵢⱼ⁻¹` satisfy the cocycle condition on the nose, so the local objects glue. -/
theorem strict_of_tw_eq_one (b : GaugeCochain U N) (i j k : I) ⦃T : Opens X⦄ (p : T ⟶ U i)
    (q : T ⟶ U j) (r : T ⟶ U k) (h : G.tw b i j k p q r = 1) (x : (N k).obj (op T)) :
    b.ev i j p q * G.φ i j p q (b.ev j k q r * G.φ j k q r x * (b.ev j k q r)⁻¹) *
        (b.ev i j p q)⁻¹ = b.ev i k p r * G.φ i k p r x * (b.ev i k p r)⁻¹ := by
  have h' : b.ev i k p r = b.ev i j p q * G.φ i j p q (b.ev j k q r) * G.g i j k p q r :=
    (mul_inv_eq_one.1 h).symm
  rw [h']
  simp only [map_mul, map_inv, G.φ_φ]
  group

end TwistedGluing

/-- A complete filtration of the gauge groups with abelian layers `L n`, on which conjugation
and the gluing maps act trivially. The conditions on the `i`-th group are asked only over open
sets inside `Uᵢ`, and the exactness of the layers only over open sets in `B`. For the gauge groups
`exp(𝔪 ⊗ 𝒜ᵢ)` of deformations of a commutative algebra sheaf `𝒪`, the `n`-th layer is
`𝔪ⁿ⁺¹/𝔪ⁿ⁺² ⊗ 𝒪`. -/
structure LayeredBy (G : TwistedGluing U N) (L : ℕ → (Opens X)ᵒᵖ ⥤ GrpCat.{w})
    (B : Set (Opens X) := Set.univ) where
  /-- The filtration. -/
  F (n : ℕ) (i : I) (T : Opens X) : Subgroup ((N i).obj (op T))
  /-- The symbol of an element of the `n`-th step. -/
  gr (n : ℕ) (i : I) (T : Opens X) : (N i).obj (op T) → (L n).obj (op T)
  F_zero (i : I) {T : Opens X} (hT : T ∈ B) (a : T ⟶ U i) : F 0 i T = ⊤
  map_mem {n : ℕ} {i : I} {T T' : Opens X} (f : T ⟶ T') {x : (N i).obj (op T')}
    (hx : x ∈ F n i T') : (N i).map f.op x ∈ F n i T
  gr_map {n : ℕ} {i : I} {T T' : Opens X} (hT : T ∈ B) (hT' : T' ∈ B) (f : T ⟶ T')
    (a : T' ⟶ U i) {x : (N i).obj (op T')}
    (hx : x ∈ F n i T') : gr n i T ((N i).map f.op x) = (L n).map f.op (gr n i T' x)
  gr_mul {n : ℕ} {i : I} {T : Opens X} (hT : T ∈ B) (a : T ⟶ U i)
    {x y : (N i).obj (op T)} (hx : x ∈ F n i T) (hy : y ∈ F n i T) :
    gr n i T (x * y) = gr n i T x * gr n i T y
  gr_eq_one {n : ℕ} {i : I} {T : Opens X} (hT : T ∈ B) (a : T ⟶ U i) {x : (N i).obj (op T)}
    (hx : x ∈ F n i T) : gr n i T x = 1 ↔ x ∈ F (n + 1) i T
  gr_surj (n : ℕ) (i : I) {T : Opens X} (hT : T ∈ B) (a : T ⟶ U i) (l : (L n).obj (op T)) :
    ∃ x ∈ F n i T, gr n i T x = l
  conj_mem {n : ℕ} {i : I} {T : Opens X} (a : T ⟶ U i) (y : (N i).obj (op T)) {x : (N i).obj (op T)}
    (hx : x ∈ F n i T) : y * x * y⁻¹ ∈ F n i T
  gr_conj {n : ℕ} {i : I} {T : Opens X} (hT : T ∈ B) (a : T ⟶ U i)
    (y : (N i).obj (op T)) {x : (N i).obj (op T)} (hx : x ∈ F n i T) :
    gr n i T (y * x * y⁻¹) = gr n i T x
  φ_mem {n : ℕ} {i j : I} {T : Opens X} (a : T ⟶ U i) (b : T ⟶ U j) {x : (N j).obj (op T)}
    (hx : x ∈ F n j T) : G.φ i j a b x ∈ F n i T
  gr_φ {n : ℕ} {i j : I} {T : Opens X} (hT : T ∈ B) (a : T ⟶ U i) (b : T ⟶ U j)
    {x : (N j).obj (op T)} (hx : x ∈ F n j T) : gr n i T (G.φ i j a b x) = gr n j T x
  complete (i : I) {T : Opens X} (hT : T ∈ B) (a : T ⟶ U i) (s : ℕ → (N i).obj (op T))
    (hs : ∀ n, s (n + 1) * (s n)⁻¹ ∈ F n i T) : ∃ x, ∀ n, x * (s n)⁻¹ ∈ F n i T
  separated (i : I) {T : Opens X} (hT : T ∈ B) (a : T ⟶ U i) (x : (N i).obj (op T))
    (hx : ∀ n, x ∈ F n i T) : x = 1

namespace LayeredBy

variable {G : TwistedGluing U N} {L : ℕ → (Opens X)ᵒᵖ ⥤ GrpCat.{w}} {B : Set (Opens X)}
  (Λ : LayeredBy G L B)

include Λ

theorem gr_one (n : ℕ) (i : I) {T : Opens X} (hT : T ∈ B) (a : T ⟶ U i) : Λ.gr n i T 1 = 1 :=
  (Λ.gr_eq_one hT a (one_mem _)).2 (one_mem _)

theorem gr_inv {n : ℕ} {i : I} {T : Opens X} (hT : T ∈ B) (a : T ⟶ U i) {x : (N i).obj (op T)}
    (hx : x ∈ Λ.F n i T) :
    Λ.gr n i T x⁻¹ = (Λ.gr n i T x)⁻¹ := by
  rw [eq_inv_iff_mul_eq_one, ← Λ.gr_mul hT a (inv_mem hx) hx, inv_mul_cancel, Λ.gr_one n i hT a]

/-! ### Existence of a global object -/

/-- One step: a twist in `F n` can be moved into `F (n+1)` by a change in `F n`. -/
theorem exists_step (hL : ∀ n (T : (Opens X)ᵒᵖ) (x y : (L n).obj T), x * y = y * x)
    (n : ℕ) (hU : MeetsIn B U) (K : SplitsTwo (L n) U B) (b : GaugeCochain U N)
    (hb : ∀ (i j k : I) ⦃T : Opens X⦄, T ∈ B → ∀ (p : T ⟶ U i) (q : T ⟶ U j) (r : T ⟶ U k),
      G.tw b i j k p q r ∈ Λ.F n i T) :
    ∃ c : GaugeCochain U N,
      (∀ (i j : I) ⦃T : Opens X⦄ (p : T ⟶ U i) (q : T ⟶ U j), c.ev i j p q ∈ Λ.F n i T) ∧
      ∀ (i j k : I) ⦃T : Opens X⦄, T ∈ B → ∀ (p : T ⟶ U i) (q : T ⟶ U j) (r : T ⟶ U k),
        G.tw (c * b) i j k p q r ∈ Λ.F (n + 1) i T := by
  obtain ⟨β, hσ⟩ := K (fun i j k T _ p q r => Λ.gr n i T (G.tw b i j k p q r))
    (fun i j k T T' hT hT' f p q r => by
      rw [← Λ.gr_map hT hT' f p (hb _ _ _ hT' _ _ _), G.map_tw])
    fun i j k l T hT p q r s => by
      rw [← Λ.gr_mul hT p (hb _ _ _ hT _ _ _) (hb _ _ _ hT _ _ _), G.tw_tetrahedron,
        Λ.gr_mul hT p (Λ.conj_mem p _ (Λ.φ_mem p q (hb _ _ _ hT _ _ _))) (hb _ _ _ hT _ _ _),
        Λ.gr_conj hT p _ (Λ.φ_mem p q (hb _ _ _ hT _ _ _)), Λ.gr_φ hT p q (hb _ _ _ hT _ _ _)]
  choose v hv hv' using fun i j => Λ.gr_surj n i (hU.two i j)
    (homOfLE inf_le_left : U i ⊓ U j ⟶ U i)
    (β.ev i j (homOfLE inf_le_left) (homOfLE inf_le_right))⁻¹
  have hc : ∀ (i j : I) ⦃T : Opens X⦄ (p : T ⟶ U i) (q : T ⟶ U j),
      (GaugeCochain.ofMeet v).ev i j p q ∈ Λ.F n i T := fun i j T p q => Λ.map_mem _ (hv i j)
  have hc' : ∀ (i j : I) ⦃T : Opens X⦄, T ∈ B → ∀ (p : T ⟶ U i) (q : T ⟶ U j),
      Λ.gr n i T ((GaugeCochain.ofMeet v).ev i j p q) = (β.ev i j p q)⁻¹ := by
    intro i j T hT p q
    refine (Λ.gr_map hT (hU.two i j) _ (homOfLE inf_le_left) (hv i j)).trans ?_
    rw [hv', map_inv, β.ev_precomp]
    rfl
  refine ⟨GaugeCochain.ofMeet v, hc, fun i j k T hT p q r => ?_⟩
  have m1 := Λ.conj_mem p (b.ev i j p q) (Λ.φ_mem p q (hc j k q r))
  have m2 := mul_mem (hc i j p q) m1
  have m3 := mul_mem m2 (hb i j k hT p q r)
  have m4 := inv_mem (hc i k p r)
  rw [G.tw_mul]
  refine (Λ.gr_eq_one hT p (mul_mem m3 m4)).1 ?_
  rw [Λ.gr_mul hT p m3 m4, Λ.gr_mul hT p m2 (hb _ _ _ hT _ _ _), Λ.gr_mul hT p (hc _ _ _ _) m1,
    Λ.gr_inv hT p (hc _ _ _ _), Λ.gr_conj hT p _ (Λ.φ_mem p q (hc _ _ _ _)),
    Λ.gr_φ hT p q (hc _ _ _ _), hc' _ _ hT, hc' _ _ hT, hc' _ _ hT]
  have e := hσ i j k hT p q r
  change Λ.gr n i T (G.tw b i j k p q r) = _ at e
  rw [e]
  letI : CommGroup ((L n).obj (op T)) := { (inferInstance : Group _) with mul_comm := hL n _ }
  generalize β.ev i j p q = x
  generalize β.ev j k q r = y
  generalize β.ev i k p r = z
  rw [hL n _ x⁻¹ y⁻¹, inv_inv]
  group

/-- **A global object exists** (Yekutieli, Thm 7.2, Čech form). If the 2-cocycles with values
in the layers split, some change of the gluing maps removes the twist. -/
theorem exists_untwisted (hL : ∀ n (T : (Opens X)ᵒᵖ) (x y : (L n).obj T), x * y = y * x)
    (hU : MeetsIn B U) (K : ∀ n, SplitsTwo (L n) U B) :
    ∃ b : GaugeCochain U N, G.Untwisted b := by
  let Good (n : ℕ) (b : GaugeCochain U N) : Prop :=
    ∀ (i j k : I) ⦃T : Opens X⦄, T ∈ B → ∀ (p : T ⟶ U i) (q : T ⟶ U j) (r : T ⟶ U k),
      G.tw b i j k p q r ∈ Λ.F n i T
  choose! c hc hcb using fun n b (h : Good n b) => Λ.exists_step hL n hU (K n) b h
  let s : ℕ → GaugeCochain U N := fun n => Nat.rec 1 (fun n b => c n b * b) n
  have hs : ∀ n, Good n (s n) := by
    intro n
    induction n with
    | zero => intro i j k T hT p q r; rw [Λ.F_zero i hT p]; trivial
    | succ n ih => exact hcb n (s n) ih
  choose v hv using fun i j => Λ.complete i (hU.two i j) (homOfLE inf_le_left : U i ⊓ U j ⟶ U i)
    (fun n => (s n).ev i j (homOfLE inf_le_left) (homOfLE inf_le_right)) fun n => by
      change (c n (s n)).ev i j _ _ * (s n).ev i j _ _ * _ ∈ _
      rw [mul_inv_cancel_right]
      exact hc n (s n) (hs n) i j _ _
  -- it is enough to consider the triple intersections
  suffices h : ∀ (i j k : I) ⦃T : Opens X⦄, T ∈ B → ∀ (p : T ⟶ U i) (q : T ⟶ U j) (r : T ⟶ U k),
      G.tw (GaugeCochain.ofMeet v) i j k p q r = 1 by
    refine ⟨GaugeCochain.ofMeet v, fun i j k T p q r => ?_⟩
    have e := congrArg
      ((N i).map (homOfLE (le_inf (le_inf (leOfHom p) (leOfHom q)) (leOfHom r))).op)
      (h i j k (hU.three i j k) (homOfLE (inf_le_left.trans inf_le_left))
        (homOfLE (inf_le_left.trans inf_le_right)) (homOfLE inf_le_right))
    rw [G.map_tw, map_one] at e
    exact e
  intro i j k T hT p q r
  refine Λ.separated i hT p _ fun n => ?_
  let d : GaugeCochain U N := ⟨fun i j _ p q => (GaugeCochain.ofMeet v).ev i j p q *
    ((s n).ev i j p q)⁻¹, fun i j T T' f p q => by
      rw [map_mul, map_inv, GaugeCochain.map_ev, GaugeCochain.map_ev]⟩
  have hd : ∀ (i j : I) ⦃T : Opens X⦄ (p : T ⟶ U i) (q : T ⟶ U j),
      d.ev i j p q ∈ Λ.F n i T := by
    intro i j T p q
    have h := Λ.map_mem (homOfLE (le_inf (leOfHom p) (leOfHom q))) (hv i j n)
    rw [map_mul, map_inv, ← GaugeCochain.ev_eq] at h
    exact h
  have e : GaugeCochain.ofMeet v = d * s n := by
    ext i j T p q
    exact (inv_mul_cancel_right _ _).symm
  rw [e, G.tw_mul]
  exact mul_mem (mul_mem (mul_mem (hd _ _ _ _) (Λ.conj_mem p _ (Λ.φ_mem p q (hd _ _ _ _))))
    (hs n _ _ _ hT _ _ _))
    (inv_mem (hd _ _ _ _))

/-! ### Uniqueness up to gauge -/

/-- Failure of `h` to carry the change `b` to the change `b'`. -/
def defect (G : TwistedGluing U N) (b b' : GaugeCochain U N) (h : ∀ i, (N i).obj (op (U i)))
    (i j : I) ⦃T : Opens X⦄ (p : T ⟶ U i) (q : T ⟶ U j) : (N i).obj (op T) :=
  b'.ev i j p q * G.φ i j p q ((N j).map q.op (h j)) * (b.ev i j p q)⁻¹ *
    ((N i).map p.op (h i))⁻¹

omit Λ in
theorem map_defect (b b' : GaugeCochain U N) (h : ∀ i, (N i).obj (op (U i))) (i j : I)
    ⦃T T' : Opens X⦄ (f : T ⟶ T') (p : T' ⟶ U i) (q : T' ⟶ U j) :
    (N i).map f.op (defect G b b' h i j p q) = defect G b b' h i j (f ≫ p) (f ≫ q) := by
  simp only [defect, map_mul, map_inv, GaugeCochain.map_ev, G.map_φ]
  rw [← ConcreteCategory.comp_apply, ← ConcreteCategory.comp_apply, ← Functor.map_comp,
    ← Functor.map_comp]
  rfl

omit Λ in
theorem defect_mul (b b' : GaugeCochain U N) (k h : ∀ i, (N i).obj (op (U i))) (i j : I)
    ⦃T : Opens X⦄ (p : T ⟶ U i) (q : T ⟶ U j) :
    defect G b b' (fun i => k i * h i) i j p q =
      b'.ev i j p q * G.φ i j p q ((N j).map q.op (k j)) * (b'.ev i j p q)⁻¹ *
        defect G b b' h i j p q * ((N i).map p.op (k i))⁻¹ := by
  simp only [defect, map_mul]
  group

omit Λ in
/-- If neither `b` nor `b'` has a twist, the defect is a twisted 1-cocycle. -/
theorem defect_cocycle (b b' : GaugeCochain U N) (h : ∀ i, (N i).obj (op (U i)))
    (i j k : I) ⦃T : Opens X⦄ (p : T ⟶ U i) (q : T ⟶ U j) (r : T ⟶ U k)
    (hb : G.tw b i j k p q r = 1) (hb' : G.tw b' i j k p q r = 1) :
    b'.ev i j p q * G.φ i j p q (defect G b b' h j k q r) * (b'.ev i j p q)⁻¹ *
      defect G b b' h i j p q = defect G b b' h i k p r := by
  have e : b.ev i k p r = b.ev i j p q * G.φ i j p q (b.ev j k q r) * G.g i j k p q r :=
    (mul_inv_eq_one.1 hb).symm
  have e' : b'.ev i k p r = b'.ev i j p q * G.φ i j p q (b'.ev j k q r) * G.g i j k p q r :=
    (mul_inv_eq_one.1 hb').symm
  simp only [defect, map_mul, map_inv, G.φ_φ, e, e']
  group

theorem exists_gauge_step (hL : ∀ n (T : (Opens X)ᵒᵖ) (x y : (L n).obj T), x * y = y * x)
    (n : ℕ) (hU : MeetsIn B U) (K : SplitsOne (L n) U B) (b b' : GaugeCochain U N)
    (hb : G.Untwisted b) (hb' : G.Untwisted b')
    (h : ∀ i, (N i).obj (op (U i)))
    (hh : ∀ (i j : I) ⦃T : Opens X⦄, T ∈ B → ∀ (p : T ⟶ U i) (q : T ⟶ U j),
      defect G b b' h i j p q ∈ Λ.F n i T) :
    ∃ k : ∀ i, (N i).obj (op (U i)), (∀ i, k i ∈ Λ.F n i (U i)) ∧
      ∀ (i j : I) ⦃T : Opens X⦄, T ∈ B → ∀ (p : T ⟶ U i) (q : T ⟶ U j),
        defect G b b' (fun i => k i * h i) i j p q ∈ Λ.F (n + 1) i T := by
  obtain ⟨η, hη⟩ := K (fun i j T _ p q => Λ.gr n i T (defect G b b' h i j p q))
    (fun i j T T' hT hT' f p q => by rw [← Λ.gr_map hT hT' f p (hh _ _ hT' _ _), map_defect])
    fun i j k T hT p q r => by
      rw [hL]
      try dsimp only
      rw [← defect_cocycle b b' h i j k p q r (hb _ _ _ _ _ _) (hb' _ _ _ _ _ _),
        Λ.gr_mul hT p (Λ.conj_mem p _ (Λ.φ_mem p q (hh _ _ hT _ _))) (hh _ _ hT _ _),
        Λ.gr_conj hT p _ (Λ.φ_mem p q (hh _ _ hT _ _)), Λ.gr_φ hT p q (hh _ _ hT _ _)]
  choose k hk hk' using fun i => Λ.gr_surj n i (hU.one i) (𝟙 (U i)) (η i)⁻¹
  refine ⟨k, hk, fun i j T hT p q => ?_⟩
  have m0 := Λ.map_mem q (hk j)
  have m1 := Λ.conj_mem p (b'.ev i j p q) (Λ.φ_mem p q m0)
  have m2 := mul_mem m1 (hh i j hT p q)
  have m3 := Λ.map_mem p (hk i)
  rw [defect_mul]
  refine (Λ.gr_eq_one hT p (mul_mem m2 (inv_mem m3))).1 ?_
  rw [Λ.gr_mul hT p m2 (inv_mem m3), Λ.gr_mul hT p m1 (hh _ _ hT _ _),
    Λ.gr_conj hT p _ (Λ.φ_mem p q m0), Λ.gr_φ hT p q m0, Λ.gr_inv hT p m3,
    Λ.gr_map hT (hU.one j) q (𝟙 _) (hk j), Λ.gr_map hT (hU.one i) p (𝟙 _) (hk i), hk', hk']
  have e := hη i j hT p q
  change Λ.gr n i T (defect G b b' h i j p q) = _ at e
  rw [e, map_inv, map_inv, inv_inv, hL n _ (((L n).map p.op) (η i))⁻¹]
  group

/-- **The global object is unique up to gauge** (Yekutieli, Cor 7.5, Čech form). Two changes
that remove the twist differ by gauge elements `hᵢ` over the `Uᵢ`:
`b'ᵢⱼ = hᵢ bᵢⱼ φᵢⱼ(hⱼ)⁻¹`. -/
theorem exists_gauge (hL : ∀ n (T : (Opens X)ᵒᵖ) (x y : (L n).obj T), x * y = y * x)
    (hU : MeetsIn B U) (K : ∀ n, SplitsOne (L n) U B) (b b' : GaugeCochain U N)
    (hb : G.Untwisted b) (hb' : G.Untwisted b') :
    ∃ h : ∀ i, (N i).obj (op (U i)), ∀ (i j : I) ⦃T : Opens X⦄ (p : T ⟶ U i) (q : T ⟶ U j),
      b'.ev i j p q = (N i).map p.op (h i) * b.ev i j p q *
        (G.φ i j p q ((N j).map q.op (h j)))⁻¹ := by
  let Good (n : ℕ) (h : ∀ i, (N i).obj (op (U i))) : Prop :=
    ∀ (i j : I) ⦃T : Opens X⦄, T ∈ B → ∀ (p : T ⟶ U i) (q : T ⟶ U j),
      defect G b b' h i j p q ∈ Λ.F n i T
  choose! c hc hch using fun n h (hh : Good n h) =>
    Λ.exists_gauge_step hL n hU (K n) b b' hb hb' h hh
  let s : ℕ → ∀ i, (N i).obj (op (U i)) := fun n =>
    Nat.rec (fun _ => 1) (fun n h => fun i => c n h i * h i) n
  have hs : ∀ n, Good n (s n) := by
    intro n
    induction n with
    | zero => intro i j T hT p q; rw [Λ.F_zero i hT p]; trivial
    | succ n ih => exact hch n (s n) ih
  choose h hh using fun i => Λ.complete i (hU.one i) (𝟙 (U i)) (fun n => s n i) fun n => by
    change c n (s n) i * s n i * _ ∈ _
    rw [mul_inv_cancel_right]
    exact hc n (s n) (hs n) i
  have key : ∀ (i j : I) ⦃T : Opens X⦄ (p : T ⟶ U i) (q : T ⟶ U j),
      defect G b b' h i j p q = 1 := by
    -- it is enough to consider the double intersections
    suffices H : ∀ (i j : I) ⦃T : Opens X⦄, T ∈ B → ∀ (p : T ⟶ U i) (q : T ⟶ U j),
        defect G b b' h i j p q = 1 by
      intro i j T p q
      have e := congrArg ((N i).map (homOfLE (le_inf (leOfHom p) (leOfHom q))).op)
        (H i j (hU.two i j) (homOfLE inf_le_left) (homOfLE inf_le_right))
      rw [map_defect, map_one] at e
      exact e
    intro i j T hT p q
    refine Λ.separated i hT p _ fun n => ?_
    have e : h = fun i => (h i * (s n i)⁻¹) * s n i :=
      funext fun i => (inv_mul_cancel_right _ _).symm
    rw [e, defect_mul]
    exact mul_mem (mul_mem (Λ.conj_mem p _ (Λ.φ_mem p q (Λ.map_mem q (hh j n)))) (hs n _ _ hT _ _))
      (inv_mem (Λ.map_mem p (hh i n)))
  refine ⟨h, fun i j T p q => ?_⟩
  have e := key i j p q
  unfold defect at e
  rw [mul_inv_eq_one, mul_inv_eq_iff_eq_mul] at e
  rw [← e]
  group

end LayeredBy

end CentralExtension.Cech
