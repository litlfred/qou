import QOU.FluidDynamics.BringTessellationNonAbelianStokes
import Mathlib.Data.ZMod.Basic
import Mathlib.GroupTheory.Index
import Mathlib.GroupTheory.Coset.Card
import Mathlib.SetTheory.Cardinal.Finite

/-!
# The Bring homological code `[[60, 8]]` has `k = 8` over `𝔽₂`

Bean `qou-mqfl` (owner card 2026-12-31, *"A Lean k = 8"*).

The regular map `{5,4}` of Bring's surface has 30 vertices, 60 edges and 24 pentagons
(`QOU.FluidDynamics.BringTessellationNonAbelianStokes`: `vertOfDart`, `edgeOfDart`,
`faceOfDart`, tied to the darts `S₅` by `dartPerm_sigma`, `dartPerm_alpha`, `dartPerm_phi`).
Its homological (surface) code places a qubit on each edge, `Z` checks on the vertices and
`X` checks on the faces. Its logical space is `H₁ = ker δ₁ / im δ₀` in the map's own cellular
complex

`𝔽₂^30 —δ₀→ 𝔽₂^60 —δ₁→ 𝔽₂^24`,

with `δ₀ f (e) = f(tail e) + f(head e)` and `δ₁ z (c) = Σ_{e ∈ ∂c} z(e)` (mod 2 no signs), and
`k = dim_𝔽₂ H₁`, i.e. `|H₁| = 2^k`. Everything here is stated with additive groups and
cardinalities over `ZMod 2`, so the file stays at stage `T2`.

## Results

* `delta1_comp_delta0`: `δ₁ ∘ δ₀ = 0`. The edge of a dart `d` joins the vertices of `d` and of
  `φ d`, and `φ` permutes the darts of a face, so each face sum is `A + A = 0`.
* `ker_delta0` / `card_ker_delta0`: `ker δ₀ = {0, 1}`, so `b₀ = 1` (`|ker δ₀| = 2`). The proof is
  a 29-edge spanning tree of the vertex graph (`vtree_ok`, depth 3 from vertex 0).
* `range_delta1_eq_ker_eps` / `card_coker_delta1`: the image of `δ₁` is the set of face
  functions with total 0, so `b₂ = 1` (`|𝔽₂^24 / im δ₁| = 2`). The proof is a 23-edge spanning
  tree of the dual graph (`d1Raw_single_tree`, depth 4 from face 0).
* `bring_code_logical_dimension`: `|ker δ₁ / im δ₀| = 2^8`, from `|ker δ₁| = 2^60 / 2^23 = 2^37`
  and `|im δ₀| = 2^30 / 2 = 2^29`; so `k = 8 = 2 − χ`.

The two trees are generated tables; each tree edge, depth step and dual edge is checked by
`decide`, so nothing is trusted from the generator. No `sorry`, no axiom, no `Matrix`.

The rational count (`BringH1Standard.h1Equiv`, `dim H¹ = 8` when `30` is invertible) does not
cover `𝔽₂`, since `2 ∣ 30`; this file is the characteristic-2 count the code needs.

Context, not used in any proof: the homological code with `k = dim H₁(Σ; 𝔽₂)` is Kitaev's
construction (Ann. Phys. 303 (2003) 2–30); no bibliography key is held for it.
-/

namespace QOU.BringsSurface.BringCodeLogicalDimension

open QOU.FluidDynamics.BringTessellationNonAbelianStokes

/-- Tail of edge `e` (orientation of its representative dart). -/
def tail (e : Fin 60) : Fin 30 := edgeTail (e, true)

/-- Head of edge `e`. -/
def head (e : Fin 60) : Fin 30 := edgeHead (e, true)

/-- The edge of dart `d`. -/
def edgeOf (d : Fin 120) : Fin 60 := (edgeOfDart d).1

/-! ## The cellular complex over `𝔽₂` -/

/-- `δ₀ f (e) = f(tail e) + f(head e)`. -/
def delta0 : (Fin 30 → ZMod 2) →+ (Fin 60 → ZMod 2) where
  toFun f e := f (tail e) + f (head e)
  map_zero' := by ext e; simp
  map_add' f g := by ext e; simp only [Pi.add_apply]; ring

/-- Face boundary sum: `Σ_{d : faceOfDart d = c} z(edge d)`. -/
def d1Raw (z : Fin 60 → ZMod 2) (c : Fin 24) : ZMod 2 :=
  ∑ d : Fin 120, if faceOfDart d = c then z (edgeOf d) else 0

