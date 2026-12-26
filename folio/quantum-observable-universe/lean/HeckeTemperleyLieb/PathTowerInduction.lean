import HeckeTemperleyLieb.PathTowerUnits
import Mathlib.Tactic.FinCases

/-!
# All off-diagonal units on the linear graph, by induction on the number of steps

On the linear graph with `m ≥ 4` vertices `0, 1, …, m - 1`, a closed tower that contains the
off-diagonal units at every vertex other than `0` on one level `n ≥ 3` contains all off-diagonal
units on every later level (`offDiag_succ`, `offDiag_of_le`).

Why. A vertex `c ≥ 2` is reached through `c - 1`, and a path to `c - 1` can come from `c` or from
`c - 2`. The vertex `1` is reached through `2`, and a path to `2` can come from `1` or from `3`;
this is where `m ≥ 4` is used. Both cases are the step of `PathTowerUnits`. The units at the
vertex `0` are what remains of the units of the level below, once those at `2` are subtracted.
-/

namespace QOU.PathTower

open Finset

universe u v
variable {K : Type v} [CommRing K] {V : Type u} [Fintype V] [DecidableEq V] {D : Data K V}
variable {𝓛 : ∀ n, Submodule K (Alg D n)}

theorem ext_E_mul_E {n : ℕ} {a c : V} (h : D.A a c) (x y z : P D n a) (w : P D (n + 1) c) :
    ext n (E x y) * E (st D h z) w = if y = z then E (st D h x) w else 0 := by
  refine alg_ext c (fun v => ?_) (fun d hd => ?_)
  · show ext n (E x y) c (E (st D h z) w c v) = _
    rw [E_self, ext_E_self h, Pi.smul_apply, sg_st]
    split_ifs with hyz
    · subst hyz; rw [sg_self, smul_eq_mul, mul_one, E_self]
    · rw [sg_ne hyz, smul_zero, zero_smul]; rfl
  · show _ * E (st D h z) w d = _
    rw [E_ne hd, mul_zero]
    split_ifs
    · rw [E_ne hd]
    · rfl

theorem E_mul_ext_E {n : ℕ} {a c : V} (h : D.A a c) (x y z : P D n a) (w : P D (n + 1) c) :
    E w (st D h z) * ext n (E x y) = if z = x then E w (st D h y) else 0 := by
  refine alg_ext c (fun v => ?_) (fun d hd => ?_)
  · show E w (st D h z) c (ext n (E x y) c v) = _
    rw [E_self, ext_E_self h, Pi.smul_apply, sg_st]
    split_ifs with hyz
    · subst hyz; rw [sg_self, smul_eq_mul, mul_one, E_self]
    · rw [sg_ne hyz, smul_zero, zero_smul]; rfl
  · show E w (st D h z) d * _ = _
    rw [E_ne hd, zero_mul]
    split_ifs
    · rw [E_ne hd]
    · rfl

theorem E_mul_ext_E_ne {n : ℕ} {a b c : V} (h : D.A b c) (hab : b ≠ a) (x y : P D n a) (z : P D n b)
    (w : P D (n + 1) c) : E w (st D h z) * ext n (E x y) = 0 := by
  refine alg_ext c (fun v => ?_) (fun d hd => ?_)
  · show E w (st D h z) c (ext n (E x y) c v) = 0
    rw [E_self]
    by_cases hac : D.A a c
    · rw [ext_E_self hac, Pi.smul_apply, sg_ne (st_ne h hac hab _ _), smul_zero, zero_smul]
    · rw [ext_E_of_not hac]; simp
  · show E w (st D h z) d * _ = _
    rw [E_ne hd, zero_mul]; rfl

theorem ext_E_mul_E_ne {n : ℕ} {a b c : V} (h : D.A b c) (hab : b ≠ a) (x y : P D n a) (z : P D n b)
    (w : P D (n + 1) c) : ext n (E x y) * E (st D h z) w = 0 := by
  refine alg_ext c (fun v => ?_) (fun d hd => ?_)
  · show ext n (E x y) c (E (st D h z) w c v) = 0
    rw [E_self, map_smul]
    by_cases hac : D.A a c
    · rw [ext_E_self hac, sg_ne (st_ne hac h (Ne.symm hab) _ _), zero_smul, smul_zero]
    · rw [ext_E_of_not hac]; simp
  · show _ * E (st D h z) w d = _
    rw [E_ne hd, mul_zero]; rfl

