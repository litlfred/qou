import QOU.Observations.LambRealStateSum.SecondOrderJet

/-!
# QOU.Observations.LambRealStateSum.Expansions

Expansions of the energies, of the inverses of the energy denominators, and of the spinor traces.

Units: the electron has mass `2`, the photon momentum is `x − 1/x`, and `x
    + 1/x` is the energy of an
electron with that momentum. `L` is the inverse of `2x(x⁴ − 1)`; it exists when all energy
denominators at rest are units. The coefficients are exact, and each proof is a ring identity.
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.LambRealStateSum

variable {R : Type*} [CommRing R]

/-- Energy of the electron. -/
def EJ (_x _L : R) : Jet R where
  c0 := 2
  c1 := 0
  ca := 1
  cb := 1

/-- Momentum of the photon. -/
def kJ (x L : R) : Jet R where
  c0 := 2*L*x^6 - 2*L*x^4 - 2*L*x^2 + 2*L
  c1 := 0
  ca := 0
  cb := 0

/-- Energy of the electron after emission. -/
def eJ (x L : R) : Jet R where
  c0 := 2*L*x^6 + 2*L*x^4 - 2*L*x^2 - 2*L
  c1 := 4*L*x^5 - 8*L*x^3 + 4*L*x
  ca := 4*L*x^4 - 4*L*x^2
  cb := 64*L^3*x^12 - 192*L^3*x^10 + 192*L^3*x^8 - 64*L^3*x^6

/-- `1/(E − k − e)`. -/
def dpJ (x L : R) : Jet R where
  c0 := -L*x^4 - L*x^3 - L*x^2 - L*x
  c1 := L*x^3 + 2*L*x^2 + L*x
  ca := -L^2*x^8 + L^2*x^6 + L^2*x^4 - L^2*x^2
  cb := -2*L^3*x^13 - 8*L^3*x^12 - 18*L^3*x^11 + 36*L^3*x^9 + 16*L^3*x^8 - 12*L^3*x^7
      - 2*L^3*x^5 - 8*L^3*x^4 - 2*L^3*x^3

/-- `1/(E + k + e)`. -/
def dmJ (x L : R) : Jet R where
  c0 := L*x^4 - L*x^3 + L*x^2 - L*x
  c1 := -L*x^3 + 2*L*x^2 - L*x
  ca := -L^2*x^8 + L^2*x^6 + L^2*x^4 - L^2*x^2
  cb := -2*L^3*x^13 + 8*L^3*x^12 - 18*L^3*x^11 + 36*L^3*x^9 - 16*L^3*x^8 - 12*L^3*x^7
      - 2*L^3*x^5 + 8*L^3*x^4 - 2*L^3*x^3

/-- `1/(e + e')`. -/
def ssJ (x L : R) : Jet R where
  c0 := L*x^4 - L*x^2
  c1 := 0
  ca := -8*L^3*x^12 + 24*L^3*x^10 - 24*L^3*x^8 + 8*L^3*x^6
  cb := -128*L^5*x^20 + 640*L^5*x^18 - 1280*L^5*x^16 + 1280*L^5*x^14 - 640*L^5*x^12 + 128*L^5*x^10

/-- `1/(2e)`. -/
def jeJ (x L : R) : Jet R where
  c0 := L*x^4 - L*x^2
  c1 := -8*L^3*x^13 + 32*L^3*x^11 - 48*L^3*x^9 + 32*L^3*x^7 - 8*L^3*x^5
  ca := -8*L^3*x^12 + 24*L^3*x^10 - 24*L^3*x^8 + 8*L^3*x^6
  cb := 64*L^5*x^22 - 576*L^5*x^20 + 1984*L^5*x^18 - 3520*L^5*x^16 + 3520*L^5*x^14
      - 1984*L^5*x^12 + 576*L^5*x^10 - 64*L^5*x^8

/-- `1/(2E)`. -/
def jEJ (x L : R) : Jet R where
  c0 := L^2*x^10 - 2*L^2*x^6 + L^2*x^2
  c1 := 0
  ca := -L^3*x^15 + 3*L^3*x^11 - 3*L^3*x^7 + L^3*x^3
  cb := -L^3*x^15 + 3*L^3*x^11 - 3*L^3*x^7 + L^3*x^3

/-- `1/(2E(E + 2))`. -/
def nuJ (x L : R) : Jet R where
  c0 := L^4*x^20 - 4*L^4*x^16 + 6*L^4*x^12 - 4*L^4*x^8 + L^4*x^4
  c1 := 0
  ca := -3*L^6*x^30 + 18*L^6*x^26 - 45*L^6*x^22 + 60*L^6*x^18 - 45*L^6*x^14 + 18*L^6*x^10
      - 3*L^6*x^6
  cb := -3*L^6*x^30 + 18*L^6*x^26 - 45*L^6*x^22 + 60*L^6*x^18 - 45*L^6*x^14 + 18*L^6*x^10
      - 3*L^6*x^6

