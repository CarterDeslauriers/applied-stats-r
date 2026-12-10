/* Shared 3D engine for the model animations (three.js r128 + OrbitControls).
   Mnemonic colors, used on every page:
     GREEN = good / yes / pushes toward "good"
     RED   = not good / no / pushes toward "not good"
     GOLD  = the new wine being classified                                            */
const COLORS = { GOOD: 0x34d399, BAD: 0xf43f5e, GOLD: 0xfbbf24, STRUCT: 0x8ea3c7, BG: 0x070b16 };
const CSS = { GOOD: "#34d399", BAD: "#f43f5e", GOLD: "#fbbf24", STRUCT: "#8ea3c7" };

const VIZ = { paused: false, onNext: null, frames: 0, speed: 1 };

// Compact "slide mode" for embedding in the presentation: add ?embed=1 to the URL.
// It hides the title, explanations, legend, controls, side panels and 3-D text labels, keeps one
// small caption line, and rotates a little more slowly. Without the parameter nothing changes.
const EMBED = new URLSearchParams(location.search).has("embed");
if (EMBED) document.documentElement.classList.add("embed");

// ---------- error reporting (also used by the headless test) ----------
window.addEventListener("error", e => {
  document.documentElement.setAttribute("data-error", String(e.message || e));
});

// ---------- page chrome: styles, title, legend, controls, back link ----------
(function injectStyles() {
  const css = `
  html,body{margin:0;height:100%;overflow:hidden;background:#070b16;color:#e8edf7;
    font-family:"Segoe UI",system-ui,-apple-system,sans-serif}
  canvas.viz{position:fixed;inset:0;width:100%;height:100%;display:block}
  .hud{position:fixed;pointer-events:none;z-index:2}
  #v-title{top:16px;left:22px;max-width:62vw}
  #v-title h1{margin:0;font-size:22px;font-weight:650;letter-spacing:.2px}
  #v-title p{margin:5px 0 0;color:#9aa6bf;font-size:13.5px;line-height:1.45}
  #v-controls{position:fixed;top:16px;right:22px;display:flex;flex-wrap:wrap;gap:7px;justify-content:flex-end;
    max-width:36vw;z-index:3}
  #v-controls button,#v-controls a,#v-controls label{background:rgba(14,20,36,.82);color:#e8edf7;
    border:1px solid rgba(255,255,255,.14);border-radius:9px;padding:7px 11px;font-size:13px;cursor:pointer;
    text-decoration:none;font-family:inherit}
  #v-controls button:hover,#v-controls a:hover{border-color:rgba(255,255,255,.4)}
  #v-controls button.on{border-color:${CSS.GOLD};color:${CSS.GOLD}}
  #v-controls input[type=range]{vertical-align:middle;width:150px;accent-color:${CSS.GOLD}}
  #v-legend{bottom:18px;left:22px;font-size:12.5px;color:#9aa6bf;line-height:1.75;max-width:46vw;
    background:rgba(14,20,36,.6);padding:8px 12px;border-radius:10px}
  .dot{display:inline-block;width:10px;height:10px;border-radius:50%;margin-right:6px;vertical-align:middle}
  #v-status{bottom:18px;right:22px;background:rgba(14,20,36,.85);
    border:1px solid rgba(255,255,255,.08);border-radius:14px;padding:11px 20px;text-align:center;min-width:360px;
    max-width:44vw}
  #v-status .big{font-size:18px;font-weight:650}
  #v-status .small{font-size:12.5px;color:#9aa6bf;margin-top:4px}
  #v-panel{position:fixed;right:22px;top:50%;transform:translateY(-40%);width:250px;z-index:2;
    background:rgba(14,20,36,.82);border:1px solid rgba(255,255,255,.08);border-radius:14px;padding:14px 16px;
    font-size:13px}
  #v-panel h2{margin:0 0 8px;font-size:14.5px;font-weight:600}
  .vrow{display:flex;align-items:center;gap:8px;margin:7px 0}
  .vbar{flex:1;height:11px;background:rgba(255,255,255,.07);border-radius:6px;overflow:hidden}
  .vbar>div{height:100%;width:0;border-radius:6px;transition:width .12s linear}
  .vnum{min-width:30px;text-align:right;font-variant-numeric:tabular-nums}
  .green{color:${CSS.GOOD}} .red{color:${CSS.BAD}} .gold{color:${CSS.GOLD}}
  /* slide mode (?embed=1) */
  html.embed #v-title, html.embed #v-controls, html.embed #v-legend, html.embed #v-panel,
  html.embed #v-status .small{display:none !important}
  html.embed #v-status{left:50%;right:auto;bottom:8px;transform:translateX(-50%);min-width:0;max-width:94vw;
    padding:4px 12px;border-radius:9px;background:rgba(7,11,22,.72);border-color:rgba(255,255,255,.06)}
  html.embed #v-status .big{font-size:12.5px;font-weight:600;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
  `;
  const s = document.createElement("style"); s.textContent = css; document.head.appendChild(s);
})();