/-- Units of the level below carry a joined pair along. -/
theorem Joined.move (H : Closed 𝓛) {n : ℕ} {a c : V} (h : D.A a c) (hU : OffDiag 𝓛 n a)
    {x y : P D n a} {w : P D (n + 1) c} (hj : Joined 𝓛 (st D h y) w) (hy : st D h y ≠ w) :
    Joined 𝓛 (st D h x) w := by
  by_cases hxw : st D h x = w
  · exact Or.inl hxw
  by_cases hxy : x = y
  · exact hxy ▸ hj
  have hj := hj.resolve_left hy
  have key : ∀ (b : V) (k : D.A b c) (z : P D n b), st D h x ≠ st D k z →
      E (st D h y) (st D k z) * ext n (E x y) = 0 ∧ ext n (E y x) * E (st D k z) (st D h y) = 0 := by
    intro b k z hz
    by_cases hab : b = a
    · subst hab
      have hz : x ≠ z := fun e => hz (by rw [e])
      exact ⟨by rw [E_mul_ext_E, if_neg (Ne.symm hz)], by rw [ext_E_mul_E, if_neg hz]⟩
    · exact ⟨E_mul_ext_E_ne k hab _ _ _ _, ext_E_mul_E_ne k hab _ _ _ _⟩
  have h1 := H.lie (H.ext (hU x y hxy)) hj.1
  have h2 := H.lie hj.2 (H.ext (hU y x (Ne.symm hxy)))
  induction w using P.cases with | _ b k z =>
  rw [ext_E_mul_E, if_pos rfl, (key b k z hxw).1, sub_zero] at h1
  rw [E_mul_ext_E, if_pos rfl, (key b k z hxw).2, sub_zero] at h2
  exact Or.inr ⟨h1, h2⟩

