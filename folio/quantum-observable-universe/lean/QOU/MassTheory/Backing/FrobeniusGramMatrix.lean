import HeckeTemperleyLieb.MarkovTraceOnHecke
import HeckeTemperleyLieb.HeckeH3GramNondegeneracy
import MathlibExt.DetFin
import Mathlib.LinearAlgebra.Matrix.Adjugate
import Mathlib.LinearAlgebra.Matrix.Symmetric
import Mathlib.Tactic.FinCases

/-!
# `prop:frobenius-gram-matrix`

With `H₃(q)` the normal-form algebra of
`HeckeTemperleyLieb.MarkovTraceOnHecke` (product `mulNF h`, basis
`1, σ₀, σ₁, L, L', e⁻`) and `trM z h` its Markov trace, this file proves, over any
commutative ring:

1. the Gram matrix `G i j = trM(bᵢ · bⱼ)` is, entry for entry, the matrix of
   the statement (with `e = hz² + z`, `g₁₅, g₃₄, g₃₅, g₅₅` as displayed; the
   matrix is invariant under exchanging `L₊ ↔ L₋`, so the order of those two
   basis elements does not matter), for arbitrary `h, z`; hence it is symmetric;
2. `det G = −(z² − hz − 1)⁵ · ((h² + 4)z² − (h³ + 4h)z − 1)` (`gram_det`), and its
   form in `q` for `h = q − q⁻¹` (`gram_det_q`);
3. at the Markov parameter `(q² + 1) z = q³`, `h = q − q⁻¹`, the vector
   `(−q³, q², q², −q, −q, 1)` is in the kernel of `G`, so `det G = 0`, and the
   leading `5 × 5` minor has the cleared determinant
   `(q² + 1)¹⁰ det G₅ = −(q⁴ + 1)(q² − q + 1)⁴(q² + q + 1)⁴` (`leadingMinor_det`),
   strictly negative over an ordered ring (`leadingMinor_det_neg`);
4. the untwisted pairing is negative on `L₊ − L₋` there (`untwisted_neg`).

Ring-first, no fractions: `q⁻¹` is a unit witness `qi`, and `z = q³/(q² + 1)` is the
relation `(q² + 1) z = q³`. The reductions modulo these relations are explicit
`linear_combination` certificates.

The characteristic polynomials are proved in `BraidKnotOctonion/ThreeStrandGramSpectrum.lean`;
the decimal spectrum at `q₀` is an evaluation; see `rem:frobenius-gram-matrix-spectra`.
-/

namespace QOU.MassTheory.Backing.FrobeniusGramMatrix

open Matrix QOU.Machinery.H3

variable {R : Type*} [CommRing R]

/-- The normal-form basis vectors `bᵢ`. -/
def nfBasis : Fin 6 → Fin 6 → R :=
  ![![1, 0, 0, 0, 0, 0], ![0, 1, 0, 0, 0, 0], ![0, 0, 1, 0, 0, 0],
    ![0, 0, 0, 1, 0, 0], ![0, 0, 0, 0, 1, 0], ![0, 0, 0, 0, 0, 1]]

/-- The Gram matrix of the Markov trace on the normal-form basis, computed in the
algebra. -/
def gram (z h : R) : Matrix (Fin 6) (Fin 6) R :=
  Matrix.of fun i j => trM z h (mulNF h (nfBasis i) (nfBasis j))

/-- The matrix displayed in the statement. -/
def stated (z h : R) : Matrix (Fin 6) (Fin 6) R :=
  let e := h * z ^ 2 + z
  let g15 := h * e + z ^ 2
  let g34 := h * e + h * z + 1
  let g35 := h ^ 2 * e + 2 * h * z ^ 2 + z
  let g55 := (h ^ 3 + h) * e + 2 * h ^ 2 * z ^ 2 + 2 * h * z + 1
  !![1, z, z, z ^ 2, z ^ 2, e;
     z, h * z + 1, z ^ 2, e, e, g15;
     z, z ^ 2, h * z + 1, e, e, g15;
     z ^ 2, e, e, g15, g34, g35;
     z ^ 2, e, e, g34, g15, g35;
     e, g15, g15, g35, g35, g55]

set_option maxHeartbeats 2000000 in
theorem gram_eq_stated (z h : R) : gram z h = stated z h := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [gram, stated, nfBasis, trM, TRM, mulNF, mulσ₀, mulσ₁, Fin.sum_univ_six] <;> ring

