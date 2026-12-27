import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Module.BigOperators
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.ZMod.Basic
import MathlibExt.CechNerveNormalize

/-!
# Closed oriented triangulated surfaces: `H²` of the nerve by the face sum

A combinatorial closed oriented surface given by finite tables: `nV` vertices, `nE` edges
(`eA e < eB e` not required, only `eA e ≠ eB e`), `nF` oriented faces `(fA f, fB f, fC f)`,
and, for each face `g`, a signed path of edges in the dual graph whose coboundary is
`[g] − [0]`. The conditions are collected in `TriSurface.Valid`; for a concrete surface every
field is closed by `decide +kernel`.

This is the parametric form of `MathlibExt.CechGenus4Nerve` and `MathlibExt.CechGenus4Degree`,
whose proofs never used the sizes `19, 75, 50`. The proofs here are theirs, with the facts
checked there by the kernel taken from `Valid`.

## Results, all sorry-free, over any additive commutative group `A`

* `exists_cob_of_sum_zero`, `sum_cob_eq_zero`: on one value per face, the face sum is well
  defined on classes and injective.
* `deg_congr`, `deg_cob`, `deg_eq_of_rel`: the degree `deg V = Σ_f V2 V (fA f) (fB f) (fC f)` of
  a cochain on ordered triples depends only on simplices and kills coboundaries.
* `exists_cob_of_deg_eq_zero`: a cocycle of degree `0` is a coboundary on the simplices.
* `Vg_cocycle`, `deg_Vg`: a cocycle of every degree.
* `deg_sub`, `deg_map`: the degree is additive and natural in `A`.
* `not_cob_of_deg_ne_zero`, `isCocycle_map`, `mod2_cob_of_deg_even`: a cocycle of nonzero
  degree is not a coboundary; a coefficient homomorphism preserves cocycles; an integer cocycle
  of even degree is a coboundary after reduction mod `2`.

So `deg` is an isomorphism from the simplicial `H²` of the nerve onto `A`.

## Discrete Gauss–Bonnet data

`TriSurface` also carries link degrees, cyclic link ranks, opposite vertices, adjacency and
an integer per face and a common denominator `scale` of the turns, with `scaledEdgeBase` and
`scaledConeDefect u = scale/d_u − scale/6` defined from them. `Valid` records the face-by-face
Gauss–Bonnet identity times `scale`.

No `sorry`, no axiom, no empirical input.

-- Ref: [leitner2026] lifting-and-descent, route R3, surface steps S1–S2 (bean qou-mlo7)
-/

set_option autoImplicit false

namespace CentralExtension.Cech

open NerveNormalize (V1 V2 w1 w2 u2 IsCocycle Simplicial)

/-- A closed oriented triangulated surface as finite tables. -/
structure TriSurface (nV nE nF : ℕ) where
  /-- First vertex of each oriented face. -/
  fA : Fin nF → Fin nV
  /-- Second vertex of each oriented face. -/
  fB : Fin nF → Fin nV
  /-- Third vertex of each oriented face. -/
  fC : Fin nF → Fin nV
  /-- Tail of each edge. -/
  eA : Fin nE → Fin nV
  /-- Head of each edge. -/
  eB : Fin nE → Fin nV
  /-- For each face `g`, a signed edge path whose coboundary is `[g] − [0]`. -/
  paths : Fin nF → List (Fin nE × ℤ)
  /-- Link degree of each vertex. -/
  vertDeg : Fin nV → ℕ
  /-- Cyclic rank of a neighbour in the oriented link. -/
  linkRank : Fin nV → Fin nV → ℕ
  /-- Third vertex of the positively oriented triangle on a directed edge. -/
  oppPos : Fin nV → Fin nV → Fin nV
  /-- Adjacency. -/
  isAdj : Fin nV → Fin nV → Bool
  /-- Integer Chern value of each face. -/
  faceChernInt : Fin nF → ℤ
  /-- Common denominator of the turns: a multiple of `6` and of every link degree. -/
  scale : ℤ

namespace TriSurface

variable {nV nE nF : ℕ} (S : TriSurface nV nE nF)

/-- Incidence of the ordered pair `(x, y)` with edge `e`. -/
def inc (x y : Fin nV) (e : Fin nE) : ℤ :=
  if x = S.eA e ∧ y = S.eB e then 1 else if y = S.eA e ∧ x = S.eB e then -1 else 0