/-- `1/(2k)`. -/
def ikJ (x L : R) : Jet R where
  c0 := L*x^4 + L*x^2
  c1 := 0
  ca := 0
  cb := 0

def tPPJ (x L : R) : Jet R where
  c0 := 256*L^2*x^12 - 512*L^2*x^11 + 512*L^2*x^10 - 512*L^2*x^9 - 256*L^2*x^8 + 1024*L^2*x^7
      - 1024*L^2*x^6 + 1024*L^2*x^5 - 256*L^2*x^4 - 512*L^2*x^3 + 512*L^2*x^2 - 512*L^2*x
      + 256*L^2
  c1 := 0
  ca := 64*L^2*x^12 - 384*L^2*x^11 + 128*L^2*x^10 - 1408*L^2*x^9 - 64*L^2*x^8 + 1792*L^2*x^7
      - 256*L^2*x^6 + 1792*L^2*x^5 - 64*L^2*x^4 - 1408*L^2*x^3 + 128*L^2*x^2 - 384*L^2*x + 64*L^2
  cb := 128*L^3*x^17 - 768*L^3*x^16 + 256*L^3*x^15 - 768*L^3*x^14 + 7936*L^3*x^13
      - 5888*L^3*x^12 - 17152*L^3*x^11 + 26880*L^3*x^10 - 26880*L^3*x^8 + 17152*L^3*x^7
      + 5888*L^3*x^6 - 7936*L^3*x^5 + 768*L^3*x^4 - 256*L^3*x^3 + 768*L^3*x^2 - 128*L^3*x

def tNNJ (x L : R) : Jet R where
  c0 := 256*L^2*x^12 + 512*L^2*x^11 + 512*L^2*x^10 + 512*L^2*x^9 - 256*L^2*x^8 - 1024*L^2*x^7
      - 1024*L^2*x^6 - 1024*L^2*x^5 - 256*L^2*x^4 + 512*L^2*x^3 + 512*L^2*x^2 + 512*L^2*x
      + 256*L^2
  c1 := 0
  ca := 64*L^2*x^12 + 384*L^2*x^11 + 128*L^2*x^10 + 1408*L^2*x^9 - 64*L^2*x^8 - 1792*L^2*x^7
      - 256*L^2*x^6 - 1792*L^2*x^5 - 64*L^2*x^4 + 1408*L^2*x^3 + 128*L^2*x^2 + 384*L^2*x + 64*L^2
  cb := 128*L^3*x^17 + 768*L^3*x^16 + 256*L^3*x^15 + 768*L^3*x^14 + 7936*L^3*x^13
      + 5888*L^3*x^12 - 17152*L^3*x^11 - 26880*L^3*x^10 + 26880*L^3*x^8 + 17152*L^3*x^7
      - 5888*L^3*x^6 - 7936*L^3*x^5 - 768*L^3*x^4 - 256*L^3*x^3 - 768*L^3*x^2 - 128*L^3*x

def tPNJ (x L : R) : Jet R where
  c0 := 0
  c1 := -512*L*x^5 + 1024*L*x^3 - 512*L*x
  ca := 256
  cb := -1024*L^2*x^10 + 4096*L^2*x^8 - 6144*L^2*x^6 + 4096*L^2*x^4 - 1024*L^2*x^2

def tNPJ (x L : R) : Jet R where
  c0 := 0
  c1 := 512*L*x^5 - 1024*L*x^3 + 512*L*x
  ca := 256
  cb := -1024*L^2*x^10 + 4096*L^2*x^8 - 6144*L^2*x^6 + 4096*L^2*x^4 - 1024*L^2*x^2

def cXJ (x L : R) : Jet R where
  c0 := 0
  c1 := 0
  ca := 0
  cb := -1024*L^2*x^10 + 4096*L^2*x^8 - 6144*L^2*x^6 + 4096*L^2*x^4 - 1024*L^2*x^2

def ovJ (_x _L : R) : Jet R where
  c0 := 16
  c1 := 0
  ca := 4
  cb := 4

def zPJ (x L : R) : Jet R where
  c0 := 64*L*x^6 - 128*L*x^5 + 64*L*x^4 - 64*L*x^2 + 128*L*x - 64*L
  c1 := -64*L*x^6 + 128*L*x^5 + 64*L*x^4 - 256*L*x^3 + 64*L*x^2 + 128*L*x - 64*L
  ca := 48*L*x^6 - 32*L*x^5 + 176*L*x^4 - 176*L*x^2 + 32*L*x - 48*L
  cb := 192*L^3*x^16 - 640*L^3*x^15 + 192*L^3*x^14 + 1472*L^3*x^12 + 1920*L^3*x^11
      - 6720*L^3*x^10 + 6720*L^3*x^8 - 1920*L^3*x^7 - 1472*L^3*x^6 - 192*L^3*x^4 + 640*L^3*x^3
      - 192*L^3*x^2

