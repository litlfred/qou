/* @ts-self-types="./qou_visualizer_wasm.d.ts" */

/**
 * Stateful WebAssembly Double-Slit Interferometry & Monte-Carlo Buildup Engine.
 */
export class DoubleSlitEngine {
    __destroy_into_raw() {
        const ptr = this.__wbg_ptr;
        this.__wbg_ptr = 0;
        DoubleSlitEngineFinalization.unregister(this);
        return ptr;
    }
    free() {
        const ptr = this.__destroy_into_raw();
        wasm.__wbg_doubleslitengine_free(ptr, 0);
    }
    /**
     * @param {string} mode_slug
     * @param {string} species_slug
     * @param {number} kinetic_energy_ev
     * @param {number} slit_width_nm
     * @param {number} slit_separation_nm
     * @param {number} mask_u
     * @param {number} exploratory_q
     * @param {string} wall_channel_slug
     * @param {number} reeb_coupling
     * @param {number} detector_decoherence
     * @param {number} theta_max_mrad
     * @param {number} grid_points
     * @param {boolean} reset_hits
     */
    configure(mode_slug, species_slug, kinetic_energy_ev, slit_width_nm, slit_separation_nm, mask_u, exploratory_q, wall_channel_slug, reeb_coupling, detector_decoherence, theta_max_mrad, grid_points, reset_hits) {
        const val4 = +kinetic_energy_ev;
        const val5 = +slit_width_nm;
        const val6 = +slit_separation_nm;
        const val7 = +mask_u;
        const val8 = +exploratory_q;
        const val9 = +reeb_coupling;
        const val10 = +detector_decoherence;
        const val11 = +theta_max_mrad;
        const val12 = +grid_points;
        const val13 = +reset_hits;
        let ptr0, len0, ptr1, len1, ptr2, len2;
        try {
            ptr0 = passStringToWasm0(mode_slug, wasm.__wbindgen_malloc, wasm.__wbindgen_realloc);
            len0 = WASM_VECTOR_LEN;
            ptr1 = passStringToWasm0(species_slug, wasm.__wbindgen_malloc, wasm.__wbindgen_realloc);
            len1 = WASM_VECTOR_LEN;
            ptr2 = passStringToWasm0(wall_channel_slug, wasm.__wbindgen_malloc, wasm.__wbindgen_realloc);
            len2 = WASM_VECTOR_LEN;
        } catch (e) {
            if (ptr2) { wasm.__wbindgen_free(ptr2, len2 * 1, 1); }
            if (ptr1) { wasm.__wbindgen_free(ptr1, len1 * 1, 1); }
            if (ptr0) { wasm.__wbindgen_free(ptr0, len0 * 1, 1); }
            throw e;
        }
        wasm.doubleslitengine_configure(this.__wbg_ptr, ptr0, len0, ptr1, len1, val4, val5, val6, val7, val8, ptr2, len2, val9, val10, val11, val12, val13);
    }
    /**
     * @param {number} phi0
     * @param {number} phi1
     * @param {number} psi0
     * @param {number} psi1
     * @param {number} polarization_rad
     * @param {boolean} reset_hits
     */
    configure_photonic_hecke(phi0, phi1, psi0, psi1, polarization_rad, reset_hits) {
        wasm.doubleslitengine_configure_photonic_hecke(this.__wbg_ptr, phi0, phi1, psi0, psi1, polarization_rad, reset_hits);
    }
    /**
     * @returns {Float64Array}
     */
    envelope() {
        const ret = wasm.doubleslitengine_envelope(this.__wbg_ptr);
        var v1 = getArrayF64FromWasm0(ret[0], ret[1]).slice();
        wasm.__wbindgen_free(ret[0], ret[1] * 8, 8);
        return v1;
    }
    /**
     * @returns {Uint32Array}
     */
    histogram() {
        const ret = wasm.doubleslitengine_histogram(this.__wbg_ptr);
        var v1 = getArrayU32FromWasm0(ret[0], ret[1]).slice();
        wasm.__wbindgen_free(ret[0], ret[1] * 4, 4);
        return v1;
    }
    /**
     * @returns {Float64Array}
     */
    hits_xy() {
        const ret = wasm.doubleslitengine_hits_xy(this.__wbg_ptr);
        var v1 = getArrayF64FromWasm0(ret[0], ret[1]).slice();
        wasm.__wbindgen_free(ret[0], ret[1] * 8, 8);
        return v1;
    }
    /**
     * @returns {Float64Array}
     */
    intensity_fraunhofer_ref() {
        const ret = wasm.doubleslitengine_intensity_fraunhofer_ref(this.__wbg_ptr);
        var v1 = getArrayF64FromWasm0(ret[0], ret[1]).slice();
        wasm.__wbindgen_free(ret[0], ret[1] * 8, 8);
        return v1;
    }
    /**
     * @returns {Float64Array}
     */
    intensity_incoherent_sum() {
        const ret = wasm.doubleslitengine_intensity_incoherent_sum(this.__wbg_ptr);
        var v1 = getArrayF64FromWasm0(ret[0], ret[1]).slice();
        wasm.__wbindgen_free(ret[0], ret[1] * 8, 8);
        return v1;
    }
    /**
     * @returns {Float64Array}
     */
    intensity_p12() {
        const ret = wasm.doubleslitengine_intensity_p12(this.__wbg_ptr);
        var v1 = getArrayF64FromWasm0(ret[0], ret[1]).slice();
        wasm.__wbindgen_free(ret[0], ret[1] * 8, 8);
        return v1;
    }
    /**
     * @returns {Float64Array}
     */
    intensity_p1() {
        const ret = wasm.doubleslitengine_intensity_p1(this.__wbg_ptr);
        var v1 = getArrayF64FromWasm0(ret[0], ret[1]).slice();
        wasm.__wbindgen_free(ret[0], ret[1] * 8, 8);
        return v1;
    }
    /**
     * @returns {Float64Array}
     */
    intensity_p2() {
        const ret = wasm.doubleslitengine_intensity_p2(this.__wbg_ptr);
        var v1 = getArrayF64FromWasm0(ret[0], ret[1]).slice();
        wasm.__wbindgen_free(ret[0], ret[1] * 8, 8);
        return v1;
    }
    /**
     * @returns {string}
     */
    metrics_json() {
        let deferred1_0;
        let deferred1_1;
        try {
            const ret = wasm.doubleslitengine_metrics_json(this.__wbg_ptr);
            deferred1_0 = ret[0];
            deferred1_1 = ret[1];
            return getStringFromWasm0(ret[0], ret[1]);
        } finally {
            wasm.__wbindgen_free(deferred1_0, deferred1_1, 1);
        }
    }
    /**
     * @param {bigint} seed
     */
    constructor(seed) {
        const ret = wasm.doubleslitengine_new(seed);
        this.__wbg_ptr = ret;
        DoubleSlitEngineFinalization.register(this, this.__wbg_ptr, this);
        return this;
    }
    reset_buildup() {
        wasm.doubleslitengine_reset_buildup(this.__wbg_ptr);
    }
    /**
     * @param {number} count
     * @returns {Float64Array}
     */
    sample_detections(count) {
        const ret = wasm.doubleslitengine_sample_detections(this.__wbg_ptr, count);
        var v1 = getArrayF64FromWasm0(ret[0], ret[1]).slice();
        wasm.__wbindgen_free(ret[0], ret[1] * 8, 8);
        return v1;
    }
    /**
     * @returns {Float64Array}
     */
    theta_mrad() {
        const ret = wasm.doubleslitengine_theta_mrad(this.__wbg_ptr);
        var v1 = getArrayF64FromWasm0(ret[0], ret[1]).slice();
        wasm.__wbindgen_free(ret[0], ret[1] * 8, 8);
        return v1;
    }
    /**
     * @returns {bigint}
     */
    total_hits() {
        const ret = wasm.doubleslitengine_total_hits(this.__wbg_ptr);
        return BigInt.asUintN(64, ret);
    }
}
if (Symbol.dispose) DoubleSlitEngine.prototype[Symbol.dispose] = DoubleSlitEngine.prototype.free;

