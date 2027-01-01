**Conditional on [Resurgent Stokes constants are Donaldson--Thomas / BPS degeneracies](#conj:stokes-dt-bps-bridge).**
Under the closed-sector Stokes--DT--BPS bridge, the G3 Stokes integer of the
figure-eight $4_1$ is a BPS/DT count:

$$
  A_\omega(4_1) \;=\; \dim \mathcal{H}_{\mathrm{BPS}}\big(T[4_1]\big) \;=\; 3 .
$$

**Derivation (through the bridge)**

The bridge supplies two identifications, valid for every knot $K$:

$$
  \mathfrak{S}(K) \;\overset{\text{GGM 3(d)}}{=}\; \Omega_{\mathrm{DT}}(K)
  \;\overset{\text{GPPV}}{=}\; \dim \mathcal{H}_{\mathrm{BPS}}(T[K]) .
$$

Specialise to $K = 4_1$ and supply the bridge-independent certified Stokes datum. In the $q \to 0$ limit of the $4_1$ Stokes matrix (Garoufalidis--Gu--Mariño, eq. (60)), the off-diagonal entry is $\mathfrak{S}(4_1) = S^+(0)_{01} = 3$. This value is proved unconditionally by decidable integer-matrix algebra from the certified GGM/DGG $q$-series $W_{-1}(0)$ (see [the physical role of $\mathrm{Im}\,q$](#rem:im-q-physical-role)). Composing,

$$
  \dim \mathcal{H}_{\mathrm{BPS}}(T[4_1])
  \;\overset{\text{GPPV}}{=}\; \Omega_{\mathrm{DT}}(4_1)
  \;\overset{\text{GGM 3(d)}}{=}\; \mathfrak{S}(4_1)
  \;=\; 3 .
$$

The value $3$ enters only from the certified Stokes computation; the bridge
class asserts no value of $A_\omega$. So the theorem *derives* that the
figure-eight observable $A_\omega$ **is** the BPS degeneracy of $T[4_1]$ and
equals $3$, without assuming the value (satisfying the non-degeneracy requirement of the bridge class).

**Scope**

The result is **conditional** on the adopted bridge
[Resurgent Stokes constants are Donaldson--Thomas / BPS degeneracies](#conj:stokes-dt-bps-bridge) **for $4_1$ as well as
in general**. Garoufalidis--Gu--Mariño state Conjecture 3(d) as a conjecture and do
not prove it for any knot. What they prove is their Conjecture 5 for $4_1$ and
$5_2$ (their Theorem 6), and they verify Conjecture 4 by computation. So no
instance of the bridge is discharged. The result is **not** carried downstream:
no mass prediction and no rung of the $Q_\beta$ ladder depends on it. The *internal*
derivation of the integer $3$ from the QOU categorical drivers (Hecke $H_3$ /
Bring / Wedderburn), rather than importing it from Garoufalidis--Gu--Mariño,
remains open.

The bridge here is the **closed** / state-integral BPS sector. The **open**-HOMFLY-PT
Gukov--Stošić bridge gives the $4_1$ count $\det(4_1) = 5$ (five HOMFLY-PT-homology
generators / five quiver nodes) and does *not* reproduce the $4_1$ Stokes integer
$3$; see the
non-degeneracy discussion in
[Resurgent Stokes constants are Donaldson--Thomas / BPS degeneracies](#conj:stokes-dt-bps-bridge).