def zNJ (x L : R) : Jet R where
  c0 := 64*L*x^6 + 128*L*x^5 + 64*L*x^4 - 64*L*x^2 - 128*L*x - 64*L
  c1 := 64*L*x^6 + 128*L*x^5 - 64*L*x^4 - 256*L*x^3 - 64*L*x^2 + 128*L*x + 64*L
  ca := 48*L*x^6 + 32*L*x^5 + 176*L*x^4 - 176*L*x^2 - 32*L*x - 48*L
  cb := 192*L^3*x^16 + 640*L^3*x^15 + 192*L^3*x^14 + 1472*L^3*x^12 - 1920*L^3*x^11
      - 6720*L^3*x^10 + 6720*L^3*x^8 + 1920*L^3*x^7 - 1472*L^3*x^6 - 192*L^3*x^4 - 640*L^3*x^3
      - 192*L^3*x^2

def cDJ (x L : R) : Jet R where
  c0 := 64
  c1 := 64*L*x^6 - 64*L*x^4 - 64*L*x^2 + 64*L
  ca := 80
  cb := 80

def mPJ (x L : R) : Jet R where
  c0 := 0
  c1 := 256*L*x^6 - 256*L*x^4 - 256*L*x^2 + 256*L
  ca := -256
  cb := 0

def mNJ (x L : R) : Jet R where
  c0 := 0
  c1 := -256*L*x^6 + 256*L*x^4 + 256*L*x^2 - 256*L
  ca := 256
  cb := 0

def nDJ (x L : R) : Jet R where
  c0 := 0
  c1 := -256*L*x^6 + 256*L*x^4 + 256*L*x^2 - 256*L
  ca := 0
  cb := 0

def fbJ (_x _L : R) : Jet R where
  c0 := 0
  c1 := 0
  ca := 64
  cb := 64

def fxJ (_x _L : R) : Jet R where
  c0 := 0
  c1 := 0
  ca := -128
  cb := 0

def fzJ (_x _L : R) : Jet R where
  c0 := 0
  c1 := 0
  ca := 0
  cb := -128

def bbJ (_x _L : R) : Jet R where
  c0 := 16
  c1 := 0
  ca := 4
  cb := 4

def xxJ (_x _L : R) : Jet R where
  c0 := 0
  c1 := 0
  ca := 32
  cb := 0

def zzJ (_x _L : R) : Jet R where
  c0 := 0
  c1 := 0
  ca := 0
  cb := 32

theorem eJ_sq {x L : R} (hL : L * (2 * x * (x ^ 4 - 1)) = 1) :
    eJ x L*eJ x L = 4 + 4*Jet.al + 4*Jet.bt + 4*(Jet.ta*kJ x L) + kJ x L*kJ x L := by
  apply Jet.ext <;> simp only [eJ, kJ] <;> jet_simp
  · linear_combination (8*L*x^5 - 8*L*x + 4) * hL
  · linear_combination (8*L*x^6 - 8*L*x^4 - 8*L*x^2 + 8*L) * hL
  · linear_combination (8*L*x^5 - 8*L*x + 4) * hL
  · linear_combination (128*L^3*x^13 - 256*L^3*x^11 + 256*L^3*x^7 - 128*L^3*x^5 + 64*L^2*x^8
      - 128*L^2*x^6 + 64*L^2*x^4 + 8*L*x^5 - 8*L*x + 4) * hL

theorem dpJ_inv {x L : R} (hL : L * (2 * x * (x ^ 4 - 1)) = 1) :
    dpJ x L*(EJ x L-kJ x L-eJ x L) = 1 := by
  apply Jet.ext <;> simp only [EJ, dpJ, eJ, kJ] <;> jet_simp
  · linear_combination (2*L*x^5 + 2*L*x^4 + 2*L*x^3 + 2*L*x^2 + 1) * hL
  · linear_combination (-2*L*x^3 - 4*L*x^2 - 2*L*x) * hL
  · linear_combination (2*L^2*x^9 - 2*L^2*x^7 - 2*L^2*x^5 + 2*L^2*x^3 + L*x^4 + L*x^3 + L*x^2
      + L*x) * hL
  · linear_combination (4*L^3*x^14 + 16*L^3*x^13 + 36*L^3*x^12 + 32*L^3*x^11 - 40*L^3*x^10
      - 96*L^3*x^9 - 40*L^3*x^8 + 32*L^3*x^7 + 36*L^3*x^6 + 16*L^3*x^5 + 4*L^3*x^4 + 2*L^2*x^9
      + 6*L^2*x^8 + 10*L^2*x^7 - 2*L^2*x^6 - 18*L^2*x^5 - 6*L^2*x^4 + 6*L^2*x^3 + 2*L^2*x^2
      + L*x^4 + L*x^3 + L*x^2 + L*x) * hL