function pageChrome({ title, subtitle, legend }) {
  const t = document.createElement("div"); t.className = "hud"; t.id = "v-title";
  t.innerHTML = `<h1>${title}</h1><p>${subtitle}</p>`; document.body.appendChild(t);

  const c = document.createElement("div"); c.id = "v-controls"; document.body.appendChild(c);
  const back = document.createElement("a"); back.href = "index.html"; back.textContent = "← Gallery"; c.appendChild(back);
  const pause = addButton("Pause", () => togglePause()); pause.id = "v-pause";
  addButton("Next →", () => VIZ.onNext && VIZ.onNext());

  const l = document.createElement("div"); l.className = "hud"; l.id = "v-legend";
  l.innerHTML = `<div><span class="dot" style="background:${CSS.GOOD}"></span><b class="green">green</b> = good / pushes toward good</div>`
    + `<div><span class="dot" style="background:${CSS.BAD}"></span><b class="red">red</b> = not good / pushes toward not good</div>`
    + `<div><span class="dot" style="background:${CSS.GOLD}"></span><b class="gold">gold</b> = the wine being classified</div>`
    + (legend ? `<div>${legend}</div>` : "") + `<div>Drag to rotate &middot; scroll to zoom &middot; Space = pause &middot; &rarr; = next</div>`;
  document.body.appendChild(l);

  const s = document.createElement("div"); s.className = "hud"; s.id = "v-status";
  s.innerHTML = `<div class="big">&nbsp;</div><div class="small">&nbsp;</div>`; document.body.appendChild(s);
}

function addButton(label, onClick, group) {
  const b = document.createElement("button"); b.textContent = label;
  b.onclick = () => {
    if (group) document.querySelectorAll(`[data-group="${group}"]`).forEach(x => x.classList.toggle("on", x === b));
    onClick(b);
  };
  if (group) b.dataset.group = group;
  document.getElementById("v-controls").appendChild(b);
  return b;
}

function addSlider(label, min, max, step, value, onInput) {
  const wrap = document.createElement("label");
  wrap.innerHTML = `${label} <input type="range" min="${min}" max="${max}" step="${step}" value="${value}">`;
  const input = wrap.querySelector("input");
  input.oninput = () => onInput(+input.value);
  document.getElementById("v-controls").appendChild(wrap);
  return input;
}

function setStatus(big, small) {
  const s = document.getElementById("v-status");
  s.querySelector(".big").innerHTML = big;
  s.querySelector(".small").innerHTML = small || "&nbsp;";
}

function panel(html) {
  let p = document.getElementById("v-panel");
  if (!p) { p = document.createElement("div"); p.id = "v-panel"; document.body.appendChild(p); }
  p.innerHTML = html;
  return p;
}

// vote bars helper: returns an updater(good, bad, total)
function voteBars(container, title) {
  container.insertAdjacentHTML("beforeend", `<h2>${title}</h2>
    <div class="vrow"><span style="width:64px" class="green">good</span><div class="vbar"><div id="vb-g" style="background:${CSS.GOOD}"></div></div><span class="vnum" id="vn-g">0</span></div>
    <div class="vrow"><span style="width:64px" class="red">not good</span><div class="vbar"><div id="vb-b" style="background:${CSS.BAD}"></div></div><span class="vnum" id="vn-b">0</span></div>`);
  return (g, b, total) => {
    document.getElementById("vn-g").textContent = g; document.getElementById("vn-b").textContent = b;
    document.getElementById("vb-g").style.width = (100 * g / total) + "%";
    document.getElementById("vb-b").style.width = (100 * b / total) + "%";
  };
}

function togglePause() {
  VIZ.paused = !VIZ.paused;
  const b = document.getElementById("v-pause"); if (b) b.textContent = VIZ.paused ? "Play" : "Pause";
}
window.addEventListener("keydown", e => {
  if (e.code === "Space") { e.preventDefault(); togglePause(); }
  if (e.code === "ArrowRight") { e.preventDefault(); VIZ.onNext && VIZ.onNext(); }
});

