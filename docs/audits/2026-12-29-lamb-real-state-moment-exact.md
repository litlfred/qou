# The Lamb real-state moment, evaluated exactly (2026-12-29)

Bean `qou-l5re`, conjecture `conj:lamb-self-energy-real-state`
([block](../../folio/quantum-observable-universe/observations/lamb-self-energy-real-state.md)).
Check script and witness:
[`stage5_exact_moment.py`](../../computations/probes/lamb_selfenergy_a50_realstate/stage5_exact_moment.py).

## Result

Let $g_{\mathrm{lit}}(t) = -\operatorname{Im} R(-t + i0)/\pi$ be the cut of the electron factor
$R(x) = x L(x)$ of hep-ph/9610443 eq. (3), and $g_{\mathrm{base}}(t) = \tfrac23\,t/(1+t)$. Then,
exactly,

$$
K_{\mathrm{lit}} = \int_0^\infty \frac{g_{\mathrm{lit}}(t) - g_{\mathrm{base}}(t)}{t^{5/2}}\,dt
= \frac{95\pi}{768} + \frac{\pi}{4}\ln 2 = \frac{\pi\,(95 + 192\ln 2)}{768}.
$$

**What this changes.** The conjecture says the same moment of the **real-state** cut $g$ has this
value. Stage 3 showed $g = g_{\mathrm{lit}}$ at 4814 points to $10^{-19}$ to $10^{-28}$. So the
conjecture now reduces to one pointwise statement:

> the real-state cut equals the closed form of $g_{\mathrm{lit}}$ below, for every $t > 0$.

The moment itself is no longer numerical. The pointwise identity still is, so the conjecture is
**reduced, not closed**, and the bean stays open (AGENTS rule 13a).

**Scope.** This is the classical evaluation of the $\alpha(Z\alpha)^5$ self-energy coefficient from the
electron factor, done in the virtuality-cut variable. It re-derives a literature value; it is not new
physics. Its use here is that it removes the integral from the open part of the conjecture.

## 1. The cut in closed form

Write $x = -t + i0$, so $\ln x = \ln t + i\pi$, and $c(t) = \tfrac12 - \tfrac t8 + \tfrac2t$ (the
real coefficient of $J$ in $L$). The imaginary parts of the building blocks are:

- $\ln x$: $\pi$.
- $J(x) = \int_0^1 \ln\frac{1 + xz(1-z)}{xz}\,\frac{dz}{1 - xz^2}$: the factor $1/(xz)$ gives
  $-\pi\int_0^1 \frac{dz}{1+tz^2} = -\pi\,\frac{\arctan\sqrt t}{\sqrt t}$. For $t > 4$, $1 - tz(1-z)$
  is negative between the roots $z_\pm = (1 \pm \sqrt{1-4/t})/2$ and adds
  $\pi\,\frac{\arctan(\sqrt t z_+) - \arctan(\sqrt t z_-)}{\sqrt t} = \pi\,\frac{\arctan(\sqrt{t-4}/2)}{\sqrt t}$
  (using $z_+z_- = 1/t$, $z_+ - z_- = \sqrt{1-4/t}$).
- $H(x) = 2\operatorname{artanh}(w)/w$, $w^2 = x/(x+4)$: real for $t < 4$; for $t > 4$,
  $\operatorname{Im} H = \pi\sqrt{(t-4)/t}$, sign fixed by $+i0$ and checked numerically.

No logarithm survives in the imaginary part. With $h = \pi\sqrt{(t-4)/t}\,[t>4]$,

$$
g_{\mathrm{lit}}(t) = \frac t\pi\Bigl[\frac\pi2 - \frac{\pi t}{8(1+t)} + \frac{2\pi}t
- c(t)\,\pi\frac{\arctan\sqrt t}{\sqrt t}\Bigr]
+ \frac t\pi\Bigl[-\frac h2 + \frac h{4-t} - \frac{3h}{2t} + c(t)\,\pi\frac{\arctan(\sqrt{t-4}/2)}{\sqrt t}\Bigr]_{t>4}.
$$

It matches the numerical $\operatorname{Im} R$ of stage 2b at eight $t$ from $0.01$ to $10^4$ to
$1.4\times10^{-23}$ (step 1 of the script). Its expansions reproduce the two constants stage 3 read off
the real-state cut: $g - g_{\mathrm{base}} = \tfrac{13}{30}t^2 - \tfrac{167}{420}t^3 + \dots$, and
$g \to \tfrac13$ at large $t$.

