# The droplet terms of heavy nuclei and the eigenphase of β decay (2027-01-02)

Two conjectures of the nuclear chapter, treated under the owner's rule of 2027-01-01 (a choice of the model becomes a definition; a real open
question stays). No measured value enters a proof, no number changes, and no alternative is chosen by its miss. Beans qou-9gk7 and qou-pdix.

Lean (no `sorry`):
[`QOU/Nuclear/DropletSkinRatioFree.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/DropletSkinRatioFree.lean),
[`QOU/Nuclear/EigenphaseAnyAngle.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/EigenphaseAnyAngle.lean),
[`QOU/Transcendental/Nuclear/EigenphaseEveryAngle.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/Nuclear/EigenphaseEveryAngle.lean).

## 1. `conj:droplet-isobaric-and-davies-nix-slope`

The conjecture listed terms the model puts into the binding energy. That is a choice, so it is now `def:droplet-isobaric-and-davies-nix-slope`.

| Part | Verdict |
|---|---|
| the form a/(1 + κ A^(−1/3)) · D²/A | follows: least cost of splitting D between volume and surface (`skin_split_min`) |
| the value κ = 9/(4 q₀) | free: every κ > 0 is a ratio of two positive stiffnesses, and the energy depends on it (`skin_ratio_free`) |
| the charge width, half the pion length | chosen; the Davies–Nix form holds for every width |
| the damping exp(−θ²) | chosen; the model itself uses two other versions elsewhere |
| the polar placement | chosen already (`def:prolate-fcc-quadrupole-wkb`) |

The split is the droplet model of Myers and Świątecki (1969) in the form of Danielewicz (2003); only the ring form of the proof is ours.

**A wrong label.** The value 9/(4 q₀) was called the "(111) broken-bond ratio". The count on that facet is 3 of 12, which is 1/4, and no argument
in the repository takes it to 9/(4 q₀). In the droplet model κ = 9J/(4Q), so the value amounts to Q = q₀ J. A table row also said
9J/(4Q) = [3] κ/4, which is not what the code computes; it now says κ = 9J/(4Q) = 9/(4 q₀).

**Three choices that were not on the list.** The ratio, the charge width and the damping are built into every heavy-nucleus calculation that the
production arm belongs to (`kappa_ss`, `a_diff_fm` and `exp(-theta^2)` in the probes). They were named on no row. The count of choices goes
from 50 to 53: 3 rows move from Conditional to Selected, and 23 rows that were Selected already now name the three. Not checked here: whether
those 23 rows also rest on choices about the bond shares and the shell scale that their code inherits.

## 2. `conj:q-beta-transfer-eigenphase`

The conjecture asked for an operator with eigenvalues exp(±iα) on V_(2,1), α = (z − 1)h/2, "defined without reference to α".

- Earlier work: no element of H₃(q) with coefficients rational in q has them (`no_hecke_element_trace_eq`), and no generator with real
  spectrum gives them. The notes of bean qou-pdix looked for a source of the imaginary unit at real q.
- New: the commutator K = σ₀σ₁ − σ₁σ₀ supplies it. K² = −[3] on V_(2,1), so 1 + sK + tK² is a rotation there, by every angle
  (`commutator_cube`, `turn_quadratic`, `exists_turn_trace_eq`). Many of these have rational coefficients (`conic_point`).
- So existence holds for α and for every other angle alike, and carries no information about α. The only content left is the value of the
  angle, which is a choice: `def:q-beta-transfer-eigenphase`. No accuracy row rests on it. Deriving the angle stays open, so bean qou-pdix stays open.

Searched for K² = −[3] and for the commutator as a rotation generator in the repository's Lean and pages: not found. That the commutator of two
symmetric matrices is antisymmetric, hence a rotation generator in dimension two, is standard.
