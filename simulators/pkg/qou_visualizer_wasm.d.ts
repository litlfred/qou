/* tslint:disable */
/* eslint-disable */

/**
 * Stateful WebAssembly Double-Slit Interferometry & Monte-Carlo Buildup Engine.
 */
export class DoubleSlitEngine {
    free(): void;
    [Symbol.dispose](): void;
    configure(mode_slug: string, species_slug: string, kinetic_energy_ev: number, slit_width_nm: number, slit_separation_nm: number, mask_u: number, exploratory_q: number, wall_channel_slug: string, reeb_coupling: number, detector_decoherence: number, theta_max_mrad: number, grid_points: number, reset_hits: boolean): void;
    configure_photonic_hecke(phi0: number, phi1: number, psi0: number, psi1: number, polarization_rad: number, reset_hits: boolean): void;
    envelope(): Float64Array;
    histogram(): Uint32Array;
    hits_xy(): Float64Array;
    intensity_fraunhofer_ref(): Float64Array;
    intensity_incoherent_sum(): Float64Array;
    intensity_p12(): Float64Array;
    intensity_p1(): Float64Array;
    intensity_p2(): Float64Array;
    metrics_json(): string;
    constructor(seed: bigint);
    reset_buildup(): void;
    sample_detections(count: number): Float64Array;
    theta_mrad(): Float64Array;
    total_hits(): bigint;
}

/**
 * Stateful WebAssembly Huygens Cycloid Tautochrone & Evolute Cheek Engine.
 */
export class HuygensTautochroneEngine {
    free(): void;
    [Symbol.dispose](): void;
    constructor(q_modulus: number);
    snapshot_json(): string;
    step(dt: number, substeps: number): void;
}

/**
 * Stateful WebAssembly Symplectic Particle & Vortex-Filament Network Engine.
 */
export class ParticleNetworkEngine {
    free(): void;
    [Symbol.dispose](): void;
    constructor(preset_slug: string, projectile_slug: string);
    packed_nodes(): Float64Array;
    reset(preset_slug: string, projectile_slug: string, q0_core: number): void;
    snapshot_json(): string;
    step(substeps: number): void;
    trigger_reconnection(): boolean;
}

export function qou_visualizer_version(): string;

export function qou_viz_bach_fig3e_phys_bins(): Float64Array;

export function qou_viz_constants_json(): string;

export function qou_viz_huygens_wavelets_m(wavelength_m: number, q_eff: number, phase_offset_rad: number, max_radius_m: number, max_crests: number): Float64Array;

export function qou_viz_julia_inverse_orbit(q: number, point_count: number, seed: bigint): Float64Array;

export function qou_viz_quantum_integer(n: number, q_num: bigint, q_den: bigint): string;

export function qou_viz_species_catalog_json(): string;

export function qou_viz_wenzl_spectrum_json(n: number, q: number): string;

export type InitInput = RequestInfo | URL | Response | BufferSource | WebAssembly.Module;

export interface InitOutput {
    readonly memory: WebAssembly.Memory;
    readonly __wbg_doubleslitengine_free: (a: number, b: number) => void;
    readonly __wbg_huygenstautochroneengine_free: (a: number, b: number) => void;
    readonly __wbg_particlenetworkengine_free: (a: number, b: number) => void;
    readonly doubleslitengine_configure: (a: number, b: number, c: number, d: number, e: number, f: number, g: number, h: number, i: number, j: number, k: number, l: number, m: number, n: number, o: number, p: number, q: number) => void;
    readonly doubleslitengine_configure_photonic_hecke: (a: number, b: number, c: number, d: number, e: number, f: number, g: number) => void;
    readonly doubleslitengine_envelope: (a: number) => [number, number];
    readonly doubleslitengine_histogram: (a: number) => [number, number];
    readonly doubleslitengine_hits_xy: (a: number) => [number, number];
    readonly doubleslitengine_intensity_fraunhofer_ref: (a: number) => [number, number];
    readonly doubleslitengine_intensity_incoherent_sum: (a: number) => [number, number];
    readonly doubleslitengine_intensity_p1: (a: number) => [number, number];
    readonly doubleslitengine_intensity_p12: (a: number) => [number, number];
    readonly doubleslitengine_intensity_p2: (a: number) => [number, number];
    readonly doubleslitengine_metrics_json: (a: number) => [number, number];
    readonly doubleslitengine_new: (a: bigint) => number;
    readonly doubleslitengine_reset_buildup: (a: number) => void;
    readonly doubleslitengine_sample_detections: (a: number, b: number) => [number, number];
    readonly doubleslitengine_theta_mrad: (a: number) => [number, number];
    readonly doubleslitengine_total_hits: (a: number) => bigint;
    readonly huygenstautochroneengine_new: (a: number) => number;
    readonly huygenstautochroneengine_snapshot_json: (a: number) => [number, number];
    readonly huygenstautochroneengine_step: (a: number, b: number, c: number) => void;
    readonly particlenetworkengine_new: (a: number, b: number, c: number, d: number) => number;
    readonly particlenetworkengine_packed_nodes: (a: number) => [number, number];
    readonly particlenetworkengine_reset: (a: number, b: number, c: number, d: number, e: number, f: number) => void;
    readonly particlenetworkengine_snapshot_json: (a: number) => [number, number];
    readonly particlenetworkengine_step: (a: number, b: number) => void;
    readonly particlenetworkengine_trigger_reconnection: (a: number) => number;
    readonly qou_visualizer_version: () => [number, number];
    readonly qou_viz_bach_fig3e_phys_bins: () => [number, number];
    readonly qou_viz_constants_json: () => [number, number];
    readonly qou_viz_huygens_wavelets_m: (a: number, b: number, c: number, d: number, e: number) => [number, number];
    readonly qou_viz_julia_inverse_orbit: (a: number, b: number, c: bigint) => [number, number];
    readonly qou_viz_quantum_integer: (a: number, b: bigint, c: bigint) => [number, number];
    readonly qou_viz_species_catalog_json: () => [number, number];
    readonly qou_viz_wenzl_spectrum_json: (a: number, b: number) => [number, number];
    readonly __wbindgen_externrefs: WebAssembly.Table;
    readonly __wbindgen_malloc: (a: number, b: number) => number;
    readonly __wbindgen_realloc: (a: number, b: number, c: number, d: number) => number;
    readonly __wbindgen_free: (a: number, b: number, c: number) => void;
    readonly __wbindgen_start: () => void;
}

export type SyncInitInput = BufferSource | WebAssembly.Module;

/**
 * Instantiates the given `module`, which can either be bytes or
 * a precompiled `WebAssembly.Module`.
 *
 * @param {{ module: SyncInitInput }} module - Passing `SyncInitInput` directly is deprecated.
 *
 * @returns {InitOutput}
 */
export function initSync(module: { module: SyncInitInput } | SyncInitInput): InitOutput;

/**
 * If `module_or_path` is {RequestInfo} or {URL}, makes a request and
 * for everything else, calls `WebAssembly.instantiate` directly.
 *
 * @param {{ module_or_path: InitInput | Promise<InitInput> }} module_or_path - Passing `InitInput` directly is deprecated.
 *
 * @returns {Promise<InitOutput>}
 */
export default function __wbg_init (module_or_path?: { module_or_path: InitInput | Promise<InitInput> } | InitInput | Promise<InitInput>): Promise<InitOutput>;
