import QOU.Transcendental.MathlibExt.TotalDifferential.UniformSolution

/-!
# Integrable total differential equations have local solutions

Let `E` and `F` be real normed spaces, let `F` be complete, and let `A : E × F → L(E, F)` be of
class `C²` near `(a, b)`. The equation `Du(t) = A(t, u(t))` is integrable if
`D₁A(t, x)(h)(k) + D₂A(t, x)(A(t, x) h)(k)` is symmetric in `h` and `k`. Then the equation has a
solution near `a` with `u(a) = b` (`exists_solution`). This is the theorem of Frobenius, in the form
of Dieudonné, *Foundations of Modern Analysis*, 10.9.4.

The value `u(a + τ)` is the value at `s = 1` of the solution of `v'(s) = A(a + s τ, v(s)) τ` with
`v(0) = b`. The derivative of `u` is found by comparing the solutions along the rays to `a + τ` and
`a + τ + h`, see `norm_ray_sub_le`.

Archimedean step: T3 `MathlibExt.TotalDifferential.exists_solution`
-/

namespace MathlibExt.TotalDifferential

open Set Metric Filter Topology

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F]

/-- **Integrable total differential equations have local solutions** (theorem of Frobenius). -/
theorem exists_solution [CompleteSpace F] {A : E × F → E →L[ℝ] F} {a : E} {b : F}
    (hA : ContDiffAt ℝ 2 A (a, b)) (hint : ∀ᶠ p in 𝓝 (a, b), ∀ h k,
      fderiv ℝ A p (h, A p h) k = fderiv ℝ A p (k, A p k) h) :
    ∃ u : E → F, u a = b ∧ ∀ᶠ t in 𝓝 a, HasFDerivAt u (A (t, u t)) t := by
  obtain ⟨r, hr, h⟩ := exists_uniform_solution hA hint univ_mem
  obtain ⟨u, h1, h2⟩ := h.self_of_nhds
  exact ⟨u, h1, by filter_upwards [ball_mem_nhds a hr] with t ht using (h2 t ht).2⟩

end MathlibExt.TotalDifferential
