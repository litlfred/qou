import QOU.Observations.LambRealStateSum.DiracTraces
import QOU.Observations.LambRealStateSum.ModeSum

/-!
# QOU.Observations.LambRealStateSum.PhotonMode — the sum over states for one photon momentum

An electron of mass `2` is scattered by a weak static charge from momentum `p = −2t(a,
    b)` to `p' = −p`,
where `t³ = 0`. In between it may emit and reabsorb a transverse photon of momentum `k` along `z`.
`Mode` collects the energies (`E` of the electron,
    `e` and `e'` of the electron or positron that accompanies
the photon, each on its mass shell) and the inverses of the energy denominators.

* `vertex`: the external charge acts while the photon is present. The states of the electron before and after
  the charge acts have positive or negative energy; a negative one is a filled state of the sea,
      so the
  terms with `dm`, `dm'`, `s` are the electron–positron pair terms.
* `vertexC`, and the second term of `self`: the instantaneous Coulomb interaction,
    in the same sums.
* `norm`: the change of the norm of the electron state.
* `mix`: the self-energy, less the mass operator, moves the electron to a negative-energy state,
  and the charge moves it back.
* The mass operator is `δ β + m_x α_x p_x
    + m_z α_z p_z`. `free_electron` shows that with it the energy of the free electron
  is unchanged to second order in `p`, up to a term odd in the photon direction,
      which cancels between
  `k` and `−k`. This fixes `δ`, `m_x`, `m_z`.

`mode_sum`: twice the total is `2 (a² g_x + b² g_z) t²`, with explicit `g_x`,
    `g_z` (`slope`). The terms of order
zero and one vanish, so the charge is not changed.

Over any commutative ring. No photon mass, no propagator, no measured value.
-/

set_option autoImplicit false
set_option linter.unusedSimpArgs false

namespace QOU.Observations.LambRealStateSum

variable {R : Type*} [CommRing R]

