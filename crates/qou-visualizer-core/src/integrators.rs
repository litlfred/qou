//! Symplectic Integrators & Huygens Cycloid Tautochrone Mechanics (`integrators`).
//!
//! Provides:
//! 1. Generic [`ConservativeSystem`] trait + zero-allocation 2nd-order [`SymplecticStepper`]
//!    (Störmer–Verlet / Velocity-Verlet).
//! 2. **Huygens's Cycloid Tautochrone & Evolute Cheek Constraint** (*Horologium Oscillatorium*,
//!    Christiaan Huygens, 1673):
//!    - Inverted cycloid `(x(theta), y(theta)) = (R (theta - sin theta), R (1 - cos theta))`
//!      for `theta in [0, 2 pi]` (lowest vertex at `theta = pi`, `(pi R, 2 R)`), with shifted
//!      vertex-centered angle `phi = theta - pi in [-pi, pi]` giving bottom-at-origin coordinates
//!      `X(phi) = R (phi + sin phi)`, `Y(phi) = R (1 - cos phi)` (`Y in [0, 2 R]`).
//!    - Cycloidal evolute cheeks `(x_ev(theta), y_ev(theta)) = (R (theta + sin theta), -R (1 - cos theta))`
//!      from suspension cusp `(pi R, -2 R)`: a flexible thread of length `4 R` wrapping off the
//!      cycloidal cheeks constrains the bob to trace the exact inverted cycloid!
//!    - Intrinsic arc-length from vertex `s(phi) = 4 R sin(phi / 2) in [-4 R, +4 R]`, reducing
//!      gravity along the cycloid to an **exact linear harmonic oscillator** at `q = 1`:
//!      `d^2 s / dt^2 = -(g / (4 R)) s`, with **amplitude-independent period** `T_0 = 4 pi sqrt(R / g)`
//!      so beads released simultaneously from arbitrary heights reach the vertex at identical
//!      quarter-period `T_0 / 4 = pi sqrt(R / g)`, contrasted against `q > 1` aether torsion!

use std::f64::consts::PI;

use crate::constants::hbar_q;

/// Trait for conservative `N`-body / constrained Hamiltonian systems in 3D.
pub trait ConservativeSystem {
    /// Number of dynamical degrees/nodes.
    fn node_count(&self) -> usize;

    /// Immutable slice of node positions `[x, y, z]`.
    fn positions(&self) -> &[[f64; 3]];

    /// Mutable slice of node positions `[x, y, z]`.
    fn positions_mut(&mut self) -> &mut [[f64; 3]];

    /// Immutable slice of node velocities `[vx, vy, vz]`.
    fn velocities(&self) -> &[[f64; 3]];

    /// Mutable slice of node velocities `[vx, vy, vz]`.
    fn velocities_mut(&mut self) -> &mut [[f64; 3]];

    /// Recompute accelerations `a_i = F_i / m_i` into `out_accels` and return potential energy `V(x)`.
    fn compute_accelerations(&mut self, out_accels: &mut [[f64; 3]]) -> f64;

    /// Optional per-step hook after drift `(idx, dx, dy, dz)`.
    fn on_post_drift(&mut self, _dt: f64) {}
}

/// Reusable, zero-allocation Velocity-Verlet symplectic integrator.
#[derive(Debug, Clone, Default)]
pub struct SymplecticStepper {
    accel_buf: Vec<[f64; 3]>,
    initialized: bool,
}

impl SymplecticStepper {
    pub fn new(capacity: usize) -> Self {
        Self {
            accel_buf: vec![[0.0; 3]; capacity],
            initialized: false,
        }
    }

    pub fn invalidate(&mut self) {
        self.initialized = false;
    }