theorem dmJ_inv {x L : R} (hL : L * (2 * x * (x ^ 4 - 1)) = 1) :
    dmJ x L*(EJ x L+kJ x L+eJ x L) = 1 := by
  apply Jet.ext <;> simp only [EJ, dmJ, eJ, kJ] <;> jet_simp
  · linear_combination (2*L*x^5 - 2*L*x^4 + 2*L*x^3 - 2*L*x^2 + 1) * hL
  · linear_combination (2*L*x^3 - 4*L*x^2 + 2*L*x) * hL
  · linear_combination (-2*L^2*x^9 + 2*L^2*x^7 + 2*L^2*x^5 - 2*L^2*x^3 - L*x^4 + L*x^3 - L*x^2
      + L*x) * hL
  · linear_combination (-4*L^3*x^14 + 16*L^3*x^13 - 36*L^3*x^12 + 32*L^3*x^11 + 40*L^3*x^10
      - 96*L^3*x^9 + 40*L^3*x^8 + 32*L^3*x^7 - 36*L^3*x^6 + 16*L^3*x^5 - 4*L^3*x^4 - 2*L^2*x^9
      + 6*L^2*x^8 - 10*L^2*x^7 - 2*L^2*x^6 + 18*L^2*x^5 - 6*L^2*x^4 - 6*L^2*x^3 + 2*L^2*x^2
      - L*x^4 + L*x^3 - L*x^2 + L*x) * hL

theorem ssJ_inv {x L : R} (hL : L * (2 * x * (x ^ 4 - 1)) = 1) :
    ssJ x L*(eJ x L+(eJ x L).flip) = 1 := by
  apply Jet.ext <;> simp only [eJ, ssJ] <;> jet_simp
  · linear_combination (2*L*x^5 - 2*L*x + 1) * hL
  · ring
  · linear_combination (-16*L^3*x^13 + 32*L^3*x^11 - 32*L^3*x^7 + 16*L^3*x^5 - 8*L^2*x^8
      + 16*L^2*x^6 - 8*L^2*x^4) * hL
  · linear_combination (-256*L^5*x^21 + 1024*L^5*x^19 - 1280*L^5*x^17 + 1280*L^5*x^13
      - 1024*L^5*x^11 + 256*L^5*x^9 - 128*L^4*x^16 + 512*L^4*x^14 - 768*L^4*x^12
      + 512*L^4*x^10 - 128*L^4*x^8) * hL

theorem jeJ_inv {x L : R} (hL : L * (2 * x * (x ^ 4 - 1)) = 1) :
    jeJ x L*(2*eJ x L) = 1 := by
  apply Jet.ext <;> simp only [eJ, jeJ] <;> jet_simp
  · linear_combination (2*L*x^5 - 2*L*x + 1) * hL
  · linear_combination (-16*L^3*x^14 + 48*L^3*x^12 - 32*L^3*x^10 - 32*L^3*x^8 + 48*L^3*x^6
      - 16*L^3*x^4 - 8*L^2*x^9 + 24*L^2*x^7 - 24*L^2*x^5 + 8*L^2*x^3) * hL
  · linear_combination (-16*L^3*x^13 + 32*L^3*x^11 - 32*L^3*x^7 + 16*L^3*x^5 - 8*L^2*x^8
      + 16*L^2*x^6 - 8*L^2*x^4) * hL
  · linear_combination (128*L^5*x^23 - 1024*L^5*x^21 + 2816*L^5*x^19 - 3072*L^5*x^17
      + 3072*L^5*x^13 - 2816*L^5*x^11 + 1024*L^5*x^9 - 128*L^5*x^7 + 64*L^4*x^18
      - 512*L^4*x^16 + 1472*L^4*x^14 - 2048*L^4*x^12 + 1472*L^4*x^10 - 512*L^4*x^8
      + 64*L^4*x^6) * hL

theorem jEJ_inv {x L : R} (hL : L * (2 * x * (x ^ 4 - 1)) = 1) :
    jEJ x L*(2*EJ x L) = 1 := by
  apply Jet.ext <;> simp only [EJ, jEJ] <;> jet_simp
  · linear_combination (2*L*x^5 - 2*L*x + 1) * hL
  · ring
  · linear_combination (-2*L^2*x^10 + 4*L^2*x^6 - 2*L^2*x^2) * hL
  · linear_combination (-2*L^2*x^10 + 4*L^2*x^6 - 2*L^2*x^2) * hL

