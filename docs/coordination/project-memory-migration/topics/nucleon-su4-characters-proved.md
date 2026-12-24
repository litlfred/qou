---
name: nucleon-su4-characters-proved
description: 2026-12-05 nucleon SU(4) characters in Lean (PR 12080, issue 12079); shape derived, scale not; compute not wired
---
- Lean `QOU/Nuclear/NucleonSU4Characters.lean` (core, sorry-free): Casimir4x = 8·content + 16n − n² for every shape; s-shell [1^k]; 35 p-shell shapes (3x4 box); Howe sum = C(12,m), total 4096; branching to SU(2)xSU(2); NEGATIVE: pair-class (like/unlike) energies are even in t, satisfy PR 12064 class only if κ=0.
- Link: corpus Wigner-ordering exchange term −wβΣ_orb content = +wβ·content(SI) = (wβ/2)C₂ + affine in n, so κ=wβ/8 in class units. Derived in 0p contact reading, SU(4) limit.
- Blockers for compute: scale κ (corpus weights leave T=1 splitting 122x short, U-1 energy unit, qou-frso/mbfv); w10/w01=2.30 contradicts single κ (needs two-coupling class κC+λT(T+1)); no exchange operator in production edge-class assembly. Recommended: two-coupling Lean class (class only) then shape probe; κ derivation separate thread.
- Container note: Lean installs via scripts/setup-lean-toolchain.sh; precision-gates.sh needs mpmath (absent).
- 2026-12-05 PR 12085 (issue 12084): two-coupling class proved in Lean (core, sorry-free). Mean-field: 32ΣV = W(3n²+12n−4C)+2D(ss−tt); κ=gW/32, μ=−gD/16, μ/κ=−0.786 scale-free; S=0 lin/quad 5.36 (not 8); pair-class needs μ=4κ (excluded). Splitting gD = 0.018985 MeV at g=E0 = N-14 audit gap. Still open: scale g (122x, h³), sign of D (#11199), contact P^r vs mean-field. Not wired. Earlier "κ=wβ/8" is structural only.
- 2026-12-05 later: PR 12087 (scale g = U-1 premise, no corpus object), PR 12092 (sign test: R-S, w1=(S=1,T=0), favoured; comparison only). Deuteron-backward thread (PR 12097) says the deuteron also selects the spin label; triplet-only g=279.5 MeV predicts bound singlet 0.97 MeV and N-14 gap -46%; shared offset K~1.7 MeV has no corpus object. Scale-free items unaffected.
