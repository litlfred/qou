import MathlibExt.KZHolonomy.BlockStrands
import Mathlib.Algebra.Order.Ring.Abs

/-!
# Clusters of points: the order conditions

Points `x : Fin N` in clusters `b x : Fin n`, with offsets `ζ x` in the cluster (`IsClustering`). Two
elementary facts on the region of configurations, for the coordinates `(u, v)` of the points (real and
imaginary part, over any ordered commutative ring): the region is
`u_y − u_x ≠ 0 ∨ 0 < v_y − v_x` for all `x < y` (`SlitRegion`).

* `slitRegion_of_strictMono`: it contains every permutation of a configuration with increasing `u`.
* `slitRegion_of_clusters`: a configuration `Z_{b x} + e W_x` of small clusters lies in it when the
  centres are apart by at least `1` in `u`, or lie above one another, and each cluster is in the region.
-/

set_option autoImplicit false

namespace KZHolonomy.General

/-- The data of a clustering: `b` is monotone, and the offsets increase inside each cluster. -/
structure IsClustering {N n : ℕ} {R : Type*} [LT R] (b : Fin N → Fin n) (ζ : Fin N → R) : Prop where
  mono : Monotone b
  lt : ∀ x y, b x = b y → x < y → ζ x < ζ y

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Blocks of strands, with the position as offset, are a clustering. -/
theorem isClustering_block {m k : ℕ} :
    IsClustering (bk (m := m) (k := k)) fun x => ((ps x : ℕ) : R) where
  mono := bk_mono
  lt _ _ hb h := Nat.cast_lt.2 (Fin.lt_def.1 (ps_lt hb h))

variable {N n : ℕ}

/-- The region of configurations with coordinates `(u, v)`. -/
def SlitRegion (u v : Fin N → R) : Prop := ∀ x y, x < y → u y - u x ≠ 0 ∨ 0 < v y - v x

omit [IsStrictOrderedRing R] in
theorem slitRegion_of_strictMono {u : Fin N → R} (hu : StrictMono u) (v : Fin N → R)
    (π : Equiv.Perm (Fin N)) : SlitRegion (u ∘ π) v := fun _ _ hxy =>
  Or.inl (sub_ne_zero.2 (hu.injective.ne (π.injective.ne hxy.ne')))

theorem slitRegion_of_clusters {b : Fin N → Fin n} (hb : Monotone b) {U V : Fin n → R}
    {u v : Fin N → R} {e B : R} (he : 0 < e) (heB : e * B < 1) (hu : ∀ x y, |u y - u x| ≤ B)
    (h1 : ∀ x y, b x = b y → x < y → u y - u x ≠ 0 ∨ 0 < v y - v x)
    (h2 : ∀ x y, b x < b y → 1 ≤ |U (b y) - U (b x)| ∨ 0 < V (b y) - V (b x) ∧ v y - v x = 0) :
    SlitRegion (fun x => U (b x) + e * u x) fun x => V (b x) + e * v x := by
  intro x y hxy
  have hre : U (b y) + e * u y - (U (b x) + e * u x) = U (b y) - U (b x) + e * (u y - u x) := by ring
  have him : V (b y) + e * v y - (V (b x) + e * v x) = V (b y) - V (b x) + e * (v y - v x) := by ring
  show U (b y) + e * u y - (U (b x) + e * u x) ≠ 0 ∨ 0 < V (b y) + e * v y - (V (b x) + e * v x)
  rw [hre, him]
  rcases eq_or_lt_of_le (hb hxy.le) with h | h
  · rw [h, sub_self, sub_self, zero_add, zero_add]
    exact (h1 x y h hxy).imp (mul_ne_zero he.ne') (mul_pos he)
  · rcases h2 x y h with h | ⟨h, h'⟩
    · left
      intro h0
      have h3 : |e * (u y - u x)| < 1 := by
        rw [abs_mul, abs_of_pos he]
        exact (mul_le_mul_of_nonneg_left (hu x y) he.le).trans_lt heB
      rw [eq_neg_of_add_eq_zero_left h0, abs_neg] at h
      exact absurd h3 (not_lt.2 h)
    · right; rwa [h', mul_zero, add_zero]

end KZHolonomy.General
