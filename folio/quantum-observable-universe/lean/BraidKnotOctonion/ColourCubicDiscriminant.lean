/-
# The colour-tube cubic's discriminant locus: exact reduction to a trinomial

The colour-tube cubic on Bring's surface (`docs/picard-lefschetz-plan.md`) has
discriminant proportional to the sextic

    Δ(z) ∝ 16z⁶ + 24z⁵ + 35z⁴ + 50z³ + 35z² + 24z + 16 .

Its roots are the **Bring-side "divergent points"** — the saddles whose
Picard–Lefschetz thimbles the resurgence arc integrates over.

🛑 **PARTIAL DUPLICATE — read this before using anything below.**
`QOU.Brings.ColourCubicBranchLocus` (sorry-free, 2026-09-03, bean `qou-qx7j`)
**already proves** the self-reciprocality (`disc_inv_mul`,
`branchLocus_inv_mem`), the reduction to `16w³+24w²−13w+2`
(`w_cubic_of_palindromic`), the IVT bracket for the real root
(`w_real_root_mem_Ioo`), and the unit-circle fact (`normSq_root_eq_one`).
I did not find it: my corpus-grep filtered audit *filenames* on
`alien|resurg|borel|stokes|gevrey|divergen`, and that audit is called
`enclosed-pole-set-E-is-not-identifiable`. Recorded rather than quietly
deleted, because the miss is the reusable part.

**What is genuinely new here is the last three theorems only** — the depression
`w = t − 1/2`, the scaling `t = (5/4)u` to the trinomial normal form
`u³ − u + 2/5`, and the composite chain constant. `palindromic_reduction`,
`colourSextic_eq_cube_mul_reduced` and `normSq_eq_one_of_abs_le_two` below are
restatements of the existing results over a generic commutative ring (with
`2`, `5` and `z` units) rather than `ℂ`; they are kept only because the new theorems are stated in that
generality and would otherwise not compose.

Nothing here is numerical: every statement is an identity over a
commutative ring in which `2` and `5` are units, or an exact consequence of `|w| ≤ 2` over `ℝ`/`ℂ`.

The chain, each step an identity proved below:

    sextic  --(w = z + 1/z)-->  16w³ + 24w² − 13w + 2
            --(w = t − 1/2)-->  32t³ − 50t + 25
            --(t = (5/4)u)-->   u³ − u + 2/5

so the saddle points are the roots of a **trinomial in Bring–Jerrard normal
form**, `u³ − u + 2/5`, whose discriminant is `−8/25 = −2³/5²`. The value
`−80000 = −2⁷·5⁴` is the discriminant of the reduced cubic `16w³ + 24w² − 13w + 2`
(as `ColourCubicBranchLocus` states), not of the sextic (bean `qou-ozyt`).
The sextic's own discriminant is `−5120000000000 = −2¹⁹·5¹⁰`, proved as
`QOU.Brings.colourSextic_discr` in `QOU.Brings.ColourCubicDiscriminantValues`
(Sylvester-formula discriminant on leading-first coefficient vectors; that file
also proves `reducedCubic_discr = −80000` and `saddleTrinomial_discr = −8/25`).

The last theorem explains, as algebra rather than observation, *why* one
conjugate pair of roots lies exactly on the unit circle: the trinomial's real
root gives `|w| < 2`, and for **any** real `w` with `|w| ≤ 2` the two `z` with
`z + 1/z = w` have `|z| = 1` exactly.
-/
import Mathlib.Data.Complex.Basic
import Mathlib.Analysis.Complex.Norm
import Mathlib.Tactic

namespace QOU.Brings

/-- The palindromic sextic carrying the colour-tube cubic's discriminant locus. -/
noncomputable def colourSextic {R : Type*} [CommRing R] (z : R) : R :=
  16 * z ^ 6 + 24 * z ^ 5 + 35 * z ^ 4 + 50 * z ^ 3 + 35 * z ^ 2 + 24 * z + 16

/-- The cubic obtained from the palindromic reduction `w = z + 1/z`. -/
noncomputable def reducedCubic {R : Type*} [CommRing R] (w : R) : R :=
  16 * w ^ 3 + 24 * w ^ 2 - 13 * w + 2

/-- The trinomial normal form of the reduction, `u³ − u + 2/5` (with `1/5 = Ring.inverse 5`). -/
noncomputable def saddleTrinomial {R : Type*} [CommRing R] (u : R) : R :=
  u ^ 3 - u + 2 * Ring.inverse 5

/-- **Step 1 — the palindromic reduction.** Writing the sextic in terms of the
symmetric combinations of `z` and `1/z` collapses it to `reducedCubic`. This is
the identity that makes the reduction legitimate. -/
theorem palindromic_reduction {R : Type*} [CommRing R] (w : R) :
    16 * (w ^ 3 - 3 * w) + 24 * (w ^ 2 - 2) + 35 * w + 50 = reducedCubic w := by
  unfold reducedCubic; ring