/-- **Partial `prop:frobenius-gram-matrix`.** The Gram matrix of `trM` on `H₃(q)`
is the stated symmetric matrix, and at the Markov parameter `z = q²/[2]` it has
the kernel vector `(−q³, q², q², −q, −q, 1)`, so its determinant vanishes. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-theory/frobenius-gram-matrix.md
theorem frobenius_gram_partial (q qi u : R) (hq : q * qi = 1) (hu : (q + qi) * u = 1) :
    (∀ z h : R, gram z h = stated z h ∧ Matrix.IsSymm (gram z h)) ∧
    gram (q ^ 2 * u) (q - qi) *ᵥ ![-q ^ 3, q ^ 2, q ^ 2, -q, -q, 1] = 0 ∧
    (gram (q ^ 2 * u) (q - qi)).det = 0 := by
  have hker : gram (q ^ 2 * u) (q - qi) *ᵥ ![-q ^ 3, q ^ 2, q ^ 2, -q, -q, 1] = 0 := by
    rw [gram_eq_stated]
    ext i
    fin_cases i <;>
      simp [stated, Matrix.mulVec, dotProduct, Fin.sum_univ_six] <;> grind
  refine ⟨fun z h => ⟨gram_eq_stated z h, ?_⟩, hker, ?_⟩
  · rw [gram_eq_stated]
    ext i j
    fin_cases i <;> fin_cases j <;> rfl
  · have h1 := congrArg (fun w => (adjugate (gram (q ^ 2 * u) (q - qi))) *ᵥ w) hker
    simp only [mulVec_mulVec, adjugate_mul, mulVec_zero] at h1
    have h5 := congrFun h1 5
    simpa [Matrix.smul_mulVec, Matrix.one_mulVec] using h5

/-- `gram` is the Gram matrix `QOU.Machinery.H3.gramMatrix` of the Markov pairing. -/
theorem gram_eq_gramMatrix (z h : R) : gram z h = QOU.Machinery.H3.gramMatrix z h := by
  rw [gram_eq_stated]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [stated, QOU.Machinery.H3.gramMatrix] <;> ring

/-- The determinant of the Gram matrix, for arbitrary `z, h`:
`det G = −(z² − hz − 1)⁵ · ((h² + 4)z² − (h³ + 4h)z − 1)`. -/
theorem gram_det (z h : R) :
    (gram z h).det = -(z ^ 2 - h * z - 1) ^ 5 *
      ((h ^ 2 + 4) * z ^ 2 - (h ^ 3 + 4 * h) * z - 1) := by
  rw [gram_eq_gramMatrix]
  exact QOU.Machinery.H3.gramMatrix_det z h

/-- The leading `5 × 5` principal minor of the Gram matrix: the pairing on the
span of `1, σ₀, σ₁, L₊, L₋`. -/
def leadingMinor (z h : R) : Matrix (Fin 5) (Fin 5) R :=
  (gram z h).submatrix Fin.castSucc Fin.castSucc