/-- Coboundary matrix: incidence of face `f` with edge `e`. -/
def D (f : Fin nF) (e : Fin nE) : ℤ :=
  S.inc (S.fA f) (S.fB f) e + S.inc (S.fB f) (S.fC f) e - S.inc (S.fA f) (S.fC f) e

/-- Coboundary of path `g` evaluated on face `f`. -/
def colSum (f g : Fin nF) : ℤ := ((S.paths g).map (fun p => p.2 * S.D f p.1)).sum

/-- The three vertices of face `f`. -/
def face (f : Fin nF) : Finset (Fin nV) := {S.fA f, S.fB f, S.fC f}

/-- The simplices: vertex sets inside one face. -/
def Q (s : Finset (Fin nV)) : Prop := ∃ f, s ⊆ S.face f

/-- Antisymmetric edge-holonomy base, times `scale`. -/
def scaledEdgeBase (u v : Fin nV) : ℤ :=
  if S.isAdj u v then
    (S.scale / (S.vertDeg u : ℤ)) * (S.linkRank u v : ℤ) -
      (S.scale / (S.vertDeg v : ℤ)) * (S.linkRank v u : ℤ) +
      (if u < v then S.scale / 2 else -(S.scale / 2))
  else 0

/-- Vertex cone defect `scale (1/d_u − 1/6)`. -/
def scaledConeDefect (u : Fin nV) : ℤ :=
  S.scale / (S.vertDeg u : ℤ) - S.scale / 6

/-- The facts a concrete surface checks by `decide +kernel`. A class, so that the realised
surface and its cover can find it. -/
class Valid [NeZero nF] : Prop where
  scale_ne_zero : S.scale ≠ 0
  cert : ∀ f g : Fin nF,
    S.colSum f g = (if f = g then 1 else 0) - (if f = 0 then 1 else 0)
  colD : ∀ e : Fin nE, ∑ f, S.D f e = 0
  edge_ne : ∀ e : Fin nE, S.eA e ≠ S.eB e
  side_sq : ∀ f : Fin nF, (∑ e, S.inc (S.fA f) (S.fB f) e ^ 2) = 1 ∧
    (∑ e, S.inc (S.fB f) (S.fC f) e ^ 2) = 1 ∧ (∑ e, S.inc (S.fA f) (S.fC f) e ^ 2) = 1
  face_distinct : ∀ f : Fin nF, S.fA f ≠ S.fB f ∧ S.fB f ≠ S.fC f ∧ S.fA f ≠ S.fC f
  face0_unique : ∀ h : Fin nF, h ≠ 0 →
    ¬ (S.fA 0 ∈ S.face h ∧ S.fB 0 ∈ S.face h ∧ S.fC 0 ∈ S.face h)
  isAdj_ne : ∀ u v : Fin nV, S.isAdj u v = true → u ≠ v
  isAdj_symm : ∀ u v : Fin nV, S.isAdj v u = S.isAdj u v
  scaledEdgeBase_self : ∀ u : Fin nV, S.scaledEdgeBase u u = 0
  scaledEdgeBase_antisymm : ∀ u v : Fin nV, S.scaledEdgeBase v u = - S.scaledEdgeBase u v
  face_opp_props : ∀ f : Fin nF,
    S.isAdj (S.fA f) (S.fB f) = true ∧ S.isAdj (S.fB f) (S.fC f) = true ∧
    S.isAdj (S.fA f) (S.fC f) = true ∧
    S.oppPos (S.fA f) (S.fB f) = S.fC f ∧ S.oppPos (S.fB f) (S.fA f) ∉ S.face f ∧
    S.oppPos (S.fB f) (S.fC f) = S.fA f ∧ S.oppPos (S.fC f) (S.fB f) ∉ S.face f ∧
    S.oppPos (S.fC f) (S.fA f) = S.fB f ∧ S.oppPos (S.fA f) (S.fC f) ∉ S.face f
  face_unique_of_subset : ∀ f g : Fin nF, S.face f ⊆ S.face g → f = g
  face_gauss_bonnet : ∀ f : Fin nF,
    (S.scaledEdgeBase (S.fA f) (S.fB f) + S.scaledEdgeBase (S.fB f) (S.fC f) -
        S.scaledEdgeBase (S.fA f) (S.fC f)) +
      S.scaledConeDefect (S.fA f) + S.scaledConeDefect (S.fB f) + S.scaledConeDefect (S.fC f) =
      S.scale * S.faceChernInt f

variable {S} [NeZero nF] [hS : S.Valid]