/-- **The reduction is exact on the sextic itself.** For a unit `z`, the sextic
equals `z³` times the reduced cubic evaluated at `w = z + z⁻¹`. This is the
statement that the roots of the sextic are exactly the `z` whose `z + 1/z`
solves the cubic — the content of the palindromic reduction, not merely a
formal rearrangement. -/
theorem colourSextic_eq_cube_mul_reduced {R : Type*} [CommRing R]
    (z : R) (hz : IsUnit z) :
    colourSextic z = z ^ 3 * reducedCubic (z + Ring.inverse z) := by
  have e := Ring.mul_inverse_cancel z hz
  unfold colourSextic reducedCubic
  · linear_combination (-48*z^4 - 48*z^3*Ring.inverse z - 48*z^3 - 16*z^2*Ring.inverse z^2
      - 24*z^2*Ring.inverse z - 35*z^2 - 16*z*Ring.inverse z - 24*z - 16) * e

/-- **Step 2 — depressing the cubic** by `w = t − 1/2` clears the quadratic term
and, after scaling by 2, gives integer coefficients `32t³ − 50t + 25`. -/
theorem depressed_cubic {R : Type*} [CommRing R] (h2 : IsUnit (2 : R)) (t : R) :
    2 * reducedCubic (t - Ring.inverse 2) = 32 * t ^ 3 - 50 * t + 25 := by
  have e := Ring.mul_inverse_cancel (2 : R) h2
  unfold reducedCubic
  · linear_combination (-48*t^2 + 48*t*Ring.inverse 2 - 24*t - 16*Ring.inverse 2^2
      + 16*Ring.inverse 2 + 21) * e

/-- **Step 3 — the trinomial normal form.** Scaling `t = (5/4)u` sends the
depressed cubic to `u³ − u + 2/5`: a trinomial whose linear coefficient is
exactly `−1`, with `2/5` the only remaining datum. -/
theorem trinomial_normal_form {R : Type*} [CommRing R] (h2 : IsUnit (2 : R))
    (h5 : IsUnit (5 : R)) (u : R) :
    (2 * Ring.inverse 125) *
        (32 * ((5 * Ring.inverse 4) * u) ^ 3 - 50 * ((5 * Ring.inverse 4) * u) + 25)
      = saddleTrinomial u := by
  have e2 := Ring.mul_inverse_cancel (2 : R) h2
  have e5 := Ring.mul_inverse_cancel (5 : R) h5
  have i4 : Ring.inverse (4 : R) = Ring.inverse 2 ^ 2 := by
    rw [Ring.inverse_pow]; norm_num
  have i125 : Ring.inverse (125 : R) = Ring.inverse 5 ^ 3 := by
    rw [Ring.inverse_pow]; norm_num
  unfold saddleTrinomial
  rw [i4, i125]
  · linear_combination ((2*Ring.inverse 2 + 1)*(16*u^3*Ring.inverse 2^4 + 4*u^3*Ring.inverse 2^2
      + u^3 + 2000*u*Ring.inverse 2^4*Ring.inverse 5^3 - 16*u*Ring.inverse 2^4
      + 500*u*Ring.inverse 2^2*Ring.inverse 5^3 - 4*u*Ring.inverse 2^2 - u
      - 800*Ring.inverse 2^4*Ring.inverse 5^3
      + 32*Ring.inverse 2^4*Ring.inverse 5 - 200*Ring.inverse 2^2*Ring.inverse 5^3
      + 8*Ring.inverse 2^2*Ring.inverse 5 - 50*Ring.inverse 5^3 + 2*Ring.inverse 5)) * e2
      + (64*Ring.inverse 2^6*(25*u^3*Ring.inverse 5^2 + 5*u^3*Ring.inverse 5
      + u^3 - 25*u*Ring.inverse 5^2 - 5*u*Ring.inverse 5 - u + 10*Ring.inverse 5^2
      + 2*Ring.inverse 5)) * e5