// ---------- three.js scene ----------
function initScene({ camPos = [0, 2, 12], target = [0, 0, 0], autoRotate = 0.55, fov = 45 } = {}) {
  const renderer = new THREE.WebGLRenderer({ antialias: true });
  renderer.setPixelRatio(Math.min(2, window.devicePixelRatio || 1));
  renderer.setSize(innerWidth, innerHeight);
  renderer.domElement.className = "viz";
  document.body.prepend(renderer.domElement);

  const scene = new THREE.Scene();
  scene.background = new THREE.Color(COLORS.BG);
  scene.fog = new THREE.FogExp2(COLORS.BG, 0.018);
  const camera = new THREE.PerspectiveCamera(fov, innerWidth / innerHeight, 0.1, 500);
  camera.position.set(...camPos);

  const controls = new THREE.OrbitControls(camera, renderer.domElement);
  controls.target.set(...target);
  controls.enableDamping = true; controls.dampingFactor = 0.08;
  controls.autoRotate = true; controls.autoRotateSpeed = EMBED ? autoRotate * 0.7 : autoRotate;
  if (EMBED) {   // a small frame: step the camera back a little so the whole scene fits
    camera.position.sub(new THREE.Vector3(...target)).multiplyScalar(1.12).add(new THREE.Vector3(...target));
  }

  scene.add(new THREE.AmbientLight(0xffffff, 0.55));
  const key = new THREE.DirectionalLight(0xffffff, 0.75); key.position.set(5, 10, 7); scene.add(key);
  const rim = new THREE.PointLight(0x6b8cff, 0.6, 60); rim.position.set(-10, 4, -8); scene.add(rim);

  addEventListener("resize", () => {
    camera.aspect = innerWidth / innerHeight; camera.updateProjectionMatrix();
    renderer.setSize(innerWidth, innerHeight);
  });

  const tickers = [];
  let last = performance.now();
  function loop(now) {
    const dt = Math.min(50, now - last); last = now;
    const d = VIZ.paused ? 0 : dt * VIZ.speed;
    tickers.forEach(fn => fn(d, now));
    controls.autoRotate = !VIZ.paused;
    controls.update();
    renderer.render(scene, camera);
    VIZ.frames++;
    if (VIZ.frames % 20 === 0) document.documentElement.setAttribute("data-frames", VIZ.frames);
    requestAnimationFrame(loop);
  }
  const api = { scene, camera, renderer, controls, onTick: fn => tickers.push(fn) };
  // After the page has set itself up, render a few frames right away (simulating ~2 s of animation),
  // so a headless test can confirm that drawing works, then hand over to the normal animation loop.
  // ?warm=N simulates N frames first (used to pick the moment captured in the PDF's still images).
  const WARM = Math.max(1, parseInt(new URLSearchParams(location.search).get("warm"), 10) || 120);
  setTimeout(() => {
    for (let i = 0; i < WARM; i++) { tickers.forEach(fn => fn(16, performance.now())); controls.update(); renderer.render(scene, camera); }
    const gl = renderer.getContext();
    document.documentElement.setAttribute("data-frames", String(WARM));
    document.documentElement.setAttribute("data-webgl", gl && !gl.isContextLost() ? "ok" : "lost");
    requestAnimationFrame(loop);
  }, 0);
  return api;
}

// ---------- glow sprites and text sprites ----------
const GLOW_TEX = (() => {
  const c = document.createElement("canvas"); c.width = c.height = 64;
  const g = c.getContext("2d");
  const grd = g.createRadialGradient(32, 32, 0, 32, 32, 32);
  grd.addColorStop(0, "rgba(255,255,255,1)"); grd.addColorStop(0.25, "rgba(255,255,255,.55)");
  grd.addColorStop(0.6, "rgba(255,255,255,.12)"); grd.addColorStop(1, "rgba(255,255,255,0)");
  g.fillStyle = grd; g.fillRect(0, 0, 64, 64);
  return new THREE.CanvasTexture(c);
})();

function makeGlow(color, size, opacity = 1) {
  const m = new THREE.SpriteMaterial({ map: GLOW_TEX, color, transparent: true, opacity,
    blending: THREE.AdditiveBlending, depthWrite: false });
  const s = new THREE.Sprite(m); s.scale.set(size, size, 1); return s;
}