theorem inc_swap (x y : Fin nV) (e : Fin nE) : S.inc y x e = - S.inc x y e := by
  have he := hS.edge_ne e
  unfold inc
  by_cases h1 : x = S.eA e ∧ y = S.eB e
  · obtain ⟨rfl, rfl⟩ := h1; simp [he, Ne.symm he]
  · by_cases h2 : y = S.eA e ∧ x = S.eB e
    · obtain ⟨rfl, rfl⟩ := h2; simp [he, Ne.symm he]
    · simp [h1, h2]

theorem inc_self (x : Fin nV) (e : Fin nE) : S.inc x x e = 0 := by
  have he := hS.edge_ne e
  unfold inc
  rw [if_neg, if_neg] <;> rintro ⟨h1, h2⟩ <;> exact he (h1.symm.trans h2)

omit hS [NeZero nF] in
theorem simplicial_Q : Simplicial S.Q := ⟨fun hts ⟨f, hf⟩ => ⟨f, hts.trans hf⟩⟩

omit hS [NeZero nF] in
theorem mem_face (f : Fin nF) : S.fA f ∈ S.face f ∧ S.fB f ∈ S.face f ∧ S.fC f ∈ S.face f := by
  simp [face]

omit hS [NeZero nF] in
theorem Q_of_mem {f : Fin nF} {p q r : Fin nV} (hp : p ∈ S.face f) (hq : q ∈ S.face f)
    (hr : r ∈ S.face f) : S.Q {p, q, r} :=
  ⟨f, by simp [Finset.insert_subset_iff, hp, hq, hr]⟩

/-! ### The face sum on the nerve -/

variable {A : Type} [AddCommGroup A]

omit hS in
/-- Coefficient of edge `e` in path `g`. -/
def pc (g : Fin nF) (e : Fin nE) : ℤ :=
  ((S.paths g).map (fun p => if p.1 = e then p.2 else 0)).sum

omit hS [NeZero nF] in
theorem sum_D_mul_pc (f g : Fin nF) : ∑ e, S.D f e * S.pc g e = S.colSum f g := by
  unfold pc colSum
  induction S.paths g with
  | nil => simp
  | cons p L ih =>
    simp only [List.map_cons, List.sum_cons, mul_add, Finset.sum_add_distrib, ih]
    congr 1
    simp [mul_comm]

omit hS [NeZero nF] in
/-- Edge values of the primitive. -/
def W (φ : Fin nF → A) (e : Fin nE) : A := ∑ g, S.pc g e • φ g

omit hS [NeZero nF] in
/-- The primitive on pairs of vertices. -/
def prim (φ : Fin nF → A) (x y : Fin nV) : A := ∑ e, S.inc x y e • S.W φ e

/-- Coboundary of a pair function on an ordered triple. -/
def cob (w : Fin nV → Fin nV → A) (i j k : Fin nV) : A := w i j + w j k - w i k

