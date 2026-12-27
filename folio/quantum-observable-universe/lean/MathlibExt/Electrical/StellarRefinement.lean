import MathlibExt.Electrical.StarMesh

/-!
# Kron-exact stellar refinement of a triangulated network (Kennelly split)

The refinement rule chosen for the mesh tower (owner, 2026-11-29: "pick the best one and keep
the others as backup") is the **1→3 stellar subdivision with a Kennelly split**:

* put a new vertex `u` inside a triangle `abc` and join it to `a, b, c`;
* of the conductance on each old edge, move a share into the triangle's Δ with conductances
  `(x, y, z)` on `(ab, bc, ca)`, and replace that Δ by the Y with conductances
  `y_a = s/y`, `y_b = s/z`, `y_c = s/x`, where `s = xy + yz + zx` (Kennelly's Δ→Y).

Then eliminating `u` (Kron reduction, `kron_erase`) gives back exactly the share that was moved:
`c'(a,b) = c(a,b) + x`, and likewise for `bc` and `ca` (`stellar_exact`). The refined mesh is again
a triangulation, conductances stay positive and are rational in the old ones, so the step can be
iterated, and every level is an exact Kron reduction of the next.

* `kennelly`: the identity `y_a y_b / (y_a + y_b + y_c) = x`.
* `stellar_exact`: one refinement step is undone exactly by Kron reduction of the new vertex.

The iteration over all triangles of a level needs the order-independence of eliminations
(`NonabelianKron.elim_comm` over a ring; for networks over an ordered field the multi-vertex form
is recorded as a bean).

Backups (beans under qou-tpzf): series edge subdivision (exact, refines only the 1-skeleton);
cotangent-weight Loop subdivision (geometric, compatible only in the limit, archimedean);
q-tetrahedra volume filling (needs a definition).

## References

* A. E. Kennelly, Electrical World and Engineer 34 (1899) 413–414.
* Curtis–Ingerman–Morrow, Linear Algebra Appl. 283 (1998) 115–150 (Y–Δ moves preserve the
  response matrix).
-/

set_option linter.unusedSectionVars false

namespace MathlibExt.Electrical

open Finset

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Kennelly's Δ→Y identity.** -/
theorem kennelly {x y z s : K} (hx : x ≠ 0) (hy : y ≠ 0) (hz : z ≠ 0)
    (hsd : s = x * y + y * z + z * x) (hs : s ≠ 0) :
    (s / y) * (s / z) / (s / y + s / z + s / x) = x := by
  have hsum : s / y + s / z + s / x = s * s / (x * y * z) := by
    rw [hsd]
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination ((x*y + x*z
        + y*z)*(y*z*x⁻¹*y⁻¹*z⁻¹ - x⁻¹ - y⁻¹ - z⁻¹)) * (mul_inv_cancel₀ hx) + (x*x⁻¹*(x*y + x*z
        + y*z)*(z*y⁻¹*z⁻¹ - x⁻¹ - y⁻¹ - z⁻¹)) * (mul_inv_cancel₀ hy) + (-x*y*x⁻¹*y⁻¹*(x⁻¹
        + y⁻¹)*(x*y + x*z + y*z)) * (mul_inv_cancel₀ hz)
  rw [hsum]
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (x) * (mul_inv_cancel₀ hy) + (x*y*y⁻¹) * (mul_inv_cancel₀ hz)
      + (x*y*z*y⁻¹*z⁻¹*(s*s⁻¹ + 1)) * (mul_inv_cancel₀ hs)

variable {V : Type*} [Fintype V] [DecidableEq V]

namespace Network

variable (N : Network V K) (hL : N.Liouville) (hN : N.Connected)

/-- **One stellar refinement step is undone exactly by Kron reduction.** If the vertex `u` is
joined only to `a, b, c`, with the Kennelly conductances of a Δ `(x, y, z)` on `(ab, bc, ca)`,
then eliminating `u` adds exactly `x` to the conductance between `a` and `b`. -/
theorem stellar_exact (u : V) (hS : (univ.erase u).Nonempty) {a b c : (univ.erase u : Finset V)}
    (hab : a ≠ b) (hbc : (b : V) ≠ c) (hac : (a : V) ≠ c)
    {x y z : K} (hx : 0 < x) (hy : 0 < y) (hz : 0 < z)
    (hua : N.c u a = (x * y + y * z + z * x) / y)
    (hub : N.c u b = (x * y + y * z + z * x) / z)
    (huc : N.c u c = (x * y + y * z + z * x) / x)
    (hother : ∀ w, w ≠ (a : V) → w ≠ b → w ≠ c → N.c u w = 0) :
    (N.kron hL hS hN).c a b = N.c a b + x := by
  have hab' : (a : V) ≠ b := Subtype.coe_injective.ne hab
  have hau : (a : V) ≠ u := (mem_erase.1 a.2).1
  have hbu : (b : V) ≠ u := (mem_erase.1 b.2).1
  have hcu : (c : V) ≠ u := (mem_erase.1 c.2).1
  set s := x * y + y * z + z * x
  have hs : 0 < s := by positivity
  have hd : ∑ w ∈ univ.erase u, N.c u w = s / y + s / z + s / x := by
    have hsub : ({(a : V), (b : V), (c : V)} : Finset V) ⊆ univ.erase u := by
      intro w hw; simp only [mem_insert, mem_singleton] at hw
      rcases hw with rfl | rfl | rfl <;> simp [hau, hbu, hcu]
    rw [← sum_subset hsub (fun w _ hw => by
      simp only [mem_insert, mem_singleton, not_or] at hw
      exact hother w hw.1 hw.2.1 hw.2.2)]
    rw [sum_insert (by simp [hab', hac]), sum_insert (by simp [hbc]), sum_singleton, hua, hub, huc]
    ring
  have hdpos : 0 < ∑ w ∈ univ.erase u, N.c u w := by rw [hd]; positivity
  rw [N.kron_erase hL hN u hS hdpos a b hab, hd, N.symm a u, hua, hub,
    kennelly hx.ne' hy.ne' hz.ne' rfl hs.ne']

end Network

end MathlibExt.Electrical
