import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The interacting pressure of an electron–positron pair on one site plus one

Ref: `ex:electron-pair-pressure` (`brings-surface/electron-pair-pressure.md`);
`prop:interacting-quantum-pressure`, `def:quantum-pressure`.

Ring-first, no division. Two sites `x` (the region) and `v` (the added site) carry a symmetric
kernel `G` with entries `a = G(x,x)`, `d = G(v,v)`, `c = G(x,v) = G(v,x)` in a commutative ring
`R`. The knot states are `e⁻` (charge `−1`, weight `wm`) and `e⁺` (charge `+1`, weight `wp`)
in a commutative ring `S`, with second divided powers `gm`, `gp` (`wm² = 2 gm`, `wp² = 2 gp`).
The Boltzmann series is any `B : R → S` with `B 0 = 1`; it is used only at the pair energies.

* `pairEnergy_kernel`: the pair energy `Σ J G J = J_x² a + 2 J_x J_v c + J_v² d`.
* `Zx`, `Zxv`: the two-knot partition functions of the interacting pressure on `{x}` and on
  `{x, v}`, summed over the multisets of two labels in `sites × {e⁻, e⁺}`.
* `volume_defect`: `Zxv − 4 Zx = Γ (B(4d) − 3B(4a) + 2B(a + d + 2c)) + 2 wm wp (B(a + d − 2c) − 1)`
  with `Γ = gm + gp`; `volume_defect_free`: it is `0` when `B ≡ 1`, the ideal-gas volume step
  `|U|^N Z(U') = |U'|^N Z(U)` at `N = 2`, `|U| = 1`, `|U'| = 2`.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.ElectronPairPressure

variable {R : Type*} [CommRing R]

/-- The symmetric kernel on `{x, v}` (index `0 = x`, `1 = v`). -/
def kernel (a c d : R) : Fin 2 → Fin 2 → R := ![![a, c], ![c, d]]

/-- The pair energy `Σ_{y,z} J_y G_{yz} J_z` of a source `J`. -/
def pairEnergy (G : Fin 2 → Fin 2 → R) (J : Fin 2 → R) : R :=
  ∑ y, ∑ z, J y * G y z * J z

/-- The pair energy of a source `(J_x, J_v)`, expanded. -/
theorem pairEnergy_kernel (a c d jx jv : R) :
    pairEnergy (kernel a c d) ![jx, jv] = jx * jx * a + 2 * (jx * jv) * c + jv * jv * d := by
  simp [pairEnergy, kernel, Fin.sum_univ_two]; ring

variable {S : Type*} [CommRing S]

/-- Two knots on `{x}`: `e⁻e⁻` (source `−2`), `e⁺e⁺` (`+2`), `e⁻e⁺` (`0`); the weight of a
doubled state is its second divided power. -/
def Zx (B : R → S) (a : R) (wm wp gm gp : S) : S :=
  gm * B (a * (-2) * (-2)) + gp * B (a * 2 * 2) + wm * wp * B (a * 0 * 0)

/-- Two knots on `{x, v}`: the ten multisets of two labels in `{x, v} × {e⁻, e⁺}`, each weighted
by `B` of the pair energy of its source `(J_x, J_v)`. -/
def Zxv (B : R → S) (a c d : R) (wm wp gm gp : S) : S :=
  let E := fun jx jv : R => pairEnergy (kernel a c d) ![jx, jv]
  gm * B (E (-2) 0) + gp * B (E 2 0) + gm * B (E 0 (-2)) + gp * B (E 0 2)
    + wm * wp * B (E 0 0) + wm * wp * B (E 0 0)
    + wm * wm * B (E (-1) (-1)) + wp * wp * B (E 1 1)
    + wm * wp * B (E (-1) 1) + wm * wp * B (E 1 (-1))

/-- The volume-step defect of the pair. -/
theorem volume_defect (B : R → S) (hB : B 0 = 1) (a c d : R) (wm wp gm gp : S)
    (hm : wm * wm = 2 * gm) (hp : wp * wp = 2 * gp) :
    Zxv B a c d wm wp gm gp - 4 * Zx B a wm wp gm gp
      = (gm + gp) * (B (4 * d) - 3 * B (4 * a) + 2 * B (a + d + 2 * c))
        + 2 * (wm * wp) * (B (a + d - 2 * c) - 1) := by
  simp only [Zxv, Zx, pairEnergy_kernel]
  have e1 : (-2 : R) * -2 * a + 2 * (-2 * 0) * c + 0 * 0 * d = 4 * a := by ring
  have e2 : (2 : R) * 2 * a + 2 * (2 * 0) * c + 0 * 0 * d = 4 * a := by ring
  have e3 : (0 : R) * 0 * a + 2 * (0 * -2) * c + -2 * -2 * d = 4 * d := by ring
  have e4 : (0 : R) * 0 * a + 2 * (0 * 2) * c + 2 * 2 * d = 4 * d := by ring
  have e5 : (0 : R) * 0 * a + 2 * (0 * 0) * c + 0 * 0 * d = 0 := by ring
  have e6 : (-1 : R) * -1 * a + 2 * (-1 * -1) * c + -1 * -1 * d = a + d + 2 * c := by ring
  have e7 : (1 : R) * 1 * a + 2 * (1 * 1) * c + 1 * 1 * d = a + d + 2 * c := by ring
  have e8 : (-1 : R) * -1 * a + 2 * (-1 * 1) * c + 1 * 1 * d = a + d - 2 * c := by ring
  have e9 : (1 : R) * 1 * a + 2 * (1 * -1) * c + -1 * -1 * d = a + d - 2 * c := by ring
  have f1 : a * -2 * -2 = 4 * a := by ring
  have f2 : a * 2 * 2 = 4 * a := by ring
  have f3 : a * 0 * 0 = 0 := by ring
  rw [e1, e2, e3, e4, e5, e6, e7, e8, e9, f1, f2, f3, hB]
  linear_combination B (a + d + 2 * c) * hm + B (a + d + 2 * c) * hp

/-- With no interaction (`B ≡ 1`) the defect vanishes: the ideal-gas volume step. -/
theorem volume_defect_free (a c d : R) (wm wp gm gp : S)
    (hm : wm * wm = 2 * gm) (hp : wp * wp = 2 * gp) :
    Zxv (fun _ => (1 : S)) a c d wm wp gm gp - 4 * Zx (fun _ => (1 : S)) a wm wp gm gp = 0 := by
  rw [volume_defect (fun _ => (1 : S)) rfl a c d wm wp gm gp hm hp]
  ring

/-- A homogeneous network (`d = a`) with a multiplicative Boltzmann series: the defect is
`2Γ (B(2a + 2c) − B(4a)) + 2 wm wp (B(2a − 2c) − 1)`. -/
theorem volume_defect_homogeneous (B : R → S) (hB : B 0 = 1) (a c : R) (wm wp gm gp : S)
    (hm : wm * wm = 2 * gm) (hp : wp * wp = 2 * gp) :
    Zxv B a c a wm wp gm gp - 4 * Zx B a wm wp gm gp
      = 2 * (gm + gp) * (B (2 * a + 2 * c) - B (4 * a)) + 2 * (wm * wp) * (B (2 * a - 2 * c) - 1) := by
  rw [volume_defect B hB a c a wm wp gm gp hm hp]
  have h1 : a + a + 2 * c = 2 * a + 2 * c := by ring
  have h2 : a + a - 2 * c = 2 * a - 2 * c := by ring
  rw [h1, h2]
  ring

end QOU.FluidDynamics.ElectronPairPressure