/**
 * Stateful WebAssembly Huygens Cycloid Tautochrone & Evolute Cheek Engine.
 */
export class HuygensTautochroneEngine {
    __destroy_into_raw() {
        const ptr = this.__wbg_ptr;
        this.__wbg_ptr = 0;
        HuygensTautochroneEngineFinalization.unregister(this);
        return ptr;
    }
    free() {
        const ptr = this.__destroy_into_raw();
        wasm.__wbg_huygenstautochroneengine_free(ptr, 0);
    }
    /**
     * @param {number} q_modulus
     */
    constructor(q_modulus) {
        const ret = wasm.huygenstautochroneengine_new(q_modulus);
        this.__wbg_ptr = ret;
        HuygensTautochroneEngineFinalization.register(this, this.__wbg_ptr, this);
        return this;
    }
    /**
     * @returns {string}
     */
    snapshot_json() {
        let deferred1_0;
        let deferred1_1;
        try {
            const ret = wasm.huygenstautochroneengine_snapshot_json(this.__wbg_ptr);
            deferred1_0 = ret[0];
            deferred1_1 = ret[1];
            return getStringFromWasm0(ret[0], ret[1]);
        } finally {
            wasm.__wbindgen_free(deferred1_0, deferred1_1, 1);
        }
    }
    /**
     * @param {number} dt
     * @param {number} substeps
     */
    step(dt, substeps) {
        wasm.huygenstautochroneengine_step(this.__wbg_ptr, dt, substeps);
    }
}
if (Symbol.dispose) HuygensTautochroneEngine.prototype[Symbol.dispose] = HuygensTautochroneEngine.prototype.free;

