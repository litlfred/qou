import QOU.MassTheory.NucleonVertexBond

/-!
# Bonds between nucleons that are not neighbours: one bond into each nucleon

Bean `qou-rf43`. Nucleons sit on consecutive triples of strands. A bond `V ^ k` from an earlier nucleon
into the last one, `V = g_n g_{n+1}⁻¹`, is carried past the nucleons in between by a word `c` on the
strands to the left: `c V ^ k c⁻¹`. For example `c = g₂ g₃ g₄` joins the first and the third nucleon, over the second,
and the same word with inverse letters passes under it.

On any Markov trace on a tower with the quadratic and braid relations, over a commutative ring:

* `tr_transported`: `tr(a · c V ^ k c⁻¹ · B) = tr(a) · bond k`, for **every** left factor `a`. The value does not
  depend on `c`, so not on which earlier nucleon the bond starts from, nor on over or under;
* `tr_tree`: with exactly one bond (possibly `V⁰ = 1`) into each nucleon after the first, the trace is the product of
  the bond factors. The bonds may start anywhere to the left, so they form a tree;
* `tree_three_gt_free`: in convention D, if every power is `0` or `3` and one is `3`, the trace is above its free
  value. So the law `log(tr free / tr bound)` binds no tree of `V³` bonds between nucleons with the sign
  condition `Signs`, which the production proton and neutron satisfy;
* `tr_first_third`: the example above, written out;
* `far_commute`: words in the generators left of the bridge commute with the block on the right, which is
  the hypothesis on `c` used above.

This proves, for trees, the locality and product rules measured in
`docs/audits/2026-11-22-light-nuclei-a2-a3-gg-chain.md`. Two bonds into the same nucleon are not covered: there the
product rule is known to fail. No energy is claimed and no measured value enters.
-/

set_option autoImplicit false

namespace QOU.MassTheory.NucleonTransportedBond

open QOU.MathlibExt.OcneanuTrace QOU.MassTheory.NucleonVertexBond

section Ring

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A] (h : R) (T : MarkovTrace R A)

/-- Words in the generators below `n`, and their inverses, commute with every generator above `n`. -/
theorem far_commute (hfar : ∀ i j, i + 2 ≤ j → T.g i * T.g j = T.g j * T.g i) {n j : ℕ} (hj : n + 1 ≤ j)
    {c : A} (hc : c ∈ Algebra.adjoin R {x | ∃ i < n, x = T.g i ∨ x = T.ginv i}) :
    Commute c (T.g j) := by
  induction hc using Algebra.adjoin_induction with
  | mem x hx =>
    obtain ⟨i, hi, rfl | rfl⟩ := hx
    · exact hfar i j (by omega)
    · have e : T.g i * T.g j = T.g j * T.g i := hfar i j (by omega)
      calc T.ginv i * T.g j = T.ginv i * (T.g j * T.g i) * T.ginv i := by
            rw [mul_assoc, mul_assoc, T.mul_ginv, mul_one]
        _ = T.g j * T.ginv i := by rw [← e, ← mul_assoc, T.ginv_mul, one_mul]
  | algebraMap r => exact Algebra.commutes r _
  | add x y _ _ hx hy => exact hx.add_left hy
  | mul x y _ _ hx hy => exact hx.mul_left hy

variable (hq : ∀ m, T.g m * T.g m = h • T.g m + 1)
  (hbr : ∀ m, T.g (m + 1) * T.g m * T.g (m + 1) = T.g m * T.g (m + 1) * T.g m)

/-- What commutes with the two generators of a block commutes with the block. -/
theorem commute_emb {c x y : A} (hx : Commute c x) (hy : Commute c y) (v : Fin 6 → R) :
    Commute c (emb x y v) := by
  unfold emb
  refine ((((Commute.add_right ?_ ?_).add_right ?_).add_right ?_).add_right ?_).add_right ?_ <;>
    apply Commute.smul_right
  exacts [Commute.one_right c, hx, hy, hy.mul_right hx, hx.mul_right hy, (hx.mul_right hy).mul_right hx]