theorem nuJ_inv {x L : R} (hL : L * (2 * x * (x ^ 4 - 1)) = 1) :
    nuJ x L*(2*EJ x L*(EJ x L+2)) = 1 := by
  apply Jet.ext <;> simp only [EJ, nuJ] <;> jet_simp
  · linear_combination (8*L^3*x^15 - 24*L^3*x^11 + 24*L^3*x^7 - 8*L^3*x^3 + 4*L^2*x^10
      - 8*L^2*x^6 + 4*L^2*x^2 + 2*L*x^5 - 2*L*x + 1) * hL
  · ring
  · linear_combination (-24*L^5*x^25 + 120*L^5*x^21 - 240*L^5*x^17 + 240*L^5*x^13
      - 120*L^5*x^9 + 24*L^5*x^5 - 12*L^4*x^20 + 48*L^4*x^16 - 72*L^4*x^12 + 48*L^4*x^8
      - 12*L^4*x^4) * hL
  · linear_combination (-24*L^5*x^25 + 120*L^5*x^21 - 240*L^5*x^17 + 240*L^5*x^13
      - 120*L^5*x^9 + 24*L^5*x^5 - 12*L^4*x^20 + 48*L^4*x^16 - 72*L^4*x^12 + 48*L^4*x^8
      - 12*L^4*x^4) * hL

theorem ikJ_inv {x L : R} (hL : L * (2 * x * (x ^ 4 - 1)) = 1) :
    ikJ x L*(2*kJ x L) = 1 := by
  apply Jet.ext <;> simp only [ikJ, kJ] <;> jet_simp
  · linear_combination (2*L*x^5 - 2*L*x + 1) * hL
  · ring
  · ring
  · ring

theorem tPPJ_val {x L : R} (hL : L * (2 * x * (x ^ 4 - 1)) = 1) :
    2*EJ x L^2*eJ x L*(eJ x L).flip - 4*EJ x L^2*eJ x L - 4*EJ x L^2*(eJ x L).flip
        + 2*EJ x L^2*kJ x L^2 + 8*EJ x L^2 + 8*EJ x L*eJ x L*(eJ x L).flip - 16*EJ x L*eJ x L
        - 16*EJ x L*(eJ x L).flip + 8*EJ x L*kJ x L^2 + 32*EJ x L + 8*eJ x L*(eJ x L).flip
        - 16*eJ x L - 16*(eJ x L).flip + Jet.al*(-8*EJ x L^2 - 32*EJ x L
        - 8*eJ x L*(eJ x L).flip - 16*eJ x L - 16*(eJ x L).flip - 8*kJ x L^2 - 64)
        + Jet.bt*(-8*EJ x L^2 + 32*EJ x L - 8*eJ x L*(eJ x L).flip - 16*eJ x L
        - 16*(eJ x L).flip - 8*kJ x L^2 + 64) + 8*kJ x L^2 + 32 = tPPJ x L := by
  apply Jet.ext <;> simp only [EJ, eJ, kJ, tPPJ] <;> jet_simp
  · linear_combination (256*L*x^6 - 256*L*x^5 + 256*L*x^4 - 256*L*x^2 + 256*L*x - 256*L
      - 128) * hL
  · ring
  · linear_combination (192*L*x^6 + 192*L*x^5 + 704*L*x^4 - 704*L*x^2 - 192*L*x - 192*L + 96) * hL
  · linear_combination (4096*L^3*x^13 - 8192*L^3*x^11 + 8192*L^3*x^7 - 4096*L^3*x^5
      - 64*L^2*x^12 + 384*L^2*x^11 - 128*L^2*x^10 + 384*L^2*x^9 - 1984*L^2*x^8 - 768*L^2*x^7
      + 4352*L^2*x^6 - 768*L^2*x^5 - 1984*L^2*x^4 + 384*L^2*x^3 - 128*L^2*x^2 + 384*L^2*x
      - 64*L^2 + 192*L*x^6 - 320*L*x^5 + 192*L*x^4 - 192*L*x^2 + 320*L*x - 192*L - 160) * hL