function makeText(text, { size = 0.5, color = "#e8edf7", weight = 500 } = {}) {
  const c = document.createElement("canvas"), g = c.getContext("2d");
  const px = 64; g.font = `${weight} ${px}px Segoe UI, system-ui, sans-serif`;
  const w = Math.ceil(g.measureText(text).width) + 24;
  c.width = w; c.height = px + 24;
  g.font = `${weight} ${px}px Segoe UI, system-ui, sans-serif`;
  g.fillStyle = color; g.textBaseline = "middle"; g.fillText(text, 12, c.height / 2);
  const tex = new THREE.CanvasTexture(c); tex.minFilter = THREE.LinearFilter;
  const s = new THREE.Sprite(new THREE.SpriteMaterial({ map: tex, transparent: true, depthWrite: false }));
  s.scale.set(size * w / c.height, size, 1);
  if (EMBED) s.visible = false;   // no 3-D text in slide mode: the slide itself carries the words
  return s;
}

// points cloud with per-point colors and sizes, rendered as soft glowing discs
function makePoints(positions, colors, sizes, { opacity = 0.9 } = {}) {
  const geo = new THREE.BufferGeometry();
  geo.setAttribute("position", new THREE.Float32BufferAttribute(positions, 3));
  geo.setAttribute("color", new THREE.Float32BufferAttribute(colors, 3));
  geo.setAttribute("size", new THREE.Float32BufferAttribute(sizes, 1));
  const boost = EMBED ? 1.3 : 1;   // small frames: slightly larger, brighter points
  const mat = new THREE.ShaderMaterial({
    uniforms: { map: { value: GLOW_TEX }, opacity: { value: Math.min(1, opacity * boost) },
                scale: { value: boost * innerHeight / 2 } },
    vertexShader: `attribute float size; varying vec3 vColor;
      uniform float scale;
      void main(){ vColor = color; vec4 mv = modelViewMatrix * vec4(position,1.0);
        gl_PointSize = size * scale / -mv.z; gl_Position = projectionMatrix * mv; }`,
    fragmentShader: `uniform sampler2D map; uniform float opacity; varying vec3 vColor;
      void main(){ vec4 t = texture2D(map, gl_PointCoord); gl_FragColor = vec4(vColor, t.a * opacity); }`,
    vertexColors: true, transparent: true, depthWrite: false, blending: THREE.AdditiveBlending
  });
  return new THREE.Points(geo, mat);
}

function hexToRGB(hex) { const c = new THREE.Color(hex); return [c.r, c.g, c.b]; }
const easeOut = t => 1 - Math.pow(1 - Math.min(1, Math.max(0, t)), 3);
const easeInOut = t => { t = Math.min(1, Math.max(0, t)); return t < .5 ? 4 * t * t * t : 1 - Math.pow(-2 * t + 2, 3) / 2; };
const sigmoid = z => 1 / (1 + Math.exp(-z));
const pct = v => (100 * v).toFixed(1) + "%";
const fmt3 = v => String(+Number(v).toPrecision(3));   // 10.1167 -> "10.1", 0.0145 -> "0.0145"
const PRETTY = {
  fixed_acidity: "fixed acidity", volatile_acidity: "volatile acidity", citric_acid: "citric acid",
  residual_sugar: "residual sugar", chlorides: "chlorides", free_sulfur_dioxide: "free SO₂",
  total_sulfur_dioxide: "total SO₂", density: "density", pH: "pH", sulphates: "sulphates",
  alcohol: "alcohol", wine_type_white: "white wine?"
};

// axis box with labeled axes for 3-D scatter pages; returns a group
function axisBox(size, labels) {
  const g = new THREE.Group();
  const box = new THREE.LineSegments(new THREE.EdgesGeometry(new THREE.BoxGeometry(size, size, size)),
    new THREE.LineBasicMaterial({ color: COLORS.STRUCT, transparent: true, opacity: 0.25 }));
  g.add(box);
  const h = size / 2 + 0.6;
  const lx = makeText(labels[0] + " →", { size: 0.42, color: "#9aa6bf" }); lx.position.set(0, -h, h); g.add(lx);
  const ly = makeText(labels[1] + " →", { size: 0.42, color: "#9aa6bf" }); ly.position.set(-h, 0, h); g.add(ly);
  const lz = makeText(labels[2] + " →", { size: 0.42, color: "#9aa6bf" }); lz.position.set(-h, -h, 0); g.add(lz);
  return g;
}
