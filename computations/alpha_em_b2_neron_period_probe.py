"""Bean qou-m117: Neron (minimal-model) period covolumes of the two 50a factors via PARI (pip install cypari).
Prereg: docs/audits/2026-12-13-alpha-em-b2-neron-normalisation-prereg.md. GP-side arithmetic at 100 digits
(driving ellperiods through the Python wrapper silently drops to ~21 digits; do not do that)."""
from cypari import pari
pari.allocatemem(10**9)
pari('default(realprecision,100)')
pari('E0=ellinit([1,0,1,-1,-2])')           # 50a1, j=-25/2, minimal, conductor 50
iso = pari('ellisomat(E0)')
pari('E2=ellinit(ellminimalmodel(ellinit([0,0,0,-3625/48,263125/864])))')  # the 5-isogenous curve in the class
print("j(E0) =", pari('E0.j'), " j(E2) =", pari('E2.j'), " cond", pari('ellglobalred(E0)[1]'), pari('ellglobalred(E2)[1]'))
print("E2 minimal model:", pari('E2[1..5]'), " isogeny matrix", iso[1])
pari('vol(e)={my(w=ellperiods(e)); abs(imag(conj(w[1])*w[2]))}')
print("covol E0 =", pari('vol(E0)'))
print("covol E2 =", pari('vol(E2)'))
print("V2/V0 =", pari('vol(E2)/vol(E0)'))
print("V2/V0 - 1/5 =", pari('vol(E2)/vol(E0)-1/5'))