theorem tNNJ_val {x L : R} (hL : L * (2 * x * (x ^ 4 - 1)) = 1) :
    2*EJ x L^2*eJ x L*(eJ x L).flip + 4*EJ x L^2*eJ x L + 4*EJ x L^2*(eJ x L).flip
        + 2*EJ x L^2*kJ x L^2 + 8*EJ x L^2 + 8*EJ x L*eJ x L*(eJ x L).flip + 16*EJ x L*eJ x L
        + 16*EJ x L*(eJ x L).flip + 8*EJ x L*kJ x L^2 + 32*EJ x L + 8*eJ x L*(eJ x L).flip
        + 16*eJ x L + 16*(eJ x L).flip + Jet.al*(-8*EJ x L^2 - 32*EJ x L
        - 8*eJ x L*(eJ x L).flip + 16*eJ x L + 16*(eJ x L).flip - 8*kJ x L^2 - 64)
        + Jet.bt*(-8*EJ x L^2 + 32*EJ x L - 8*eJ x L*(eJ x L).flip + 16*eJ x L
        + 16*(eJ x L).flip - 8*kJ x L^2 + 64) + 8*kJ x L^2 + 32 = tNNJ x L := by
  apply Jet.ext <;> simp only [EJ, eJ, kJ, tNNJ] <;> jet_simp
  · linear_combination (-256*L*x^6 - 256*L*x^5 - 256*L*x^4 + 256*L*x^2 + 256*L*x + 256*L
      - 128) * hL
  · ring
  · linear_combination (-192*L*x^6 + 192*L*x^5 - 704*L*x^4 + 704*L*x^2 - 192*L*x + 192*L
      + 96) * hL
  · linear_combination (4096*L^3*x^13 - 8192*L^3*x^11 + 8192*L^3*x^7 - 4096*L^3*x^5
      - 64*L^2*x^12 - 384*L^2*x^11 - 128*L^2*x^10 - 384*L^2*x^9 - 1984*L^2*x^8 + 768*L^2*x^7
      + 4352*L^2*x^6 + 768*L^2*x^5 - 1984*L^2*x^4 - 384*L^2*x^3 - 128*L^2*x^2 - 384*L^2*x
      - 64*L^2 - 192*L*x^6 - 320*L*x^5 - 192*L*x^4 + 192*L*x^2 + 320*L*x + 192*L - 160) * hL

theorem tPNJ_val {x L : R} (hL : L * (2 * x * (x ^ 4 - 1)) = 1) :
    2*EJ x L^2*eJ x L*(eJ x L).flip - 4*EJ x L^2*eJ x L + 4*EJ x L^2*(eJ x L).flip
        - 2*EJ x L^2*kJ x L^2 - 8*EJ x L^2 + 8*EJ x L*eJ x L*(eJ x L).flip - 16*EJ x L*eJ x L
        + 16*EJ x L*(eJ x L).flip - 8*EJ x L*kJ x L^2 - 32*EJ x L + 8*eJ x L*(eJ x L).flip
        - 16*eJ x L + 16*(eJ x L).flip + Jet.al*(8*EJ x L^2 + 32*EJ x L
        - 8*eJ x L*(eJ x L).flip - 16*eJ x L + 16*(eJ x L).flip + 8*kJ x L^2 + 64)
        + Jet.bt*(8*EJ x L^2 - 32*EJ x L - 8*eJ x L*(eJ x L).flip - 16*eJ x L
        + 16*(eJ x L).flip + 8*kJ x L^2 - 64) - 8*kJ x L^2 - 32 = tPNJ x L := by
  apply Jet.ext <;> simp only [EJ, eJ, kJ, tPNJ] <;> jet_simp
  · linear_combination (256*L*x^5 - 256*L*x + 128) * hL
  · ring
  · linear_combination (320*L*x^5 - 320*L*x + 160) * hL
  · linear_combination (4096*L^3*x^13 - 8192*L^3*x^11 + 8192*L^3*x^7 - 4096*L^3*x^5
      + 2048*L^2*x^8 - 4096*L^2*x^6 + 2048*L^2*x^4 + 320*L*x^5 - 320*L*x + 160) * hL

theorem tNPJ_val {x L : R} (hL : L * (2 * x * (x ^ 4 - 1)) = 1) :
    2*EJ x L^2*eJ x L*(eJ x L).flip + 4*EJ x L^2*eJ x L - 4*EJ x L^2*(eJ x L).flip
        - 2*EJ x L^2*kJ x L^2 - 8*EJ x L^2 + 8*EJ x L*eJ x L*(eJ x L).flip + 16*EJ x L*eJ x L
        - 16*EJ x L*(eJ x L).flip - 8*EJ x L*kJ x L^2 - 32*EJ x L + 8*eJ x L*(eJ x L).flip
        + 16*eJ x L - 16*(eJ x L).flip + Jet.al*(8*EJ x L^2 + 32*EJ x L
        - 8*eJ x L*(eJ x L).flip + 16*eJ x L - 16*(eJ x L).flip + 8*kJ x L^2 + 64)
        + Jet.bt*(8*EJ x L^2 - 32*EJ x L - 8*eJ x L*(eJ x L).flip + 16*eJ x L
        - 16*(eJ x L).flip + 8*kJ x L^2 - 64) - 8*kJ x L^2 - 32 = tNPJ x L := by
  apply Jet.ext <;> simp only [EJ, eJ, kJ, tNPJ] <;> jet_simp
  · linear_combination (256*L*x^5 - 256*L*x + 128) * hL
  · ring
  · linear_combination (320*L*x^5 - 320*L*x + 160) * hL
  · linear_combination (4096*L^3*x^13 - 8192*L^3*x^11 + 8192*L^3*x^7 - 4096*L^3*x^5
      + 2048*L^2*x^8 - 4096*L^2*x^6 + 2048*L^2*x^4 + 320*L*x^5 - 320*L*x + 160) * hL