/-- **The full chain in one statement.** For a unit `z`, the sextic vanishes iff the
trinomial vanishes at the corresponding `u`. Stated as the identity that carries
it, so the composite is checked rather than asserted. -/
theorem colourSextic_eq_trinomial_chain {R : Type*} [CommRing R] (h2 : IsUnit (2 : R))
    (h5 : IsUnit (5 : R)) (z u : R) (hz : IsUnit z)
    (hu : z + Ring.inverse z = (5 * Ring.inverse 4) * u - Ring.inverse 2) :
    colourSextic z = z ^ 3 * ((125 * Ring.inverse 4) * saddleTrinomial u) := by
  rw [colourSextic_eq_cube_mul_reduced z hz, hu]
  have e2 := Ring.mul_inverse_cancel (2 : R) h2
  have e5 := Ring.mul_inverse_cancel (5 : R) h5
  have i4 : Ring.inverse (4 : R) = Ring.inverse 2 ^ 2 := by
    rw [Ring.inverse_pow]; norm_num
  unfold reducedCubic saddleTrinomial
  rw [i4]
  · linear_combination (z^3*(320000*u^3*Ring.inverse 2^11*Ring.inverse 5
      - 64000*u^3*Ring.inverse 2^11
      + 160000*u^3*Ring.inverse 2^10*Ring.inverse 5 - 32000*u^3*Ring.inverse 2^10
      + 80000*u^3*Ring.inverse 2^9*Ring.inverse 5 - 16000*u^3*Ring.inverse 2^9
      + 40000*u^3*Ring.inverse 2^8*Ring.inverse 5 - 8000*u^3*Ring.inverse 2^8
      + 1000*u^3*Ring.inverse 2^5 + 500*u^3*Ring.inverse 2^4 + 250*u^3*Ring.inverse 2^3
      + 125*u^3*Ring.inverse 2^2 - 192000*u^2*Ring.inverse 2^10*Ring.inverse 5
      + 38400*u^2*Ring.inverse 2^10 - 600*u^2*Ring.inverse 2^4
      + 38400*u*Ring.inverse 2^9*Ring.inverse 5 - 7680*u*Ring.inverse 2^9
      - 19200*u*Ring.inverse 2^8*Ring.inverse 5 + 3840*u*Ring.inverse 2^8
      + 120*u*Ring.inverse 2^3 - 60*u*Ring.inverse 2^2 - 2560*Ring.inverse 2^8*Ring.inverse 5
      + 512*Ring.inverse 2^8 + 2560*Ring.inverse 2^7*Ring.inverse 5 - 512*Ring.inverse 2^7
      + 3360*Ring.inverse 2^6*Ring.inverse 5 - 672*Ring.inverse 2^6
      + 2000*Ring.inverse 2^5*Ring.inverse 5 - 400*Ring.inverse 2^5
      + 1000*Ring.inverse 2^4*Ring.inverse 5 - 200*Ring.inverse 2^4
      + 500*Ring.inverse 2^3*Ring.inverse 5 - 100*Ring.inverse 2^3
      + 250*Ring.inverse 2^2*Ring.inverse 5 - 58*Ring.inverse 2^2 - 17*Ring.inverse 2 - 2)) * e2
      + (-64*z^3*Ring.inverse 2^6*(2000*u^3*Ring.inverse 2^6 - 125*u^3*Ring.inverse 2^2
      - 1200*u^2*Ring.inverse 2^5 + 600*u^2*Ring.inverse 2^4
      + 240*u*Ring.inverse 2^4 - 240*u*Ring.inverse 2^3
      + 60*u*Ring.inverse 2^2 - 16*Ring.inverse 2^3 + 24*Ring.inverse 2^2 + 13*Ring.inverse 2
      + 2)) * e5

/-- **Why a conjugate pair sits exactly on the unit circle.**

For a real `w` with `|w| ≤ 2`, the two solutions of `z + 1/z = w` are
`(w ± i·s)/2` with `s² = 4 − w²`, and each has modulus exactly `1`. The
unit-circle pair of the colour sextic is therefore *forced* algebraically by
`colourSextic_eq_trinomial_chain` — because the unique real root `u` of
`5u³ − 5u + 2 = 0` gives `w = (5/4)u − 1/2` with `|w| < 2`.

The imaginary part is carried as a root `s` of `s² = 4 − w²` rather than as
`Real.sqrt (4 − w²)` (transcendental boundary, owner ruling 2026-11-27): the
identity is algebraic and holds for either sign of `s`. Proved via
`Complex.normSq`, so the conclusion is an exact equality of reals. -/
theorem normSq_eq_one_of_sq_eq (w s : ℝ) (hs : s ^ 2 = 4 - w ^ 2) :
    Complex.normSq (⟨w / 2, s / 2⟩ : ℂ) = 1 := by
  simp only [Complex.normSq_mk]
  nlinarith [hs]

/-- The same fact as a norm: the root lies on the unit circle. -/
theorem norm_eq_one_of_sq_eq (w s : ℝ) (hs : s ^ 2 = 4 - w ^ 2) :
    ‖(⟨w / 2, s / 2⟩ : ℂ)‖ = 1 := by
  have h := normSq_eq_one_of_sq_eq w s hs
  have : ‖(⟨w / 2, s / 2⟩ : ℂ)‖ ^ 2 = 1 := by
    rw [← Complex.normSq_eq_norm_sq] at *; exact h
  nlinarith [norm_nonneg (⟨w / 2, s / 2⟩ : ℂ), this]

end QOU.Brings
