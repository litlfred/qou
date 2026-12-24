import QOU.BraidsAndKnots.GLnResidues
import QOU.BraidsAndKnots.KZResidues

/-!
# Block Casimirs on `V^{⊗L}` and the infinitesimal pure-braid relations for block residues

The algebraic half of `QOU/Transcendental/BraidsAndKnots/BlockResidues.lean`, moved out of the
transcendental boundary by the per-theorem strangler (owner 2026-12-04, bean `qou-tnz5`). Over
any field `K`, for a finite leg set `L`:

* `permL K n σ`: a permutation of the legs acting on `V^{⊗L}`, `V = Kⁿ`; `flipL K n i j` the flip
  `P_{ij}`; `tB K n X Y = ∑_{i ∈ X, j ∈ Y} P_{ij}`, the block Casimir;
* `commute_flip_tB`, `commute_tB_tB`: `P_{ab}` commutes with `t_{X,Y}` when `(ab)` preserves
  `X` and `Y`; hence block Casimirs of nested or disjoint blocks commute;
* `blockRes_rel`: for any four pairwise disjoint blocks and any `c ∈ K`, the residues
  `c · t_{X_a, X_b}` satisfy the six infinitesimal pure-braid relations `KZ4.Res.Rel`;
* `permZ`, `tBZ`, `permL_intCast`, `tB_intCast`: the flips and block Casimirs are integer
  matrices, mapped into `K`.

What stays behind the boundary is the KZ associator evaluated on these residues
(`pentagon_blocks`, `hexagon_blocks`): the archimedean step is KZ holonomy (T2).
Names are unchanged (namespace `QOU.KZ.BlockResidues`).

-- Ref: [leitner2026] beans/defs/qou-zoyv (stage S2)
-/

namespace QOU.KZ.BlockResidues

open QOU.KZ.FuchsianFormal QOU.KZ.GLnResidues QOU.KZ.KZ4

section Algebra

variable (K : Type*) [CommRing K] (n : ℕ) {L : Type*} [Fintype L] [DecidableEq L]

/-- The action of a permutation of the legs `L` on `V^{⊗L}`: the permutation matrix of
`x ↦ x ∘ σ` (column `y` is the basis vector `e_{y ∘ σ}`), as `FuchsianFormal.permMat`, over any
commutative ring. -/
def permL (σ : Equiv.Perm L) : Matrix (L → Fin n) (L → Fin n) K :=
  Matrix.of fun x y => if y ∘ σ = x then 1 else 0

theorem permL_mul (σ τ : Equiv.Perm L) : permL K n σ * permL K n τ = permL K n (τ * σ) := by
  ext x y
  simp only [permL, Matrix.mul_apply, Matrix.of_apply, mul_ite, mul_one, mul_zero,
    Finset.sum_ite_eq, Finset.mem_univ, if_true, Equiv.Perm.coe_mul]
  rfl

/-- The flip `P_{ij}` of two legs. -/
abbrev flipL (i j : L) : Matrix (L → Fin n) (L → Fin n) K := permL K n (Equiv.swap i j)

/-- The block Casimir `t_{X,Y} = ∑_{i ∈ X, j ∈ Y} P_{ij}`. -/
def tB (X Y : Finset L) : Matrix (L → Fin n) (L → Fin n) K :=
  ∑ i ∈ X, ∑ j ∈ Y, flipL K n i j

variable {K n}

/-- Conjugation of a flip by a flip. -/
theorem flip_mul_flip (a b i j : L) :
    flipL K n a b * flipL K n i j =
      flipL K n (Equiv.swap a b i) (Equiv.swap a b j) * flipL K n a b := by
  simp only [flipL, permL_mul]
  congr 1
  rw [Equiv.swap_apply_apply, Equiv.swap_inv]
  simp only [← mul_assoc, Equiv.swap_mul_self, one_mul]

omit [Fintype L] in
/-- Reindexing a sum over a set preserved by a transposition. -/
theorem sum_swap_eq {M : Type*} [AddCommMonoid M] (a b : L) (X : Finset L)
    (hX : ∀ x, Equiv.swap a b x ∈ X ↔ x ∈ X) (g : L → M) :
    ∑ i ∈ X, g (Equiv.swap a b i) = ∑ i ∈ X, g i :=
  Finset.sum_bij' (fun i _ => Equiv.swap a b i) (fun i _ => Equiv.swap a b i)
    (fun i hi => (hX i).2 hi) (fun i hi => (hX i).2 hi) (fun i _ => by simp)
    (fun i _ => by simp) (fun i _ => rfl)