    /// Advance `sys` by `substeps` Velocity-Verlet steps of size `dt` (`0` heap allocations once sized).
    pub fn step<S: ConservativeSystem>(&mut self, sys: &mut S, dt: f64, substeps: usize) -> f64 {
        let n = sys.node_count();
        if self.accel_buf.len() != n {
            self.accel_buf.resize(n, [0.0; 3]);
            self.initialized = false;
        }
        let mut v_pot = if !self.initialized {
            self.initialized = true;
            sys.compute_accelerations(&mut self.accel_buf)
        } else {
            0.0
        };

        let half_dt = 0.5 * dt;
        for _ in 0..substeps.max(1) {
            {
                let vels = sys.velocities_mut();
                for (v, a) in vels.iter_mut().zip(self.accel_buf.iter()) {
                    v[0] += half_dt * a[0];
                    v[1] += half_dt * a[1];
                    v[2] += half_dt * a[2];
                }
            }
            {
                // Update positions inline without allocating:
                for i in 0..n {
                    let vx = sys.velocities()[i][0];
                    let vy = sys.velocities()[i][1];
                    let vz = sys.velocities()[i][2];
                    let pos = &mut sys.positions_mut()[i];
                    pos[0] += dt * vx;
                    pos[1] += dt * vy;
                    pos[2] += dt * vz;
                }
            }
            sys.on_post_drift(dt);
            v_pot = sys.compute_accelerations(&mut self.accel_buf);
            {
                let vels = sys.velocities_mut();
                for (v, a) in vels.iter_mut().zip(self.accel_buf.iter()) {
                    v[0] += half_dt * a[0];
                    v[1] += half_dt * a[1];
                    v[2] += half_dt * a[2];
                }
            }
        }
        v_pot
    }
}

/// Geometry and dynamics of Huygens's 1673 Cycloid Tautochrone & Evolute Cheek Pendulum.
#[derive(Debug, Clone, Copy)]
#[cfg_attr(feature = "serde", derive(serde::Serialize, serde::Deserialize))]
pub struct HuygensTautochrone {
    /// Generating circle radius `R` (total arc half-length `4 R`, pendulum string length `L = 4 R`).
    pub radius_r: f64,
    /// Effective gravitational acceleration `g` (`[length / time^2]`).
    pub gravity_g: f64,
    /// Aether deformation modulus `q >= 1.0` (`q = 1.0` gives exact amplitude-independent Huygens isochrony).
    pub q_modulus: f64,
    /// Nonlinear torsion anharmonicity coefficient `gamma_tors` multiplying `hbar_q^2 (s / 4R)^2`.
    pub torsion_anharmonicity: f64,
}

impl Default for HuygensTautochrone {
    fn default() -> Self {
        Self {
            radius_r: 1.0,
            gravity_g: 9.806_65,
            q_modulus: 1.0,
            torsion_anharmonicity: 1.0,
        }
    }
}

impl HuygensTautochrone {
    /// Classical Huygens *Horologium Oscillatorium* coordinates `(x(theta), y(theta))` for `theta in [0, 2 pi]`
    /// (`y` downward from cusp line `y = 0` to lowest vertex `(pi R, 2 R)`):
    /// `x(theta) = R (theta - sin theta)`, `y(theta) = R (1 - cos theta)`.
    #[inline]
    pub fn horologium_cycloid_xy(&self, theta: f64) -> [f64; 2] {
        let r = self.radius_r;
        [r * (theta - theta.sin()), r * (1.0 - theta.cos())]
    }

    /// Classical Huygens evolute cheek coordinates `(x_ev(theta), y_ev(theta))` for `theta in [0, 2 pi]`:
    /// `x_ev(theta) = R (theta + sin theta)`, `y_ev(theta) = -R (1 - cos theta)` (meeting at suspension `(pi R, -2 R)`).
    #[inline]
    pub fn horologium_evolute_cheek_xy(&self, theta: f64) -> [f64; 2] {
        let r = self.radius_r;
        [r * (theta + theta.sin()), -r * (1.0 - theta.cos())]
    }

    /// Vertex-centered Cartesian coordinates `(X(phi), Y(phi))` with `(0, 0)` at the bottom vertex (`phi = theta - pi in [-pi, pi]`, `Y >= 0` upward):
    /// `X(phi) = R (phi + sin phi)`, `Y(phi) = R (1 - cos phi)`.
    #[inline]
    pub fn vertex_centered_xy(&self, phi: f64) -> [f64; 2] {
        let r = self.radius_r;
        [r * (phi + phi.sin()), r * (1.0 - phi.cos())]
    }