/**
 * Stateful WebAssembly Symplectic Particle & Vortex-Filament Network Engine.
 */
export class ParticleNetworkEngine {
    __destroy_into_raw() {
        const ptr = this.__wbg_ptr;
        this.__wbg_ptr = 0;
        ParticleNetworkEngineFinalization.unregister(this);
        return ptr;
    }
    free() {
        const ptr = this.__destroy_into_raw();
        wasm.__wbg_particlenetworkengine_free(ptr, 0);
    }
    /**
     * @param {string} preset_slug
     * @param {string} projectile_slug
     */
    constructor(preset_slug, projectile_slug) {
        let ptr0, len0, ptr1, len1;
        try {
            ptr0 = passStringToWasm0(preset_slug, wasm.__wbindgen_malloc, wasm.__wbindgen_realloc);
            len0 = WASM_VECTOR_LEN;
            ptr1 = passStringToWasm0(projectile_slug, wasm.__wbindgen_malloc, wasm.__wbindgen_realloc);
            len1 = WASM_VECTOR_LEN;
        } catch (e) {
            if (ptr1) { wasm.__wbindgen_free(ptr1, len1 * 1, 1); }
            if (ptr0) { wasm.__wbindgen_free(ptr0, len0 * 1, 1); }
            throw e;
        }
        const ret = wasm.particlenetworkengine_new(ptr0, len0, ptr1, len1);
        this.__wbg_ptr = ret;
        ParticleNetworkEngineFinalization.register(this, this.__wbg_ptr, this);
        return this;
    }
    /**
     * @returns {Float64Array}
     */
    packed_nodes() {
        const ret = wasm.particlenetworkengine_packed_nodes(this.__wbg_ptr);
        var v1 = getArrayF64FromWasm0(ret[0], ret[1]).slice();
        wasm.__wbindgen_free(ret[0], ret[1] * 8, 8);
        return v1;
    }
    /**
     * @param {string} preset_slug
     * @param {string} projectile_slug
     * @param {number} q0_core
     */
    reset(preset_slug, projectile_slug, q0_core) {
        const val3 = +q0_core;
        let ptr0, len0, ptr1, len1;
        try {
            ptr0 = passStringToWasm0(preset_slug, wasm.__wbindgen_malloc, wasm.__wbindgen_realloc);
            len0 = WASM_VECTOR_LEN;
            ptr1 = passStringToWasm0(projectile_slug, wasm.__wbindgen_malloc, wasm.__wbindgen_realloc);
            len1 = WASM_VECTOR_LEN;
        } catch (e) {
            if (ptr1) { wasm.__wbindgen_free(ptr1, len1 * 1, 1); }
            if (ptr0) { wasm.__wbindgen_free(ptr0, len0 * 1, 1); }
            throw e;
        }
        wasm.particlenetworkengine_reset(this.__wbg_ptr, ptr0, len0, ptr1, len1, val3);
    }
    /**
     * @returns {string}
     */
    snapshot_json() {
        let deferred1_0;
        let deferred1_1;
        try {
            const ret = wasm.particlenetworkengine_snapshot_json(this.__wbg_ptr);
            deferred1_0 = ret[0];
            deferred1_1 = ret[1];
            return getStringFromWasm0(ret[0], ret[1]);
        } finally {
            wasm.__wbindgen_free(deferred1_0, deferred1_1, 1);
        }
    }
    /**
     * @param {number} substeps
     */
    step(substeps) {
        wasm.particlenetworkengine_step(this.__wbg_ptr, substeps);
    }
    /**
     * @returns {boolean}
     */
    trigger_reconnection() {
        const ret = wasm.particlenetworkengine_trigger_reconnection(this.__wbg_ptr);
        return ret !== 0;
    }
}
if (Symbol.dispose) ParticleNetworkEngine.prototype[Symbol.dispose] = ParticleNetworkEngine.prototype.free;