/-- `P_{ab}` commutes with `t_{X,Y}` when `(ab)` preserves both blocks. -/
theorem commute_flip_tB (a b : L) (X Y : Finset L)
    (hX : ∀ x, Equiv.swap a b x ∈ X ↔ x ∈ X) (hY : ∀ x, Equiv.swap a b x ∈ Y ↔ x ∈ Y) :
    Commute (flipL K n a b) (tB K n X Y) := by
  show flipL K n a b * tB K n X Y = tB K n X Y * flipL K n a b
  simp only [tB, Finset.mul_sum, Finset.sum_mul]
  calc ∑ i ∈ X, ∑ j ∈ Y, flipL K n a b * flipL K n i j
      = ∑ i ∈ X, ∑ j ∈ Y, flipL K n (Equiv.swap a b i) (Equiv.swap a b j) * flipL K n a b :=
        Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => flip_mul_flip a b i j
    _ = ∑ i ∈ X, ∑ j ∈ Y, flipL K n i (Equiv.swap a b j) * flipL K n a b :=
        sum_swap_eq a b X hX (fun i => ∑ j ∈ Y,
          flipL K n i (Equiv.swap a b j) * flipL K n a b)
    _ = _ := Finset.sum_congr rfl fun i _ =>
        sum_swap_eq a b Y hY (fun j => flipL K n i j * flipL K n a b)

omit [Fintype L] in
/-- A transposition of two points both inside or both outside `X` preserves `X`. -/
theorem swap_mem_iff {a b : L} {X : Finset L} (h : a ∈ X ↔ b ∈ X) (x : L) :
    Equiv.swap a b x ∈ X ↔ x ∈ X := by
  by_cases hxa : x = a
  · subst hxa; simp [h]
  · by_cases hxb : x = b
    · subst hxb; simp [h]
    · rw [Equiv.swap_apply_of_ne_of_ne hxa hxb]