include hq hbr in
/-- **A transported bond acts as a neighbour bond.** -/
theorem tr_transported {n : ℕ} {a c c' : A} (ha : a ∈ T.H n) (hc : c ∈ T.H n) (hc' : c' ∈ T.H n)
    (hcc : c * c' = 1) (h1 : Commute c' (T.g (n + 1))) (h2 : Commute c' (T.g (n + 2)))
    (v : Fin 6 → R) (k : ℕ) :
    T.tr (a * (c * (T.g n * T.ginv (n + 1)) ^ k * c') * emb (T.g (n + 1)) (T.g (n + 2)) v)
      = T.tr a * bond h T.z v k := by
  have e := (commute_emb h1 h2 v).eq
  have m : c' * (a * c) ∈ T.H n := Subalgebra.mul_mem _ hc' (Subalgebra.mul_mem _ ha hc)
  have t : T.tr (c' * (a * c)) = T.tr a := by
    rw [T.tr_mul_comm, mul_assoc, hcc, mul_one]
  rw [← t, ← tr_bond h T hq hbr m v k]
  calc T.tr (a * (c * (T.g n * T.ginv (n + 1)) ^ k * c') * emb (T.g (n + 1)) (T.g (n + 2)) v)
      = T.tr (a * c * (T.g n * T.ginv (n + 1)) ^ k * emb (T.g (n + 1)) (T.g (n + 2)) v * c') := by
        simp only [mul_assoc, e]
    _ = _ := by rw [T.tr_mul_comm]; simp only [mul_assoc]

/-- One nucleon added on the right: its coordinates, the power of the bond into it, and the word that
carries the bond, with its inverse. -/
structure Step (R A : Type*) where
  v : Fin 6 → R
  k : ℕ
  c : A
  c' : A

/-- The atom built from a left factor by adding nucleons, the last one first in the list. `n` is the
first bridge generator. -/
def atom (n : ℕ) (a : A) : List (Step R A) → A
  | [] => a
  | s :: l => atom n a l * (s.c * (T.g (n + 3 * l.length) * T.ginv (n + 3 * l.length + 1)) ^ s.k * s.c')
      * emb (T.g (n + 3 * l.length + 1)) (T.g (n + 3 * l.length + 2)) s.v

/-- Every carrying word lives on the strands to the left of the bond it carries, is invertible, and
commutes with the nucleon on the right. -/
def Carried (n : ℕ) : List (Step R A) → Prop
  | [] => True
  | s :: l => Carried n l ∧ s.c ∈ T.H (n + 3 * l.length) ∧ s.c' ∈ T.H (n + 3 * l.length) ∧
      s.c * s.c' = 1 ∧ Commute s.c' (T.g (n + 3 * l.length + 1)) ∧
      Commute s.c' (T.g (n + 3 * l.length + 2))

theorem emb_mem {m : ℕ} {x y : A} (hx : x ∈ T.H m) (hy : y ∈ T.H m) (v : Fin 6 → R) :
    emb x y v ∈ T.H m := by
  unfold emb
  refine Subalgebra.add_mem _ (Subalgebra.add_mem _ (Subalgebra.add_mem _ (Subalgebra.add_mem _
    (Subalgebra.add_mem _ ?_ ?_) ?_) ?_) ?_) ?_ <;> apply Subalgebra.smul_mem
  exacts [Subalgebra.one_mem _, hx, hy, Subalgebra.mul_mem _ hy hx, Subalgebra.mul_mem _ hx hy,
    Subalgebra.mul_mem _ (Subalgebra.mul_mem _ hx hy) hx]

theorem atom_mem {n : ℕ} {a : A} (ha : a ∈ T.H n) :
    ∀ l : List (Step R A), Carried T n l → atom T n a l ∈ T.H (n + 3 * l.length)
  | [], _ => ha
  | s :: l, ⟨hl, h1, h2, _⟩ => by
    have up : ∀ {x : A} {m : ℕ}, m ≤ n + 3 * (l.length + 1) → x ∈ T.H m →
        x ∈ T.H (n + 3 * (l.length + 1)) := fun hm hx => T.H_mono hm hx
    refine Subalgebra.mul_mem _ (Subalgebra.mul_mem _ (up (by omega) (atom_mem ha l hl))
      (Subalgebra.mul_mem _ (Subalgebra.mul_mem _ (up (by omega) h1) (Subalgebra.pow_mem _
        (Subalgebra.mul_mem _ (up (by omega) (T.g_mem _)) (up (by omega) (T.ginv_mem _))) _))
        (up (by omega) h2))) (emb_mem T (up (by omega) (T.g_mem _)) (up (by omega) (T.g_mem _)) _)

include hq hbr in
/-- **A tree of bonds has the product of its bond factors as trace.** -/
theorem tr_tree {n : ℕ} {a : A} (ha : a ∈ T.H n) :
    ∀ l : List (Step R A), Carried T n l →
      T.tr (atom T n a l) = T.tr a * (l.map fun s => bond h T.z s.v s.k).prod
  | [], _ => by simp [atom]
  | s :: l, ⟨hl, h1, h2, h3, h4, h5⟩ => by
    rw [atom, tr_transported h T hq hbr (atom_mem T ha l hl) h1 h2 h3 h4 h5, tr_tree ha l hl,
      List.map_cons, List.prod_cons]
    ring

/-- The same nucleons with every bond removed. -/
def free (l : List (Step R A)) : List (Step R A) := l.map fun s => { s with k := 0 }

theorem carried_free {n : ℕ} : ∀ l : List (Step R A), Carried T n l → Carried T n (free l)
  | [], _ => trivial
  | s :: l, ⟨hl, H⟩ => by
    refine ⟨carried_free l hl, ?_⟩
    simpa only [List.length_map] using H

/-- **The bond from the first nucleon to the third**, carried over the second by `g₂ g₃ g₄`: it has the bond
factor of a neighbour bond, whatever word `a` the first two nucleons and their own bond make. -/
theorem tr_first_third (hq : ∀ m, T.g m * T.g m = h • T.g m + 1)
    (hbr : ∀ m, T.g (m + 1) * T.g m * T.g (m + 1) = T.g m * T.g (m + 1) * T.g m)
    (hfar : ∀ i j, i + 2 ≤ j → T.g i * T.g j = T.g j * T.g i) {a : A} (ha : a ∈ T.H 5)
    (v : Fin 6 → R) (k : ℕ) :
    T.tr (a * (T.g 2 * T.g 3 * T.g 4 * (T.g 5 * T.ginv 6) ^ k * (T.ginv 4 * T.ginv 3 * T.ginv 2))
      * emb (T.g 6) (T.g 7) v) = T.tr a * bond h T.z v k := by
  have g : ∀ m < 5, T.g m ∈ T.H 5 := fun m hm => T.H_mono (by omega) (T.g_mem m)
  have i : ∀ m < 5, T.ginv m ∈ T.H 5 := fun m hm => T.H_mono (by omega) (T.ginv_mem m)
  have w : T.ginv 4 * T.ginv 3 * T.ginv 2 ∈
      Algebra.adjoin R {x | ∃ i < 5, x = T.g i ∨ x = T.ginv i} :=
    Subalgebra.mul_mem _ (Subalgebra.mul_mem _ (Algebra.subset_adjoin ⟨4, by omega, .inr rfl⟩)
      (Algebra.subset_adjoin ⟨3, by omega, .inr rfl⟩)) (Algebra.subset_adjoin ⟨2, by omega, .inr rfl⟩)
  refine tr_transported h T hq hbr ha ?_ ?_ ?_ (far_commute T hfar (by omega) w)
    (far_commute T hfar (by omega) w) v k
  · exact Subalgebra.mul_mem _ (Subalgebra.mul_mem _ (g 2 (by omega)) (g 3 (by omega))) (g 4 (by omega))
  · exact Subalgebra.mul_mem _ (Subalgebra.mul_mem _ (i 4 (by omega)) (i 3 (by omega))) (i 2 (by omega))
  · calc T.g 2 * T.g 3 * T.g 4 * (T.ginv 4 * T.ginv 3 * T.ginv 2)
        = T.g 2 * (T.g 3 * (T.g 4 * T.ginv 4) * T.ginv 3) * T.ginv 2 := by simp only [mul_assoc]
      _ = 1 := by rw [T.mul_ginv, mul_one, T.mul_ginv, mul_one, T.mul_ginv]

end Ring

section Order

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
  {A : Type*} [Ring A] [Algebra K A] {h : K} (T : MarkovTrace K A)
  (hq : ∀ m, T.g m * T.g m = h • T.g m + 1)
  (hbr : ∀ m, T.g (m + 1) * T.g m * T.g (m + 1) = T.g m * T.g (m + 1) * T.g m)
  (hh : 0 < h) (hz : h < T.z) (hD : (h ^ 2 + 4) * T.z * (T.z - h) = 1)

include hh hz hD in
theorem prod_three : ∀ l : List (Step K A), (∀ s ∈ l, Signs h T.z s.v ∧ (s.k = 0 ∨ s.k = 3)) →
    0 < (l.map fun s => bond h T.z s.v 0).prod ∧
      (l.map fun s => bond h T.z s.v 0).prod ≤ (l.map fun s => bond h T.z s.v s.k).prod ∧
      ((∃ s ∈ l, s.k = 3) →
        (l.map fun s => bond h T.z s.v 0).prod < (l.map fun s => bond h T.z s.v s.k).prod)
  | [], _ => by simp
  | s :: l, H => by
    obtain ⟨p, le, lt⟩ := prod_three l fun t ht => H t (List.mem_cons_of_mem _ ht)
    obtain ⟨hs, hk⟩ := H s List.mem_cons_self
    have b0 := bond_zero_pos hh hz hs
    have b3 := bond_three_gt hh hz hD hs
    simp only [List.map_cons, List.prod_cons]
    rcases hk with hk | hk <;> rw [hk]
    · refine ⟨mul_pos b0 p, mul_le_mul_of_nonneg_left le b0.le, ?_⟩
      rintro ⟨t, ht, h3⟩
      rcases List.mem_cons.mp ht with rfl | ht
      · omega
      · exact mul_lt_mul_of_pos_left (lt ⟨t, ht, h3⟩) b0
    · have := mul_lt_mul_of_pos_right b3 p
      have := mul_le_mul_of_nonneg_left le (b0.trans b3).le
      exact ⟨mul_pos b0 p, by linarith, fun _ => by linarith⟩

include hq hbr hh hz hD in
/-- **No tree of `V³` bonds lowers the trace.** With at least one bond the trace is above the free value,
which is positive. -/
theorem tree_three_gt_free {n : ℕ} {a : A} (ha : a ∈ T.H n) (hpos : 0 < T.tr a) (l : List (Step K A))
    (hl : Carried T n l) (H : ∀ s ∈ l, Signs h T.z s.v ∧ (s.k = 0 ∨ s.k = 3))
    (hb : ∃ s ∈ l, s.k = 3) :
    0 < T.tr (atom T n a (free l)) ∧ T.tr (atom T n a (free l)) < T.tr (atom T n a l) := by
  obtain ⟨p, _, lt⟩ := prod_three T hh hz hD l H
  have e : ((free l).map fun s => bond h T.z s.v s.k) = l.map fun s => bond h T.z s.v 0 := by
    simp [free, Function.comp_def]
  rw [tr_tree h T hq hbr ha _ (carried_free T l hl), tr_tree h T hq hbr ha l hl, e]
  exact ⟨mul_pos hpos p, mul_lt_mul_of_pos_left (lt hb) hpos⟩

end Order

end QOU.MassTheory.NucleonTransportedBond