/-- **The step.** Let `c` have at most one neighbour besides `a`. Suppose that paths to `a` can come
from `c` and from another vertex, that the off-diagonal units at `a` are in the tower one level
below, and that for every neighbour `x` of `c` either the same holds at `x` or all paths to `x` come
from `c`. Then the off-diagonal units at `c` are in the tower. -/
theorem offDiag_step (H : Closed 𝓛) (hδ : IsUnit D.δ) {n : ℕ} {a b c : V} (h : D.A a c)
    (p : P D n c) (h' : D.A b a) (q : P D n b) (hbc : b ≠ c) (hU : OffDiag 𝓛 (n + 1) a)
    (hN : ∀ y y', D.A y c → D.A y' c → y ≠ a → y' ≠ a → y = y')
    (hx : ∀ x, D.A x c → x ≠ a → OffDiag 𝓛 (n + 1) x ∨ ∀ d, D.A d x → Nonempty (P D n d) → d = c) :
    OffDiag 𝓛 (n + 2) c := by
  have hu : ∀ v : V, IsUnit (D.ν v) :=
    fun v => ⟨⟨_, _, D.inv v, by rw [mul_comm]; exact D.inv v⟩, rfl⟩
  have cancel : ∀ (r : K), IsUnit r → ∀ X : Alg D (n + 2), r • X ∈ 𝓛 (n + 2) → X ∈ 𝓛 (n + 2) := by
    rintro _ ⟨r, rfl⟩ X hX
    have := (𝓛 (n + 2)).smul_mem (↑r⁻¹ : K) hX
    rwa [smul_smul, Units.inv_mul, one_smul] at this
  have hne : ∀ p' : P D n c, st D h (st D (D.symm h) p') ≠ st D h (st D h' q) :=
    fun p' e => st_ne (D.symm h) h' (Ne.symm hbc) p' q (st_inj.1 e)
  -- paths through another neighbour that come from `c`
  have through : ∀ (x : V) (k : D.A x c), x ≠ a → ∀ p' : P D n c,
      Joined 𝓛 (st D k (st D (D.symm k) p')) (st D h (st D h' q)) := by
    intro x k hxa p'
    obtain ⟨hj, h1, h2⟩ := seed h p' h' q H hδ hbc hU
    have hj := hj.resolve_left (hne p')
    have hsum : ∀ f : {x // D.A x c} → Alg D (n + 2), ∑ y, f y = f ⟨a, h⟩ + f ⟨x, k⟩ := fun f =>
      Fintype.sum_eq_add _ _ (fun e => hxa (congrArg Subtype.val e).symm) fun y hy =>
        absurd (Subtype.ext (hN y x y.2 k (fun e => hy.1 (Subtype.ext e)) hxa)) hy.2
    rw [hsum] at h1 h2
    exact Or.inr ⟨cancel _ (hu x) _ (((𝓛 _).add_mem_iff_right ((𝓛 _).smul_mem _ hj.1)).1 h1),
      cancel _ (hu x) _ (((𝓛 _).add_mem_iff_right ((𝓛 _).smul_mem _ hj.2)).1 h2)⟩
  have all : ∀ u : P D (n + 2) c, Joined 𝓛 u (st D h (st D h' q)) := by
    intro u
    induction u using P.cases with | _ x k u =>
    by_cases hxa : x = a
    · subst hxa
      exact (seed h p h' q H hδ hbc hU).1.move H h hU (hne p)
    · rcases hx x k hxa with hUx | hpen
      · exact (through x k hxa p).move H k hUx (st_ne _ _ hxa _ _)
      · induction u using P.cases with | _ d k' p' =>
        obtain rfl := hpen d k' ⟨p'⟩
        exact through x k hxa p'
  exact units_of_joined fun u w => (all u).trans H (all w).symm

/-! ## The linear graph -/

section Linear

variable {m : ℕ} {D : Data K (Fin m)} {𝓛 : ∀ n, Submodule K (Alg D n)}
  (hA : ∀ a b : Fin m, D.A a b ↔ a.val + 1 = b.val ∨ b.val + 1 = a.val) (h0 : D.base.val = 0)

include hA h0

/-- A path with `n` steps ends at distance at most `n`, of the same parity. -/
theorem end_le : ∀ {n : ℕ} {c : Fin m}, P D n c → c.val ≤ n ∧ (n + c.val) % 2 = 0
  | 0, c, p => by
    have : c = D.base := p.2
    rw [this, h0]; simp
  | n + 1, c, p => by
    have h1 := end_le p.2
    have h2 := (hA _ _).1 p.1.2
    omega

/-- Every vertex at distance at most `n` of the right parity is reached. -/
theorem nonempty_P (hm : 2 ≤ m) : ∀ (n : ℕ) (c : Fin m), c.val ≤ n → (n + c.val) % 2 = 0 → Nonempty (P D n c)
  | 0, c, h, _ => ⟨⟨PUnit.unit, Fin.ext (by omega)⟩⟩
  | n + 1, c, h, h2 => by
    by_cases hc : c.val = 0
    · obtain ⟨p⟩ := nonempty_P hm n ⟨1, by omega⟩ (by simp; omega) (by simp; omega)
      exact ⟨st D ((hA _ _).2 (by simp; omega)) p⟩
    · obtain ⟨p⟩ := nonempty_P hm n ⟨c.val - 1, by omega⟩ (by simp; omega) (by simp; omega)
      exact ⟨st D ((hA _ _).2 (by simp; omega)) p⟩

/-- There is only one path with `n` steps to the vertex `n`. -/
theorem subsingleton_P : ∀ (n : ℕ) (c : Fin m), c.val = n → ∀ x y : P D n c, x = y
  | 0, _, _, _, _ => Subtype.ext rfl
  | n + 1, c, h, x, y => by
    induction x using P.cases with | _ a k x =>
    induction y using P.cases with | _ b k' y =>
    have e : ∀ d : Fin m, D.A d c → P D n d → d.val = n := fun d hd p => by
      have h1 := (end_le hA h0 p).1
      have h2 := (hA _ _).1 hd
      omega
    obtain rfl : a = b := Fin.ext ((e a k x).trans (e b k' y).symm)
    rw [subsingleton_P n a (e a k x) x y]

variable (hm : 4 ≤ m) (H : Closed 𝓛) (hδ : IsUnit D.δ)
include hm H

omit h0 in
/-- At the vertex `0`, the units are those of the level below minus those at the vertex `2`. -/
theorem offDiag_zero {n : ℕ} (h1 : OffDiag 𝓛 n ⟨1, by omega⟩)
    (h2 : OffDiag 𝓛 (n + 1) ⟨2, by omega⟩) : OffDiag 𝓛 (n + 1) ⟨0, by omega⟩ := by
  intro x y hxy
  induction x using P.cases with | _ a k x =>
  induction y using P.cases with | _ b k' y =>
  obtain rfl : a = ⟨1, by omega⟩ := Fin.ext (by have := (hA _ _).1 k; simp at this ⊢; omega)
  obtain rfl : b = ⟨1, by omega⟩ := Fin.ext (by have := (hA _ _).1 k'; simp at this ⊢; omega)
  have h12 : D.A ⟨1, by omega⟩ (⟨2, by omega⟩ : Fin m) := (hA _ _).2 (by simp)
  have hxy' : x ≠ y := fun e => hxy (by rw [e])
  have key : E (st D k x) (st D k' y) = ext n (E x y) - E (st D h12 x) (st D h12 y) := by
    refine alg_ext ⟨0, by omega⟩ (fun w => ?_) (fun d hd => ?_)
    · show _ = ext n (E x y) _ w - E (st D h12 x) (st D h12 y) _ w
      rw [E_self, ext_E_self k, E_ne (by simp)]; simp
    · rw [E_ne hd, Pi.sub_apply]
      by_cases h : D.A ⟨1, by omega⟩ d
      · obtain rfl : d = ⟨2, by omega⟩ := Fin.ext (by
          have := (hA _ _).1 h
          have h3 : d.val ≠ 0 := fun e => hd (Fin.ext e)
          simp at this ⊢; omega)
        refine LinearMap.ext fun w => ?_
        rw [LinearMap.sub_apply, E_self, ext_E_self h, sub_self]; rfl
      · rw [ext_E_of_not h, E_ne (fun e => h (by rw [e]; exact h12)), sub_zero]
  rw [key]
  exact (𝓛 _).sub_mem (H.ext (h1 x y hxy')) (h2 _ _ (fun e => hxy' (st_inj.1 e)))

include hδ

/-- **One more step on the linear graph.** From the off-diagonal units at every vertex other than
`0` on level `n ≥ 3` to all off-diagonal units on level `n + 1`. -/
theorem offDiag_succ {n : ℕ} (hn : 3 ≤ n) (hU : ∀ c : Fin m, c.val ≠ 0 → OffDiag 𝓛 n c)
    (c : Fin m) : OffDiag 𝓛 (n + 1) c := by
  obtain ⟨n, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  have main : ∀ c : Fin m, c.val ≠ 0 → OffDiag 𝓛 (n + 2) c := by
    intro c hc x y hxy
    have hx := end_le hA h0 x
    have hc' : c.val ≤ n := by
      by_contra hlt
      exact hxy (subsingleton_P hA h0 (n + 2) c (by omega) x y)
    obtain ⟨p⟩ := nonempty_P hA h0 (by omega) n c hc' (by omega)
    by_cases hc1 : c.val = 1
    · obtain ⟨q⟩ := nonempty_P hA h0 (by omega) n (⟨3, by omega⟩ : Fin m) (by simp; omega)
        (by simp; omega)
      refine offDiag_step H hδ (a := ⟨2, by omega⟩) ((hA _ _).2 (by simp; omega)) p
        ((hA _ _).2 (by simp)) q (fun e => by simp [← e] at hc1) (hU _ (by simp)) ?_ ?_ x y hxy
      · intro y y' h1 h2 h3 h4
        have h1 := (hA _ _).1 h1
        have h2 := (hA _ _).1 h2
        have h3 : y.val ≠ 2 := fun e => h3 (Fin.ext e)
        have h4 : y'.val ≠ 2 := fun e => h4 (Fin.ext e)
        exact Fin.ext (by omega)
      · intro x h1 h3
        refine Or.inr fun d hd _ => ?_
        have h1 := (hA _ _).1 h1
        have hd := (hA _ _).1 hd
        have h3 : x.val ≠ 2 := fun e => h3 (Fin.ext e)
        exact Fin.ext (by omega)
    · obtain ⟨q⟩ := nonempty_P hA h0 (by omega) n (⟨c.val - 2, by omega⟩ : Fin m) (by simp; omega)
        (by simp; omega)
      refine offDiag_step H hδ (a := ⟨c.val - 1, by omega⟩) ((hA _ _).2 (by simp; omega)) p
        ((hA _ _).2 (by simp; omega)) q (fun e => by have := congrArg Fin.val e; simp at this; omega)
        (hU _ (by simp; omega)) ?_ ?_ x y hxy
      · intro y y' h1 h2 h3 h4
        have h1 := (hA _ _).1 h1
        have h2 := (hA _ _).1 h2
        have h3 : y.val ≠ c.val - 1 := fun e => h3 (Fin.ext e)
        have h4 : y'.val ≠ c.val - 1 := fun e => h4 (Fin.ext e)
        exact Fin.ext (by omega)
      · intro x h1 h3
        have h1 := (hA _ _).1 h1
        have h3 : x.val ≠ c.val - 1 := fun e => h3 (Fin.ext e)
        exact Or.inl (hU x (by omega))
  by_cases hc : c.val = 0
  · rw [show c = ⟨0, by omega⟩ from Fin.ext hc]
    exact offDiag_zero hA hm H (hU _ (by simp)) (main _ (by simp))
  · exact main c hc

/-- **All off-diagonal units on every later level.** -/
theorem offDiag_of_le {n₀ : ℕ} (hn : 3 ≤ n₀) (hU : ∀ c : Fin m, c.val ≠ 0 → OffDiag 𝓛 n₀ c) :
    ∀ n, n₀ < n → ∀ c, OffDiag 𝓛 n c := by
  intro n hlt
  induction n, hlt using Nat.le_induction with
  | base => exact offDiag_succ hA h0 hm H hδ hn hU
  | succ n hle ih => exact offDiag_succ hA h0 hm H hδ (by omega) fun c _ => ih c

end Linear

end QOU.PathTower