/-- `δ₁ z (c) = Σ_{e ∈ ∂c} z(e)`. -/
def delta1 : (Fin 60 → ZMod 2) →+ (Fin 24 → ZMod 2) where
  toFun := d1Raw
  map_zero' := by ext c; simp [d1Raw]
  map_add' z w := by
    ext c; simp only [d1Raw, Pi.add_apply, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun d _ => ?_
    split_ifs <;> simp

theorem delta0_apply (f : Fin 30 → ZMod 2) (e : Fin 60) :
    delta0 f e = f (tail e) + f (head e) := rfl

theorem delta1_apply (z : Fin 60 → ZMod 2) (c : Fin 24) : delta1 z c = d1Raw z c := rfl

/-- Augmentation: the total of a face function. -/
def eps : (Fin 24 → ZMod 2) →+ ZMod 2 where
  toFun w := ∑ c, w c
  map_zero' := by simp
  map_add' w v := by simp [Finset.sum_add_distrib]

theorem add_self_two : ∀ a : ZMod 2, a + a = 0 := by decide

theorem cancel_two : ∀ a b c : ZMod 2, a + b + (b + c) = a + c := by decide

theorem eq_of_add_eq_zero_two : ∀ a b : ZMod 2, a + b = 0 → a = b := by decide

/-! ## `δ₁ ∘ δ₀ = 0` -/

/-- The ends of the edge of dart `d` are the vertices of `d` and of `φ d`. -/
theorem edge_ends : ∀ d : Fin 120,
    (tail (edgeOf d) = vertOfDart d ∧ head (edgeOf d) = vertOfDart (phiDart d)) ∨
      (tail (edgeOf d) = vertOfDart (phiDart d) ∧ head (edgeOf d) = vertOfDart d) := by
  decide +kernel

/-- `φ` keeps a dart in its face. -/
theorem face_phi : ∀ d : Fin 120, faceOfDart (phiDart d) = faceOfDart d := by
  decide +kernel

theorem phi_injective : Function.Injective phiDart := by
  decide +kernel

/-- **`δ₁ (δ₀ f) = 0`.** In a face, `Σ_{d ∈ c} (f(vert d) + f(vert φd)) = 2 Σ_{d ∈ c} f(vert d)`,
since `φ` permutes the darts of the face. -/
theorem delta1_delta0 (f : Fin 30 → ZMod 2) : delta1 (delta0 f) = 0 := by
  funext c
  show d1Raw (delta0 f) c = 0
  set g : Fin 120 → ZMod 2 := fun d => if faceOfDart d = c then f (vertOfDart d) else 0 with hg
  have hterm : ∀ d : Fin 120, (if faceOfDart d = c then delta0 f (edgeOf d) else 0) =
      g d + g (phiDart d) := by
    intro d
    simp only [hg, face_phi, delta0_apply]
    split_ifs
    · rcases edge_ends d with ⟨ht, hh⟩ | ⟨ht, hh⟩
      · rw [ht, hh]
      · rw [ht, hh, add_comm]
    · simp
  have hperm : (∑ d : Fin 120, g (phiDart d)) = ∑ d : Fin 120, g d :=
    Equiv.sum_comp (Equiv.ofBijective phiDart (Finite.injective_iff_bijective.mp phi_injective)) g
  rw [d1Raw, Finset.sum_congr rfl fun d _ => hterm d, Finset.sum_add_distrib, hperm,
    add_self_two]

theorem delta1_comp_delta0 : delta1.comp delta0 = 0 :=
  AddMonoidHom.ext delta1_delta0

theorem range_delta0_le_ker : delta0.range ≤ delta1.ker := by
  rintro _ ⟨f, rfl⟩; exact delta1_delta0 f

/-! ## Tree induction -/

theorem tree_induction {α : Type*} (dep : α → ℕ) (par : α → α) (r : α) (P : α → Prop)
    (hr : P r) (hstep : ∀ v, v ≠ r → dep (par v) < dep v ∧ (P (par v) → P v)) : ∀ v, P v := by
  intro v
  induction hn : dep v using Nat.strong_induction_on generalizing v with
  | _ n ih =>
    by_cases hv : v = r
    · exact hv ▸ hr
    · obtain ⟨hlt, himp⟩ := hstep v hv
      exact himp (ih _ (hn ▸ hlt) _ rfl)

/-! ## `b₀ = 1`: a spanning tree of the vertex graph -/

def vparL : List ℕ :=
  [0, 28, 21, 12, 27, 20, 0, 21, 29, 15, 24, 22, 6, 24, 20, 0, 22, 27, 24, 9, 6, 15, 0, 29, 0,
   12, 20, 6, 22, 15]
def vedgeL : List ℕ :=
  [0, 22, 15, 6, 21, 14, 0, 30, 37, 24, 39, 32, 27, 52, 45, 9, 43, 53, 54, 35, 34, 47, 16, 59,
   18, 48, 55, 36, 57, 50]
def vdepL : List ℕ :=
  [0, 3, 3, 3, 3, 3, 1, 3, 3, 2, 2, 2, 2, 2, 3, 1, 2, 3, 2, 3, 2, 2, 1, 3, 1, 3, 3, 2, 2, 2]

def vpar (v : Fin 30) : Fin 30 := ⟨vparL.getD v 0 % 30, Nat.mod_lt _ (by norm_num)⟩
def vedge (v : Fin 30) : Fin 60 := ⟨vedgeL.getD v 0 % 60, Nat.mod_lt _ (by norm_num)⟩
def vdep (v : Fin 30) : ℕ := vdepL.getD v 0

/-- Each non-root vertex is joined to its parent by its tree edge, one level up. -/
theorem vtree_ok : ∀ v : Fin 30, v ≠ 0 → vdep (vpar v) < vdep v ∧
    ((tail (vedge v) = v ∧ head (vedge v) = vpar v) ∨
      (tail (vedge v) = vpar v ∧ head (vedge v) = v)) := by
  decide +kernel

theorem const_of_mem_ker {f : Fin 30 → ZMod 2} (hf : delta0 f = 0) : ∀ v, f v = f 0 := by
  refine tree_induction vdep vpar 0 (fun v => f v = f 0) rfl fun v hv => ?_
  obtain ⟨hlt, hedge⟩ := vtree_ok v hv
  refine ⟨hlt, fun hp => ?_⟩
  have h0 : f (tail (vedge v)) + f (head (vedge v)) = 0 := by
    have := congrFun hf (vedge v)
    rwa [delta0_apply] at this
  have h1 := eq_of_add_eq_zero_two _ _ h0
  rcases hedge with ⟨ht, hh⟩ | ⟨ht, hh⟩
  · rw [ht, hh] at h1; rw [h1, hp]
  · rw [ht, hh] at h1; rw [← h1, hp]

/-- The constant function `1`. -/
def one0 : Fin 30 → ZMod 2 := fun _ => 1

theorem zmod_two_cases : ∀ a : ZMod 2, a = 0 ∨ a = 1 := by decide

/-- **`ker δ₀` is the constants.** -/
theorem mem_ker_delta0 (f : Fin 30 → ZMod 2) : f ∈ delta0.ker ↔ f = 0 ∨ f = one0 := by
  rw [AddMonoidHom.mem_ker]
  constructor
  · intro hf
    rcases zmod_two_cases (f 0) with h | h
    · left; funext v; rw [const_of_mem_ker hf v, h]; rfl
    · right; funext v; rw [const_of_mem_ker hf v, h]; rfl
  · rintro (rfl | rfl)
    · exact map_zero _
    · funext e; simp only [delta0_apply, one0]; rfl

theorem one0_ne_zero : one0 ≠ 0 := fun h => by
  have := congrFun h 0
  simp [one0] at this

/-- **`b₀ = 1`**: `|ker δ₀| = 2`. -/
theorem card_ker_delta0 : Nat.card delta0.ker = 2 := by
  have e : delta0.ker ≃ Bool :=
    { toFun := fun f => decide (f.1 = one0)
      invFun := fun b => if b then ⟨one0, (mem_ker_delta0 _).2 (Or.inr rfl)⟩ else 0
      left_inv := fun f => by
        rcases (mem_ker_delta0 f.1).1 f.2 with h | h
        · have : f.1 ≠ one0 := by rw [h]; exact one0_ne_zero.symm
          apply Subtype.ext; simp only [this, decide_false, Bool.false_eq_true, ↓reduceIte]
          exact h.symm
        · apply Subtype.ext; simp [h]
      right_inv := fun b => by
        cases b
        · simp [one0_ne_zero.symm]
        · simp }
  rw [Nat.card_congr e, Nat.card_eq_fintype_card, Fintype.card_bool]

/-! ## `b₂ = 1`: a spanning tree of the dual graph -/

def fparL : List ℕ :=
  [0, 0, 0, 6, 18, 4, 0, 6, 9, 0, 15, 9, 2, 16, 8, 9, 9, 16, 0, 18, 18, 8, 16, 17]
def fedgeL : List ℕ :=
  [0, 54, 46, 6, 39, 42, 27, 55, 36, 0, 15, 56, 33, 38, 45, 47, 9, 24, 18, 43, 26, 21, 57, 59]
def fdepL : List ℕ :=
  [0, 1, 1, 2, 2, 3, 1, 2, 2, 1, 3, 2, 2, 3, 3, 2, 2, 3, 1, 2, 2, 3, 3, 4]

def fpar (c : Fin 24) : Fin 24 := ⟨fparL.getD c 0 % 24, Nat.mod_lt _ (by norm_num)⟩
def fedge (c : Fin 24) : Fin 60 := ⟨fedgeL.getD c 0 % 60, Nat.mod_lt _ (by norm_num)⟩
def fdep (c : Fin 24) : ℕ := fdepL.getD c 0

set_option maxRecDepth 100000 in
/-- Each non-root face is joined to its parent across its tree edge, one level up: the boundary
of that edge is exactly the two faces. -/
theorem d1Raw_single_tree : ∀ c : Fin 24, c ≠ 0 → fdep (fpar c) < fdep c ∧
    ∀ c' : Fin 24, d1Raw (Pi.single (fedge c) 1) c' =
      (Pi.single c (1 : ZMod 2) : Fin 24 → ZMod 2) c' +
        (Pi.single (fpar c) (1 : ZMod 2) : Fin 24 → ZMod 2) c' := by
  decide +kernel

theorem single_add_root_mem (c : Fin 24) :
    (Pi.single c (1 : ZMod 2) + Pi.single 0 1 : Fin 24 → ZMod 2) ∈ delta1.range := by
  refine tree_induction fdep fpar 0
    (fun c => (Pi.single c (1 : ZMod 2) + Pi.single 0 1 : Fin 24 → ZMod 2) ∈ delta1.range)
    ?_ (fun c hc => ?_) c
  · have : (Pi.single (0 : Fin 24) (1 : ZMod 2) + Pi.single 0 1 : Fin 24 → ZMod 2) = 0 := by
      funext i; simp only [Pi.add_apply, Pi.zero_apply]; exact add_self_two _
    rw [this]; exact zero_mem _
  · obtain ⟨hlt, hd⟩ := d1Raw_single_tree c hc
    refine ⟨hlt, fun hp => ?_⟩
    have hedge : (Pi.single c (1 : ZMod 2) + Pi.single (fpar c) 1 : Fin 24 → ZMod 2) ∈
        delta1.range := ⟨Pi.single (fedge c) 1, funext fun c' => (hd c').trans rfl⟩
    have hsum := add_mem hedge hp
    have : (Pi.single c (1 : ZMod 2) + Pi.single (fpar c) 1 +
        (Pi.single (fpar c) 1 + Pi.single 0 1) : Fin 24 → ZMod 2) =
        (Pi.single c (1 : ZMod 2) + Pi.single 0 1 : Fin 24 → ZMod 2) := by
      funext i
      simp only [Pi.add_apply]
      exact cancel_two _ _ _
    rwa [this] at hsum