    /// Vertex-centered suspension cusp `(0, 4 R)` and evolute cheek `(X_cheek(phi), Y_cheek(phi))`
    /// where a taut thread of length `4 R` wraps tangent to the cheek at `phi` and reaches the bob at `(X(phi), Y(phi))`!
    #[inline]
    pub fn vertex_centered_cheek_and_tangent(&self, phi: f64) -> ([f64; 2], [f64; 2]) {
        let r = self.radius_r;
        let phi_clamped = phi.clamp(-PI, PI);
        let bob = self.vertex_centered_xy(phi_clamped);
        // Evolute tangent point where thread leaves the cycloidal cheek:
        let cheek = [
            r * (phi_clamped - phi_clamped.sin()),
            r * (3.0 + phi_clamped.cos()),
        ];
        (cheek, bob)
    }

    /// Intrinsic arc-length `s = 4 R sin(phi / 2) in [-4 R, +4 R]` to angle `phi in [-pi, +pi]`.
    #[inline]
    pub fn phi_from_arclength(&self, s: f64) -> f64 {
        let ratio = (s / (4.0 * self.radius_r.max(1e-12))).clamp(-1.0, 1.0);
        2.0 * ratio.asin()
    }

    #[inline]
    pub fn arclength_from_phi(&self, phi: f64) -> f64 {
        4.0 * self.radius_r * (0.5 * phi).sin()
    }

    /// Exact amplitude-independent classical tautochrone period `T_0 = 4 pi sqrt(R / g)`.
    #[inline]
    pub fn classical_period(&self) -> f64 {
        4.0 * PI * (self.radius_r.max(1e-12) / self.gravity_g.max(1e-12)).sqrt()
    }

    /// Tangential acceleration `d^2 s / dt^2` along intrinsic arc-length `s`.
    #[inline]
    pub fn tangential_acceleration(&self, s: f64) -> f64 {
        let r = self.radius_r.max(1e-12);
        let q = self.q_modulus.max(0.5);
        let hq = hbar_q(q);
        let u = s / (4.0 * r);
        let omega_q_sq = self.gravity_g / (4.0 * r * q * q);
        -omega_q_sq * s * (1.0 + self.torsion_anharmonicity * hq * hq * u * u)
    }
}

/// A bead sliding frictionlessly (or suspended by evolute cheek thread) on a [`HuygensTautochrone`].
#[derive(Debug, Clone)]
#[cfg_attr(feature = "serde", derive(serde::Serialize, serde::Deserialize))]
pub struct TautochroneBead {
    pub id: usize,
    pub release_phi_rad: f64,
    pub s: f64,
    pub v_s: f64,
    pub pos_xy: [f64; 2],
    pub cheek_contact_xy: [f64; 2],
    pub first_vertex_arrival_time: Option<f64>,
}

/// Multi-bead simultaneous Huygens tautochrone race (`q = 1` exact isochrony vs `q > 1` aether shift).
#[derive(Debug, Clone)]
#[cfg_attr(feature = "serde", derive(serde::Serialize, serde::Deserialize))]
pub struct HuygensTautochroneRace {
    pub curve: HuygensTautochrone,
    pub time: f64,
    pub beads: Vec<TautochroneBead>,
}

impl HuygensTautochroneRace {
    pub fn new(curve: HuygensTautochrone, release_angles_phi: &[f64]) -> Self {
        let beads = release_angles_phi
            .iter()
            .enumerate()
            .map(|(id, &phi0)| {
                let phi_c = phi0.clamp(-0.98 * PI, 0.98 * PI);
                let s0 = curve.arclength_from_phi(phi_c);
                let (cheek, bob) = curve.vertex_centered_cheek_and_tangent(phi_c);
                TautochroneBead {
                    id,
                    release_phi_rad: phi_c,
                    s: s0,
                    v_s: 0.0,
                    pos_xy: bob,
                    cheek_contact_xy: cheek,
                    first_vertex_arrival_time: None,
                }
            })
            .collect();
        Self {
            curve,
            time: 0.0,
            beads,
        }
    }