theorem prim_antisymm (φ : Fin nF → A) (x y : Fin nV) : S.prim φ y x = - S.prim φ x y := by
  unfold prim
  rw [← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun e _ => ?_
  rw [inc_swap, neg_smul]

theorem prim_diag (φ : Fin nF → A) (x : Fin nV) : S.prim φ x x = 0 := by
  simp [prim, inc_self]

omit hS [NeZero nF] in
theorem cob_prim (φ : Fin nF → A) (f : Fin nF) :
    cob (S.prim φ) (S.fA f) (S.fB f) (S.fC f) = ∑ e, S.D f e • S.W φ e := by
  unfold cob prim D
  simp only [add_smul, sub_smul, Finset.sum_add_distrib, Finset.sum_sub_distrib]

omit hS [NeZero nF] in
theorem sum_D_smul_W (φ : Fin nF → A) (f : Fin nF) :
    ∑ e, S.D f e • S.W φ e = ∑ g, S.colSum f g • φ g := by
  unfold W
  simp only [Finset.smul_sum, smul_smul]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun g _ => ?_
  rw [← Finset.sum_smul, sum_D_mul_pc]

theorem prim_face (φ : Fin nF → A) (h : ∑ f, φ f = 0) (f : Fin nF) :
    φ f = cob (S.prim φ) (S.fA f) (S.fB f) (S.fC f) := by
  rw [cob_prim, sum_D_smul_W]
  simp only [hS.cert, sub_smul, ite_smul, one_smul, zero_smul, Finset.sum_sub_distrib,
    Finset.sum_ite_eq, Finset.mem_univ, if_true]
  by_cases hf : f = 0
  · subst hf; simp [h]
  · simp [hf]

/-- **Injectivity.** A face function with sum zero is the coboundary of an antisymmetric
function on pairs. -/
theorem exists_cob_of_sum_zero (φ : Fin nF → A) (h : ∑ f, φ f = 0) :
    ∃ w : Fin nV → Fin nV → A, (∀ x y, w y x = - w x y) ∧
      ∀ f, φ f = cob w (S.fA f) (S.fB f) (S.fC f) :=
  ⟨S.prim φ, prim_antisymm φ, prim_face φ h⟩

omit hS [NeZero nF] in
theorem sum_inc_smul (u : Fin nV → Fin nV → A) (hu : ∀ x y, u y x = - u x y) (x y : Fin nV) :
    ∑ e, S.inc x y e • u (S.eA e) (S.eB e) = (∑ e, S.inc x y e ^ 2) • u x y := by
  rw [Finset.sum_smul]
  refine Finset.sum_congr rfl fun e _ => ?_
  unfold inc
  by_cases h1 : x = S.eA e ∧ y = S.eB e
  · simp [h1]
  · by_cases h2 : y = S.eA e ∧ x = S.eB e
    · obtain ⟨rfl, rfl⟩ := h2
      rw [hu (S.eA e) (S.eB e)]
      simp [h1]
    · simp [h1, h2]

/-- **Well-definedness.** The coboundary of an antisymmetric function on pairs has face sum
zero. -/
theorem sum_cob_eq_zero (u : Fin nV → Fin nV → A) (hu : ∀ x y, u y x = - u x y) :
    ∑ f, cob u (S.fA f) (S.fB f) (S.fC f) = 0 := by
  have hface : ∀ f, cob u (S.fA f) (S.fB f) (S.fC f) = ∑ e, S.D f e • u (S.eA e) (S.eB e) := by
    intro f
    obtain ⟨h1, h2, h3⟩ := hS.side_sq f
    unfold cob D
    simp only [add_smul, sub_smul, Finset.sum_add_distrib, Finset.sum_sub_distrib,
      sum_inc_smul u hu, h1, h2, h3, one_smul]
  simp only [hface]
  rw [Finset.sum_comm]
  simp [← Finset.sum_smul, hS.colD]

/-! ### The degree of a cochain on ordered triples -/

local notation "NC" => NerveNormalize.cob

omit hS [NeZero nF] in
/-- **Exactness on one triangle.** -/
theorem cob_eq_zero_of_cob_xyz {ι : Type} [LinearOrder ι] {x y z : ι}
    (hxy : x ≠ y) (hyz : y ≠ z) (hxz : x ≠ z) (d : ι → ι → A)
    (hs : ∀ a ∈ ({x, y, z} : Finset ι), ∀ b ∈ ({x, y, z} : Finset ι), d b a = - d a b)
    (hd : ∀ a ∈ ({x, y, z} : Finset ι), d a a = 0)
    (h0 : NerveNormalize.cob d x y z = 0) :
    ∀ a ∈ ({x, y, z} : Finset ι), ∀ b ∈ ({x, y, z} : Finset ι), ∀ c ∈ ({x, y, z} : Finset ι),
      NerveNormalize.cob d a b c = 0 := by
  let t : ι → A := fun a => if a = x then 0 else if a = y then d x y else d x z
  have hx : x ∈ ({x, y, z} : Finset ι) := by simp
  have hy : y ∈ ({x, y, z} : Finset ι) := by simp
  have hz : z ∈ ({x, y, z} : Finset ι) := by simp
  have hyx := hs x hx y hy
  have hzx := hs x hx z hz
  have hzy := hs y hy z hz
  have h0' : d x y + d y z - d x z = 0 := h0
  have key : ∀ a ∈ ({x, y, z} : Finset ι), ∀ b ∈ ({x, y, z} : Finset ι), d a b = t b - t a := by
    intro a ha b hb
    simp only [Finset.mem_insert, Finset.mem_singleton] at ha hb
    obtain h | h | h := ha <;> obtain h' | h' | h' := hb <;> rw [h, h'] <;>
      simp only [t, if_true, hxy, hxy.symm, hyz.symm, hxz.symm, if_false] <;>
      first
      | exact hyx | exact hzx | exact hzy
      | (simp [hd _ hx, hd _ hy, hd _ hz]; done)
      | (simp only [zero_sub]; first | exact hyx | exact hzx)
      | (linear_combination (norm := abel) h0'; done)
      | (linear_combination (norm := abel) hzy - h0'; done)
  intro a ha b hb c hc
  simp only [NerveNormalize.cob, key a ha b hb, key b hb c hc, key a ha c hc]
  abel

omit hS [NeZero nF] in
theorem V2_add (V V' : Fin nV → Fin nV → Fin nV → A) (a b c : Fin nV) :
    V2 (fun i j k => V i j k + V' i j k) a b c = V2 V a b c + V2 V' a b c := by
  simp only [V2, V1, w1, w2, NerveNormalize.cob]; split_ifs <;> abel

omit hS [NeZero nF] in
theorem V2_congr {s : Finset (Fin nV)} {V V' : Fin nV → Fin nV → Fin nV → A}
    (h : ∀ p q r, p ∈ s → q ∈ s → r ∈ s → V p q r = V' p q r) {a b c : Fin nV}
    (ha : a ∈ s) (hb : b ∈ s) (hc : c ∈ s) : V2 V a b c = V2 V' a b c := by
  simp (disch := assumption) only [V2, V1, w1, w2, NerveNormalize.cob, h]

omit hS [NeZero nF] in
theorem V2_zero (a b c : Fin nV) : V2 (fun _ _ _ => (0 : A)) a b c = 0 := by
  simp only [V2, V1, w1, w2, NerveNormalize.cob]; split_ifs <;> simp

omit hS [NeZero nF] in
theorem V2_cob_alt (u : Fin nV → Fin nV → A) (hu : ∀ x y, u y x = - u x y)
    (hd : ∀ x, u x x = 0) (a b c : Fin nV) : V2 (NC u) a b c = NC u a b c := by
  simp only [V2, V1, w1, w2, NerveNormalize.cob, hd]
  split_ifs <;> (try simp only [hu a b, hu b c, hu a c]) <;> abel

omit hS [NeZero nF] in
/-- The degree: sum over the oriented faces of the normalised cochain. -/
def deg (V : Fin nV → Fin nV → Fin nV → A) : A := ∑ f, V2 V (S.fA f) (S.fB f) (S.fC f)

omit hS [NeZero nF] in
theorem deg_add (V V' : Fin nV → Fin nV → Fin nV → A) :
    S.deg (fun i j k => V i j k + V' i j k) = S.deg V + S.deg V' := by
  simp only [deg, V2_add, Finset.sum_add_distrib]

omit hS [NeZero nF] in
/-- The degree depends only on the values on simplices. -/
theorem deg_congr {V V' : Fin nV → Fin nV → Fin nV → A}
    (h : ∀ a b c, S.Q {a, b, c} → V a b c = V' a b c) : S.deg V = S.deg V' :=
  Finset.sum_congr rfl fun f _ =>
    V2_congr (s := S.face f) (fun p q r hp hq hr => h p q r (Q_of_mem hp hq hr))
      (S.mem_face f).1 (S.mem_face f).2.1 (S.mem_face f).2.2

omit hS [NeZero nF] in
/-- Antisymmetrisation of a pair function using the order. -/
def asym (W : Fin nV → Fin nV → A) (a b : Fin nV) : A :=
  if a < b then W a b else if b < a then - W b a else 0

omit hS [NeZero nF] in
theorem asym_antisymm (W : Fin nV → Fin nV → A) (a b : Fin nV) :
    asym W b a = - asym W a b := by
  unfold asym
  rcases lt_trichotomy a b with h | rfl | h
  · simp [h, not_lt.mpr h.le]
  · simp
  · simp [h, not_lt.mpr h.le]

omit hS [NeZero nF] in
theorem asym_eq {W : Fin nV → Fin nV → A} {a b : Fin nV} (hd : W a a = 0)
    (hs : W b a = - W a b) : asym W a b = W a b := by
  unfold asym
  rcases lt_trichotomy a b with h | rfl | h
  · simp [h]
  · simp [hd]
  · simp [h, not_lt.mpr h.le, hs]

/-- **The degree of a coboundary is zero.** -/
theorem deg_cob (w : Fin nV → Fin nV → A) : S.deg (NC w) = 0 := by
  set V : Fin nV → Fin nV → Fin nV → A := NC w
  have hV : IsCocycle S.Q V := fun i j k l _ => by simp only [V, NerveNormalize.cob]; abel
  set W : Fin nV → Fin nV → A := fun a b => w a b - (w1 V a b + w2 V a b)
  have hW : ∀ a b c, V2 V a b c = NC W a b c := fun a b c => by
    rw [NerveNormalize.V2_eq_sub_cob]; simp only [V, W, NerveNormalize.cob]; abel
  have hface : ∀ f, ∀ a ∈ S.face f, ∀ b ∈ S.face f, W a a = 0 ∧ W b a = - W a b := by
    intro f a ha b hb
    have hs : S.Q {S.fA f, S.fB f, S.fC f} := ⟨f, subset_rfl⟩
    obtain ⟨h1, -, -, -, -⟩ := NerveNormalize.V2_alt simplicial_Q hV hs ha ha ha
    obtain ⟨-, -, h3, -, -⟩ := NerveNormalize.V2_alt simplicial_Q hV hs ha hb hb
    rw [hW] at h1 h3
    simp only [NerveNormalize.cob] at h1 h3
    refine ⟨by simpa using h1, ?_⟩
    have : W a a = 0 := by simpa using h1
    rw [this, sub_zero] at h3
    exact eq_neg_of_add_eq_zero_right h3
  have key : ∀ f, V2 V (S.fA f) (S.fB f) (S.fC f) = cob (asym W) (S.fA f) (S.fB f) (S.fC f) := by
    intro f
    obtain ⟨ma, mb, mc⟩ := S.mem_face f
    rw [hW]; simp only [NerveNormalize.cob, cob]
    rw [asym_eq (hface f _ ma _ mb).1 (hface f _ ma _ mb).2,
      asym_eq (hface f _ mb _ mc).1 (hface f _ mb _ mc).2,
      asym_eq (hface f _ ma _ mc).1 (hface f _ ma _ mc).2]
  simp only [deg, key]
  exact sum_cob_eq_zero _ (fun x y => asym_antisymm W x y)

/-- Cohomologous on the simplices ⇒ same degree. -/
theorem deg_eq_of_rel {V V' : Fin nV → Fin nV → Fin nV → A} (w : Fin nV → Fin nV → A)
    (h : ∀ a b c, S.Q {a, b, c} → V' a b c = V a b c + NC w a b c) : S.deg V' = S.deg V := by
  rw [deg_congr (V' := fun i j k => V i j k + NC w i j k) h, deg_add, deg_cob, add_zero]

/-- **Injectivity.** A cocycle on the simplices with degree zero is a coboundary there. -/
theorem exists_cob_of_deg_eq_zero {V : Fin nV → Fin nV → Fin nV → A} (hV : IsCocycle S.Q V)
    (h : S.deg V = 0) :
    ∃ w : Fin nV → Fin nV → A, ∀ a b c, S.Q {a, b, c} → V a b c = NC w a b c := by
  set φ : Fin nF → A := fun f => V2 V (S.fA f) (S.fB f) (S.fC f)
  set u := S.prim φ
  have hface : ∀ f, ∀ a ∈ S.face f, ∀ b ∈ S.face f, ∀ c ∈ S.face f,
      V2 V a b c = NC u a b c := by
    intro f
    obtain ⟨d1, d2, d3⟩ := hS.face_distinct f
    have hs : S.Q {S.fA f, S.fB f, S.fC f} := ⟨f, subset_rfl⟩
    set d : Fin nV → Fin nV → A := fun a b => u2 V (S.fA f) a b - u a b
    have hd0 : NC d (S.fA f) (S.fB f) (S.fC f) = 0 := by
      have e1 := NerveNormalize.V2_local simplicial_Q hV hs (S.mem_face f).1
        (S.mem_face f).2.1 (S.mem_face f).2.2
      have e2 := prim_face (S := S) φ h f
      simp only [φ] at e2
      simp only [d, NerveNormalize.cob] at e1 ⊢
      simp only [cob] at e2
      rw [e1] at e2
      simp only [u]
      linear_combination (norm := abel) e2
    have hzero := cob_eq_zero_of_cob_xyz d1 d2 d3 d
      (fun a ha b hb => by
        simp only [d, NerveNormalize.u2_antisymm simplicial_Q hV hs ha hb, u,
          prim_antisymm (S := S) φ a b]; abel)
      (fun a _ => by simp [d, NerveNormalize.u2_diag, u, prim_diag]) hd0
    intro a ha b hb c hc
    have e := NerveNormalize.V2_local simplicial_Q hV hs ha hb hc
    have z := hzero a ha b hb c hc
    simp only [d, NerveNormalize.cob] at z e ⊢
    rw [e]; linear_combination (norm := abel) z
  refine ⟨fun a b => u a b + (w1 V a b + w2 V a b), fun a b c ⟨f, hf⟩ => ?_⟩
  simp only [Finset.insert_subset_iff, Finset.singleton_subset_iff] at hf
  have e := NerveNormalize.V2_eq_sub_cob (V := V) a b c
  rw [hface f a hf.1 b hf.2.1 c hf.2.2] at e
  simp only [NerveNormalize.cob] at e ⊢
  linear_combination (norm := abel) -e

/-! ### A cocycle of every degree -/

omit hS in
/-- The pair function supported on the first side of face `0`. -/
def u0 (g : A) (x y : Fin nV) : A :=
  if x = S.fA 0 ∧ y = S.fB 0 then g else if x = S.fB 0 ∧ y = S.fA 0 then - g else 0

theorem u0_antisymm (g : A) (x y : Fin nV) : S.u0 g y x = - S.u0 g x y := by
  have hne := (hS.face_distinct 0).1
  unfold u0
  by_cases h1 : x = S.fA 0 ∧ y = S.fB 0
  · obtain ⟨rfl, rfl⟩ := h1; simp [hne, Ne.symm hne]
  · by_cases h2 : x = S.fB 0 ∧ y = S.fA 0
    · obtain ⟨rfl, rfl⟩ := h2; simp [hne, Ne.symm hne]
    · rw [if_neg h1, if_neg h2, if_neg (fun h => h2 ⟨h.2, h.1⟩),
        if_neg (fun h => h1 ⟨h.2, h.1⟩), neg_zero]

theorem u0_diag (g : A) (x : Fin nV) : S.u0 g x x = 0 := by
  have hne := (hS.face_distinct 0).1
  unfold u0
  rw [if_neg, if_neg]
  · rintro ⟨rfl, h⟩; exact hne h.symm
  · rintro ⟨rfl, h⟩; exact hne h

omit hS in
/-- The cocycle: the coboundary of `u0 g` on the triples of face `0`, zero elsewhere. -/
def Vg (g : A) (a b c : Fin nV) : A :=
  if a ∈ S.face 0 ∧ b ∈ S.face 0 ∧ c ∈ S.face 0 then NC (S.u0 g) a b c else 0

theorem cob_u0_degenerate (g : A) {a b c : Fin nV} (h : a = b ∨ b = c ∨ a = c) :
    NC (S.u0 g) a b c = 0 := by
  simp only [NerveNormalize.cob]
  rcases h with rfl | rfl | rfl
  · simp [u0_diag]
  · simp [u0_diag]
  · rw [u0_antisymm g a b, u0_diag]; abel

theorem Vg_zero (g : A) {h : Fin nF} (hh : h ≠ 0) {a b c : Fin nV} (ha : a ∈ S.face h)
    (hb : b ∈ S.face h) (hc : c ∈ S.face h) : S.Vg g a b c = 0 := by
  unfold Vg
  split_ifs with h0
  · by_cases hdeg : a = b ∨ b = c ∨ a = c
    · exact cob_u0_degenerate g hdeg
    · exfalso
      push_neg at hdeg
      obtain ⟨hab, hbc, hac⟩ := hdeg
      obtain ⟨a0, b0, c0⟩ := h0
      simp only [face, Finset.mem_insert, Finset.mem_singleton] at a0 b0 c0
      apply hS.face0_unique h hh
      rcases a0 with rfl | rfl | rfl <;> rcases b0 with rfl | rfl | rfl <;>
        rcases c0 with rfl | rfl | rfl <;>
        first
        | exact absurd rfl hab | exact absurd rfl hbc | exact absurd rfl hac
        | exact ⟨by assumption, by assumption, by assumption⟩
  · rfl

theorem Vg_cocycle (g : A) : IsCocycle S.Q (S.Vg g) := by
  rintro i j k l ⟨h, hsub⟩
  simp only [Finset.insert_subset_iff, Finset.singleton_subset_iff] at hsub
  obtain ⟨hi, hj, hk, hl⟩ := hsub
  by_cases hh : h = 0
  · subst hh
    simp only [Vg, hi, hj, hk, hl, and_self, if_true, NerveNormalize.cob]; abel
  · rw [Vg_zero g hh hi hj hk, Vg_zero g hh hi hk hl, Vg_zero g hh hj hk hl,
      Vg_zero g hh hi hj hl]

/-- **Surjectivity.** `Vg g` has degree `g`. -/
theorem deg_Vg (g : A) : S.deg (S.Vg g) = g := by
  unfold deg
  rw [Finset.sum_eq_single (0 : Fin nF)]
  · obtain ⟨ma, mb, mc⟩ := S.mem_face 0
    rw [V2_congr (s := S.face 0) (V' := NC (S.u0 g)) (fun p q r hp hq hr => by
        simp [Vg, hp, hq, hr]) ma mb mc,
      V2_cob_alt _ (u0_antisymm g) (u0_diag g)]
    obtain ⟨d1, d2, d3⟩ := hS.face_distinct 0
    simp only [NerveNormalize.cob, u0]
    simp [d1, Ne.symm d1, Ne.symm d2, Ne.symm d3]
  · intro h _ hh
    obtain ⟨ma, mb, mc⟩ := S.mem_face h
    rw [V2_congr (s := S.face h) (V' := fun _ _ _ => (0 : A)) (fun p q r hp hq hr =>
        Vg_zero g hh hp hq hr) ma mb mc, V2_zero]
  · simp


/-! ### Linearity of the degree -/

section Lin

variable {A B : Type} [AddCommGroup A] [AddCommGroup B]

omit hS [NeZero nF] in
theorem deg_sub (V V' : Fin nV → Fin nV → Fin nV → A) :
    S.deg (fun i j k => V i j k - V' i j k) = S.deg V - S.deg V' := by
  have h := S.deg_add (fun i j k => V i j k - V' i j k) V'
  simp only [sub_add_cancel] at h
  exact eq_sub_of_add_eq h.symm

omit hS [NeZero nF] in
theorem V2_map (φ : A →+ B) (V : Fin nV → Fin nV → Fin nV → A) (a b c : Fin nV) :
    V2 (fun i j k => φ (V i j k)) a b c = φ (V2 V a b c) := by
  simp only [V2, V1, w1, w2, NerveNormalize.cob]
  split_ifs <;> simp [map_add, map_sub]

omit hS [NeZero nF] in
theorem deg_map (φ : A →+ B) (V : Fin nV → Fin nV → Fin nV → A) :
    S.deg (fun i j k => φ (V i j k)) = φ (S.deg V) := by
  simp only [deg, V2_map, map_sum]

end Lin

/-! ### Nonzero classes and reduction of coefficients -/

section Coeff

/-- A cocycle of nonzero degree is not a coboundary on the simplices. -/
theorem not_cob_of_deg_ne_zero {A : Type} [AddCommGroup A] {V : Fin nV → Fin nV → Fin nV → A}
    (h : S.deg V ≠ 0) :
    ¬ ∃ w : Fin nV → Fin nV → A, ∀ a b c, S.Q {a, b, c} → V a b c = NC w a b c := by
  rintro ⟨w, hw⟩
  exact h ((S.deg_congr hw).trans (S.deg_cob w))

omit hS [NeZero nF] in
/-- A homomorphism of coefficient groups sends cocycles to cocycles. -/
theorem isCocycle_map {A B : Type} [AddCommGroup A] [AddCommGroup B] (φ : A →+ B)
    {V : Fin nV → Fin nV → Fin nV → A} (hV : IsCocycle S.Q V) :
    IsCocycle S.Q (fun i j k => φ (V i j k)) := by
  intro i j k l hq
  simp only [← map_add, hV i j k l hq]

/-- An integer cocycle of even degree is a coboundary after reduction mod `2`. -/
theorem mod2_cob_of_deg_even {V : Fin nV → Fin nV → Fin nV → ℤ} (hV : IsCocycle S.Q V)
    (heven : Even (S.deg V)) :
    ∃ w : Fin nV → Fin nV → ZMod 2, ∀ a b c, S.Q {a, b, c} →
      ((V a b c : ℤ) : ZMod 2) = NC w a b c := by
  refine S.exists_cob_of_deg_eq_zero (V := fun i j k => Int.castAddHom (ZMod 2) (V i j k))
    (isCocycle_map _ hV) ?_
  rw [S.deg_map]
  obtain ⟨r, hr⟩ := heven
  simp only [hr, ← two_mul, Int.coe_castAddHom, Int.cast_mul]
  rw [show ((2 : ℤ) : ZMod 2) = 0 from rfl, zero_mul]

end Coeff

end TriSurface

end CentralExtension.Cech