/-- One photon momentum `k = x − 1/x` in the sum over states. -/
structure Mode (R : Type*) [CommRing R] where
  /-- size of the electron momentum -/
  t : R
  /-- its direction across the photon -/
  a : R
  /-- its direction along the photon -/
  b : R
  /-- spin up -/
  A : R
  /-- spin down -/
  B : R
  /-- photon momentum plus energy of an electron with that momentum, over the mass -/
  x : R
  /-- inverse of `2x(x⁴ − 1)` -/
  L : R
  /-- photon momentum -/
  k : R
  /-- energy of the electron -/
  E : R
  /-- energy at momentum `p − k` -/
  e : R
  /-- energy at momentum `p' − k` -/
  e' : R
  /-- `e` is `x + 1/x` to order zero -/
  r : R
  /-- `e'` is `x + 1/x` to order zero -/
  r' : R
  /-- `1/(E − k − e)` -/
  dp : R
  /-- `1/(E + k + e)` -/
  dm : R
  /-- `1/(E − k − e')` -/
  dp' : R
  /-- `1/(E + k + e')` -/
  dm' : R
  /-- `1/(e + e')` -/
  s : R
  /-- `1/(2e)` -/
  j : R
  /-- `1/(2e')` -/
  j' : R
  /-- `1/(2E)` -/
  jE : R
  /-- `1/(2E(E + 2))` -/
  nu : R
  /-- `1/(2k)` -/
  ik : R
  ht : t ^ 3 = 0
  spin : A ^ 2 + B ^ 2 = 1
  hL : L * (2 * x * (x ^ 4 - 1)) = 1
  hk : x * k = x ^ 2 - 1
  hE : E = 2 + (a ^ 2 + b ^ 2) * t ^ 2
  he : e ^ 2 = 4 + (-(2 * t * a)) ^ 2 + (-(2 * t * b) - k) ^ 2
  he' : e' ^ 2 = 4 + (2 * t * a) ^ 2 + (2 * t * b - k) ^ 2
  her : x * e = x ^ 2 + 1 + t * r
  her' : x * e' = x ^ 2 + 1 + t * r'
  hdp : dp * (E - k - e) = 1
  hdm : dm * (E + k + e) = 1
  hdp' : dp' * (E - k - e') = 1
  hdm' : dm' * (E + k + e') = 1
  hs : s * (e + e') = 1
  hj : j * (2 * e) = 1
  hj' : j' * (2 * e') = 1
  hjE : jE * (2 * E) = 1
  hnu : nu * (2 * E * (E + 2)) = 1
  hik : ik * (2 * k) = 1

namespace Mode

variable (M : Mode R)

/-- `E² = 4 + p²`: the electron is on its mass shell. -/
theorem electron_shell :
    M.E ^ 2 = 4 + (-(2 * M.t * M.a)) ^ 2 + (-(2 * M.t * M.b)) ^ 2 := by
  rw [M.hE]; linear_combination (M.t * (M.a ^ 2 + M.b ^ 2) ^ 2) * M.ht

/-- The same mode with the electron momenta exchanged. -/
def swap : Mode R where
  t := M.t; a := -M.a; b := -M.b; A := M.A; B := M.B; x := M.x; L := M.L; k := M.k; E := M.E
  e := M.e'; e' := M.e; r := M.r'; r' := M.r; dp := M.dp'; dm := M.dm'; dp' := M.dp; dm' := M.dm
  s := M.s; j := M.j'; j' := M.j; jE := M.jE; nu := M.nu; ik := M.ik
  ht := M.ht; spin := M.spin; hL := M.hL; hk := M.hk
  hE := by rw [M.hE]; ring
  he := by rw [M.he']; ring
  he' := by rw [M.he]; ring
  her := M.her'; her' := M.her; hdp := M.hdp'; hdm := M.hdm'; hdp' := M.hdp; hdm' := M.hdm
  hs := by rw [add_comm]; exact M.hs
  hj := M.hj'; hj' := M.hj; hjE := M.hjE; hnu := M.hnu; hik := M.hik

/-- The incoming electron. -/
def u : Spinor R := electron M.E (-(2 * M.t * M.a)) (-(2 * M.t * M.b)) M.A M.B
/-- The outgoing electron. -/
def u' : Spinor R := electron M.E (2 * M.t * M.a) (2 * M.t * M.b) M.A M.B
/-- States of energy `s e` at momentum `p − k`. -/
def P (s : R) : Spinor R → Spinor R := proj s M.e (-(2 * M.t * M.a)) (-(2 * M.t * M.b) - M.k)
/-- States of energy `s e'` at momentum `p' − k`. -/
def P' (s : R) : Spinor R → Spinor R := proj s M.e' (2 * M.t * M.a) (2 * M.t * M.b - M.k)

/-- The charge acts while the photon is present. -/
def vertex : R :=
  (M.dp' * M.dp * pol M.u' (fun v => M.P' 1 (M.P 1 v)) M.u
    + M.dm' * M.dm * pol M.u' (fun v => M.P' (-1) (M.P (-1) v)) M.u
    + M.s * (M.dp' - M.dm) * pol M.u' (fun v => M.P' 1 (M.P (-1) v)) M.u
    + M.s * (M.dp - M.dm') * pol M.u' (fun v => M.P' (-1) (M.P 1 v)) M.u)
    * (M.j' * M.j * M.nu * M.ik)

/-- The charge acts on a pair made by the instantaneous Coulomb interaction. -/
def vertexC : R :=
  4 * (M.s * (dot M.u' (M.P' 1 (M.P (-1) M.u)) + dot M.u' (M.P' (-1) (M.P 1 M.u))))
    * (M.j' * M.j * M.nu * (M.ik * M.ik))

/-- Minus the derivative of the self-energy in the energy: twice the loss of norm of `u`. -/
def norm : R :=
  (M.dp * M.dp * pol M.u (M.P 1) M.u + M.dm * M.dm * pol M.u (M.P (-1)) M.u) * (M.j * M.ik * M.nu)

/-- Matrix element of the self-energy: photon states, then the Coulomb interaction. -/
def self (f : Spinor R) : R :=
  (M.dp * pol f (M.P 1) M.u + M.dm * pol f (M.P (-1)) M.u) * (M.j * M.ik)
    + (dot f (M.P 1 M.u) - dot f (M.P (-1) M.u)) * M.j * (2 * (M.ik * M.ik))

/-- Matrix element of the mass operator `δ β + m_x α_x p_x + m_z α_z p_z`. -/
def massOp (f : Spinor R) : R :=
  (dmass M.x M.L).c0 * dot f (beta M.u)
    + (mx M.x M.L).c0 * dot f (smul (-(2 * M.t * M.a)) (alphaX M.u))
    + (mz M.x M.L).c0 * dot f (smul (-(2 * M.t * M.b)) (alphaZ M.u))

/-- Self-energy less mass operator, then the charge, through the negative-energy state. -/
def mix : R :=
  (M.self (proj (-1) M.E (-(2 * M.t * M.a)) (-(2 * M.t * M.b)) M.u')
    - M.massOp (proj (-1) M.E (-(2 * M.t * M.a)) (-(2 * M.t * M.b)) M.u')) * (M.jE * M.jE * M.nu)

/-- Twice the change of the matrix element of the charge. -/
def twiceTotal : R :=
  2 * (M.vertex + M.vertexC + M.mix + M.swap.mix)
    - (M.norm + M.swap.norm) * (dot M.u' M.u * M.nu)

open Jet

theorem ev_ta : ev M.ht M.a M.b ta = M.b * M.t := by rw [ev_apply]; simp only [ta]; ring
theorem ev_al : ev M.ht M.a M.b al = M.a ^ 2 * M.t ^ 2 := by rw [ev_apply]; simp only [al]; ring
theorem ev_bt : ev M.ht M.a M.b bt = M.b ^ 2 * M.t ^ 2 := by rw [ev_apply]; simp only [bt]; ring

theorem ev_E : ev M.ht M.a M.b (EJ M.x M.L) = M.E := by
  rw [ev_apply, M.hE]; simp only [EJ]; ring

theorem ev_k : ev M.ht M.a M.b (kJ M.x M.L) = M.k := by
  rw [ev_apply]; simp only [kJ]
  linear_combination (-(2 * M.L * (M.x ^ 4 - 1))) * M.hk + M.k * M.hL

theorem ev_e : ev M.ht M.a M.b (eJ M.x M.L) = M.e := by
  have h1 := congrArg (ev M.ht M.a M.b) (eJ_sq M.hL)
  simp only [map_add, map_mul, map_ofNat, M.ev_ta, M.ev_al, M.ev_bt, M.ev_k] at h1
  obtain ⟨f, hf⟩ : ∃ f, f = ev M.ht M.a M.b (eJ M.x M.L) := ⟨_, rfl⟩
  obtain ⟨ρ, hρ⟩ : ∃ ρ, M.x * f = M.x ^ 2 + 1 + M.t * ρ := by
    refine ⟨M.x * ((eJ M.x M.L).c1 * M.b
      + ((eJ M.x M.L).ca * M.a ^ 2 + (eJ M.x M.L).cb * M.b ^ 2) * M.t), ?_⟩
    rw [hf, ev_apply]; simp only [eJ]
    linear_combination (M.x ^ 2 + 1) * M.hL
  rw [← hf] at h1 ⊢
  have h2 : (M.e - f) * (M.e + f) = 0 := by linear_combination M.he - h1
  have h3 : M.x * (M.e - f) = M.t * (M.r - ρ) := by linear_combination M.her - hρ
  have h4 : M.x * (M.e + f) = 2 * (M.x ^ 2 + 1) + M.t * (M.r + ρ) := by
    linear_combination M.her + hρ
  have hW : (M.L * (M.x ^ 2 - 1)) * (2 * (M.x ^ 2 + 1)) * M.x = 1 := by
    linear_combination M.hL
  have h5 : (M.e - f) * (2 * (M.x ^ 2 + 1)) = -(M.t * (M.r + ρ)) * (M.e - f) := by
    linear_combination M.x * h2 - (M.e - f) * h4
  obtain ⟨W, hW'⟩ : ∃ W, W = M.L * (M.x ^ 2 - 1) := ⟨_, rfl⟩
  rw [← hW'] at hW
  have h6 : M.e - f = -(M.t * (M.r + ρ)) * W * (M.t * (M.r - ρ)) := by
    linear_combination (-(M.e - f)) * hW + W * M.x * h5 - M.t * (M.r + ρ) * W * h3
  have h7 : M.e - f = 0 := by
    have : M.e - f = (M.t * (M.r + ρ)) * W * (M.t * (M.r + ρ)) * W * M.x * (M.t * (M.r - ρ)) := by
      linear_combination (-(M.e - f)) * hW + W * M.x * h5 - M.t * (M.r + ρ) * W * M.x * h6
    rw [this]; linear_combination ((M.r + ρ) * W * (M.r + ρ) * W * M.x * (M.r - ρ)) * M.ht
  linear_combination -h7

/-- An evaluated expansion for the exchanged momenta. -/
theorem ev_swap (f : Jet R) : ev M.swap.ht M.swap.a M.swap.b f = ev M.ht M.a M.b f.flip :=
  (ev_flip M.ht M.a M.b f).symm

theorem ev_e' : ev M.ht M.a M.b (eJ M.x M.L).flip = M.e' := by
  rw [← M.ev_swap]; exact M.swap.ev_e

theorem inv_eq {u v w : R} (h : u * v = 1) (h' : w * v = 1) : w = u := by
  linear_combination w * (-h) + u * h'

theorem ev_dp : ev M.ht M.a M.b (dpJ M.x M.L) = M.dp := by
  refine inv_eq M.hdp ?_
  have h := congrArg (ev M.ht M.a M.b) (dpJ_inv M.hL)
  simpa only [map_add, map_sub, map_mul, map_one, map_ofNat, M.ev_E, M.ev_k, M.ev_e] using h

theorem ev_dm : ev M.ht M.a M.b (dmJ M.x M.L) = M.dm := by
  refine inv_eq M.hdm ?_
  have h := congrArg (ev M.ht M.a M.b) (dmJ_inv M.hL)
  simpa only [map_add, map_sub, map_mul, map_one, map_ofNat, M.ev_E, M.ev_k, M.ev_e] using h

theorem ev_s : ev M.ht M.a M.b (ssJ M.x M.L) = M.s := by
  refine inv_eq M.hs ?_
  have h := congrArg (ev M.ht M.a M.b) (ssJ_inv M.hL)
  simpa only [map_add, map_sub, map_mul, map_one, map_ofNat, M.ev_e, M.ev_e'] using h

theorem ev_j : ev M.ht M.a M.b (jeJ M.x M.L) = M.j := by
  refine inv_eq M.hj ?_
  have h := congrArg (ev M.ht M.a M.b) (jeJ_inv M.hL)
  simpa only [map_add, map_sub, map_mul, map_one, map_ofNat, M.ev_e] using h

theorem ev_jE : ev M.ht M.a M.b (jEJ M.x M.L) = M.jE := by
  refine inv_eq M.hjE ?_
  have h := congrArg (ev M.ht M.a M.b) (jEJ_inv M.hL)
  simpa only [map_add, map_sub, map_mul, map_one, map_ofNat, M.ev_E] using h

theorem ev_nu : ev M.ht M.a M.b (nuJ M.x M.L) = M.nu := by
  refine inv_eq M.hnu ?_
  have h := congrArg (ev M.ht M.a M.b) (nuJ_inv M.hL)
  simpa only [map_add, map_sub, map_mul, map_one, map_ofNat, M.ev_E] using h

theorem ev_ik : ev M.ht M.a M.b (ikJ M.x M.L) = M.ik := by
  refine inv_eq M.hik ?_
  have h := congrArg (ev M.ht M.a M.b) (ikJ_inv M.hL)
  simpa only [map_add, map_sub, map_mul, map_one, map_ofNat, M.ev_k] using h

theorem ev_dp' : ev M.ht M.a M.b (dpJ M.x M.L).flip = M.dp' := by
  rw [← M.ev_swap]; exact M.swap.ev_dp

theorem ev_dm' : ev M.ht M.a M.b (dmJ M.x M.L).flip = M.dm' := by
  rw [← M.ev_swap]; exact M.swap.ev_dm

theorem ev_j' : ev M.ht M.a M.b (jeJ M.x M.L).flip = M.j' := by
  rw [← M.ev_swap]; exact M.swap.ev_j


theorem ev_tPP : ev M.ht M.a M.b (tPPJ M.x M.L) = 2*M.E^2*M.e*M.e' - 4*M.E^2*M.e
    - 4*M.E^2*M.e' + 2*M.E^2*M.k^2 + 8*M.E^2 + 8*M.E*M.e*M.e' - 16*M.E*M.e - 16*M.E*M.e'
        + 8*M.E*M.k^2 + 32*M.E + 8*M.e*M.e' - 16*M.e - 16*M.e' + (M.a ^ 2 * M.t ^ 2)*(-8*M.E^2
        - 32*M.E - 8*M.e*M.e' - 16*M.e - 16*M.e' - 8*M.k^2 - 64)
        + (M.b ^ 2 * M.t ^ 2)*(-8*M.E^2 + 32*M.E - 8*M.e*M.e' - 16*M.e - 16*M.e' - 8*M.k^2
        + 64) + 8*M.k^2 + 32 := by
  rw [← tPPJ_val M.hL]
  simp only [map_add, map_sub, map_mul, map_neg, map_pow, map_ofNat, M.ev_E, M.ev_e, M.ev_e',
      M.ev_k, M.ev_ta, M.ev_al,
    M.ev_bt]

theorem ev_tNN : ev M.ht M.a M.b (tNNJ M.x M.L) = 2*M.E^2*M.e*M.e' + 4*M.E^2*M.e
    + 4*M.E^2*M.e' + 2*M.E^2*M.k^2 + 8*M.E^2 + 8*M.E*M.e*M.e' + 16*M.E*M.e + 16*M.E*M.e'
        + 8*M.E*M.k^2 + 32*M.E + 8*M.e*M.e' + 16*M.e + 16*M.e' + (M.a ^ 2 * M.t ^ 2)*(-8*M.E^2
        - 32*M.E - 8*M.e*M.e' + 16*M.e + 16*M.e' - 8*M.k^2 - 64)
        + (M.b ^ 2 * M.t ^ 2)*(-8*M.E^2 + 32*M.E - 8*M.e*M.e' + 16*M.e + 16*M.e' - 8*M.k^2
        + 64) + 8*M.k^2 + 32 := by
  rw [← tNNJ_val M.hL]
  simp only [map_add, map_sub, map_mul, map_neg, map_pow, map_ofNat, M.ev_E, M.ev_e, M.ev_e',
      M.ev_k, M.ev_ta, M.ev_al,
    M.ev_bt]

theorem ev_tPN : ev M.ht M.a M.b (tPNJ M.x M.L) = 2*M.E^2*M.e*M.e' - 4*M.E^2*M.e
    + 4*M.E^2*M.e' - 2*M.E^2*M.k^2 - 8*M.E^2 + 8*M.E*M.e*M.e' - 16*M.E*M.e + 16*M.E*M.e'
        - 8*M.E*M.k^2 - 32*M.E + 8*M.e*M.e' - 16*M.e + 16*M.e' + (M.a ^ 2 * M.t ^ 2)*(8*M.E^2
        + 32*M.E - 8*M.e*M.e' - 16*M.e + 16*M.e' + 8*M.k^2 + 64)
        + (M.b ^ 2 * M.t ^ 2)*(8*M.E^2 - 32*M.E - 8*M.e*M.e' - 16*M.e + 16*M.e' + 8*M.k^2
        - 64) - 8*M.k^2 - 32 := by
  rw [← tPNJ_val M.hL]
  simp only [map_add, map_sub, map_mul, map_neg, map_pow, map_ofNat, M.ev_E, M.ev_e, M.ev_e',
      M.ev_k, M.ev_ta, M.ev_al,
    M.ev_bt]

theorem ev_tNP : ev M.ht M.a M.b (tNPJ M.x M.L) = 2*M.E^2*M.e*M.e' + 4*M.E^2*M.e
    - 4*M.E^2*M.e' - 2*M.E^2*M.k^2 - 8*M.E^2 + 8*M.E*M.e*M.e' + 16*M.E*M.e - 16*M.E*M.e'
        - 8*M.E*M.k^2 - 32*M.E + 8*M.e*M.e' + 16*M.e - 16*M.e' + (M.a ^ 2 * M.t ^ 2)*(8*M.E^2
        + 32*M.E - 8*M.e*M.e' + 16*M.e - 16*M.e' + 8*M.k^2 + 64)
        + (M.b ^ 2 * M.t ^ 2)*(8*M.E^2 - 32*M.E - 8*M.e*M.e' + 16*M.e - 16*M.e' + 8*M.k^2
        - 64) - 8*M.k^2 - 32 := by
  rw [← tNPJ_val M.hL]
  simp only [map_add, map_sub, map_mul, map_neg, map_pow, map_ofNat, M.ev_E, M.ev_e, M.ev_e',
      M.ev_k, M.ev_ta, M.ev_al,
    M.ev_bt]

theorem ev_cX : ev M.ht M.a M.b (cXJ M.x M.L) = 2*M.E^2*M.e*M.e' - 2*M.E^2*M.k^2 - 8*M.E^2
    + 8*M.E*M.e*M.e' - 8*M.E*M.k^2 - 32*M.E + 8*M.e*M.e' + (M.a ^ 2 * M.t ^ 2)*(8*M.E^2
        - 32*M.E - 8*M.e*M.e' + 8*M.k^2 - 64) + (M.b ^ 2 * M.t ^ 2)*(8*M.E^2 - 32*M.E
        - 8*M.e*M.e' + 8*M.k^2 - 64) - 8*M.k^2 - 32 := by
  rw [← cXJ_val M.hL]
  simp only [map_add, map_sub, map_mul, map_neg, map_pow, map_ofNat, M.ev_E, M.ev_e, M.ev_e',
      M.ev_k, M.ev_ta, M.ev_al,
    M.ev_bt]

theorem ev_ov : ev M.ht M.a M.b (ovJ M.x M.L) = M.E^2 + 4*M.E - 4*(M.a ^ 2 * M.t ^ 2)
    - 4*(M.b ^ 2 * M.t ^ 2) + 4 := by
  rw [← ovJ_val M.hL]
  simp only [map_add, map_sub, map_mul, map_neg, map_pow, map_ofNat, M.ev_E, M.ev_e, M.ev_e',
      M.ev_k, M.ev_ta, M.ev_al,
    M.ev_bt]

theorem ev_zP : ev M.ht M.a M.b (zPJ M.x M.L) = 2*M.E^2*M.e - 4*M.E^2 + 8*M.E*M.e - 16*M.E
    + 8*M.e + (M.a ^ 2 * M.t ^ 2)*(8*M.e + 16) + (M.b ^ 2 * M.t ^ 2)*(-16*M.E + 8*M.e - 16)
        + (M.b * M.t)*(-8*M.E*M.k - 16*M.k) - 16 := by
  rw [← zPJ_val M.hL]
  simp only [map_add, map_sub, map_mul, map_neg, map_pow, map_ofNat, M.ev_E, M.ev_e, M.ev_e',
      M.ev_k, M.ev_ta, M.ev_al,
    M.ev_bt]

theorem ev_zN : ev M.ht M.a M.b (zNJ M.x M.L) = 2*M.E^2*M.e + 4*M.E^2 + 8*M.E*M.e + 16*M.E
    + 8*M.e + (M.a ^ 2 * M.t ^ 2)*(8*M.e - 16) + (M.b ^ 2 * M.t ^ 2)*(16*M.E + 8*M.e + 16)
        + (M.b * M.t)*(8*M.E*M.k + 16*M.k) + 16 := by
  rw [← zNJ_val M.hL]
  simp only [map_add, map_sub, map_mul, map_neg, map_pow, map_ofNat, M.ev_E, M.ev_e, M.ev_e',
      M.ev_k, M.ev_ta, M.ev_al,
    M.ev_bt]

theorem ev_cD : ev M.ht M.a M.b (cDJ M.x M.L) = 4*M.E^2 + 16*M.E + (M.a ^ 2 * M.t ^ 2)*(16*M.E
    + 16) + (M.b ^ 2 * M.t ^ 2)*(16*M.E + 16) + (M.b * M.t)*(8*M.E*M.k + 16*M.k) + 16 := by
  rw [← cDJ_val M.hL]
  simp only [map_add, map_sub, map_mul, map_neg, map_pow, map_ofNat, M.ev_E, M.ev_e, M.ev_e',
      M.ev_k, M.ev_ta, M.ev_al,
    M.ev_bt]

theorem ev_mP : ev M.ht M.a M.b (mPJ M.x M.L) = 2*M.E^3*M.e - 4*M.E^3 + 4*M.E^2*M.e - 8*M.E^2
    - 8*M.E*M.e + 16*M.E - 16*M.e + (M.a ^ 2 * M.t ^ 2)*(-8*M.E*M.e - 48*M.E - 16*M.e - 96)
        + (M.b ^ 2 * M.t ^ 2)*(8*M.E^2 - 8*M.E*M.e + 16*M.E - 16*M.e)
        + (M.b * M.t)*(4*M.E^2*M.k + 32*M.E*M.k + 48*M.k) + 32 := by
  rw [← mPJ_val M.hL]
  simp only [map_add, map_sub, map_mul, map_neg, map_pow, map_ofNat, M.ev_E, M.ev_e, M.ev_e',
      M.ev_k, M.ev_ta, M.ev_al,
    M.ev_bt]

theorem ev_mN : ev M.ht M.a M.b (mNJ M.x M.L) = 2*M.E^3*M.e + 4*M.E^3 + 4*M.E^2*M.e + 8*M.E^2
    - 8*M.E*M.e - 16*M.E - 16*M.e + (M.a ^ 2 * M.t ^ 2)*(-8*M.E*M.e + 48*M.E - 16*M.e + 96)
        + (M.b ^ 2 * M.t ^ 2)*(-8*M.E^2 - 8*M.E*M.e - 16*M.E - 16*M.e)
        + (M.b * M.t)*(-4*M.E^2*M.k - 32*M.E*M.k - 48*M.k) - 32 := by
  rw [← mNJ_val M.hL]
  simp only [map_add, map_sub, map_mul, map_neg, map_pow, map_ofNat, M.ev_E, M.ev_e, M.ev_e',
      M.ev_k, M.ev_ta, M.ev_al,
    M.ev_bt]

theorem ev_nD : ev M.ht M.a M.b (nDJ M.x M.L) = 4*M.E^3 + 8*M.E^2 - 16*M.E
    + (M.a ^ 2 * M.t ^ 2)*(-8*M.E^2 - 16*M.E) + (M.b ^ 2 * M.t ^ 2)*(-8*M.E^2 - 16*M.E)
        + (M.b * M.t)*(-4*M.E^2*M.k - 32*M.E*M.k - 48*M.k) - 32 := by
  rw [← nDJ_val M.hL]
  simp only [map_add, map_sub, map_mul, map_neg, map_pow, map_ofNat, M.ev_E, M.ev_e, M.ev_e',
      M.ev_k, M.ev_ta, M.ev_al,
    M.ev_bt]

theorem ev_fb : ev M.ht M.a M.b (fbJ M.x M.L) = M.E^3 + 2*M.E^2 - 4*M.E
    + (M.a ^ 2 * M.t ^ 2)*(12*M.E + 24) + (M.b ^ 2 * M.t ^ 2)*(12*M.E + 24) - 8 := by
  rw [← fbJ_val M.hL]
  simp only [map_add, map_sub, map_mul, map_neg, map_pow, map_ofNat, M.ev_E, M.ev_e, M.ev_e',
      M.ev_k, M.ev_ta, M.ev_al,
    M.ev_bt]

theorem ev_fx : ev M.ht M.a M.b (fxJ M.x M.L) = (M.a ^ 2 * M.t ^ 2)*(-4*M.E^2 - 32*M.E - 48) := by
  rw [← fxJ_val M.hL]
  simp only [map_add, map_sub, map_mul, map_neg, map_pow, map_ofNat, M.ev_E, M.ev_e, M.ev_e',
      M.ev_k, M.ev_ta, M.ev_al,
    M.ev_bt]

theorem ev_fz : ev M.ht M.a M.b (fzJ M.x M.L) = (M.b ^ 2 * M.t ^ 2)*(-4*M.E^2 - 32*M.E - 48) := by
  rw [← fzJ_val M.hL]
  simp only [map_add, map_sub, map_mul, map_neg, map_pow, map_ofNat, M.ev_E, M.ev_e, M.ev_e',
      M.ev_k, M.ev_ta, M.ev_al,
    M.ev_bt]

theorem ev_bb : ev M.ht M.a M.b (bbJ M.x M.L) = M.E^2 + 4*M.E - 4*(M.a ^ 2 * M.t ^ 2)
    - 4*(M.b ^ 2 * M.t ^ 2) + 4 := by
  rw [← bbJ_val M.hL]
  simp only [map_add, map_sub, map_mul, map_neg, map_pow, map_ofNat, M.ev_E, M.ev_e, M.ev_e',
      M.ev_k, M.ev_ta, M.ev_al,
    M.ev_bt]

theorem ev_xx : ev M.ht M.a M.b (xxJ M.x M.L) = (M.a ^ 2 * M.t ^ 2)*(8*M.E + 16) := by
  rw [← xxJ_val M.hL]
  simp only [map_add, map_sub, map_mul, map_neg, map_pow, map_ofNat, M.ev_E, M.ev_e, M.ev_e',
      M.ev_k, M.ev_ta, M.ev_al,
    M.ev_bt]

theorem ev_zz : ev M.ht M.a M.b (zzJ M.x M.L) = (M.b ^ 2 * M.t ^ 2)*(8*M.E + 16) := by
  rw [← zzJ_val M.hL]
  simp only [map_add, map_sub, map_mul, map_neg, map_pow, map_ofNat, M.ev_E, M.ev_e, M.ev_e',
      M.ev_k, M.ev_ta, M.ev_al,
    M.ev_bt]

theorem vertex_eq : M.vertex = ev M.ht M.a M.b (vT M.x M.L) := by
  rw [← vT_val M.hL, ← v1_val M.hL, ← v2_val M.hL, ← v3_val M.hL, ← v4_val M.hL, ← cm_val M.hL]
  simp only [map_add, map_sub, map_mul, map_neg, map_ofNat, M.ev_dp, M.ev_dp', M.ev_dm,
      M.ev_dm', M.ev_s, M.ev_j, M.ev_j',
    M.ev_nu, M.ev_ik, M.ev_tPP, M.ev_tNN, M.ev_tPN, M.ev_tNP]
  simp only [vertex, u, u', P, P', tPP_tr M.ht, tNN_tr M.ht, tPN_tr M.ht, tNP_tr M.ht, M.spin]
  ring

theorem vertexC_eq : M.vertexC = ev M.ht M.a M.b (vC M.x M.L) := by
  rw [← vC_val M.hL, ← cm_val M.hL]
  simp only [map_add, map_sub, map_mul, map_neg, map_ofNat, M.ev_s, M.ev_j, M.ev_j', M.ev_nu,
      M.ev_ik, M.ev_cX]
  simp only [vertexC, u, u', P, P', cX_tr M.ht, M.spin]
  ring

theorem norm_eq : M.norm = ev M.ht M.a M.b (zd M.x M.L) := by
  rw [← zd_val M.hL, ← jn_val M.hL]
  simp only [map_add, map_sub, map_mul, map_neg, map_ofNat, M.ev_dp, M.ev_dm, M.ev_j, M.ev_nu,
      M.ev_ik, M.ev_zP, M.ev_zN]
  simp only [norm, u, P, zP_tr, zN_tr, M.spin]
  ring

/-- A constant expansion. -/
theorem ev_dmass : ev M.ht M.a M.b (dmass M.x M.L) = (dmass M.x M.L).c0 := by
  rw [ev_apply]; simp only [dmass]; ring
theorem ev_mx : ev M.ht M.a M.b (mx M.x M.L) = (mx M.x M.L).c0 := by
  rw [ev_apply]; simp only [mx]; ring
theorem ev_mz : ev M.ht M.a M.b (mz M.x M.L) = (mz M.x M.L).c0 := by
  rw [ev_apply]; simp only [mz]; ring

theorem mix_eq : M.mix = ev M.ht M.a M.b (wm M.x M.L) := by
  rw [← wm_val M.hL, ← w1_val M.hL, ← w2_val M.hL, ← w3_val M.hL]
  simp only [map_add, map_sub, map_mul, map_neg, map_ofNat, M.ev_dp, M.ev_dm, M.ev_j, M.ev_jE,
      M.ev_nu, M.ev_ik, M.ev_mP, M.ev_mN,
    M.ev_nD, M.ev_fb, M.ev_fx, M.ev_fz, M.ev_dmass, M.ev_mx, M.ev_mz]
  simp only [mix, self, massOp, u, u', P, mP_tr M.ht, mN_tr M.ht, nD_tr M.ht, fb_tr,
    fx_tr M.ht, fz_tr M.ht, M.spin]
  ring

/-- **The free electron keeps its energy** to second order in its momentum,
    up to a term odd in the photon
direction (`b ↦ −b`). -/
theorem free_electron :
    (M.self M.u - M.massOp M.u) * M.nu = (lin M.x M.L).c1 * (M.b * M.t) := by
  have h := congrArg (ev M.ht M.a M.b) (free_jet M.hL)
  rw [← k1_val M.hL, ← k2_val M.hL, ← k3_val M.hL, ← jn_val M.hL,
    ev_apply M.ht M.a M.b (lin M.x M.L)] at h
  simp only [map_add, map_sub, map_mul, map_neg, map_ofNat, M.ev_dp, M.ev_dm, M.ev_j, M.ev_nu,
      M.ev_ik, M.ev_zP, M.ev_zN,
    M.ev_cD, M.ev_bb, M.ev_xx, M.ev_zz, M.ev_dmass, M.ev_mx, M.ev_mz] at h
  simp only [self, massOp, u, P, zP_tr, zN_tr, cD_tr, bb_tr, xx_tr, zz_tr, M.spin]
  simp only [lin] at h ⊢
  linear_combination h

/-- **The sum over states for one photon momentum.** -/
theorem mode_sum :
    M.twiceTotal
      = 2 * (((slope M.x M.L).ca * M.a ^ 2 + (slope M.x M.L).cb * M.b ^ 2) * M.t ^ 2) := by
  have h := congrArg (ev M.ht M.a M.b) (sum_jet M.hL)
  rw [← zw_val M.hL] at h
  simp only [map_add, map_sub, map_mul, map_ofNat, ← M.vertex_eq, ← M.vertexC_eq,
      ← M.mix_eq, ← M.norm_eq, M.ev_ov, M.ev_nu] at h
  have hm : ev M.ht M.a M.b (wm M.x M.L).flip = M.swap.mix := by
    rw [← M.ev_swap]; exact M.swap.mix_eq.symm
  have hn : ev M.ht M.a M.b (zd M.x M.L).flip = M.swap.norm := by
    rw [← M.ev_swap]; exact M.swap.norm_eq.symm
  rw [hm, hn, ev_apply M.ht M.a M.b (slope M.x M.L)] at h
  simp only [twiceTotal, u, u', ov_tr, M.spin]
  simp only [slope] at h ⊢
  linear_combination h

end Mode

end QOU.Observations.LambRealStateSum