theorem cXJ_val {x L : R} (hL : L * (2 * x * (x ^ 4 - 1)) = 1) :
    2*EJ x L^2*eJ x L*(eJ x L).flip - 2*EJ x L^2*kJ x L^2 - 8*EJ x L^2
        + 8*EJ x L*eJ x L*(eJ x L).flip - 8*EJ x L*kJ x L^2 - 32*EJ x L
        + 8*eJ x L*(eJ x L).flip + Jet.al*(8*EJ x L^2 - 32*EJ x L - 8*eJ x L*(eJ x L).flip
        + 8*kJ x L^2 - 64) + Jet.bt*(8*EJ x L^2 - 32*EJ x L - 8*eJ x L*(eJ x L).flip
        + 8*kJ x L^2 - 64) - 8*kJ x L^2 - 32 = cXJ x L := by
  apply Jet.ext <;> simp only [EJ, cXJ, eJ, kJ] <;> jet_simp
  · linear_combination (256*L*x^5 - 256*L*x + 128) * hL
  · ring
  · linear_combination (320*L*x^5 - 320*L*x + 160) * hL
  · linear_combination (4096*L^3*x^13 - 8192*L^3*x^11 + 8192*L^3*x^7 - 4096*L^3*x^5
      + 2048*L^2*x^8 - 4096*L^2*x^6 + 2048*L^2*x^4 + 320*L*x^5 - 320*L*x + 160) * hL

theorem ovJ_val {x L : R} (_hL : L * (2 * x * (x ^ 4 - 1)) = 1) :
    EJ x L^2 + 4*EJ x L - 4*Jet.al - 4*Jet.bt + 4 = ovJ x L := by
  apply Jet.ext <;> simp only [EJ, ovJ] <;> jet_simp
  · ring
  · ring
  · ring
  · ring

theorem zPJ_val {x L : R} (hL : L * (2 * x * (x ^ 4 - 1)) = 1) :
    2*EJ x L^2*eJ x L - 4*EJ x L^2 + 8*EJ x L*eJ x L - 16*EJ x L + 8*eJ x L + Jet.al*(8*eJ x L
        + 16) + Jet.bt*(-16*EJ x L + 8*eJ x L - 16) + Jet.ta*(-8*EJ x L*kJ x L - 16*kJ x L)
        - 16 = zPJ x L := by
  apply Jet.ext <;> simp only [EJ, eJ, kJ, zPJ] <;> jet_simp
  · linear_combination (64) * hL
  · ring
  · linear_combination (16) * hL
  · linear_combination (-96*L^2*x^11 + 320*L^2*x^10 - 96*L^2*x^9 + 192*L^2*x^7 - 640*L^2*x^6
      + 192*L^2*x^5 - 96*L^2*x^3 + 320*L^2*x^2 - 96*L^2*x - 48*L*x^6 + 160*L*x^5 - 48*L*x^4
      + 48*L*x^2 - 160*L*x + 48*L + 80) * hL

theorem zNJ_val {x L : R} (hL : L * (2 * x * (x ^ 4 - 1)) = 1) :
    2*EJ x L^2*eJ x L + 4*EJ x L^2 + 8*EJ x L*eJ x L + 16*EJ x L + 8*eJ x L + Jet.al*(8*eJ x L
        - 16) + Jet.bt*(16*EJ x L + 8*eJ x L + 16) + Jet.ta*(8*EJ x L*kJ x L + 16*kJ x L)
        + 16 = zNJ x L := by
  apply Jet.ext <;> simp only [EJ, eJ, kJ, zNJ] <;> jet_simp
  · linear_combination (-64) * hL
  · ring
  · linear_combination (-16) * hL
  · linear_combination (-96*L^2*x^11 - 320*L^2*x^10 - 96*L^2*x^9 + 192*L^2*x^7 + 640*L^2*x^6
      + 192*L^2*x^5 - 96*L^2*x^3 - 320*L^2*x^2 - 96*L^2*x - 48*L*x^6 - 160*L*x^5 - 48*L*x^4
      + 48*L*x^2 + 160*L*x + 48*L - 80) * hL

theorem cDJ_val {x L : R} (_hL : L * (2 * x * (x ^ 4 - 1)) = 1) :
    4*EJ x L^2 + 16*EJ x L + Jet.al*(16*EJ x L + 16) + Jet.bt*(16*EJ x L + 16)
        + Jet.ta*(8*EJ x L*kJ x L + 16*kJ x L) + 16 = cDJ x L := by
  apply Jet.ext <;> simp only [EJ, cDJ, kJ] <;> jet_simp
  · ring
  · ring
  · ring
  · ring

