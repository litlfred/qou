import QOU.Observations.LambRealStateSum.PhotonMode
import QOU.Observations.PhotonPolarisationSum

/-!
# QOU.Observations.LambRealStateSum.RadialWeight — directions, radial weight,
    and the constant −3/8

* `direction_average`: over the directions of the photon the second-order term averages to
  `(2 g_x + g_z)/3`, here cleared.
* `radial`: `2 g_x + g_z` as one rational function of `x`.
* `weight_cleared`: with the measure `k² dk`, `k = x − 1/x`, the weight in `x`.
* `bracket_from_states`: the Lamb bracket from the low-energy part and the sum over states. Neither a
  photon mass, nor the constant `3/8` of the magnetic moment, nor `−3/8` is an input.
* `slope_constant`: with the magnetic part `3/8` and the photon-mass matching `5/6`,
    the constant of the
  slope of the electric form factor is `−3/8`.

Over a commutative ring, without division. No measured value.
-/

set_option autoImplicit false

namespace QOU.Observations.LambRealStateSum

variable {R : Type*} [CommRing R]

/-- **Average over the photon directions.** `n i` is the component of the photon direction along axis `i`;
the electron momentum is along axis `i`. -/
theorem direction_average {S : Type*} (avg : (S → R) →+ R) (n : Fin 3 → S → R)
    (hn : ∀ s, ∑ i, n i s ^ 2 = 1)
    (hsym : ∀ i j, avg (fun s => 1 * (1 - n i s ^ 2)) = avg (fun s => 1 * (1 - n j s ^ 2)))
    (gx gz : R) (hx : ∀ f : S → R, avg (fun s => (gx - gz) * f s) = (gx - gz) * avg f)
    (h1 : avg (fun _ => gz) = gz * avg (fun _ => 1)) (i : Fin 3) :
    3 * avg (fun s => gx * (1 - n i s ^ 2) + gz * n i s ^ 2)
      = (2 * gx + gz) * avg (fun _ => 1) := by
  have h := PhotonPolarisationSum.average_projector avg (fun _ => 1) n hn hsym i
  have e : (fun s => gx * (1 - n i s ^ 2) + gz * n i s ^ 2)
      = (fun s => (gx - gz) * (1 * (1 - n i s ^ 2))) + fun _ => gz := by
    funext s; simp only [Pi.add_apply]; ring
  rw [e, map_add, hx (fun s => 1 * (1 - n i s ^ 2)), h1]
  push_cast at h
  linear_combination (gx - gz) * h

/-- `2 g_x + g_z`, cleared. -/
theorem radial {x L : R} (hL : L * (2 * x * (x ^ 4 - 1)) = 1) :
    (2 * (slope x L).ca + (slope x L).cb) * (2 * (x ^ 2 - 1) ^ 3 * (x ^ 2 + 1) ^ 5)
      = -(x * (17 * x ^ 10 + 71 * x ^ 8 + 4 * x ^ 6 + 24 * x ^ 4 + 11 * x ^ 2 + 1)) := by
  simp only [slope]
  linear_combination (96*L^4*x^31 - 416*L^4*x^29 + 32*L^4*x^27 + 1568*L^4*x^25 - 1088*L^4*x^23
      - 2112*L^4*x^21 + 2112*L^4*x^19 + 1088*L^4*x^17 - 1568*L^4*x^15 - 32*L^4*x^13
      + 416*L^4*x^11 - 96*L^4*x^9 + 48*L^3*x^26 - 208*L^3*x^24 + 64*L^3*x^22 + 576*L^3*x^20
      - 480*L^3*x^18 - 480*L^3*x^16 + 576*L^3*x^14 + 64*L^3*x^12 - 208*L^3*x^10 + 48*L^3*x^8
      - 68*L^2*x^21 - 284*L^2*x^19 + 120*L^2*x^17 + 472*L^2*x^15 - 80*L^2*x^13 - 96*L^2*x^11
      + 72*L^2*x^9 - 88*L^2*x^7 - 44*L^2*x^5 - 4*L^2*x^3 - 34*L*x^16 - 142*L*x^14 + 26*L*x^12
      + 94*L*x^10 - 14*L*x^8 + 46*L*x^6 + 22*L*x^4 + 2*L*x^2 - 17*x^11 - 71*x^9 - 4*x^7
      - 24*x^5 - 11*x^3 - x) * hL

/-- The weight in `x` of the sum over photon momenta, with `y = 1/x`, `k = x − y`, `dk = (1
    + y²) dx`. -/
theorem weight_cleared {x y L : R} (hy : y * x = 1) (hL : L * (2 * x * (x ^ 4 - 1)) = 1) :
    -((x - y) ^ 2 * (1 + y ^ 2) * (2 * (slope x L).ca + (slope x L).cb))
        * (2 * x ^ 3 * (x ^ 2 - 1) * (x ^ 2 + 1) ^ 4)
      = 17 * x ^ 10 + 71 * x ^ 8 + 4 * x ^ 6 + 24 * x ^ 4 + 11 * x ^ 2 + 1 := by
  have h1 : (x - y) * x = x ^ 2 - 1 := by linear_combination -hy
  have h2 : (1 + y ^ 2) * x ^ 2 = x ^ 2 + 1 := by linear_combination (y * x + 1) * hy
  have h3 : x ^ 3 = y * (x ^ 2 * x ^ 2) := by linear_combination (-x ^ 3) * hy
  have h := radial hL
  generalize 2 * (slope x L).ca + (slope x L).cb = g at h ⊢
  calc _ = -y * (((x - y) * x) ^ 2 * ((1 + y ^ 2) * x ^ 2) * g)
        * (2 * (x ^ 2 - 1) * (x ^ 2 + 1) ^ 4) := by rw [h3]; ring
    _ = -y * (g * (2 * (x ^ 2 - 1) ^ 3 * (x ^ 2 + 1) ^ 5)) := by rw [h1, h2]; ring
    _ = _ := by
      rw [h]
      linear_combination
        (17 * x ^ 10 + 71 * x ^ 8 + 4 * x ^ 6 + 24 * x ^ 4 + 11 * x ^ 2 + 1) * hy

/-- **The bracket from the two sums over states.** `low` is the low-energy part up to the photon energy
`K`, `high` the sum over states above it, `u` the vacuum polarisation. The cutoff cancels:
`L = ln(Zα)⁻² − ln k₀ + 19/30`. -/
theorem bracket_from_states (lnK lnk0 lnRy lnm ln2 lnZ low high u L : R)
    (hlow : low = lnK - lnRy - lnk0) (hhigh : 6 * (high + (ln2 + lnK - lnm)) = 5)
    (hu : 5 * u = -1) (hm : lnm = ln2 + lnRy + lnZ) (hL : L = low + (high + u)) :
    30 * L = 30 * (lnZ - lnk0) + 19 := by
  subst hL hlow hm
  linear_combination 5 * hhigh + 6 * hu

/-- **The constant `−3/8`.** The sum over states is the slope of the electric form factor plus the
magnetic part `a`. In terms of a photon mass `λ` it is `ln(m/λ) + c + a`. -/
theorem slope_constant (lnK lnm lnlam ln2 high a c : R)
    (hhigh : 6 * (high + (ln2 + lnK - lnm)) = 5) (hmatch : 6 * (ln2 + lnK) = 6 * lnlam + 5)
    (hc : high = lnm - lnlam + c + a) (ha : 8 * a = 3) : 24 * c = -9 := by
  subst hc
  linear_combination 4 * hhigh - 4 * hmatch - 3 * ha

end QOU.Observations.LambRealStateSum