/**
 * @returns {string}
 */
export function qou_visualizer_version() {
    let deferred1_0;
    let deferred1_1;
    try {
        const ret = wasm.qou_visualizer_version();
        deferred1_0 = ret[0];
        deferred1_1 = ret[1];
        return getStringFromWasm0(ret[0], ret[1]);
    } finally {
        wasm.__wbindgen_free(deferred1_0, deferred1_1, 1);
    }
}

/**
 * @returns {Float64Array}
 */
export function qou_viz_bach_fig3e_phys_bins() {
    const ret = wasm.qou_viz_bach_fig3e_phys_bins();
    var v1 = getArrayF64FromWasm0(ret[0], ret[1]).slice();
    wasm.__wbindgen_free(ret[0], ret[1] * 8, 8);
    return v1;
}

/**
 * @returns {string}
 */
export function qou_viz_constants_json() {
    let deferred1_0;
    let deferred1_1;
    try {
        const ret = wasm.qou_viz_constants_json();
        deferred1_0 = ret[0];
        deferred1_1 = ret[1];
        return getStringFromWasm0(ret[0], ret[1]);
    } finally {
        wasm.__wbindgen_free(deferred1_0, deferred1_1, 1);
    }
}

/**
 * @param {number} wavelength_m
 * @param {number} q_eff
 * @param {number} phase_offset_rad
 * @param {number} max_radius_m
 * @param {number} max_crests
 * @returns {Float64Array}
 */
export function qou_viz_huygens_wavelets_m(wavelength_m, q_eff, phase_offset_rad, max_radius_m, max_crests) {
    const ret = wasm.qou_viz_huygens_wavelets_m(wavelength_m, q_eff, phase_offset_rad, max_radius_m, max_crests);
    var v1 = getArrayF64FromWasm0(ret[0], ret[1]).slice();
    wasm.__wbindgen_free(ret[0], ret[1] * 8, 8);
    return v1;
}

/**
 * @param {number} q
 * @param {number} point_count
 * @param {bigint} seed
 * @returns {Float64Array}
 */
export function qou_viz_julia_inverse_orbit(q, point_count, seed) {
    const ret = wasm.qou_viz_julia_inverse_orbit(q, point_count, seed);
    var v1 = getArrayF64FromWasm0(ret[0], ret[1]).slice();
    wasm.__wbindgen_free(ret[0], ret[1] * 8, 8);
    return v1;
}

/**
 * @param {number} n
 * @param {bigint} q_num
 * @param {bigint} q_den
 * @returns {string}
 */
export function qou_viz_quantum_integer(n, q_num, q_den) {
    let deferred1_0;
    let deferred1_1;
    try {
        const ret = wasm.qou_viz_quantum_integer(n, q_num, q_den);
        deferred1_0 = ret[0];
        deferred1_1 = ret[1];
        return getStringFromWasm0(ret[0], ret[1]);
    } finally {
        wasm.__wbindgen_free(deferred1_0, deferred1_1, 1);
    }
}

/**
 * @returns {string}
 */
export function qou_viz_species_catalog_json() {
    let deferred1_0;
    let deferred1_1;
    try {
        const ret = wasm.qou_viz_species_catalog_json();
        deferred1_0 = ret[0];
        deferred1_1 = ret[1];
        return getStringFromWasm0(ret[0], ret[1]);
    } finally {
        wasm.__wbindgen_free(deferred1_0, deferred1_1, 1);
    }
}

/**
 * @param {number} n
 * @param {number} q
 * @returns {string}
 */
