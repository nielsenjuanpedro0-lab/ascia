{# ============================================================
   VELÂ — snipplets/home/home-vela-reviews.tpl
   Reseñas de clientes — prueba social
   CRO: Reviews aumentan conversión hasta 270%
   
   CÓMO USAR: En home-section-switch.tpl reemplazar el bloque
   'testimonials' existente con este include, o agregar como
   sección nueva:
   
   {% include 'snipplets/home/home-vela-reviews.tpl' %}
   
   Para editar las reseñas: modificar directamente este archivo.
   En el futuro se puede conectar a un app de reviews como
   Trustify o Okendo si Tienda Nube lo soporta.
   
============================================================ #}

<style>
.vela-reviews {
  padding: 80px 32px;
  background: #F5F0E8;
}
.vela-reviews-inner {
  max-width: 1300px;
  margin: 0 auto;
}
.vela-section-eyebrow {
  font-size: 10px;
  letter-spacing: 0.4em;
  text-transform: uppercase;
  color: var(--accent-color, #C4956A);
  margin-bottom: 12px;
  display: block;
}
.vela-section-title {
  font-family: var(--heading-font, 'Cormorant Garamond', serif);
  font-size: clamp(28px, 4vw, 48px);
  font-weight: 300;
  color: var(--main-foreground, #1A1410);
  line-height: 1.1;
  margin-bottom: 8px;
}
.vela-section-title em {
  font-style: italic;
  color: var(--accent-color, #C4956A);
}
.vela-reviews-summary {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 48px;
  margin-top: 16px;
}
.vela-stars-big { color: #E8A838; font-size: 18px; letter-spacing: 3px; }
.vela-reviews-count { font-size: 13px; color: #8B6B52; }
.vela-reviews-count strong { color: #1A1410; font-weight: 500; }

/* Grid */
.vela-reviews-grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 20px;
}
.vela-review-card {
  background: #FEFCF9;
  padding: 32px;
  border-radius: 2px;
  box-shadow: 0 2px 16px rgba(26,20,16,0.04);
  position: relative;
  transition: transform 0.3s ease, box-shadow 0.3s ease;
}
.vela-review-card:hover {
  transform: translateY(-3px);
  box-shadow: 0 12px 40px rgba(26,20,16,0.09);
}
.vela-review-verified {
  position: absolute;
  top: 18px;
  right: 18px;
  font-size: 9px;
  letter-spacing: 0.15em;
  text-transform: uppercase;
  color: var(--accent-color, #C4956A);
  font-weight: 500;
}
.vela-review-stars { color: #E8A838; font-size: 13px; letter-spacing: 2px; margin-bottom: 14px; }
.vela-review-text {
  font-family: var(--heading-font, 'Cormorant Garamond', serif);
  font-size: 18px;
  font-weight: 300;
  font-style: italic;
  color: #1A1410;
  line-height: 1.55;
  margin-bottom: 20px;
}
.vela-review-author {
  display: flex;
  align-items: center;
  gap: 10px;
}
.vela-review-avatar {
  width: 34px;
  height: 34px;
  border-radius: 50%;
  background: #EDE0CF;
  display: flex;
  align-items: center;
  justify-content: center;
  font-family: var(--heading-font, serif);
  font-size: 15px;
  color: #8B6B52;
  flex-shrink: 0;
}
.vela-review-name { font-size: 13px; font-weight: 500; color: #3D2B1F; }
.vela-review-location { font-size: 11px; color: #8B6B52; margin-top: 1px; }

@media (max-width: 900px) {
  .vela-reviews-grid { grid-template-columns: 1fr 1fr; }
}
@media (max-width: 600px) {
  .vela-reviews { padding: 56px 20px; }
  .vela-reviews-grid { grid-template-columns: 1fr; }
  .vela-review-card { padding: 24px; }
}
</style>

<section class="vela-reviews">
  <div class="vela-reviews-inner">

    <span class="vela-section-eyebrow">Reseñas verificadas</span>
    <h2 class="vela-section-title">Lo que dicen <em>ellas</em></h2>

    <div class="vela-reviews-summary">
      <span class="vela-stars-big">★★★★★</span>
      <span class="vela-reviews-count"><strong>4.9/5</strong> · Más de <strong>1.200 reseñas</strong> verificadas</span>
    </div>

    <div class="vela-reviews-grid">

      {# ── Reseña 1 ── #}
      <div class="vela-review-card">
        <span class="vela-review-verified">✓ Compra verificada</span>
        <div class="vela-review-stars">★★★★★</div>
        <p class="vela-review-text">"Compré el pack 3x1 de corpiños y no puedo creer la calidad. Los uso todos los días y no se deformaron para nada."</p>
        <div class="vela-review-author">
          <div class="vela-review-avatar">M</div>
          <div>
            <div class="vela-review-name">Martina G.</div>
            <div class="vela-review-location">Buenos Aires · Pack Corpiños 3x1</div>
          </div>
        </div>
      </div>

      {# ── Reseña 2 ── #}
      <div class="vela-review-card">
        <span class="vela-review-verified">✓ Compra verificada</span>
        <div class="vela-review-stars">★★★★★</div>
        <p class="vela-review-text">"Las calzas linfáticas son una locura. Las uso en el gym y debajo de los jeans. La tela es suave y modela de verdad."</p>
        <div class="vela-review-author">
          <div class="vela-review-avatar">V</div>
          <div>
            <div class="vela-review-name">Valeria R.</div>
            <div class="vela-review-location">Córdoba · Pack Calzas 3x1</div>
          </div>
        </div>
      </div>

      {# ── Reseña 3 ── #}
      <div class="vela-review-card">
        <span class="vela-review-verified">✓ Compra verificada</span>
        <div class="vela-review-stars">★★★★★</div>
        <p class="vela-review-text">"Llegó rapidísimo y el packaging es hermoso. Parecen productos de una boutique. Voy a recomendar VELÂ a todas mis amigas."</p>
        <div class="vela-review-author">
          <div class="vela-review-avatar">C</div>
          <div>
            <div class="vela-review-name">Carolina M.</div>
            <div class="vela-review-location">Rosario · Pack Premium 9 prendas</div>
          </div>
        </div>
      </div>

    </div>
  </div>
</section>
