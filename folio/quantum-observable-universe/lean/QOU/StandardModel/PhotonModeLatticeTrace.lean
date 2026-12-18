/-
  The polarisation factor 2/3 of the Bethe mode density is a trace, at every frequency.

  Let `p i s` be the diagonal entry on axis `i` of the polarisation sum of photon mode `s`, with
  `p 0 s + p 1 s + p 2 s = 2` (two polarisations: any rank-two projector), and let `J s` be a weight (the
  Jacobian of the mode measure). Let `avg` be a linear functional on mode functions that does not
  see which axis is which: `avg (J · p i)` is the same for every axis `i` (cubic symmetry of the
  lattice and of its mode shell). Then

    `3 · avg (J · p 2) = 2 · avg J`.

  So on a cubic lattice the z-dipole sees `2/3` of the scalar mode density at every frequency,
  whatever transverse projector is chosen: the lattice enters the Bethe prefactor only through the
  scalar density `avg J`. Probe: `computations/probes/lamb_photon_mode_lattice/` (the projector
  built from the lattice momentum and the one built from the continuum momentum give the same
  series, `1 + ω²/8 + 11ω⁴/640 + 281ω⁶/107520`, as this theorem says they must).

  Ring-first: any commutative ring, any index type; `avg` is any additive, `R`-homogeneous
  functional; no division, no order, no analysis, no module or matrix structure.
-/
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Group.Pi.Basic
import Mathlib.Tactic.LinearCombination

namespace QOU.StandardModel.PhotonModeLatticeTrace

variable {R S : Type*} [CommRing R]

/-- **The transverse factor is a trace.** -/
theorem three_avg_zz (avg : (S → R) → R)
    (hadd : ∀ f g, avg (f + g) = avg f + avg g)
    (hscal : ∀ (c : R) f, avg (fun s => c * f s) = c * avg f)
    (J : S → R) (p : Fin 3 → S → R)
    (htr : ∀ s, p 0 s + p 1 s + p 2 s = 2)
    (hsym : ∀ i j : Fin 3, avg (fun s => J s * p i s) = avg (fun s => J s * p j s)) :
    3 * avg (fun s => J s * p 2 s) = 2 * avg J := by
  have hsum : (fun s => J s * p 0 s) + (fun s => J s * p 1 s) + (fun s => J s * p 2 s)
      = fun s => 2 * J s := by
    funext s
    simp only [Pi.add_apply]
    linear_combination J s * htr s
  have hlin := congrArg avg hsum
  rw [hadd, hadd, hscal] at hlin
  rw [hsym 0 2, hsym 1 2] at hlin
  linear_combination hlin

/-- The two-polarisation trace: the diagonal of `δ_ij − n_i n_j` sums to `2` for a unit `n`. -/
theorem trace_transverse (n : Fin 3 → R) (hn : n 0 * n 0 + n 1 * n 1 + n 2 * n 2 = 1) :
    (1 - n 0 * n 0) + (1 - n 1 * n 1) + (1 - n 2 * n 2) = 2 := by
  linear_combination -hn

end QOU.StandardModel.PhotonModeLatticeTrace