export function qou_viz_wenzl_spectrum_json(n, q) {
    let deferred1_0;
    let deferred1_1;
    try {
        const ret = wasm.qou_viz_wenzl_spectrum_json(n, q);
        deferred1_0 = ret[0];
        deferred1_1 = ret[1];
        return getStringFromWasm0(ret[0], ret[1]);
    } finally {
        wasm.__wbindgen_free(deferred1_0, deferred1_1, 1);
    }
}
function __wbg_get_imports() {
    const import0 = {
        __proto__: null,
        __wbg___wbindgen_throw_4c88d8bf264fd984: function(arg0, arg1) {
            throw new Error(getStringFromWasm0(arg0, arg1));
        },
        __wbindgen_init_externref_table: function() {
            const table = wasm.__wbindgen_externrefs;
            table.set(0, undefined);
            table.set(1024, undefined);
            table.set(1025, null);
            table.set(1026, true);
            table.set(1027, false);
        },
    };
    return {
        __proto__: null,
        "./qou_visualizer_wasm_bg.js": import0,
    };
}

const DoubleSlitEngineFinalization = (typeof FinalizationRegistry === 'undefined')
    ? { register: () => {}, unregister: () => {} }
    : new FinalizationRegistry(ptr => wasm.__wbg_doubleslitengine_free(ptr, 1));
const HuygensTautochroneEngineFinalization = (typeof FinalizationRegistry === 'undefined')
    ? { register: () => {}, unregister: () => {} }
    : new FinalizationRegistry(ptr => wasm.__wbg_huygenstautochroneengine_free(ptr, 1));
const ParticleNetworkEngineFinalization = (typeof FinalizationRegistry === 'undefined')
    ? { register: () => {}, unregister: () => {} }
    : new FinalizationRegistry(ptr => wasm.__wbg_particlenetworkengine_free(ptr, 1));

function getArrayF64FromWasm0(ptr, len) {
    ptr = ptr >>> 0;
    return getFloat64ArrayMemory0().subarray(ptr / 8, ptr / 8 + len);
}

function getArrayU32FromWasm0(ptr, len) {
    ptr = ptr >>> 0;
    return getUint32ArrayMemory0().subarray(ptr / 4, ptr / 4 + len);
}

let cachedFloat64ArrayMemory0 = null;
function getFloat64ArrayMemory0() {
    if (cachedFloat64ArrayMemory0 === null || cachedFloat64ArrayMemory0.byteLength === 0) {
        cachedFloat64ArrayMemory0 = new Float64Array(wasm.memory.buffer);
    }
    return cachedFloat64ArrayMemory0;
}

function getStringFromWasm0(ptr, len) {
    ptr = ptr >>> 0;
    return decodeText(getUint8ArrayMemory0().subarray(ptr, ptr + len));
}

let cachedUint32ArrayMemory0 = null;
function getUint32ArrayMemory0() {
    if (cachedUint32ArrayMemory0 === null || cachedUint32ArrayMemory0.byteLength === 0) {
        cachedUint32ArrayMemory0 = new Uint32Array(wasm.memory.buffer);
    }
    return cachedUint32ArrayMemory0;
}

let cachedUint8ArrayMemory0 = null;
function getUint8ArrayMemory0() {
    if (cachedUint8ArrayMemory0 === null || cachedUint8ArrayMemory0.byteLength === 0) {
        cachedUint8ArrayMemory0 = new Uint8Array(wasm.memory.buffer);
    }
    return cachedUint8ArrayMemory0;
}

function passStringToWasm0(arg, malloc, realloc) {
    if (realloc === undefined) {
        const buf = cachedTextEncoder.encode(arg);
        const ptr = malloc(buf.length, 1) >>> 0;
        getUint8ArrayMemory0().subarray(ptr, ptr + buf.length).set(buf);
        WASM_VECTOR_LEN = buf.length;
        return ptr;
    }

    let len = arg.length;
    let ptr = malloc(len, 1) >>> 0;

    const mem = getUint8ArrayMemory0();

    let offset = 0;

    for (; offset < len; offset++) {
        const code = arg.charCodeAt(offset);
        if (code > 0x7F) break;
        mem[ptr + offset] = code;
    }
    if (offset !== len) {
        if (offset !== 0) {
            arg = arg.slice(offset);
        }
        ptr = realloc(ptr, len, len = offset + arg.length * 3, 1) >>> 0;
        const view = getUint8ArrayMemory0().subarray(ptr + offset, ptr + len);
        const ret = cachedTextEncoder.encodeInto(arg, view);

        offset += ret.written;
        ptr = realloc(ptr, len, offset, 1) >>> 0;
    }

    WASM_VECTOR_LEN = offset;
    return ptr;
}