    /// Symplectic Störmer–Verlet step in intrinsic arc-length `(s, v_s)` with exact interpolated
    /// `s = 0` crossing time detection.
    pub fn step(&mut self, dt: f64, substeps: usize) {
        let half_dt = 0.5 * dt;
        for _ in 0..substeps.max(1) {
            let t0 = self.time;
            for bead in &mut self.beads {
                let s_prev = bead.s;
                let a0 = self.curve.tangential_acceleration(s_prev);
                let v_half = bead.v_s + half_dt * a0;
                let mut s_next = s_prev + dt * v_half;
                let s_max = 3.999 * self.curve.radius_r;
                if s_next.abs() > s_max {
                    s_next = s_next.clamp(-s_max, s_max);
                }
                let a1 = self.curve.tangential_acceleration(s_next);
                let v_next = v_half + half_dt * a1;

                if bead.first_vertex_arrival_time.is_none()
                    && ((s_prev > 0.0 && s_next <= 0.0) || (s_prev < 0.0 && s_next >= 0.0))
                {
                    let frac = s_prev.abs() / (s_prev.abs() + s_next.abs()).max(1e-18);
                    bead.first_vertex_arrival_time = Some(t0 + frac * dt);
                }

                bead.s = s_next;
                bead.v_s = v_next;
                let phi = self.curve.phi_from_arclength(s_next);
                let (cheek, bob) = self.curve.vertex_centered_cheek_and_tangent(phi);
                bead.cheek_contact_xy = cheek;
                bead.pos_xy = bob;
            }
            self.time += dt;
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::constants::Q0_PROTON;

    #[test]
    fn huygens_tautochrone_is_amplitude_independent_at_q_one_and_shifts_at_q0() {
        let curve_q1 = HuygensTautochrone::default();
        let expected_quarter = 0.25 * curve_q1.classical_period();
        let angles = [0.22, 0.85, 1.65, 2.75];
        let mut race_q1 = HuygensTautochroneRace::new(curve_q1, &angles);
        race_q1.step(1e-4, 15_000);

        for bead in &race_q1.beads {
            let t_arr = bead.first_vertex_arrival_time.expect("all beads arrive");
            assert!(
                (t_arr - expected_quarter).abs() < 1e-6,
                "Huygens isochrony violated at phi0={}: got {t_arr} vs {expected_quarter}",
                bead.release_phi_rad
            );
        }

        // Verify string length from cheek contact to bob + wrapped cheek arc == 4 R:
        for &phi in &[0.0_f64, 0.7, 1.5, 2.4] {
            let (cheek, bob) = curve_q1.vertex_centered_cheek_and_tangent(phi);
            let free_len = ((bob[0] - cheek[0]).powi(2) + (bob[1] - cheek[1]).powi(2)).sqrt();
            // Evolute arc wrapped from suspension (0, 4R) down to cheek(phi) is 4R (1 - cos(phi/2)):
            let wrapped_len = 4.0 * curve_q1.radius_r * (1.0 - (0.5 * phi).cos());
            assert!(
                ((free_len + wrapped_len) - 4.0 * curve_q1.radius_r).abs() < 1e-13,
                "Evolute involute string identity 4R violated at phi={phi}"
            );
        }

        // At q = q_0^{(p)} > 1, anharmonic torsion splits arrival times across amplitudes:
        let curve_q0 = HuygensTautochrone {
            q_modulus: Q0_PROTON,
            torsion_anharmonicity: 2.0,
            ..HuygensTautochrone::default()
        };
        let mut race_q0 = HuygensTautochroneRace::new(curve_q0, &[0.25, 2.75]);
        race_q0.step(1e-4, 18_000);
        let t_small = race_q0.beads[0].first_vertex_arrival_time.unwrap();
        let t_large = race_q0.beads[1].first_vertex_arrival_time.unwrap();
        assert!((t_small - t_large).abs() > 1e-4);
    }
}
