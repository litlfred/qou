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
| the sign and size of the deformation term | chosen; other computations of the model subtract it |
| the polar placement | chosen already (`def:prolate-fcc-quadrupole-wkb`) |

The split is the droplet model of Myers and Świątecki (1969) in the form of Danielewicz (2003); only the ring form of the proof is ours.

**A wrong label.** The value 9/(4 q₀) was called the "(111) broken-bond ratio". The count on that facet is 3 of 12, which is 1/4, and no argument
in the repository takes it to 9/(4 q₀). In the droplet model κ = 9J/(4Q), so the value amounts to Q = q₀ J. A table row also said
9J/(4Q) = [3] κ/4, which is not what the code computes; it now says κ = 9J/(4Q) = 9/(4 q₀).

**Four choices that were not on the list.** The ratio, the charge width, the damping and the deformation energy are built into the heavy-nucleus
calculations that the production arm belongs to (`kappa_ss`, `a_diff_fm`, `exp(-theta^2)` and `db_def` in the probes). They were named on no
row. The count of choices goes up by four, from 51 to 55. Four rows move from Conditional to Selected: the three rows of this definition, and the
row "3D Nilsson Quadrupole Shell Attenuation", whose probe uses the same terms. 23 rows that were Selected already now name the ratio, the
width, the damping and the deformation energy; they also name the polar placement, which their probes use and the rows did not say.

**The deformation energy.** With C₂ = max(0, (2/5) a_s A^(2/3) − (1/5) E_C) the liquid drop makes deformation cost (5/4π) C₂ β₂². The
calculations treat this term in three ways. The droplet probe adds ½ C₂ β₂² to the binding energy. The production and atlas probes add
(5/8π) C₂ β₂² in their binding energies and Q_α, but subtract (5/4π) C₂ β₂² in the composite Q_β step of bulk nuclei. The Nilsson and
isobaric probes subtract (5/4π) C₂ β₂² in some versions and leave it out in others. The shared-(A−4) probe
subtracts (5/4π) C₂ β₂² in its version 0 and adds (5/8π) C₂ β₂² in its versions 1 to 7. If β₂ were the stationary point of an energy with a
linear driving term, the gain would be (5/4π) C₂ β₂²; here β₂ comes from the placement. The rows name this choice as "sign and size of the
liquid-drop deformation energy".

**Left as it is.** The probe `davies_nix_droplet_qalpha_slope_probe.py` still calls the ratio a broken-bond ratio in a comment and in the name of a witness
entry (`kappa_SS_fcc_111`); changing it would touch the witness. The droplet rows also use a pairing term 3w/(2√A), which is not the
listed 3w/√A and is named on no row; the Nilsson, shared-cluster and atlas rows use 3w/√A without naming it. Whether the 23 rows also rest on choices about the bond shares and the shell scale that their code
inherits was not checked.

## 2. `conj:q-beta-transfer-eigenphase`

The conjecture asked for an operator with eigenvalues exp(±iα) on V_(2,1), α = (z − 1)h/2, "defined without reference to α".

- Earlier work: no element of H₃(q) with coefficients rational in q has them (`no_hecke_element_trace_eq`), and no generator with real
  spectrum gives them. The notes of bean qou-pdix looked for a source of the imaginary unit at real q.
- New: the commutator K = σ₀σ₁ − σ₁σ₀ supplies it. K² = −[3] on V_(2,1), so 1 + sK + tK² is a rotation there, by every angle
  (`commutator_cube`, `rho_commutator_sq`, `rho_turn_quadratic`, `exists_turn_trace_eq`). Many of these have rational coefficients (`conic_point`).
- So existence holds for α and for every other angle alike, and carries no information about α. The only content left is the value of the
  angle, which is a choice: `def:q-beta-transfer-eigenphase`. No accuracy row rests on it. Deriving the angle stays open, so bean qou-pdix stays open.

Searched for K² = −[3] and for the commutator as a rotation generator in the repository's Lean and pages: not found. That the commutator of two
symmetric matrices is antisymmetric, hence a rotation generator in dimension two, is standard.