theorem tB_union_left {X X' Y : Finset L} (h : Disjoint X X') :
    tB K n (X ∪ X') Y = tB K n X Y + tB K n X' Y := by
  simp only [tB, Finset.sum_union h]

theorem tB_union_right {X Y Y' : Finset L} (h : Disjoint Y Y') :
    tB K n X (Y ∪ Y') = tB K n X Y + tB K n X Y' := by
  simp only [tB, Finset.sum_union h, Finset.sum_add_distrib]

theorem tB_comm (X Y : Finset L) : tB K n X Y = tB K n Y X := by
  rw [tB, tB, Finset.sum_comm]
  simp only [flipL, Equiv.swap_comm]

/-- A flip `P_{ab}` with `a ∈ X₁`, `b ∈ X₂` commutes with `t_{U,W}` if each of `U`, `W` contains
both or neither of `a, b`. -/
theorem commute_tB_tB {X₁ X₂ U W : Finset L}
    (hU : ∀ a ∈ X₁, ∀ b ∈ X₂, (a ∈ U ↔ b ∈ U)) (hW : ∀ a ∈ X₁, ∀ b ∈ X₂, (a ∈ W ↔ b ∈ W)) :
    Commute (tB K n X₁ X₂) (tB K n U W) :=
  Commute.sum_left _ _ _ fun a ha => Commute.sum_left _ _ _ fun b hb =>
    commute_flip_tB a b U W (swap_mem_iff (hU a ha b hb)) (swap_mem_iff (hW a ha b hb))

end Algebra

/-! ### The four-block residues -/

section Blocks

variable {K : Type*} [CommRing K] (n : ℕ) {L : Type*} [Fintype L] [DecidableEq L]

/-- Four pairwise disjoint blocks of tensor legs. -/
structure Blocks (L : Type*) where
  X1 : Finset L
  X2 : Finset L
  X3 : Finset L
  X4 : Finset L
  d12 : Disjoint X1 X2
  d13 : Disjoint X1 X3
  d14 : Disjoint X1 X4
  d23 : Disjoint X2 X3
  d24 : Disjoint X2 X4
  d34 : Disjoint X3 X4

/-- The KZ residues `ℏ t_{X_a, X_b}` of a four-block partition, for `ℏ = c ∈ K`. -/
def blockRes (c : K) (B : Blocks L) : Res (Matrix (L → Fin n) (L → Fin n) K) where
  t12 := c • tB K n B.X1 B.X2
  t13 := c • tB K n B.X1 B.X3
  t23 := c • tB K n B.X2 B.X3
  t24 := c • tB K n B.X2 B.X4
  t34 := c • tB K n B.X3 B.X4

omit [Fintype L] [DecidableEq L] in
theorem not_mem_of_disjoint {X Y : Finset L} (h : Disjoint X Y) {a : L} (ha : a ∈ X) :
    a ∉ Y := Finset.disjoint_left.1 h ha

/-- **The infinitesimal pure-braid relations for block residues.** -/
theorem blockRes_rel (c : K) (B : Blocks L) : (blockRes n c B).Rel := by
  have nm := @not_mem_of_disjoint L
  have smc : ∀ {x y : Matrix (L → Fin n) (L → Fin n) K}, Commute x y →
      Commute (c • x) (c • y) := fun h => (h.smul_left c).smul_right c
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- [t12, t34]
    exact smc (commute_tB_tB
      (fun a ha b hb => by simp [nm B.d13 ha, nm B.d23 hb])
      (fun a ha b hb => by simp [nm B.d14 ha, nm B.d24 hb]))
  · -- [t13, t24]
    exact smc (commute_tB_tB
      (fun a ha b hb => by simp [nm B.d12 ha, nm B.d23.symm hb])
      (fun a ha b hb => by simp [nm B.d14 ha, nm B.d34 hb]))
  · -- [t12, t13 + t23]
    show Commute (c • tB K n B.X1 B.X2) (c • tB K n B.X1 B.X3 + c • tB K n B.X2 B.X3)
    rw [← smul_add, ← tB_union_left B.d12]
    exact smc (commute_tB_tB (fun a ha b hb => by simp [ha, hb])
      (fun a ha b hb => by simp [nm B.d13 ha, nm B.d23 hb]))
  · -- [t23, t12 + t13]
    show Commute (c • tB K n B.X2 B.X3) (c • tB K n B.X1 B.X2 + c • tB K n B.X1 B.X3)
    rw [← smul_add, ← tB_union_right B.d23]
    exact smc (commute_tB_tB (fun a ha b hb => by simp [nm B.d12.symm ha, nm B.d13.symm hb])
      (fun a ha b hb => by simp [ha, hb]))
  · -- [t23, t24 + t34]
    show Commute (c • tB K n B.X2 B.X3) (c • tB K n B.X2 B.X4 + c • tB K n B.X3 B.X4)
    rw [← smul_add, ← tB_union_left B.d23]
    exact smc (commute_tB_tB (fun a ha b hb => by simp [ha, hb])
      (fun a ha b hb => by simp [nm B.d24 ha, nm B.d34 hb]))
  · -- [t24, t23 + t34]
    show Commute (c • tB K n B.X2 B.X4) (c • tB K n B.X2 B.X3 + c • tB K n B.X3 B.X4)
    rw [← smul_add, tB_comm B.X2 B.X3, ← tB_union_right B.d24]
    exact smc (commute_tB_tB (fun a ha b hb => by simp [nm B.d23 ha, nm B.d34.symm hb])
      (fun a ha b hb => by simp [ha, hb]))

/-! ### Integrality and non-resonance -/

/-- The integer permutation matrix of `σ` on `V^{⊗N}`. -/
def permZ (σ : Equiv.Perm L) : Matrix (L → Fin n) (L → Fin n) ℤ :=
  Matrix.of fun x y => if y ∘ σ = x then 1 else 0

/-- The integer block Casimir. -/
def tBZ (X Y : Finset L) : Matrix (L → Fin n) (L → Fin n) ℤ :=
  ∑ i ∈ X, ∑ j ∈ Y, permZ n (Equiv.swap i j)

theorem permL_intCast (σ : Equiv.Perm L) :
    permL K n σ = (Int.castRingHom K).mapMatrix (permZ n σ) := by
  ext x y
  simp only [permL, permZ, RingHom.mapMatrix_apply, Matrix.map_apply, Matrix.of_apply,
    Function.comp_def]
  split_ifs <;> simp

theorem tB_intCast (X Y : Finset L) :
    tB K n X Y = (Int.castRingHom K).mapMatrix (tBZ n X Y) := by
  simp only [tB, tBZ, map_sum, flipL, permL_intCast]

end Blocks

end QOU.KZ.BlockResidues