set_option maxHeartbeats 16000000 in
/-- At the Markov parameter `(q² + 1) z = q³`, `h = q − q⁻¹`, the leading minor
has the cleared determinant `(q² + 1)¹⁰ · det = −(q⁴ + 1)(q² − q + 1)⁴(q² + q + 1)⁴`. -/
theorem leadingMinor_det (q qi z : R) (hq : q * qi = 1) (hz : (q ^ 2 + 1) * z = q ^ 3) :
    (q ^ 2 + 1) ^ 10 * (leadingMinor z (q - qi)).det =
      -(q ^ 4 + 1) * (q ^ 2 - q + 1) ^ 4 * (q ^ 2 + q + 1) ^ 4 := by
  have hz' : q * z + qi * z = q ^ 2 := by
    linear_combination qi * hz - (q * z - q ^ 2) * hq
  simp only [leadingMinor, gram_eq_stated]
  rw [Matrix.det_fin_five]
  simp only [stated, Matrix.submatrix_apply, Matrix.of_apply, Fin.castSucc_zero,
    Fin.castSucc_one, Fin.reduceCastSucc, Matrix.cons_val', Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val, Matrix.empty_val', Matrix.cons_val_fin_one]
  linear_combination (2*q^28 - 18*q^27*z + 2*q^26*qi*z + 72*q^26*z^2 + 11*q^26 - 16*q^25*qi*z^2 - 168*q^25*z^3 - 117*q^25*z + 2*q^24*qi^2*z^2 + 56*q^24*qi*z^3 + 11*q^24*qi*z + 252*q^24*z^4 + 531*q^24*z^2 + 16*q^24 - 14*q^23*qi^2*z^3 - 112*q^23*qi*z^4 - 106*q^23*qi*z^2 - 250*q^23*z^5 - 1365*q^23*z^3 - 260*q^23*z + 2*q^22*qi^3*z^3 + 42*q^22*qi^2*z^4 + 11*q^22*qi^2*z^2 + 130*q^22*qi*z^5 + 425*q^22*qi*z^3 + 16*q^22*qi*z + 160*q^22*z^6 + 2214*q^22*z^4 + 1510*q^22*z^2 - 19*q^22 - 12*q^21*qi^3*z^4 - 50*q^21*qi^2*z^5 - 95*q^21*qi^2*z^3 - 80*q^21*qi*z^6 - 976*q^21*qi*z^4 - 244*q^21*qi*z^2 - 60*q^21*z^7 - 2338*q^21*z^5 - 4554*q^21*z^3 - 83*q^21*z + 2*q^20*qi^4*z^4 + 10*q^20*qi^3*z^5 + 11*q^20*qi^3*z^3 + 20*q^20*qi^2*z^6 + 384*q^20*qi^2*z^4 + 16*q^20*qi^2*z^2 + 20*q^20*qi*z^7 + 1246*q^20*qi*z^5 + 1218*q^20*qi*z^3 - 19*q^20*qi*z + 10*q^20*z^8 + 1564*q^20*z^6 + 8328*q^20*z^4 + 1707*q^20*z^2 - 74*q^20 - 120*q^19*qi^3*z^4 - 500*q^19*qi^2*z^5 - 180*q^19*qi^2*z^3 - 800*q^19*qi*z^6 - 3600*q^19*qi*z^4 - 130*q^19*qi*z^2 - 600*q^19*z^7 - 9630*q^19*z^5 - 7425*q^19*z^3 + 600*q^19*z + 20*q^18*qi^4*z^4 + 100*q^18*qi^3*z^5 + 200*q^18*qi^2*z^6 + 1530*q^18*qi^2*z^4 - 5*q^18*qi^2*z^2 + 200*q^18*qi*z^7 + 5310*q^18*qi*z^5 + 1125*q^18*qi*z^3 - 80*q^18*qi*z + 100*q^18*z^8 + 6840*q^18*z^6 + 16950*q^18*z^4 - 640*q^18*z^2 - 36*q^18 - 540*q^17*qi^3*z^4 - 2250*q^17*qi^2*z^5 + 345*q^17*qi^2*z^3 - 3600*q^17*qi*z^6 - 6960*q^17*qi*z^4 + 240*q^17*qi*z^2 - 2700*q^17*z^7 - 22710*q^17*z^5 - 3960*q^17*z^3 + 984*q^17*z + 90*q^16*qi^4*z^4 + 450*q^16*qi^3*z^5 - 165*q^16*qi^3*z^3 + 900*q^16*qi^2*z^6 + 3420*q^16*qi^2*z^4 + 60*q^16*qi^2*z^2 + 900*q^16*qi*z^7 + 13170*q^16*qi*z^5 - 2280*q^16*qi*z^3 - 96*q^16*qi*z + 450*q^16*z^8 + 17580*q^16*z^6 + 18360*q^16*z^4 - 3606*q^16*z^2 + 102*q^16 - 1440*q^15*qi^3*z^4 - 6000*q^15*qi^2*z^5 + 2460*q^15*qi^2*z^3 - 9600*q^15*qi*z^6 - 6240*q^15*qi*z^4 - 372*q^15*qi*z^2 - 7200*q^15*z^7 - 33060*q^15*z^5 + 6534*q^15*z^3 + 336*q^15*z + 240*q^14*qi^4*z^4 + 1200*q^14*qi^3*z^5 - 660*q^14*qi^3*z^3 + 2400*q^14*qi^2*z^6 + 4500*q^14*qi^2*z^4 + 534*q^14*qi^2*z^2 + 2400*q^14*qi*z^7 + 20820*q^14*qi*z^5 - 8478*q^14*qi*z^3 - 168*q^14*qi*z + 1200*q^14*z^8 + 29280*q^14*z^6 + 5004*q^14*z^4 - 2268*q^14*z^2 + 162*q^14 - 2520*q^13*qi^3*z^4 - 10500*q^13*qi^2*z^5 + 5922*q^13*qi^2*z^3 - 16800*q^13*qi*z^6 + 2016*q^13*qi*z^4 - 3192*q^13*qi*z^2 - 12600*q^13*z^7 - 28980*q^13*z^5 + 13860*q^13*z^3 - 270*q^13*z + 420*q^12*qi^4*z^4 + 2100*q^12*qi^3*z^5 - 1386*q^12*qi^3*z^3 + 4200*q^12*qi^2*z^6 + 3024*q^12*qi^2*z^4 + 1512*q^12*qi^2*z^2 + 4200*q^12*qi*z^7 + 21420*q^12*qi*z^5 - 12180*q^12*qi*z^3 - 558*q^12*qi*z + 2100*q^12*z^8 + 32760*q^12*z^6 - 14112*q^12*z^4 + 3390*q^12*z^2 + 102*q^12 - 3024*q^11*qi^3*z^4 - 12600*q^11*qi^2*z^5 + 8400*q^11*qi^2*z^3 - 20160*q^11*qi*z^6 + 12768*q^11*qi*z^4 - 6708*q^11*qi*z^2 - 15120*q^11*z^7 - 11676*q^11*z^5 + 9702*q^11*z^3 + 534*q^11*z + 504*q^10*qi^4*z^4 + 2520*q^10*qi^3*z^5 - 1848*q^10*qi^3*z^3 + 5040*q^10*qi^2*z^6 - 252*q^10*qi^2*z^4 + 2382*q^10*qi^2*z^2 + 5040*q^10*qi*z^7 + 13692*q^10*qi*z^5 - 9534*q^10*qi*z^3 - 1158*q^10*qi*z + 2520*q^10*z^8 + 24528*q^10*z^6 - 21924*q^10*z^4 + 7104*q^10*z^2 + 107*q^10 - 2520*q^9*qi^3*z^4 - 10500*q^9*qi^2*z^5 + 7770*q^9*qi^2*z^3 - 16800*q^9*qi*z^6 + 16800*q^9*qi*z^4 - 7680*q^9*qi*z^2 - 12600*q^9*z^7 + 4020*q^9*z^5 + 1875*q^9*z + 420*q^8*qi^4*z^4 + 2100*q^8*qi^3*z^5 - 1650*q^8*qi^3*z^3 + 4200*q^8*qi^2*z^6 - 2520*q^8*qi^2*z^4 + 2370*q^8*qi^2*z^2 + 4200*q^8*qi*z^7 + 4260*q^8*qi*z^5 - 3600*q^8*qi*z^3 - 1405*q^8*qi*z + 2100*q^8*z^8 + 11640*q^8*z^6 - 15300*q^8*z^4 + 5535*q^8*z^2 + 212*q^8 - 1440*q^7*qi^3*z^4 - 6000*q^7*qi^2*z^5 + 4770*q^7*qi^2*z^3 - 9600*q^7*qi*z^6 + 12240*q^7*qi*z^4 - 5410*q^7*qi*z^2 - 7200*q^7*z^7 + 8190*q^7*z^5 - 4785*q^7*z^3 + 2052*q^7*z + 240*q^6*qi^4*z^4 + 1200*q^6*qi^3*z^5 - 990*q^6*qi^3*z^3 + 2400*q^6*qi^2*z^6 - 2430*q^6*qi^2*z^4 + 1535*q^6*qi^2*z^2 + 2400*q^6*qi*z^7 - 630*q^6*qi*z^5 + 245*q^6*qi*z^3 - 1048*q^6*qi*z + 1200*q^6*z^8 + 2880*q^6*z^6 - 5490*q^6*z^4 + 2022*q^6*z^2 + 241*q^6 - 540*q^5*qi^3*z^4 - 2250*q^5*qi^2*z^5 + 1885*q^5*qi^2*z^3 - 3600*q^5*qi*z^6 + 5360*q^5*qi*z^4 - 2356*q^5*qi*z^2 - 2700*q^5*z^7 + 4790*q^5*z^5 - 3498*q^5*z^3 + 1153*q^5*z + 90*q^4*qi^4*z^4 + 450*q^4*qi^3*z^5 - 385*q^4*qi^3*z^3 + 900*q^4*qi^2*z^6 - 1200*q^4*qi^2*z^4 + 632*q^4*qi^2*z^2 + 900*q^4*qi*z^7 - 1130*q^4*qi*z^5 + 866*q^4*qi*z^3 - 479*q^4*qi*z + 450*q^4*z^8 - 20*q^4*z^6 - 648*q^4*z^4 + 151*q^4*z^2 + 146*q^4 - 120*q^3*qi^3*z^4 - 500*q^3*qi^2*z^5 + 436*q^3*qi^2*z^3 - 800*q^3*qi*z^6 + 1328*q^3*qi*z^4 - 586*q^3*qi*z^2 - 600*q^3*z^7 + 1370*q^3*z^5 - 1125*q^3*z^3 + 340*q^3*z + 20*q^2*qi^4*z^4 + 100*q^2*qi^3*z^5 - 88*q^2*qi^3*z^3 + 200*q^2*qi^2*z^6 - 318*q^2*qi^2*z^4 + 151*q^2*qi^2*z^2 + 200*q^2*qi*z^7 - 410*q^2*qi*z^5 + 345*q^2*qi*z^3 - 124*q^2*qi*z + 100*q^2*z^8 - 200*q^2*z^6 + 174*q^2*z^4 - 120*q^2*z^2 + 46*q^2 - 12*q*qi^3*z^4 - 50*q*qi^2*z^5 + 45*q*qi^2*z^3 - 80*q*qi*z^6 + 144*q*qi*z^4 - 64*q*qi*z^2 - 60*q*z^7 + 162*q*z^5 - 144*q*z^3 + 42*q*z + 2*qi^4*z^4 + 10*qi^3*z^5 - 9*qi^3*z^3 + 20*qi^2*z^6 - 36*qi^2*z^4 + 16*qi^2*z^2 + 20*qi*z^7 - 54*qi*z^5 + 48*qi*z^3 - 14*qi*z + 10*z^8 - 36*z^6 + 48*z^4 - 28*z^2 + 6) * hz' + (0) * hq + (-2*q^27 + 18*q^26*z - 72*q^25*z^2 - 11*q^25 + 168*q^24*z^3 + 115*q^24*z - 252*q^23*z^4 - 515*q^23*z^2 - 16*q^23 + 252*q^22*z^5 + 1309*q^22*z^3 + 249*q^22*z - 168*q^21*z^6 - 2093*q^21*z^4 - 1406*q^21*z^2 + 19*q^21 + 72*q^20*z^7 + 2191*q^20*z^5 + 4159*q^20*z^3 + 67*q^20*z - 18*q^19*z^8 - 1505*q^19*z^6 - 7372*q^19*z^4 - 1460*q^19*z^2 + 74*q^19 + 2*q^18*z^9 + 655*q^18*z^7 + 8271*q^18*z^5 + 6398*q^18*z^3 - 575*q^18*z - 164*q^17*z^8 - 5934*q^17*z^6 - 13879*q^17*z^4 + 866*q^17*z^2 + 36*q^17 + 18*q^16*z^9 + 2641*q^16*z^7 + 17509*q^16*z^5 + 3166*q^16*z^3 - 850*q^16*z - 664*q^15*z^8 - 13440*q^15*z^6 - 13696*q^15*z^4 + 3735*q^15*z^2 - 96*q^15 + 72*q^14*z^9 + 6186*q^14*z^7 + 22105*q^14*z^5 - 4879*q^14*z^3 - 24*q^14*z - 1568*q^13*z^8 - 19066*q^13*z^6 - 3423*q^13*z^4 + 3140*q^13*z^2 - 128*q^13 + 168*q^12*z^9 + 9254*q^12*z^7 + 15569*q^12*z^5 - 9253*q^12*z^3 + 928*q^12*z - 2380*q^11*z^8 - 17166*q^11*z^6 + 7708*q^11*z^4 - 536*q^11*z^2 - 2*q^11 + 252*q^10*z^9 + 9128*q^10*z^7 + 3277*q^10*z^5 - 5556*q^10*z^3 + 698*q^10*z - 2408*q^9*z^8 - 9210*q^9*z^6 + 9551*q^9*z^4 - 2676*q^9*z^2 + 74*q^9 + 252*q^8*z^9 + 5880*q^8*z^7 - 3909*q^8*z^5 + 196*q^8*z^3 - 184*q^8*z - 1624*q^7*z^8 - 2144*q^7*z^6 + 4468*q^7*z^4 - 1718*q^7*z^2 + 8*q^7 + 168*q^6*z^9 + 2326*q^6*z^7 - 3621*q^6*z^5 + 1966*q^6*z^3 - 498*q^6*z - 704*q^5*z^8 + 450*q^5*z^6 + 452*q^5*z^4 - 232*q^5*z^2 - 60*q^5 + 72*q^4*z^9 + 466*q^4*z^7 - 1200*q^4*z^5 + 930*q^4*z^3 - 244*q^4*z - 178*q^3*z^8 + 399*q^3*z^6 - 344*q^3*z^4 + 170*q^3*z^2 - 46*q^3 + 18*q^2*z^9 + 9*q^2*z^7 - 108*q^2*z^5 + 114*q^2*z^3 - 30*q^2*z - 20*q*z^8 + 72*q*z^6 - 96*q*z^4 + 56*q*z^2 - 12*q + 2*z^9 - 9*z^7 + 16*z^5 - 14*z^3 + 6*z) * hz