/-- The same for any value `a ∈ 𝔽₂` placed at `c` and at the root. -/
theorem single_add_root_mem' (c : Fin 24) (a : ZMod 2) :
    (Pi.single c a + Pi.single 0 a : Fin 24 → ZMod 2) ∈ delta1.range := by
  rcases zmod_two_cases a with rfl | rfl
  · simp only [Pi.single_zero, add_zero]; exact zero_mem _
  · exact single_add_root_mem c

set_option maxRecDepth 100000 in
/-- Each edge lies on two face sides (mod 2, zero). -/
theorem edge_dart_coeff : ∀ e : Fin 60,
    (∑ d : Fin 120, (if edgeOf d = e then 1 else 0 : ZMod 2)) = 0 := by
  decide +kernel

theorem eps_delta1 (z : Fin 60 → ZMod 2) : eps (delta1 z) = 0 := by
  show ∑ c, d1Raw z c = 0
  simp only [d1Raw]
  rw [Finset.sum_comm]
  have h1 : ∀ d : Fin 120, (∑ c : Fin 24, if faceOfDart d = c then z (edgeOf d) else 0) =
      z (edgeOf d) := by
    intro d; simp
  simp only [h1]
  have h2 : ∀ d : Fin 120, z (edgeOf d) = ∑ e, (if edgeOf d = e then 1 else 0) * z e := by
    intro d; simp
  simp only [h2]
  rw [Finset.sum_comm]
  simp only [← Finset.sum_mul, edge_dart_coeff, zero_mul, Finset.sum_const_zero]