let cachedTextDecoder = new TextDecoder('utf-8', { ignoreBOM: true });
cachedTextDecoder.decode();
const MAX_SAFARI_DECODE_BYTES = 2146435072;
let numBytesDecoded = 0;
function decodeText(bytes) {
    numBytesDecoded += bytes.length;
    if (numBytesDecoded >= MAX_SAFARI_DECODE_BYTES) {
        cachedTextDecoder = new TextDecoder('utf-8', { ignoreBOM: true });
        cachedTextDecoder.decode();
        numBytesDecoded = bytes.length;
    }
    return cachedTextDecoder.decode(bytes);
}

const cachedTextEncoder = new TextEncoder();

if (!('encodeInto' in cachedTextEncoder)) {
    cachedTextEncoder.encodeInto = function (arg, view) {
        const buf = cachedTextEncoder.encode(arg);
        view.set(buf);
        return {
            read: arg.length,
            written: buf.length
        };
    };
}

let WASM_VECTOR_LEN = 0;

let wasmModule, wasmInstance, wasm;
function __wbg_finalize_init(instance, module) {
    wasmInstance = instance;
    wasm = instance.exports;
    wasmModule = module;
    cachedFloat64ArrayMemory0 = null;
    cachedUint32ArrayMemory0 = null;
    cachedUint8ArrayMemory0 = null;
    wasm.__wbindgen_start();
    return wasm;
}

async function __wbg_load(module, imports) {
    if (typeof Response === 'function' && module instanceof Response) {
        if (!module.ok) {
            throw new Error(`failed to fetch Wasm: ${module.status} ${module.statusText} fetching '${module.url}'`);
        }

        if (typeof WebAssembly.instantiateStreaming === 'function') {
            try {
                return await WebAssembly.instantiateStreaming(module, imports);
            } catch (e) {
                const validResponse = expectedResponseType(module.type);

                if (validResponse && module.headers.get('Content-Type') !== 'application/wasm') {
                    console.warn("`WebAssembly.instantiateStreaming` failed because your server does not serve Wasm with `application/wasm` MIME type. Falling back to `WebAssembly.instantiate` which is slower. Original error:\n", e);

                } else { throw e; }
            }
        }

        const bytes = await module.arrayBuffer();
        return await WebAssembly.instantiate(bytes, imports);
    } else {
        const instance = await WebAssembly.instantiate(module, imports);

        if (instance instanceof WebAssembly.Instance) {
            return { instance, module };
        } else {
            return instance;
        }
    }

    function expectedResponseType(type) {
        switch (type) {
            case 'basic': case 'cors': case 'default': return true;
        }
        return false;
    }
}

function initSync(module) {
    if (wasm !== undefined) return wasm;


    if (module !== undefined) {
        if (Object.getPrototypeOf(module) === Object.prototype) {
            ({module} = module)
        } else {
            console.warn('using deprecated parameters for `initSync()`; pass a single object instead')
        }
    }

    const imports = __wbg_get_imports();
    if (!(module instanceof WebAssembly.Module)) {
        module = new WebAssembly.Module(module);
    }
    const instance = new WebAssembly.Instance(module, imports);
    return __wbg_finalize_init(instance, module);
}

let __wbg_init_promise;
async function __wbg_init(module_or_path) {
    if (wasm !== undefined) return wasm;
    if (__wbg_init_promise === undefined) {
        __wbg_init_promise = __wbg_init_once(module_or_path);
        __wbg_init_promise.catch(() => { __wbg_init_promise = undefined; });
    }
    return __wbg_init_promise;
}

async function __wbg_init_once(module_or_path) {

    if (module_or_path !== undefined) {
        if (Object.getPrototypeOf(module_or_path) === Object.prototype) {
            ({module_or_path} = module_or_path)
        } else {
            console.warn('using deprecated parameters for the initialization function; pass a single object instead')
        }
    }

    if (module_or_path === undefined) {
        module_or_path = new URL('qou_visualizer_wasm_bg.wasm', import.meta.url);
    }
    const imports = __wbg_get_imports();

    if (typeof module_or_path === 'string' || (typeof Request === 'function' && module_or_path instanceof Request) || (typeof URL === 'function' && module_or_path instanceof URL)) {
        module_or_path = fetch(module_or_path);
    }

    const { instance, module } = await __wbg_load(await module_or_path, imports);

    return __wbg_finalize_init(instance, module);
}

export { initSync, __wbg_init as default };
