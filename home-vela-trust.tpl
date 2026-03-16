{# ============================================================
   VELÂ — snipplets/home/home-vela-trust.tpl
   Barra de trust signals — elimina objeciones de compra
   
   CÓMO USAR: En home-section-switch.tpl agregar una nueva
   condición, o incluir directamente en home.tpl después
   del include de urgency:
   
   {% include 'snipplets/home/home-vela-trust.tpl' %}
   
============================================================ #}

<style>
.vela-trust-bar {
  background: #EDE0CF;
  border-bottom: 1px solid rgba(196,149,106,0.22);
  padding: 0 20px;
}
.vela-trust-inner {
  max-width: 1300px;
  margin: 0 auto;
  height: 50px;
  display: flex;
  align-items: center;
  justify-content: space-around;
  gap: 8px;
  overflow-x: auto;
  scrollbar-width: none;
}
.vela-trust-inner::-webkit-scrollbar { display: none; }
.vela-trust-item {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 10px;
  letter-spacing: 0.12em;
  text-transform: uppercase;
  color: #3D2B1F;
  white-space: nowrap;
  flex-shrink: 0;
}
.vela-trust-item svg {
  width: 15px;
  height: 15px;
  flex-shrink: 0;
  fill: none;
  stroke: var(--accent-color, #C4956A);
  stroke-width: 1.5;
  stroke-linecap: round;
  stroke-linejoin: round;
}

@media (max-width: 600px) {
  .vela-trust-bar { padding: 0 12px; }
  .vela-trust-item { font-size: 9px; gap: 5px; }
}
</style>

<div class="vela-trust-bar">
  <div class="vela-trust-inner">

    <div class="vela-trust-item">
      <svg viewBox="0 0 24 24"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/></svg>
      Compra 100% segura
    </div>

    <div class="vela-trust-item">
      <svg viewBox="0 0 24 24"><rect x="1" y="3" width="15" height="13"/><polygon points="16 8 20 8 23 11 23 16 16 16 16 8"/><circle cx="5.5" cy="18.5" r="2.5"/><circle cx="18.5" cy="18.5" r="2.5"/></svg>
      Envíos a todo el país
    </div>

    <div class="vela-trust-item">
      <svg viewBox="0 0 24 24"><line x1="12" y1="1" x2="12" y2="23"/><path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"/></svg>
      3 y 6 cuotas sin interés
    </div>

    <div class="vela-trust-item">
      <svg viewBox="0 0 24 24"><polyline points="20 12 20 22 4 22 4 12"/><rect x="2" y="7" width="20" height="5"/><path d="M12 22V7"/><path d="M12 7H7.5a2.5 2.5 0 0 1 0-5C11 2 12 7 12 7z"/><path d="M12 7h4.5a2.5 2.5 0 0 0 0-5C13 2 12 7 12 7z"/></svg>
      Devolución garantizada
    </div>

    <div class="vela-trust-item">
      <svg viewBox="0 0 24 24"><path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"/></svg>
      Atención por WhatsApp
    </div>

  </div>
</div>
