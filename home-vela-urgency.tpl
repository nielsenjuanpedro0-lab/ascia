{# ============================================================
   VELÂ — snipplets/home/home-vela-urgency.tpl
   Urgency bar + Countdown timer
   
   CÓMO USAR: Agregar esta línea al home.tpl justo DESPUÉS de 
   <div class="js-home-sections-container"> y ANTES del {% for %}:
   
   {% include 'snipplets/home/home-vela-urgency.tpl' %}
   
============================================================ #}

<style>
.vela-urgency-bar {
  background: var(--main-foreground);
  color: var(--main-background);
  padding: 10px 0;
  overflow: hidden;
  position: relative;
  z-index: 10;
}
.vela-urgency-track {
  display: flex;
  align-items: center;
  gap: 40px;
  white-space: nowrap;
  animation: vela-marquee 28s linear infinite;
  width: max-content;
}
.vela-urgency-track:hover { animation-play-state: paused; }
.vela-urgency-item {
  display: flex;
  align-items: center;
  gap: 10px;
  font-size: 11px;
  letter-spacing: 0.18em;
  text-transform: uppercase;
  font-weight: 400;
}
.vela-urgency-item strong { color: var(--accent-color); font-weight: 500; }
.vela-urgency-dot { color: var(--accent-color); opacity: 0.4; }

@keyframes vela-marquee {
  0%   { transform: translateX(0); }
  100% { transform: translateX(-50%); }
}

/* ── Countdown ── */
.vela-countdown-bar {
  background: var(--danger, #C0392B);
  padding: 14px 20px;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 20px;
  flex-wrap: wrap;
}
.vela-countdown-label {
  font-size: 11px;
  letter-spacing: 0.18em;
  text-transform: uppercase;
  color: rgba(255,255,255,0.9);
  font-weight: 500;
}
.vela-countdown-timer {
  display: flex;
  align-items: center;
  gap: 6px;
}
.vela-countdown-unit {
  display: flex;
  flex-direction: column;
  align-items: center;
  background: rgba(0,0,0,0.2);
  padding: 5px 10px;
  border-radius: 2px;
  min-width: 44px;
}
.vela-countdown-num {
  font-size: 20px;
  font-weight: 400;
  color: #fff;
  line-height: 1;
  font-family: var(--heading-font, 'Cormorant Garamond', serif);
}
.vela-countdown-lbl {
  font-size: 8px;
  letter-spacing: 0.2em;
  text-transform: uppercase;
  color: rgba(255,255,255,0.55);
  margin-top: 2px;
}
.vela-countdown-sep {
  font-size: 20px;
  color: rgba(255,255,255,0.4);
  margin-top: -4px;
  font-family: var(--heading-font, serif);
}
</style>

{# ── Urgency bar con ticker animado ── #}
<div class="vela-urgency-bar">
  <div class="vela-urgency-track">
    {# Se repite dos veces para el efecto infinito #}
    {% for _ in 1..2 %}
      <span class="vela-urgency-item">✦ <strong>60% OFF</strong> en toda la web</span>
      <span class="vela-urgency-dot">·</span>
      <span class="vela-urgency-item">Envío gratis superando <strong>${{ settings.free_shipping_min | default('59.000') }}</strong></span>
      <span class="vela-urgency-dot">·</span>
      <span class="vela-urgency-item"><strong>3 y 6 cuotas</strong> sin interés</span>
      <span class="vela-urgency-dot">·</span>
      <span class="vela-urgency-item"><strong>15% extra</strong> pagando con transferencia</span>
      <span class="vela-urgency-dot">·</span>
      <span class="vela-urgency-item">+5.000 clientas satisfechas <strong>★★★★★</strong></span>
      <span class="vela-urgency-dot">·</span>
    {% endfor %}
  </div>
</div>

{# ── Countdown de oferta relámpago ── #}
<div class="vela-countdown-bar">
  <span class="vela-countdown-label">⚡ Oferta relámpago — termina en:</span>
  <div class="vela-countdown-timer">
    <div class="vela-countdown-unit">
      <span class="vela-countdown-num" id="vela-h">08</span>
      <span class="vela-countdown-lbl">hs</span>
    </div>
    <span class="vela-countdown-sep">:</span>
    <div class="vela-countdown-unit">
      <span class="vela-countdown-num" id="vela-m">00</span>
      <span class="vela-countdown-lbl">min</span>
    </div>
    <span class="vela-countdown-sep">:</span>
    <div class="vela-countdown-unit">
      <span class="vela-countdown-num" id="vela-s">00</span>
      <span class="vela-countdown-lbl">seg</span>
    </div>
  </div>
  <span class="vela-countdown-label">60% OFF en toda la web</span>
</div>

<script>
(function(){
  var key = 'vela_cd_end';
  var stored = sessionStorage.getItem(key);
  var end = stored ? parseInt(stored) : Date.now() + 8 * 3600000;
  if (!stored) sessionStorage.setItem(key, end);

  function pad(n){ return String(n).padStart(2,'0'); }
  function tick(){
    var diff = Math.max(0, end - Date.now());
    document.getElementById('vela-h').textContent = pad(Math.floor(diff/3600000));
    document.getElementById('vela-m').textContent = pad(Math.floor(diff%3600000/60000));
    document.getElementById('vela-s').textContent = pad(Math.floor(diff%60000/1000));
    if(diff === 0) sessionStorage.removeItem(key);
  }
  tick();
  setInterval(tick, 1000);
})();
</script>
