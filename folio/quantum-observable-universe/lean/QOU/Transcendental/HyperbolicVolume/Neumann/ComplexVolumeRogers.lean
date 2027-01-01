import QOU.Transcendental.HyperbolicVolume.Neumann.ExtendedClass.ExistsExtendedClass
import QOU.Transcendental.HyperbolicVolume.Neumann.ExtendedClass.TetrahedronClass

/-!
# The complex volume is a value of the Rogers dilogarithm on the extended Bloch group

Let `M` be a hyperbolic 3-manifold that comes from an ideal triangulation, complete or by Dehn filling, and let `x` be a value of its Chern–Simons
invariant. The theorem `complexVolume_eq_rogers` says that `i (Vol M + i x)` is the value of the Rogers dilogarithm on a class in the extended Bloch
group, modulo `π²`. It also gives the class with one symbol for each tetrahedron, modulo `π²/6`.

The steps are in the folder `ExtendedClass`:

1. `Surgery.exists_integral_solution`: Neumann's equation `U c = d` has a solution in integers. The branches of the logarithms of the labels solve the
   equations of the edges and have even sums along the curves of the cusps, and duals of the curves remove these sums
   (`QOU.Core.NeumannGluing.exists_isSolution`, over every commutative ring).
2. `Surgery.exists_eq_of_integral`: for an integral solution the constant in Neumann's formula is a multiple of `iπ²/6`.
3. `Surgery.exists_eq_rogers`: the sum in the formula is the value of the Rogers dilogarithm on `Σ [zᵢ; −pᵢ, qᵢ]`.
4. `Surgery.extendedClass_mem`: for complete cusps this class is in the extended Bloch group
   (`QOU.Core.NeumannGluing.sum_alternating_eq_zero`).
5. `Surgery.re_complexVolume`: the real part of the complex volume of a frame field is the volume.
6. `TileLabels.sum_flags_form`: the extended Dehn invariant over the flags of the triangulation is the one over the tetrahedra. The faces cancel.
7. `LabelData.sum_edgeLog_form_of_dep`: this invariant is `0`, because the logarithms of any two curves at a cusp are multiples of one number.
8. `Surgery.exists_extendedClass`: the sum of the Rogers dilogarithms over the flags is the value on a class in the extended Bloch group.
9. `complexVolume_eq_rogers`, in this file.

Neumann orders the vertices of the tetrahedra to get the exact value. Here the flags of the triangulation give the order, so no order of the vertices is
necessary.

Archimedean step: T3 complexVolume_eq_rogers

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §§12, 14
-- Ref: [neumann-cspaper] Neumann, *Combinatorics of triangulations and the Chern–Simons invariant for hyperbolic 3-manifolds*, Theorem 1.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex Finset QOU.Core.IdealGluingCombinatorics QOU.Core.NeumannGluing ExtendedBloch

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {ι : Type*} [Fintype ι] {B : Cusps h ι}

/-- **The complex volume is a value of the Rogers dilogarithm.** Let `M` be a surgery on a gluing of `n` ideal tetrahedra and `x` a value of its Chern–Simons
invariant.

* There is a class `β` in the extended Bloch group with `R(β) = i (Vol + i x)` modulo `π²`.
* Neumann's equation has a solution `p`, `q` in integers.
* For every such solution, `i (Vol + i x)` is `R(Σ [zᵢ; −pᵢ, qᵢ]) − (πi/2) Σ λⱼ` modulo `π²/6`, with the complex lengths `λⱼ` of the added geodesics. If all
  cusps are complete, then `Σ [zᵢ; −pᵢ, qᵢ]` is in the extended Bloch group. -/
theorem complexVolume_eq_rogers (M : Surgery B) {x : ℝ} (hx : IsChernSimons M.Γ x) :
    (∃ β ∈ extendedBloch, PreBloch.rogers β = cls (I * (M.vol + x * I))) ∧
      (∃ p q : Fin n → ℤ, IsSolution h B.l B.m (fun i => (p i : ℂ)) fun i => (q i : ℂ)) ∧
      ∀ p q : Fin n → ℤ, IsSolution h B.l B.m (fun i => (p i : ℂ)) (fun i => (q i : ℂ)) →
        (∃ X : ℂ, cls X = (extendedClass M.tiling.shape M.mem.1 p q).rogers ∧ ∃ k : ℤ,
          I * (M.vol + x * I) = X - Real.pi * I / 2 * ∑ j, M.lam j + k * (Real.pi ^ 2 / 6)) ∧
        ((∀ j, M.lam j = 0) → extendedClass M.tiling.shape M.mem.1 p q ∈ extendedBloch) :=
  ⟨M.exists_extendedClass hx, M.exists_integral_solution hx, fun _ _ hc => ⟨M.exists_eq_rogers hc hx, fun hM => M.extendedClass_mem hM hc⟩⟩

end QOU.HyperbolicVolume.Neumann