/-- Over an ordered ring the leading minor is strictly negative at the Markov
parameter, so it is nonzero. -/
theorem leadingMinor_det_neg {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    (q qi z : S) (hq : q * qi = 1) (hz : (q ^ 2 + 1) * z = q ^ 3) :
    (leadingMinor z (q - qi)).det < 0 := by
  have h := leadingMinor_det q qi z hq hz
  have h1 : 0 < q ^ 4 + 1 := by positivity
  have h2 : 0 < q ^ 2 - q + 1 := by nlinarith [sq_nonneg (2 * q - 1)]
  have h3 : 0 < q ^ 2 + q + 1 := by nlinarith [sq_nonneg (2 * q + 1)]
  have h4 : 0 < (q ^ 2 + 1) ^ 10 := by positivity
  have hnum : 0 < (q ^ 4 + 1) * (q ^ 2 - q + 1) ^ 4 * (q ^ 2 + q + 1) ^ 4 := by positivity
  by_contra hc
  push_neg at hc
  have : 0 ≤ (q ^ 2 + 1) ^ 10 * (leadingMinor z (q - qi)).det := mul_nonneg h4.le hc
  nlinarith

set_option maxHeartbeats 4000000 in
/-- The determinant in `q`, for `h = q − q⁻¹`:
`q⁸ · det G = −(z − q)⁵ (qz + 1)⁵ ((q² + 1) z − q³)(q³ z + q z + 1)`. -/
theorem gram_det_q (q qi z : R) (hq : q * qi = 1) :
    q ^ 8 * (gram z (q - qi)).det =
      -(z - q) ^ 5 * (q * z + 1) ^ 5 * ((q ^ 2 + 1) * z - q ^ 3) * (q ^ 3 * z + q * z + 1) := by
  rw [gram_det]
  linear_combination (8*q^14*z^6 - 28*q^13*qi*z^6 - 42*q^13*z^7 + 35*q^13*z^5 + 56*q^12*qi^2*z^6 + 126*q^12*qi*z^7 - 105*q^12*qi*z^5 + 90*q^12*z^8 - 154*q^12*z^6 + 60*q^12*z^4 - 70*q^11*qi^3*z^6 - 210*q^11*qi^2*z^7 + 175*q^11*qi^2*z^5 - 225*q^11*qi*z^8 + 371*q^11*qi*z^6 - 150*q^11*qi*z^4 - 100*q^11*z^9 + 256*q^11*z^7 - 200*q^11*z^5 + 50*q^11*z^3 + 56*q^10*qi^4*z^6 + 210*q^10*qi^3*z^7 - 175*q^10*qi^3*z^5 + 300*q^10*qi^2*z^8 - 490*q^10*qi^2*z^6 + 200*q^10*qi^2*z^4 + 200*q^10*qi*z^9 - 470*q^10*qi*z^7 + 365*q^10*qi*z^5 - 100*q^10*qi*z^3 + 60*q^10*z^10 - 185*q^10*z^8 + 191*q^10*z^6 - 90*q^10*z^4 + 20*q^10*z^2 - 28*q^9*qi^5*z^6 - 126*q^9*qi^4*z^7 + 105*q^9*qi^4*z^5 - 225*q^9*qi^3*z^8 + 371*q^9*qi^3*z^6 - 150*q^9*qi^3*z^4 - 200*q^9*qi^2*z^9 + 470*q^9*qi^2*z^7 - 365*q^9*qi^2*z^5 + 100*q^9*qi^2*z^3 - 90*q^9*qi*z^10 + 240*q^9*qi*z^8 - 220*q^9*qi*z^6 + 110*q^9*qi*z^4 - 30*q^9*qi*z^2 - 18*q^9*z^11 + 35*q^9*z^9 + 40*q^9*z^7 - 85*q^9*z^5 + 20*q^9*z^3 + 3*q^9*z + 8*q^8*qi^6*z^6 + 42*q^8*qi^5*z^7 - 35*q^8*qi^5*z^5 + 90*q^8*qi^4*z^8 - 154*q^8*qi^4*z^6 + 60*q^8*qi^4*z^4 + 100*q^8*qi^3*z^9 - 256*q^8*qi^3*z^7 + 200*q^8*qi^3*z^5 - 50*q^8*qi^3*z^3 + 60*q^8*qi^2*z^10 - 185*q^8*qi^2*z^8 + 191*q^8*qi^2*z^6 - 90*q^8*qi^2*z^4 + 20*q^8*qi^2*z^2 + 18*q^8*qi*z^11 - 35*q^8*qi*z^9 - 40*q^8*qi*z^7 + 85*q^8*qi*z^5 - 20*q^8*qi*z^3 - 3*q^8*qi*z + 2*q^8*z^12 + 20*q^8*z^10 - 160*q^8*z^8 + 300*q^8*z^6 - 180*q^8*z^4 + 28*q^8*z^2 - q^7*qi^7*z^6 - 6*q^7*qi^6*z^7 + 5*q^7*qi^6*z^5 - 15*q^7*qi^5*z^8 + 29*q^7*qi^5*z^6 - 10*q^7*qi^5*z^4 - 20*q^7*qi^4*z^9 + 68*q^7*qi^4*z^7 - 54*q^7*qi^4*z^5 + 10*q^7*qi^4*z^3 - 15*q^7*qi^3*z^10 + 80*q^7*qi^3*z^8 - 109*q^7*qi^3*z^6 + 45*q^7*qi^3*z^4 - 5*q^7*qi^3*z^2 - 6*q^7*qi^2*z^11 + 45*q^7*qi^2*z^9 - 86*q^7*qi^2*z^7 + 50*q^7*qi^2*z^5 - 10*q^7*qi^2*z^3 + q^7*qi^2*z - q^7*qi*z^12 + 5*q^7*qi*z^10 + 15*q^7*qi*z^8 - 69*q^7*qi*z^6 + 55*q^7*qi*z^4 - 9*q^7*qi*z^2 - 6*q^7*z^11 + 70*q^7*z^9 - 220*q^7*z^7 + 235*q^7*z^5 - 80*q^7*z^3 + 6*q^7*z - q^6*qi^6*z^6 - 6*q^6*qi^5*z^7 + 5*q^6*qi^5*z^5 - 15*q^6*qi^4*z^8 + 29*q^6*qi^4*z^6 - 10*q^6*qi^4*z^4 - 20*q^6*qi^3*z^9 + 68*q^6*qi^3*z^7 - 54*q^6*qi^3*z^5 + 10*q^6*qi^3*z^3 - 15*q^6*qi^2*z^10 + 80*q^6*qi^2*z^8 - 109*q^6*qi^2*z^6 + 45*q^6*qi^2*z^4 - 5*q^6*qi^2*z^2 - 6*q^6*qi*z^11 + 45*q^6*qi*z^9 - 86*q^6*qi*z^7 + 50*q^6*qi*z^5 - 10*q^6*qi*z^3 + q^6*qi*z - q^6*z^12 + 5*q^6*z^10 + 15*q^6*z^8 - 69*q^6*z^6 + 55*q^6*z^4 - 9*q^6*z^2 - q^5*qi^5*z^6 - 6*q^5*qi^4*z^7 + 5*q^5*qi^4*z^5 - 15*q^5*qi^3*z^8 + 29*q^5*qi^3*z^6 - 10*q^5*qi^3*z^4 - 20*q^5*qi^2*z^9 + 68*q^5*qi^2*z^7 - 54*q^5*qi^2*z^5 + 10*q^5*qi^2*z^3 - 15*q^5*qi*z^10 + 80*q^5*qi*z^8 - 109*q^5*qi*z^6 + 45*q^5*qi*z^4 - 5*q^5*qi*z^2 - 6*q^5*z^11 + 45*q^5*z^9 - 86*q^5*z^7 + 50*q^5*z^5 - 10*q^5*z^3 + q^5*z - q^4*qi^4*z^6 - 6*q^4*qi^3*z^7 + 5*q^4*qi^3*z^5 - 15*q^4*qi^2*z^8 + 29*q^4*qi^2*z^6 - 10*q^4*qi^2*z^4 - 20*q^4*qi*z^9 + 68*q^4*qi*z^7 - 54*q^4*qi*z^5 + 10*q^4*qi*z^3 - 15*q^4*z^10 + 80*q^4*z^8 - 109*q^4*z^6 + 45*q^4*z^4 - 5*q^4*z^2 - q^3*qi^3*z^6 - 6*q^3*qi^2*z^7 + 5*q^3*qi^2*z^5 - 15*q^3*qi*z^8 + 29*q^3*qi*z^6 - 10*q^3*qi*z^4 - 20*q^3*z^9 + 68*q^3*z^7 - 54*q^3*z^5 + 10*q^3*z^3 - q^2*qi^2*z^6 - 6*q^2*qi*z^7 + 5*q^2*qi*z^5 - 15*q^2*z^8 + 29*q^2*z^6 - 10*q^2*z^4 - q*qi*z^6 - 6*q*z^7 + 5*q*z^5 - z^6) * hq

/-- The untwisted pairing is negative on `X = L₊ − L₋`: at `z = q³u`, `(q² + 1) u = 1`,
`h = q − q⁻¹`, `tr_M(X · X) = −2 (q⁴ + q² + 1) u²`. -/
theorem untwisted_neg (q qi u : R) (hq : q * qi = 1) (hu : (q ^ 2 + 1) * u = 1) :
    gram (q ^ 3 * u) (q - qi) 3 3 - gram (q ^ 3 * u) (q - qi) 3 4
      - gram (q ^ 3 * u) (q - qi) 4 3 + gram (q ^ 3 * u) (q - qi) 4 4
      = -2 * (q ^ 4 + q ^ 2 + 1) * u ^ 2 := by
  have hu' : q * u + qi * u = qi := by linear_combination qi * hu - q * u * hq
  rw [gram_eq_stated]
  simp [stated]
  linear_combination (2*q^3) * hu' + (2*q^2) * hq + (2*q^4*u - 2*q^2 + 2*u + 2) * hu

universe v in
/-- **`prop:frobenius-gram-matrix`.** For the normal-form basis
`1, σ₀, σ₁, L₊, L₋, e⁻` of `H₃(q)` and its Markov trace with parameters `z, h`:

1. the Gram matrix `tr_M(bᵢ bⱼ)` is the displayed matrix, and it is symmetric;
2. `det G = −(z² − hz − 1)⁵ · ((h² + 4)z² − (h³ + 4h)z − 1)`, and in `q`, for `h = q − q⁻¹`,
   `q⁸ det G = −(z − q)⁵ (qz + 1)⁵ ((q² + 1) z − q³)(q³ z + q z + 1)`;
3. at the Markov parameter `(q² + 1) z = q³` with `h = q − q⁻¹`, the
   antisymmetriser `(−q³, q², q², −q, −q, 1)` is in the kernel, so `det G = 0`,
   and the leading `5 × 5` minor satisfies
   `(q² + 1)¹⁰ · det G₅ = −(q⁴ + 1)(q² − q + 1)⁴(q² + q + 1)⁴`;
4. over an ordered commutative ring, `det G₅ < 0` there. -/
theorem frobenius_gram_matrix :
    (∀ z h : R, gram z h = stated z h ∧ Matrix.IsSymm (gram z h)) ∧
    (∀ z h : R, (gram z h).det = -(z ^ 2 - h * z - 1) ^ 5 *
      ((h ^ 2 + 4) * z ^ 2 - (h ^ 3 + 4 * h) * z - 1)) ∧
    (∀ q qi z : R, q * qi = 1 → q ^ 8 * (gram z (q - qi)).det =
      -(z - q) ^ 5 * (q * z + 1) ^ 5 * ((q ^ 2 + 1) * z - q ^ 3) * (q ^ 3 * z + q * z + 1)) ∧
    (∀ q qi z : R, q * qi = 1 → (q ^ 2 + 1) * z = q ^ 3 →
      gram z (q - qi) *ᵥ ![-q ^ 3, q ^ 2, q ^ 2, -q, -q, 1] = 0 ∧
      (gram z (q - qi)).det = 0 ∧
      (q ^ 2 + 1) ^ 10 * (leadingMinor z (q - qi)).det =
        -(q ^ 4 + 1) * (q ^ 2 - q + 1) ^ 4 * (q ^ 2 + q + 1) ^ 4) ∧
    (∀ (S : Type v) [CommRing S] [LinearOrder S] [IsStrictOrderedRing S] (q qi z : S),
      q * qi = 1 → (q ^ 2 + 1) * z = q ^ 3 → (leadingMinor z (q - qi)).det < 0) := by
  refine ⟨fun z h => ?_, gram_det, fun q qi z hq => gram_det_q q qi z hq, fun q qi z hq hz => ?_,
    fun S _ _ _ q qi z hq hz => leadingMinor_det_neg q qi z hq hz⟩
  · refine ⟨gram_eq_stated z h, ?_⟩
    rw [gram_eq_stated]
    ext i j
    fin_cases i <;> fin_cases j <;> rfl
  · have hz' : q * z + qi * z = q ^ 2 := by
      linear_combination qi * hz - (q * z - q ^ 2) * hq
    have hu : (q + qi) * (qi ^ 2 * z) = 1 := by
      linear_combination qi ^ 2 * hz' + (q * qi + 1) * hq
    have hzu : q ^ 2 * (qi ^ 2 * z) = z := by
      linear_combination (q * qi + 1) * z * hq
    obtain ⟨-, hker, hdet⟩ := frobenius_gram_partial q qi (qi ^ 2 * z) hq hu
    rw [hzu] at hker hdet
    exact ⟨hker, hdet, leadingMinor_det q qi z hq hz⟩

end QOU.MassTheory.Backing.FrobeniusGramMatrix