theorem mPJ_val {x L : R} (_hL : L * (2 * x * (x ^ 4 - 1)) = 1) :
    2*EJ x L^3*eJ x L - 4*EJ x L^3 + 4*EJ x L^2*eJ x L - 8*EJ x L^2 - 8*EJ x L*eJ x L
        + 16*EJ x L - 16*eJ x L + Jet.al*(-8*EJ x L*eJ x L - 48*EJ x L - 16*eJ x L - 96)
        + Jet.bt*(8*EJ x L^2 - 8*EJ x L*eJ x L + 16*EJ x L - 16*eJ x L)
        + Jet.ta*(4*EJ x L^2*kJ x L + 32*EJ x L*kJ x L + 48*kJ x L) + 32 = mPJ x L := by
  apply Jet.ext <;> simp only [EJ, eJ, kJ, mPJ] <;> jet_simp
  · ring
  · ring
  · ring
  · ring

theorem mNJ_val {x L : R} (_hL : L * (2 * x * (x ^ 4 - 1)) = 1) :
    2*EJ x L^3*eJ x L + 4*EJ x L^3 + 4*EJ x L^2*eJ x L + 8*EJ x L^2 - 8*EJ x L*eJ x L
        - 16*EJ x L - 16*eJ x L + Jet.al*(-8*EJ x L*eJ x L + 48*EJ x L - 16*eJ x L + 96)
        + Jet.bt*(-8*EJ x L^2 - 8*EJ x L*eJ x L - 16*EJ x L - 16*eJ x L)
        + Jet.ta*(-4*EJ x L^2*kJ x L - 32*EJ x L*kJ x L - 48*kJ x L) - 32 = mNJ x L := by
  apply Jet.ext <;> simp only [EJ, eJ, kJ, mNJ] <;> jet_simp
  · ring
  · ring
  · ring
  · ring

theorem nDJ_val {x L : R} (_hL : L * (2 * x * (x ^ 4 - 1)) = 1) :
    4*EJ x L^3 + 8*EJ x L^2 - 16*EJ x L + Jet.al*(-8*EJ x L^2 - 16*EJ x L)
        + Jet.bt*(-8*EJ x L^2 - 16*EJ x L) + Jet.ta*(-4*EJ x L^2*kJ x L - 32*EJ x L*kJ x L
        - 48*kJ x L) - 32 = nDJ x L := by
  apply Jet.ext <;> simp only [EJ, kJ, nDJ] <;> jet_simp
  · ring
  · ring
  · ring
  · ring

theorem fbJ_val {x L : R} (_hL : L * (2 * x * (x ^ 4 - 1)) = 1) :
    EJ x L^3 + 2*EJ x L^2 - 4*EJ x L + Jet.al*(12*EJ x L + 24) + Jet.bt*(12*EJ x L + 24)
        - 8 = fbJ x L := by
  apply Jet.ext <;> simp only [EJ, fbJ] <;> jet_simp
  · ring
  · ring
  · ring
  · ring

theorem fxJ_val {x L : R} (_hL : L * (2 * x * (x ^ 4 - 1)) = 1) :
    Jet.al*(-4*EJ x L^2 - 32*EJ x L - 48) = fxJ x L := by
  apply Jet.ext <;> simp only [EJ, fxJ] <;> jet_simp
  · ring
  · ring
  · ring
  · ring

theorem fzJ_val {x L : R} (_hL : L * (2 * x * (x ^ 4 - 1)) = 1) :
    Jet.bt*(-4*EJ x L^2 - 32*EJ x L - 48) = fzJ x L := by
  apply Jet.ext <;> simp only [EJ, fzJ] <;> jet_simp
  · ring
  · ring
  · ring
  · ring

theorem bbJ_val {x L : R} (_hL : L * (2 * x * (x ^ 4 - 1)) = 1) :
    EJ x L^2 + 4*EJ x L - 4*Jet.al - 4*Jet.bt + 4 = bbJ x L := by
  apply Jet.ext <;> simp only [EJ, bbJ] <;> jet_simp
  · ring
  · ring
  · ring
  · ring

theorem xxJ_val {x L : R} (_hL : L * (2 * x * (x ^ 4 - 1)) = 1) :
    Jet.al*(8*EJ x L + 16) = xxJ x L := by
  apply Jet.ext <;> simp only [EJ, xxJ] <;> jet_simp
  · ring
  · ring
  · ring
  · ring

theorem zzJ_val {x L : R} (_hL : L * (2 * x * (x ^ 4 - 1)) = 1) :
    Jet.bt*(8*EJ x L + 16) = zzJ x L := by
  apply Jet.ext <;> simp only [EJ, zzJ] <;> jet_simp
  · ring
  · ring
  · ring
  · ring

end QOU.Observations.LambRealStateSum