theorem sum_single_root (w : Fin 24 → ZMod 2) :
    (∑ c, (Pi.single 0 (w c) : Fin 24 → ZMod 2)) = Pi.single 0 (∑ c, w c) := by
  funext i
  simp only [Finset.sum_apply, Pi.single_apply]
  split_ifs <;> simp

/-- **The image of `δ₁` is the kernel of the face total.** -/
theorem range_delta1_eq_ker_eps : delta1.range = eps.ker := by
  apply le_antisymm
  · rintro _ ⟨z, rfl⟩; exact eps_delta1 z
  · intro w hw
    have hw0 : ∑ c, w c = 0 := hw
    have hdecomp : w = ∑ c, (Pi.single c (w c) + Pi.single 0 (w c) : Fin 24 → ZMod 2) := by
      rw [Finset.sum_add_distrib, sum_single_root, hw0, Pi.single_zero, add_zero]
      exact (Finset.univ_sum_single w).symm
    rw [hdecomp]
    exact sum_mem fun c _ => single_add_root_mem' c (w c)

theorem eps_surjective : Function.Surjective eps := fun r =>
  ⟨Pi.single 0 r, by simp [eps, Finset.sum_pi_single']⟩

/-! ## Counting -/

theorem card_fun_two (n : ℕ) : Nat.card (Fin n → ZMod 2) = 2 ^ n := by
  rw [Nat.card_fun, Nat.card_eq_fintype_card, ZMod.card, Nat.card_eq_fintype_card,
    Fintype.card_fin]

theorem cancel_pow {x m n : ℕ} (h : x * 2 ^ n = 2 ^ (m + n)) : x = 2 ^ m := by
  rw [pow_add] at h
  exact Nat.eq_of_mul_eq_mul_right (by positivity) h

/-- `|im δ₁| = 2^23`. -/
theorem card_range_delta1 : Nat.card delta1.range = 2 ^ 23 := by
  have h := AddSubgroup.card_ker_mul_card_of_surjective (f := eps) eps_surjective
  rw [card_fun_two, Nat.card_eq_fintype_card (α := ZMod 2), ZMod.card] at h
  rw [range_delta1_eq_ker_eps]
  exact cancel_pow (m := 23) (n := 1) (by rw [pow_one, h])

/-- **`b₂ = 1`**: `|𝔽₂^24 / im δ₁| = 2`. -/
theorem card_coker_delta1 : Nat.card ((Fin 24 → ZMod 2) ⧸ delta1.range) = 2 := by
  have h := AddSubgroup.card_eq_card_quotient_mul_card_addSubgroup delta1.range
  rw [card_fun_two, card_range_delta1] at h
  exact cancel_pow (m := 1) (n := 23) h.symm

/-- `|ker δ₁| = 2^37`. -/
theorem card_ker_delta1 : Nat.card delta1.ker = 2 ^ 37 := by
  have h := AddSubgroup.card_ker_mul_card_range delta1
  rw [card_range_delta1, card_fun_two] at h
  exact cancel_pow (m := 37) (n := 23) h

/-- `|im δ₀| = 2^29`. -/
theorem card_range_delta0 : Nat.card delta0.range = 2 ^ 29 := by
  have h := AddSubgroup.card_ker_mul_card_range delta0
  rw [card_ker_delta0, mul_comm, card_fun_two] at h
  exact cancel_pow (m := 29) (n := 1) (by rw [← h, pow_one])

/-- The boundaries inside the cycles. -/
abbrev B1 : AddSubgroup delta1.ker := delta0.range.addSubgroupOf delta1.ker

/-- `H₁(Bring; 𝔽₂) = ker δ₁ / im δ₀`, the logical space of the code. -/
abbrev H1 := delta1.ker ⧸ B1

theorem card_B1 : Nat.card B1 = 2 ^ 29 := by
  rw [← card_range_delta0]
  exact Nat.card_congr (AddSubgroup.addSubgroupOfEquivOfLe range_delta0_le_ker).toEquiv

/-- **The Bring homological code has `k = 8` logical qubits over `𝔽₂`.** On the regular map
`{5,4}` (30 vertices, 60 edges, 24 pentagons), `|ker δ₁ / im δ₀| = 2^8`, with `b₀ = 1`
(`card_ker_delta0`) and `b₂ = 1` (`card_coker_delta1`). -/
theorem bring_code_logical_dimension : Nat.card H1 = 2 ^ 8 := by
  have h : Nat.card delta1.ker = Nat.card H1 * Nat.card B1 :=
    AddSubgroup.card_eq_card_quotient_mul_card_addSubgroup B1
  rw [card_B1, card_ker_delta1] at h
  exact cancel_pow (m := 8) (n := 29) h.symm

end QOU.BringsSurface.BringCodeLogicalDimension