## 2. The moment

Split $K = I_1 + I_2$, the first bracket and the $t > 4$ bracket, each with the common cutoff $T$. Each
diverges like $\ln T$; the divergences cancel.

**$I_1$, with $t = u^2$.** Partial fractions (exact, checked by sympy) give the integrand

$$
\arctan u\,\Bigl(\frac1{4u} - \frac1{u^3} - \frac4{u^5}\Bigr) + \frac4{u^4} - \frac1{3u^2} + \frac{13}{12(1+u^2)} .
$$

Integrate the $\arctan$ part by parts with $A(u) = \tfrac14\ln u + \tfrac1{2u^2} + \tfrac1{u^4}$. The
remainder is $\frac3{u^4} + \frac1{6u^2} + \frac{7}{12(1+u^2)} - \frac{\ln u}{4(1+u^2)}$. So a primitive is

$$
G(u) = A(u)\arctan u - \frac1{u^3} - \frac1{6u} + \frac7{12}\arctan u - \frac14\int_0^u\frac{\ln s}{1+s^2}\,ds .
$$

$G(0^+) = 0$: the $u^{-3}$ and $u^{-1}$ poles of $A\arctan u$ cancel against the next two terms. As
$u = \sqrt T \to \infty$, $\int_0^\infty \ln s/(1+s^2)\,ds = 0$, so

$$
I_1(T) = \frac\pi{16}\ln T + \frac{7\pi}{24} + o(1).
$$

**$I_2$, with $t = 4\sec^2\theta$** ($\arctan(\sqrt{t-4}/2) = \theta$). The integrand becomes

$$
\frac\theta4\,\sin\theta\Bigl(\cos^3\theta + \cos\theta - \frac1{\cos\theta}\Bigr) - \frac{4 + \cos^2\theta - 3\cos^4\theta}8 .
$$

On $[0, \pi/2]$: the last term gives $-\tfrac18\bigl(2\pi + \tfrac\pi4 - \tfrac{9\pi}{16}\bigr) = -\tfrac{27\pi}{128}$;
$\int\theta\sin\theta\cos\theta = \tfrac\pi8$ and $\int\theta\sin\theta\cos^3\theta = \tfrac{3\pi}{64}$ give
$\tfrac{11\pi}{256}$. The last piece, $-\tfrac14\int_0^\Theta\theta\tan\theta\,d\theta$, diverges; by parts
it equals $\tfrac14\Theta\ln\cos\Theta - \tfrac14\int_0^\Theta\ln\cos\theta\,d\theta$. With
$\cos\Theta = 2/\sqrt T$ and $\int_0^{\pi/2}\ln\cos = -\tfrac\pi2\ln2$ it is
$\tfrac\pi4\ln 2 - \tfrac\pi{16}\ln T + o(1)$. So

$$
I_2(T) = -\frac\pi{16}\ln T - \frac{43\pi}{256} + \frac\pi4\ln 2 + o(1).
$$

**Sum.** $K = \tfrac{7\pi}{24} - \tfrac{43\pi}{256} + \tfrac\pi4\ln2 = \tfrac{95\pi}{768} + \tfrac{192\pi\ln 2}{768}$. ∎

A 50-digit quadrature of $K$ from the closed form agrees to $1.9\times10^{-28}$ (step 4).

## 3. What is left of the conjecture

| part | status |
|---|---|
| reduction $A_{50}^{\mathrm{SE}}/\pi = 16/3 - 8K/\pi$ | proved in Lean, ring-first (`LambSelfEnergyRealState`) |
| moment of the literature cut, $768K_{\mathrm{lit}} = \pi(95 + 192\ln2)$ | **proved here** (analysis, written out above; not in Lean) |
| real-state cut $=$ closed form of $g_{\mathrm{lit}}$, pointwise | numerical, $10^{-19}$ to $10^{-28}$ at 4814 points |
| premises R-a to R-e | named, not derived |

The open item is therefore a closed-form evaluation of the Cutkosky two-body phase-space integrals.
Each is an angular integral of a rational function, so arctangents and square roots are the expected
outcome, as in the closed form above. That is the next honest step. It is a computation, not a search,
so it needs no preregistration beyond the existing P2b-ii.

Proposed paper change (not applied; owner's call): restate the conjecture as the pointwise cut identity,
and state the moment evaluation as a proposition with this proof.
